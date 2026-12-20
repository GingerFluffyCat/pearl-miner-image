# pearl-miner

The official [bzminer](https://github.com/bzminer/bzminer) v100.98 Linux release in a ready-to-run image, for rented GPUs that should mine at once instead of downloading tools on start.

- The release archive is checked against its SHA-256 while the image is built; a mismatch fails the build.
- Nothing is downloaded when the container starts.
- No wallet, key or password is inside. Run it as:

```
docker run --gpus all ghcr.io/gingerfluffycat/pearl-miner:v100.98 farmrun <wallet> <worker> <pool host>
```
