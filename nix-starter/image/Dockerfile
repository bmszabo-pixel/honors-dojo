FROM pwncollege/challenge-simple

RUN apt-get update \
    && apt-get install -y --no-install-recommends curl ca-certificates python3 vim neovim \
    && rm -rf /var/lib/apt/lists/* \
    && { [ -e /usr/local/bin/python ] || ln -s /usr/bin/python3 /usr/local/bin/python; }

RUN mkdir -p /opt/nix-starter/state /opt/np \
    && curl -fsSL -o /opt/nix-starter/nix-portable \
    https://github.com/DavHau/nix-portable/releases/latest/download/nix-portable-x86_64 \
    && chmod 755 /opt/nix-starter/nix-portable

COPY nix-wrapper /usr/local/bin/nix
RUN chmod 755 /usr/local/bin/nix \
    && for c in nix-store nix-build nix-shell nix-env nix-instantiate; do ln -s nix /usr/local/bin/$c; done \
    && echo "extra-experimental-features = nix-command flakes" > /opt/nix-starter/nix.conf \
    && nix --version

RUN NIXPKGS=$(readlink /opt/np/.nix-portable/channels/nixpkgs) \
    && nix flake prefetch --json "path:$NIXPKGS" > /tmp/prefetch.json \
    && /usr/local/bin/python -c 'import json; p = json.load(open("/tmp/prefetch.json")); json.dump({"version": 2, "flakes": [{"from": {"type": "indirect", "id": "nixpkgs"}, "to": {"type": "path", "path": p["storePath"], "narHash": p["hash"]}}]}, open("/opt/nix-starter/registry.json", "w"))' \
    && echo "flake-registry = /opt/nix-starter/registry.json" >> /opt/nix-starter/nix.conf

RUN nix build --no-link nixpkgs#hello nixpkgs#jq nixpkgs#cowsay nixpkgs#sl nixpkgs#home-manager nixpkgs#bash nixpkgs#stdenv \
    && nix-store -q --references $(nix build --no-link --print-out-paths nixpkgs#hello) \
    | grep -- '-glibc-' | grep -v -- '-dev' | head -n1 > /opt/nix-starter/state/store-paths

RUN P=/opt/np/team/profile && mkdir -p /opt/np/team \
    && nix profile install --profile $P nixpkgs#hello \
    && nix profile install --profile $P nixpkgs#cowsay \
    && nix profile remove --profile $P '.*'

RUN echo "substituters =" >> /opt/nix-starter/nix.conf \
    && chown -R 1000:1000 /opt/np \
    && chmod -R go-rwx /opt/nix-starter/state