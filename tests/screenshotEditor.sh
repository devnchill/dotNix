#!/usr/bin/env bash
set -euo pipefail

script=config/niri/scripts/screenshotEditor.sh
work=$(mktemp -d ./screenshot-test.XXXXXX)
trap 'rm -rf "$work"' EXIT
export HOME="$PWD/${work#./}"
export PATH="$HOME:$PATH"

cat > "$work/stub" <<'STUB'
#!/usr/bin/env bash
set -eu
case ${0##*/} in
  pgrep) [[ ${selection:-} == active ]] ;;
  slurp)
    touch "$HOME/selected"
    [[ ${selection:-} != cancel ]]
    echo "${selection-10,20 300x400}"
    ;;
  grim)
    printf '<%s>' "$@" > "$HOME/grim.args"
    echo ppm
    ;;
  satty)
    touch "$HOME/editor"
    [[ $# == 2 && $* == '--filename -' && -d $HOME/Pictures/Screenshots ]]
    cat > "$HOME/image"
    ;;
  niri)
    case "$*" in
      'msg --json focused-output') echo "${output:-null}" ;;
      'msg --json focused-window') echo "${window:-null}" ;;
      'msg --json event-stream')
        sleep 0.05
        touch "$HOME/ready"
        echo '{"WindowsChanged":{}}'
        while [[ ! -f $HOME/request ]]; do sleep 0.01; done
        [[ ${capture:-yes} == yes ]] || exit 0
        sleep 0.05
        touch "$HOME/captured"
        echo '{"ScreenshotCaptured":{}}'
        ;;
      'msg action screenshot-window --write-to-disk=false')
        [[ -f $HOME/ready ]]
        touch "$HOME/request"
        ;;
      *) exit 1 ;;
    esac
    ;;
  wl-paste)
    [[ $* == '--type image/png' && -f $HOME/captured ]]
    echo png
    ;;
  jq)
    read -r json
    case "$*" in
      '-e . != null') [[ $json != null ]] ;;
      '-r .name // empty') if [[ $json != null ]]; then cut -d '"' -f4 <<< "$json"; fi ;;
      *) exit 1 ;;
    esac
    ;;
esac
STUB
chmod +x "$work/stub"
for cmd in pgrep slurp grim satty niri wl-paste; do
  ln -s stub "$work/$cmd"
done
command -v jq >/dev/null || ln -s stub "$work/jq"

selection=active "$script"
[[ ! -e $work/selected ]]
selection=cancel "$script" region
selection='' "$script" region
window=null "$script" window
if "$script" invalid 2>"$work/error"; then exit 1; fi
grep -q Usage "$work/error"
[[ ! -e $work/grim.args && ! -e $work/editor && ! -e $work/request ]]

"$script"
[[ $(<"$work/grim.args") == '<-t><ppm><-g><10,20 300x400><->' ]]
[[ $(<"$work/image") == ppm ]]
output='{"name":"DP-1"}' "$script" screen
[[ $(<"$work/grim.args") == '<-t><ppm><-o><DP-1><->' ]]
output=null "$script" screen
[[ $(<"$work/grim.args") == '<-t><ppm><->' ]]

export window='{"id":1}'
rm "$work/editor"
if capture=no "$script" window; then exit 1; fi
[[ -f $work/request && ! -e $work/editor ]]
rm "$work/ready" "$work/request"
"$script" window
[[ $(<"$work/image") == png ]]
echo 'Screenshot editor tests passed'
