# Belly Cart

PeerBelly Racing: Belly Cart, the second PeerBelly Arcade game. It is one self-contained
`index.html` (no build step, no runtime network calls except Google Fonts).

Served from the PB Gaming server at https://games.peerbelly.com/racing/, next to
Peer Pong at https://games.peerbelly.com/pong/.

## Play locally

Open `index.html` in a browser, or serve the folder:

```bash
python3 -m http.server 8080   # then open http://localhost:8080/
```

## Deploy (PB Gaming server)

Files live in `/var/www/games/racing`, served by Caddy under `/racing/`.
First time, as the admin user on the server:

```bash
git clone https://github.com/inrworx/PeerBelly-Racing.git ~/peerbelly-racing
~/peerbelly-racing/deploy/deploy-racing.sh
```

Then add the `/racing` block from `deploy/Caddyfile.racing` to `/etc/caddy/Caddyfile`
(inside the `games.peerbelly.com { ... }` site, next to the `/pong` handlers), and:

```bash
sudo caddy validate --config /etc/caddy/Caddyfile && sudo systemctl reload caddy
```

From the same Windows box that ships the website:

```powershell
cd C:\Users\krist\dev\PeerBelly-Racing
git pull origin main
powershell -ExecutionPolicy Bypass -File .\ship-alpha.ps1
```

That scp's `index.html` (and `favicon.ico` when present) to `root@64.177.47.132:/var/www/games/racing/`.

On the games VM itself: `~/peerbelly-racing/deploy/deploy-racing.sh`.

GitHub Actions runs **Web build** on pull requests and on `main`. A push to `main` also rsyncs the page to `/var/www/games/racing` on `games.peerbelly.com` (`64.177.47.132`) when these repository secrets are set:

| Secret | |
|---|---|
| `GAMING_USER` | SSH user that can write `/var/www/games/racing` |
| `GAMING_SSH_KEY` | Private key for that user |

Port 22 on that host has to accept GitHub Actions, and the matching public key has to be in that user's `authorized_keys`. Until then, publish from the box with `~/peerbelly-racing/deploy/deploy-racing.sh`.
