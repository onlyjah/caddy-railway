# Checks, by hand

OnlyJah doesn't use GitHub Actions. These are the checks Actions used to run, written in Gherkin so a person can run them: from a fresh clone of the **test** branch, and on the **test** site, before anything moves from test to main.

Read a Scenario top to bottom and do each step. A step that runs a command passes when the command ends without an error. If a step fails, test doesn't move to main until it's fixed.

| File | What it checks |
| --- | --- |
| [image.feature](image.feature) | The Caddy image, built by hand |
