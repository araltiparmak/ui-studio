# ui-studio

Two independent apps, `apps/studio` and `apps/engine`. See `README.md` for what they do and how to run them.

- There is no root `package.json`. Run every `yarn` command inside the app's folder.
- Merging to `main` is live: it deploys the changed app and runs `terraform apply -auto-approve` when its `terraform/` folder changed. Changing the shared `app.yml` or `app-tf-apply.yml` triggers both apps.
- Each app has its own Terraform state in the `my-infra` bucket: `synapse.tfstate` for studio, `ui-engine.tfstate` for engine. Keep the keys and `local.repo` as they are. `local.repo` also names the IAM role, so changing it replaces the role.
- Studio links to engine at a fixed address in `apps/studio/src/components/OpenLiveForm.tsx`, and both call the same API at an address fixed in the code. The API's code is not in this repo.
- There are no tests. The checks are `yarn format:check`, `yarn lint` and `yarn build`.
