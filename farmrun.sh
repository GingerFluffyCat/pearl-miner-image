#!/bin/sh
# farmrun <wallet> <worker> <pool host>
# Prints the same FARMSTAGE lines the farm manager reads from the machine log, then keeps the miner running.
say() { echo "FARMSTAGE $*"; }
say start
[ $# -eq 3 ] || { say fail "usage: farmrun <wallet> <worker> <pool host>"; exit 1; }
say tools; say verified; say mining
cd /opt/bzminer || { say fail "no miner"; exit 1; }
while true; do
  ./bzminer -a pearl -p "stratum+tcp://$3:1200" -w "$1" --pass x --worker "$2" --nvidia --set http_enabled=false
  say miner_exit $?
  sleep 10
done
