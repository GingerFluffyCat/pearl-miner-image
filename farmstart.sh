#!/bin/bash
# farmstart: the image's own start (v2). Needs no help from the rental platform.
#   FARM_SSH_KEY  public key allowed to log in as root (optional; no key = no SSH server)
#   FARM_WALLET, FARM_WORKER, FARM_POOL   what to mine for (or the same three as arguments)
# Everything it prints also goes to /root/farmstage.log, which the farm bot reads over SSH.
exec > >(tee -a /root/farmstage.log) 2>&1
say() { echo "FARMSTAGE $*"; }
say start
if [ -n "${FARM_SSH_KEY:-}" ]; then
  mkdir -p /root/.ssh /run/sshd && chmod 700 /root/.ssh
  printf '%s\n' "$FARM_SSH_KEY" > /root/.ssh/authorized_keys && chmod 600 /root/.ssh/authorized_keys
  ssh-keygen -A >/dev/null 2>&1
  /usr/sbin/sshd -o PermitRootLogin=prohibit-password -o PasswordAuthentication=no -o KbdInteractiveAuthentication=no && say ssh || say fail "ssh server did not start"
fi
W="${1:-${FARM_WALLET:-}}"; N="${2:-${FARM_WORKER:-}}"; P="${3:-${FARM_POOL:-}}"
[ -n "$W" ] && [ -n "$N" ] && [ -n "$P" ] || { say fail "wallet, worker or pool missing"; exec sleep infinity; }
exec farmrun "$W" "$N" "$P"
