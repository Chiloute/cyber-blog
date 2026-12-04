default:
    @just --list

# Serveur de dev dans le devShell du flake (Node 24 du flake.lock, hooks, etc.)
dev:
    nix develop -c npm run dev

# Corrige les vulnérabilités npm, met à jour flake.lock, puis vérifie que le site build sous Nix.
update: audit flake check

# package-lock.json uniquement (le flake lit ses hashes dedans, pas de npmDepsHash à toucher)
audit:
    npm audit fix

flake:
    nix flake update

# Build du site + nginx -t + hooks, dans le sandbox Nix
check:
    nix flake check
