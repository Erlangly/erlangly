#!/bin/sh
# Installs Erlangly on a Linux server (Ubuntu or Debian, x86-64 or ARM64):
#
#   curl -fsSL https://get.erlangly.com | sh
#
# Installs Docker if it's missing, then the `erlangly` command, then starts Erlangly on port 80.
# Settings (environment variables):
#   TLS_DOMAIN=wfm.example.com   serve HTTPS with a Let's Encrypt certificate for this domain
#   ERLANGLY_URL=https://wfm.example.com   the address people open, when your own HTTPS proxy is in front
#   TRUSTED_PROXIES=192.168.1.10           that proxy's address, when it runs on another machine
#   ERLANGLY_HTTP_PORT=8080      publish on another port (default 80)
#   ERLANGLY_DAILY_BACKUPS=7, ERLANGLY_WEEKLY_BACKUPS=4   nightly backups kept: one a day for this
#                                many days, then one a week for this many weeks before those
#   ERLANGLY_WEB_PROCESSES=2     how many web processes serve pages (default auto: one for each
#                                processor core, but about one for each 2 GB of memory at most)
#   ERLANGLY_IMAGE_TAR=file.tar  install from a saved image instead of the registry (offline, testing)
#   ERLANGLY_REGISTRY_USER/_TOKEN  sign in to a private registry first (read-only token)
#   LITESTREAM_REPLICA_URL=s3://bucket/path  copy the database off the server as it changes, with
#     LITESTREAM_ACCESS_KEY_ID/_SECRET_ACCESS_KEY; a new server restores from it on first start
#   LITESTREAM_REPLICA_URL=abs://account@container/path  the same to Azure Blob Storage, with
#     LITESTREAM_AZURE_ACCOUNT_KEY or _SAS_TOKEN, or neither for the server's managed identity
#   ERLANGLY_SOURCE=url          where to fetch the `erlangly` command and the list of releases from
#                                (default https://get.erlangly.com)
set -eu

# Everything is inside main, run on the last line: if the download is cut short, nothing runs.
main() {
  ERLANGLY_SOURCE=${ERLANGLY_SOURCE:-https://get.erlangly.com}
  export ERLANGLY_INSTALL_STARTED=${ERLANGLY_INSTALL_STARTED:-$(date +%s)}

  say() { if [ -t 1 ]; then printf '\033[1m%s\033[0m\n' "$*"; else printf '%s\n' "$*"; fi; }
  fail() { printf 'Erlangly install failed: %s\n' "$*" >&2; exit 1; }

  [ "$(uname -s)" = Linux ] || fail "Erlangly installs on Linux. On a Mac or Windows PC, use a Linux server or VM."
  case "$(uname -m)" in
    x86_64 | amd64 | aarch64 | arm64) ;;
    *) fail "unsupported processor $(uname -m): Erlangly runs on x86-64 and ARM64" ;;
  esac

  if [ "$(id -u)" -eq 0 ]; then sudo=""; else sudo="sudo"; command -v sudo > /dev/null || fail "run this as root"; fi

  # Before anything's installed. The erlangly command doesn't say it again (ERLANGLY_INSTALL_STARTED is set).
  echo "Erlangly is licensed under its license agreement: https://erlangly.com/eula (by installing it you accept it)."

  # A new server installs its own updates in its first minutes, which holds the package manager: apt,
  # apt-get or dpkg running, unattended-upgrade itself, or the daily script running them. Not
  # unattended-upgrades' shutdown helper, which waits for the whole life of the server (process names
  # are cut to 15 characters, so both read "unattended-upgr"). pgrep's own words stay out of the install's:
  # procps 4.0.2 (Debian 12) warns about -x's 16-character pattern whenever nothing matches, and a server
  # without pgrep isn't updating. On a container host (Proxmox, LXD) it sees the guests' updates too, and
  # waits for them; pgrep --ns would keep to this server's own, but run as a user rather than root it can't
  # read root's processes' namespaces, so it would miss the server's own updates as well (procps 4.0.7).
  updating() { pgrep -x "apt|apt-get|dpkg" > /dev/null 2>&1 || pgrep -f "bin/unattended-upgrade( |$)|apt\.systemd\.daily" > /dev/null 2>&1; }

  # Docker's own install script, downloaded to a file before it runs, then a check that Docker is
  # there. Piped straight into sh, a download that failed (a new server whose DNS isn't up yet, a
  # mirror's blip) ran as an empty script, which succeeds, and the install went on without Docker.
  install_docker() {
    docker_script=$(mktemp)
    curl -fsSL https://get.docker.com -o "$docker_script" > "$log" 2>&1 && $sudo sh "$docker_script" > "$log" 2>&1 && command -v docker > /dev/null
    installed=$?
    rm -f "$docker_script"
    return $installed
  }

  # Waits for the server's own updates to finish, saying why first ($1), for up to 20 minutes.
  wait_for_updates() {
    say "$1"
    waited=0
    while updating || { sleep 5; updating; }; do # quiet for 5 s, not a gap between two update steps
      [ "$waited" -lt 1200 ] || fail "the server's own updates are still running after 20 minutes. Run the install again later: it waits for them to finish."
      sleep 10
      waited=$((waited + 10))
      [ $((waited % 60)) -ne 0 ] || say "  Still installing updates ($((waited / 60)) min)…"
    done
  }

  if ! command -v docker > /dev/null; then
    log=$(mktemp)
    say "Installing Docker…"
    # The server's own updates are waited for before the first try, and again if they're running when it fails, whatever
    # Docker's log says: on a server just booted, its first try failed without mentioning a lock, and the try 20 seconds
    # later hit one (2026-11-23). Otherwise it pauses for a package mirror's blip, then tries again.
    still_updating="The server is still installing its own updates (new servers do, in their first minutes). Waiting for them to finish…"
    if updating; then wait_for_updates "$still_updating"; fi
    if ! install_docker; then
      if updating || grep -q -i "lock" "$log"; then
        wait_for_updates "Docker's install was held up by the server's own updates. Waiting for them to finish…"
      else
        say "Docker's install hit a snag; trying again in 20 seconds…"
        sleep 20
        if updating; then wait_for_updates "$still_updating"; fi
      fi
      install_docker ||
        { tail -n 20 "$log" >&2; fail "couldn't install Docker, twice (log above). Check this server can reach get.docker.com, download.docker.com and its package mirror."; }
    fi
  fi
  $sudo systemctl enable --now docker > /dev/null 2>&1 || true

  say "Installing the erlangly command…"
  cli=$(mktemp)
  curl -fsSL "$ERLANGLY_SOURCE/erlangly" -o "$cli" || fail "couldn't download the erlangly command from $ERLANGLY_SOURCE"
  { bash -n "$cli" && tail -n 1 "$cli" | grep -q '^# end of erlangly'; } || fail "the erlangly command didn't download completely; try again"
  $sudo install -m 755 "$cli" /usr/local/bin/erlangly
  rm -f "$cli"

  if [ -n "$sudo" ]; then
    exec sudo --preserve-env=LITESTREAM_REPLICA_URL,LITESTREAM_ACCESS_KEY_ID,LITESTREAM_SECRET_ACCESS_KEY,LITESTREAM_AZURE_ACCOUNT_KEY,LITESTREAM_AZURE_SAS_TOKEN,ERLANGLY_SOURCE,ERLANGLY_INSTALL_STARTED,ERLANGLY_IMAGE_TAR,ERLANGLY_REGISTRY_USER,ERLANGLY_REGISTRY_TOKEN,ERLANGLY_IMAGE,ERLANGLY_TAG,ERLANGLY_HTTP_PORT,ERLANGLY_HTTPS_PORT,TLS_DOMAIN,ERLANGLY_URL,TRUSTED_PROXIES,ERLANGLY_DAILY_BACKUPS,ERLANGLY_WEEKLY_BACKUPS,ERLANGLY_WEB_PROCESSES \
      /usr/local/bin/erlangly install
  fi
  exec /usr/local/bin/erlangly install
}

main "$@"
