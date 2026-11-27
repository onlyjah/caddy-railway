Feature: The Caddy image, built by hand
  Actions used to build this image and publish it to ghcr.io on every push to main.

  Scenario: The image builds with the rate limit plugin
    Given a fresh clone of onlyjah/caddy-railway on the test branch and Docker
    When I run "docker build --build-arg CADDY_RELEASE=2.11.9 --build-arg CADDY_PLUGINS=github.com/mholt/caddy-ratelimit -t ghcr.io/onlyjah/caddy:2.11.9 ."
    Then it finishes without an error
    And "docker run --rm ghcr.io/onlyjah/caddy:2.11.9 caddy list-modules" lists http.handlers.rate_limit

  Scenario: Publishing it
    Given I'm signed in to ghcr.io as onlyjah ("docker login ghcr.io")
    When I run "docker push ghcr.io/onlyjah/caddy:2.11.9"
    Then the new image shows in the repository's packages
