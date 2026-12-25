# ui-studio

Describe a form in plain words and get a working one.

| App | What it does | Live |
|---|---|---|
| [`apps/studio`](apps/studio) | Turns a prompt into a form | https://ui.araltiparmak.com, https://promptsmith.araltiparmak.com |
| [`apps/engine`](apps/engine) | Shows a generated form at `/forms/<id>` | https://formsmith.araltiparmak.com |

Studio sends the prompt to an API on AWS, which generates and stores the form. Engine loads the form from the same API by its id. The API's code is not in this repo.

`apps/engine` was the separate `ui-engine` repo until December 2026. Its earlier git history stays in [that repo](https://github.com/araltiparmak/ui-engine).

## Run an app

Each app has its own dependencies and `yarn.lock`, so run commands inside its folder:

```sh
corepack enable
cd apps/studio   # or apps/engine
yarn install
yarn start
yarn format:check && yarn lint && yarn build
```

## Deploy

A push to `main` deploys only the app whose folder changed: the build goes to its S3 bucket, then its CloudFront cache is cleared. Changes in `apps/<app>/terraform` are applied automatically. The deploy and apply workflows can also be started by hand from the Actions tab.

Both apps deploy with the IAM role in the `AWS_ROLE` secret. `UI_STUDIO_CLOUDFRONT_DISTRIBUTION_ID` and `UI_ENGINE_CLOUDFRONT_DISTRIBUTION_ID` hold the distribution ids.
