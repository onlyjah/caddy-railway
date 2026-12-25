# OnlyJah's Caddy

The web server that OnlyJah's front doors start from. It's [Caddy](https://caddyserver.com) 2.11.9 with one addition,
[rate limiting](https://github.com/mholt/caddy-ratelimit), so nobody can flood a site. It began as Railway's Caddy
template.

It's published as `ghcr.io/onlyjah/caddy:2.11.9`, and anyone may use it.

## Using it

This repository isn't put online by itself. Each project keeps its own gateway beside its code and starts from the
image:

```
gateway/
  Dockerfile        FROM ghcr.io/onlyjah/caddy:2.11.9
                    COPY gateway/Caddyfile /etc/caddy/Caddyfile
                    COPY gateway/env /etc/caddy/env
  Caddyfile         which name goes to which service
  env/prod.caddy    the live names
  env/test.caddy    the test names, behind a password
```

On Railway, `import env/{$RAILWAY_ENVIRONMENT_NAME}.caddy` lets one Caddyfile serve both. Railway takes care of https, so
Caddy listens on `:8080`. Without a config of its own, the image shows Caddy's welcome page (`Caddyfile`, `www/`).

## Making a new version

**Nothing builds this image by itself.** When Caddy puts out a security fix, someone has to do this by hand:

```sh
# first set CADDY_RELEASE in the Dockerfile to the new version
docker build --platform linux/amd64 --build-arg CADDY_PLUGINS=github.com/mholt/caddy-ratelimit \
  -t ghcr.io/onlyjah/caddy:<version> .
docker push ghcr.io/onlyjah/caddy:<version>
```

Then change the version in each project's `gateway/Dockerfile`.

The list of additions is empty unless you give it, so leaving out `CADDY_PLUGINS` makes an image with no rate limiting.
The build prints what went in: look for `http.handlers.rate_limit`.

MIT licensed, by Caddy's author: [LICENSE](LICENSE). Written with Claude (AI), December 25, 2026.
