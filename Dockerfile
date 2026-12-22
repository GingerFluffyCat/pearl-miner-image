# Pearl miner image: the official bzminer Linux release, checksum-verified at build time, nothing downloaded at start.
# NVIDIA libraries are injected by the host's container toolkit (Vast runs containers with --gpus).
# No wallet, key or password is in this image: the payout address and worker name are arguments at run time.
# v100.99-x8-slim: the release archive is downloaded and checked in a build stage, so the final image holds the miner once
# (the old single-stage ADD kept the 151 MB archive as its own layer next to the unpacked miner: 335 MB -> ~185 MB to pull).
FROM ubuntu:24.04 AS fetch
ARG BZ_VERSION=v100.99
ARG BZ_SHA256=ecf969bc96dc4c7eb97389af4b221ccd8e61249b063c60d317c7c5c16c96c733
ADD https://github.com/bzminer/bzminer/releases/download/${BZ_VERSION}/bzminer_${BZ_VERSION}_linux.tar.gz /tmp/b.tgz
RUN echo "${BZ_SHA256}  /tmp/b.tgz" | sha256sum -c - \
 && mkdir -p /opt/bzminer && tar xzf /tmp/b.tgz -C /opt/bzminer --strip-components=1 \
 && test -x /opt/bzminer/bzminer

FROM ubuntu:24.04
RUN apt-get update && apt-get install -y --no-install-recommends openssh-server && rm -rf /var/lib/apt/lists/* /etc/ssh/ssh_host_*
COPY --from=fetch /opt/bzminer /opt/bzminer
COPY farmrun.sh /usr/local/bin/farmrun
COPY farmstart.sh /usr/local/bin/farmstart
RUN sed -i 's/\r$//' /usr/local/bin/farmrun /usr/local/bin/farmstart && chmod 755 /usr/local/bin/farmrun /usr/local/bin/farmstart
ENV NVIDIA_VISIBLE_DEVICES=all NVIDIA_DRIVER_CAPABILITIES=compute,utility
WORKDIR /opt/bzminer
CMD ["farmstart"]
