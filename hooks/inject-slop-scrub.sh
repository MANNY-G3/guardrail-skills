#!/usr/bin/env bash
# Shared Claude Code / Codex UserPromptSubmit context hook; see README.md.
# It never blocks a prompt: any problem is one line on stderr and exit 0.

set -uo pipefail
export LC_ALL=C

skip() {
  printf 'slop-scrub hook: skipped, %s\n' "$1" >&2
  exit 0
}

command -v jq >/dev/null 2>&1 || skip 'jq is not installed or not on PATH'

input="$(cat)" || skip 'the hook input could not be read'
[ -z "$(printf '%s' "$input" | tr -d '[:space:]')" ] && skip 'the hook input was empty'

if ! prompt="$(printf '%s' "$input" | jq -ers '
  if length != 1 or (.[0] | type) != "object" then
    error("expected one JSON object")
  elif (.[0].prompt != null and (.[0].prompt | type) != "string") then
    error("prompt must be a string or null")
  else .[0].prompt // "" end
' 2>/dev/null)"; then
  skip 'the hook input was not one JSON object with a text prompt'
fi
[ -z "$(printf '%s' "$prompt" | tr -d '[:space:]')" ] && skip 'the prompt was empty'

cwd="$(printf '%s' "$input" | jq -r '.cwd | if type == "string" then . else "" end' 2>/dev/null)" || cwd=""
[ -n "$cwd" ] || cwd="$(pwd)"

VERBS='write|writing|draft|drafting|rewrite|rewriting|reword|rewording|tighten|tightening|polish|polishing|proofread|proofreading|punch up|punching up|compose|composing|edit|editing|shorten|shortening|tailor|tailoring|word|give me|i need|we need|i want'
ASK_VERBS="$VERBS|reply|respond|make|turn|check|review|scrub"
STARTERS="$ASK_VERBS|finish|start|keep|continue"
LEADS='please|pls|kindly|can you|could you|would you|will you|help me|help me to|i need you to|i want you to|i.d like you to|go ahead and|let.?s|and|and then|then|also|now|just|ok|okay|so'
PROSE_NOUNS='posts?|tweets?|threads?|e-?mails?|newsletters?|blogs?|articles?|essays?|cover letters?|letters?|notes?|bios?|captions?|announcements?|press releases?|release notes|memos?|messages?|repl(y|ies)|responses?|dms?|texts?|alt text|subject lines?|intros?|paragraphs?|summar(y|ies)|descriptions?|job postings?|postings?|resumes?|readmes?|docs|pitch(es)?|speech(es)?'
CODE_TAILS='validators?|parsers?|handlers?|services?|servers?|clients?|brokers?|engines?|models?|templates?|renderers?|routes?|requests?|fields?|tables?|queues?|logic|graders?|events?|detection|pools?|apis?|class(es)?|modules?|components?|endpoints?|schemas?|spacing|overlays?|loops?|ids?|types?|objects?|structs?|bod(y|ies)|headers?|payloads?|formats?|counts?|limits?|lists?|workers?|jobs?|constructors?|bus|systems?|functions?|methods?|tests?|columns?|bots?|widgets?|editors?|feeds?|data|params?|addresses|providers?|notifications?|buttons?|webhooks?|codes?|status|inputs?|box(es)?|files?|nodes?|apps?|scrapers?|generators?|backends?|recognition|synthesis|passing|alerts?|verification|delivery|sender|sending'
CODE_NOUNS='tests?|functions?|methods?|class(es)?|files?|scripts?|quer(y|ies)|sql|regex(es)?|code|programs?|modules?|components?|endpoints?|handlers?|parsers?|migrations?|schemas?|queues?|pools?|commands?|loops?|bugs?|builds?|configs?|pipelines?|logs?|webhooks?|apis?|cron|requests?|algorithms?|services?|servers?|clients?|librar(y|ies)|packages?|plugins?|structs?|interfaces?|routes?|controllers?|lambdas?|daemons?|workers?|bots?'
DETS='a|an|the|this|that|these|those|my|our|your|some|me|us|another|more|new'
WORD="[[:alnum:]'-]+,?"

# One clause per line: split where an ask verb follows a break, a quote or a lead like "please" or "and".
# jq gsub gets slow with thousands of matches, so tr collapses spaces and explode maps curly quotes.
text="$(printf '%s' "$prompt" | tr -d '\r' | tr '\t' ' ' | tr -s ' ' | jq -Rrs \
  --arg leads "$LEADS" --arg starters "$STARTERS" \
  --arg nouns "$PROSE_NOUNS" --arg tails "$CODE_TAILS" '
  ascii_downcase
  | explode
  | map(if . == 8216 or . == 8217 then 39 elif . == 8220 or . == 8221 then 34 else . end)
  | implode
  | gsub("(?s)```.*?```"; " ")
  | gsub("`[^`]*`"; " ")
  | gsub("voice[ -](?=(?:mail|memo|message|note|recording|call)(?![[:alnum:]_]))"; "voice")
  | gsub("(?<![[:alnum:]_])(?:" + $nouns + ")[ -]+(?:" + $tails + ")(?![[:alnum:]_])"; " ")
  | gsub("(?:[.!?;:,\"] *(?:(?:" + $leads + ") +)*|(?:^|\n| )(?:(?:" + $leads + ") +)+)(?=(?:" + $starters + ")(?:[^[:alnum:]_]|$))"; "\n")
' 2>/dev/null)" || skip 'the prompt could not be read as text'

# A path like skills/slop-scrub/SKILL.md is not a request; /slop-scrub at the start is.
NAME_RE='(^[[:space:]]*[/$]|(^|[^[:alnum:]_./-]))slop[ -]?scrub([^[:alnum:]_./-]|[.]([^[:alnum:]_]|$)|$)'
ABOUT_RE='^[[:space:]]*(please[[:space:]]+)?(explain|describe|discuss|what|what.?s|why|how|tell me about|can you explain)([[:space:]]|$)'
NEGATED_RE='(^|[^[:alnum:]_])(do not|don.?t|never|avoid|without|no need to|not to|skip|no|not)[[:space:]]+((use|run|using|running|apply|applying|with|the|a|any)[[:space:]]+)*slop[ -]?scrub'
VOICE_RE='(^|[^[:alnum:]_])(sounds?([[:space:]]+more)?[[:space:]]+like[[:space:]]+me|my[[:space:]]+(own[[:space:]]+)?voice)([^[:alnum:]_]|$)'
PROSE_RE="^[[:space:]]*((finish|start|keep|continue)[[:space:]]+)?($VERBS)([[:space:]]+$WORD){0,7}[[:space:]]+($PROSE_NOUNS)([^[:alnum:]_-]|$)"
REPLY_RE="^[[:space:]]*((reply|respond)[[:space:]]+to|write[[:space:]]+back)([^[:alnum:]_]|$)"
MAKE_RE="^[[:space:]]*make([[:space:]]+$WORD){0,4}[[:space:]]+($PROSE_NOUNS)[[:space:]]+(shorter|longer|tighter|clearer|punchier|friendlier|warmer|softer|firmer|stronger|simpler|sharper|better|more|less)([^[:alnum:]_]|$)"
TURN_RE="^[[:space:]]*turn([[:space:]]+$WORD){0,5}[[:space:]]+into([[:space:]]+$WORD){0,3}[[:space:]]+($PROSE_NOUNS)([^[:alnum:]_-]|$)"
CHECK_RE="^[[:space:]]*(check|review|scrub)([[:space:]]+$WORD){0,3}[[:space:]]+(copy|writing|wording|drafts?|prose|tone|ai-?isms?)([^[:alnum:]_-]|$)"
CODE_RE="^[[:space:]]*((finish|start|keep|continue)[[:space:]]+)?($ASK_VERBS)([[:space:]]+(to|up|back|out))?([[:space:]]+($DETS))*([[:space:]]+$WORD)?[[:space:]]+($CODE_NOUNS)([^[:alnum:]_]|$)"
TO_DISK_RE="(^|[^[:alnum:]_])writ(e|es|ing)([[:space:]]+$WORD){0,5}[[:space:]]+to([[:space:]]+the)?[[:space:]]+(disk|database|db|stdout|stderr|files?|logs?|queues?|cache|s3|buckets?|sockets?|streams?|buffers?|console|terminal)([^[:alnum:]_]|$)"

# grep -q can quit early and SIGPIPE printf, which pipefail would turn into a miss.
lines() {
  printf '%s\n' "$text"
}
matches() {
  lines | grep -E -e "$1" >/dev/null
}

named="$(lines | sed -E "s/$NEGATED_RE/ /g" | grep -E -e "$NAME_RE" | grep -v -E -e "$ABOUT_RE")"
asks="$(lines | grep -E -e "$PROSE_RE" -e "$REPLY_RE" -e "$MAKE_RE" -e "$TURN_RE" -e "$CHECK_RE" \
  | grep -v -E -e "$CODE_RE" -e "$TO_DISK_RE")"

if [ -n "$named" ]; then
  :
elif matches "$NEGATED_RE"; then
  exit 0
elif ! matches "$VOICE_RE" && [ -z "$asks" ]; then
  exit 0
fi

project_dir="${CLAUDE_PROJECT_DIR:-}"
if [ -z "$project_dir" ]; then
  project_dir="$cwd"
  probe="${cwd%/}"
  while :; do
    if [ -f "$probe/VOICE.md" ] || [ -e "$probe/.git" ]; then
      project_dir="$probe"
      break
    fi
    case "$probe" in
      /*/*) probe="${probe%/*}" ;;
      *) break ;;
    esac
  done
fi
project_voice="${project_dir%/}/VOICE.md"
home_voice=""
[ -n "${HOME:-}" ] && home_voice="${HOME%/}/.slop-scrub/VOICE.md"

voice_file=""
voice_label=""
if [ -f "$project_voice" ] && [ -r "$project_voice" ]; then
  voice_file="$project_voice"
  voice_label="VOICE.md in the project folder"
elif [ -n "$home_voice" ] && [ -f "$home_voice" ] && [ -r "$home_voice" ]; then
  voice_file="$home_voice"
  voice_label="~/.slop-scrub/VOICE.md"
fi

approved_in_status_block() {
  awk '
    { sub(/\r$/, "") }
    /^## / { in_status = ($0 ~ /^## Status *$/); next }
    in_status && /^Approved by the author: [0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]/ { found = 1 }
    END { exit !found }
  ' "$1" 2>/dev/null
}

# The path goes into the model's context, so an odd name or a long one shows the label.
shown="$voice_file"
[ "${#shown}" -gt 400 ] && shown="$voice_label"
case "$shown" in
  *[!A-Za-z0-9\ ._/~+@_-]*) shown="$voice_label" ;;
esac

reminder="slop-scrub hook: this looks like a request for text a person will read. Load the slop-scrub skill and follow it before you write or edit that text."
if [ -z "$voice_file" ]; then
  voice_line="Voice file: none found in the project folder or ~/.slop-scrub/. A new piece under the user's name (a post, an email they will send, a letter) waits for the skill's Setup, unless another skill built for that piece is writing it. Checking any finished draft needs no voice file."
elif approved_in_status_block "$voice_file"; then
  voice_line="Voice file: marked approved, at $shown. Use it only if it is this user's own."
else
  voice_line="Voice file: at $shown, not approved by the author yet. A new piece under the user's name waits for the skill's Setup, unless another skill built for that piece is writing it. Checking any finished draft needs no voice file."
fi

jq -n --arg ctx "$reminder
$voice_line" '{
  hookSpecificOutput: {
    hookEventName: "UserPromptSubmit",
    additionalContext: $ctx
  }
}' || skip 'the reminder could not be written as JSON'

exit 0
