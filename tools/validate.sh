#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
cd "$ROOT_DIR"

failures=0

log() {
  printf '[validate] %s\n' "$1"
}

fail() {
  printf '[validate] ERROR: %s\n' "$1" >&2
  failures=$((failures + 1))
}

yaml_check() {
  log "checking YAML syntax"
  while IFS= read -r -d '' file; do
    python3 - "$file" <<'PY'
import sys
import yaml

path = sys.argv[1]
with open(path, "r", encoding="utf-8") as handle:
    yaml.safe_load(handle)
print(path)
PY
  done < <(find . -path './.git' -prune -o -type f \( -name '*.yml' -o -name '*.yaml' \) -print0 | sort -z)
}

compose_files() {
  find Docker -name 'docker-compose.y*ml' -print0 | sort -z
}

compose_config_check() {
  local compose
  if docker compose version >/dev/null 2>&1; then
    compose=(docker compose)
  elif command -v docker-compose >/dev/null 2>&1; then
    compose=(docker-compose)
  else
    log "skipping Docker Compose config check; compose is not installed"
    return
  fi

  log "checking Docker Compose configs with ${compose[*]}"
  while IFS= read -r -d '' file; do
    dir=$(dirname "$file")
    base=$(basename "$file")
    if ! output=$(
      cd "$dir"
      if [ -f .env.example ]; then
        set -a
        # shellcheck disable=SC1091
        . ./.env.example
        set +a
      fi
      "${compose[@]}" -f "$base" config --quiet 2>&1
    ); then
      printf '%s\n' "$output" >&2
      fail "$file is not a valid Compose file"
      continue
    fi
    # Treat Compose warnings (obsolete keys, unset variables, ...) as errors.
    if grep -qi 'warn' <<<"$output"; then
      printf '%s\n' "$output" >&2
      fail "$file produced Compose warnings"
      continue
    fi
    printf '%s\n' "$file"
  done < <(compose_files)
}

policy_check() {
  log "checking template conventions"
  while IFS= read -r -d '' file; do
    if grep -Eq '^version:' "$file"; then
      fail "$file uses the obsolete top-level 'version:' key"
    fi
    # Every image needs an explicit tag (a literal or a ${VAR:-default}).
    while IFS= read -r image; do
      ref=${image##*/}
      case "$ref" in
        *:*) ;;
        *) fail "$file uses image '$image' without a tag" ;;
      esac
    done < <(sed -nE 's/^[[:space:]]+image:[[:space:]]*"?([^"#[:space:]]+)"?.*/\1/p' "$file")
    # Secrets belong in .env.example, not inline placeholders.
    if grep -Eq '(PASSWORD|SECRET|TOKEN)[A-Z_]*=<[^>]+>' "$file"; then
      fail "$file has inline secret placeholders; move them to .env.example"
    fi
  done < <(compose_files)
}

env_check() {
  log "checking compose variable coverage"
  while IFS= read -r -d '' compose_file; do
    dir=$(dirname "$compose_file")
    env_file="$dir/.env.example"

    mapfile -t required_vars < <(
      grep -Eoh '\$\{[A-Za-z_][A-Za-z0-9_]*\}' "$compose_file" \
        | sed -E 's/^\$\{([A-Za-z_][A-Za-z0-9_]*)\}$/\1/' \
        | sort -u
    )

    mapfile -t optional_vars < <(
      grep -Eoh '\$\{[A-Za-z_][A-Za-z0-9_]*:-[^}]*\}' "$compose_file" \
        | sed -E 's/^\$\{([A-Za-z_][A-Za-z0-9_]*):-.*\}$/\1/' \
        | sort -u
    )

    if [ "${#required_vars[@]}" -eq 0 ]; then
      continue
    fi

    if [ ! -f "$env_file" ]; then
      fail "$compose_file uses required env vars but $env_file is missing"
      continue
    fi

    for var in "${required_vars[@]}"; do
      if grep -qx "$var" < <(printf '%s\n' "${optional_vars[@]}"); then
        continue
      fi
      if ! grep -Eq "^${var}=" "$env_file"; then
        fail "$env_file is missing $var used by $compose_file"
      fi
    done
  done < <(compose_files)
}

filename_check() {
  log "checking template filenames"
  if [ -n "$(find Docker -name '.env-example')" ]; then
    find Docker -name '.env-example' -print >&2
    fail "use .env.example instead of .env-example"
  fi
  if [ -n "$(find Docker -name 'docker-compose.yaml')" ]; then
    find Docker -name 'docker-compose.yaml' -print >&2
    fail "use docker-compose.yml instead of docker-compose.yaml"
  fi
}

if [ "${CHECK_ENV_ONLY:-0}" = "1" ]; then
  env_check
  filename_check
  policy_check
elif [ "${CHECK_YAML_ONLY:-0}" = "1" ]; then
  yaml_check
else
  yaml_check
  compose_config_check
  env_check
  filename_check
  policy_check
fi

if [ "$failures" -gt 0 ]; then
  printf '[validate] failed with %s issue(s)\n' "$failures" >&2
  exit 1
fi

log "all checks passed"
