if [[ $# -lt 2 ]]; then
  echo "Usage:" >&2
  echo "  nix run .#install -- <host> <target> [nixos-anywhere args...]" >&2
  echo "  nix run .#install -- <host> --vm-test [nixos-anywhere args...]" >&2
  exit 1
fi

host="$1"
shift

extra_args=()
temp=""
cleanup() {
  if [[ -n "$temp" && -d "$temp" ]]; then
    rm -rf "$temp"
  fi
}
trap cleanup EXIT

sops_enabled=$(nix eval ".#nixosConfigurations.${host}.config.features.sops.enable")
if [[ "$sops_enabled" == "true" ]]; then
  key_src="${SOPS_AGE_KEY_FILE:-/var/lib/sops-nix/key.txt}"
  age_key_dest=$(nix eval --raw ".#nixosConfigurations.${host}.config.features.sops.ageKeyFile")
  preservation_enabled=$(nix eval ".#nixosConfigurations.${host}.config.features.preservation.enable")

  temp=$(mktemp -d)
  if [[ "$preservation_enabled" == "true" ]]; then
    dest="${temp}/persist${age_key_dest}"
  else
    dest="${temp}${age_key_dest}"
  fi

  install -d -m 700 "$(dirname "$dest")"
  if [[ -r "$key_src" ]]; then
    install -m 600 "$key_src" "$dest"
  else
    sudo install -m 600 -o "$(id -u)" -g "$(id -g)" "$key_src" "$dest"
  fi

  extra_args+=(--extra-files "$temp")
fi

if [[ "$1" == "--vm-test" ]]; then
  nixos-anywhere --flake ".#${host}" "${extra_args[@]}" "$@"
else
  target="$1"
  shift
  nixos-anywhere --flake ".#${host}" "${extra_args[@]}" --target-host "$target" "$@"
fi
