FROM nixpkgs/nix:nixos-23.11

ENV PATH=/root/.nix-profile/bin:/usr/bin:/bin
COPY ./setup/lib.sh /usr/bin/setup/lib.sh

# Run the setup scripts (split into several files for caching).
COPY --chmod=755 ./setup/cachix /usr/bin/setup/cachix
RUN /usr/bin/setup/cachix /usr/bin/setup

COPY --chmod=755 ./setup/install /usr/bin/setup/install
RUN /usr/bin/setup/install /usr/bin/setup

COPY --chmod=755 ./setup/cleanup /usr/bin/setup/cleanup
RUN /usr/bin/setup/cleanup /usr/bin/setup

# Run the entrypoint script on image run.
COPY --chmod=755 ./entrypoint /usr/bin/entrypoint
ENTRYPOINT ["/usr/bin/entrypoint"]
