# --- Ghostty configuration CLI ---
gtty-config() {
  local config="$HOME/.config/ghostty/config"
  local mode key pattern count n tmp result

  case "${1:-}" in
    -h|--help|"")
      command cat <<'EOF'
Usage: gtty-config <option> [arguments]

Options:
  -o, --opacity    Manage background opacity
  -s, --shader     Manage shaders
  -t, --theme      Manage themes
  -r, --reset      Restore default appearance
  -h, --help       Show this help message

Opacity:
  -o               Show current opacity
  -o <0.1-1.0>     Set background opacity

Shaders:
  -s list          List all shaders
  -s +n / n        Enable shader n
  -s -n            Disable shader n
  -s +1 -2 +3      Toggle multiple shaders

Themes:
  -t list          List all themes
  -t n             Activate theme n exclusively

Examples:
  gtty-config -o 0.85
  gtty-config -s +1 -2
  gtty-config -t 2
EOF
      return 0
      ;;
    -r|--reset)
      gtty-config -s reset &&
      gtty-config -t 1 &&
      gtty-config -o 0.9
      return $?
      ;;
    -o|--opacity)
      mode="opacity"
      key="background-opacity"
      ;;
    -s|--shader)
      mode="shader"
      key="custom-shader"
      ;;
    -t|--theme)
      mode="theme"
      key="theme"
      ;;
    *)
      print -u2 -- "Unknown option: $1"
      print -u2 -- "Run gtty-config --help for usage."
      return 1
      ;;
  esac

  shift

  if [[ ! -f "$config" ]]; then
    print -u2 -- "Config not found: $config"
    return 1
  fi

  # --- Shader Reset ---
  if [[ "$mode" == "shader" && "$1" == "reset" ]]; then
    sed -i '' '/^[[:space:]]*custom-shader[[:space:]]*=/s/^/# /' "${config:A}" ||
      return 1
    print -P -- "%F{2}[RESET]%f All shaders disabled."
    return 0
  fi

  # --- Opacity ---
  if [[ "$mode" == "opacity" ]]; then
    if (( $# == 0 )); then
      grep '^background-opacity[[:space:]]*=' "$config"
      return
    fi

    if (( $# != 1 )) ||
       ! [[ "$1" =~ '^(0\.[0-9]+|1(\.0+)?)$' ]] ||
       (( $1 < 0.1 || $1 > 1.0 )); then
      print -u2 -- "Expected one opacity value (0.1-1.0)."
      return 1
    fi

    if ! grep -q '^background-opacity[[:space:]]*=' "$config"; then
      print -u2 -- "No active background-opacity setting found."
      return 1
    fi

    sed -i '' "s/^background-opacity[[:space:]]*=.*/background-opacity = $1/" "${config:A}" ||
      return 1

    print -P -- "%F{2}[SET]%f background-opacity = $1"
    return 0
  fi

  # --- Themes & Shaders ---
  pattern="^[[:space:]]*#?[[:space:]]*${key}[[:space:]]*="
  count=$(grep -Ec "$pattern" "$config")

  if (( count == 0 )); then
    print -u2 -- "No ${mode}s found in config."
    return 1
  fi

  # --- List entries ---
  if [[ $# -eq 0 || ( "$1" == "list" && $# -eq 1 ) ]]; then
    awk -v pattern="$pattern" -v mode="$mode" '
      $0 ~ pattern {
        n++
        name = $0
        sub(/^[^=]*=[[:space:]]*/, "", name)

        if (mode == "shader")
          sub(/^.*\//, "", name)

        if ($0 ~ /^[[:space:]]*#/)
          printf "\033[31m[UNSET]\033[0m %2d: %s\n", n, name
        else
          printf "\033[32m[SET]\033[0m   %2d: %s\n", n, name
      }
    ' "$config"

    return $?
  fi

  # --- Validate arguments ---
  if [[ "$mode" == "theme" ]]; then
    if [[ $# -ne 1 ]] ||
       ! [[ "$1" =~ ^[1-9][0-9]*$ ]] ||
       (( $1 > count )); then
      print -u2 -- "Expected one theme index (1-$count)."
      return 1
    fi
  else
    for n in "$@"; do
      if ! [[ "$n" =~ ^[+-]?[1-9][0-9]*$ ]] ||
         (( ${n#-} > count )); then
        print -u2 -- "Invalid shader: $n (expected ±1-$count)"
        return 1
      fi
    done
  fi

  tmp=$(mktemp) || return 1

  # --- Update config ---
  awk -v pattern="$pattern" \
      -v mode="$mode" \
      -v selected="$*" '
    BEGIN {
      if (mode == "theme") {
        active = selected + 0
      } else {
        count = split(selected, numbers, " ")

        for (i = 1; i <= count; i++) {
          num = numbers[i] + 0
          changes[num < 0 ? -num : num] = (num > 0)
        }
      }
    }

    $0 ~ pattern {
      n++

      if (mode == "theme" || n in changes) {
        enabled = (mode == "theme") ? (n == active) : changes[n]

        sub(/^[[:space:]]*#?[[:space:]]*/, "")

        name = $0
        sub(/^[^=]*=[[:space:]]*/, "", name)

        if (mode == "shader")
          sub(/^.*\//, "", name)

        if (enabled) {
          printf "\033[32m[SET]\033[0m   %2d: %s\n", n, name > "/dev/stderr"
        } else {
          $0 = "# " $0
          printf "\033[31m[UNSET]\033[0m %2d: %s\n", n, name > "/dev/stderr"
        }
      }
    }

    { print }
  ' "$config" > "$tmp" && command cat "$tmp" > "$config"

  result=$?
  rm -f "$tmp"

  return $result
}
