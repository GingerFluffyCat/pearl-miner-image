# pearl-miner

The official [bzminer](https://github.com/bzminer/bzminer) Linux release in a ready-to-run image, for rented GPUs that should mine at once instead of downloading tools on start.

- The release archive is checked against its SHA-256 while the image is built; a mismatch fails the build.
- Nothing is downloaded when the container starts.
- No wallet, key or password is inside. Run it as:

```
docker run --gpus all ghcr.io/gingerfluffycat/pearl-miner:v100.98 farmrun <wallet> <worker> <pool host>
```

## v100.99-x8-slim (current)

The same miner and start as v100.99-x8, built in two stages so the image holds bzminer once (~185 MB to pull instead of 335 MB).

## v100.99-x8

bzminer v100.99, started with `--pearl-mode x8` (set `FARM_MINER_ARGS` to change it; an empty value runs the miner's default). On an RTX 3090 bzminer's K3 mode never started, and forced X8 was as fast as the default.
The older `v100.98-s2` tag stays in the registry.

## v100.98-s2: SSH without the platform's help

The image starts its own SSH server and the miner, configured only by environment variables:

```
docker run --gpus all -p 22 -e FARM_SSH_KEY="ssh-ed25519 AAAA..." \
  -e FARM_WALLET=prl1... -e FARM_WORKER=rig1 -e FARM_POOL=us.pearl.herominers.com \
  ghcr.io/gingerfluffycat/pearl-miner:v100.98-s2
```

Root login only with that public key (no passwords). Without `FARM_SSH_KEY` no SSH server starts.
Everything the start prints is also in `/root/farmstage.log`.
