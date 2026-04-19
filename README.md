# hello-gitops

A tiny demo app for GitOps talks. Single nginx container serves one page
with a visible "deployed at" timestamp — the point is to make GitOps
mechanics observable to a room.

## What it does

- `Dockerfile` layers `index.html` into `nginx:1.27-alpine`
- `.gitlab-ci.yml` builds with Kaniko on every push to `main`
- Image is tagged `:<short-sha>` and pushed to the GitLab container registry

## What carries it to the cluster

Deployment manifests live in the companion repo
[`hello-gitops-deployment`](https://gitlab.deployxtoy.com/demo-gitops/hello-gitops-deployment).

That repo contains:
- Kustomize base + `stages/dev` + `stages/prod` overlays
- A single Kargo warehouse that watches this registry
- Two Kargo stages: `dev` auto-promotes, `prod` needs a click
- Two Argo CD Applications pointing at the two overlays

## Rehearsal loop

1. Edit the timestamp in `index.html`
2. `git commit && git push`
3. Pipeline builds the new image (~2 min)
4. Kargo detects the new tag, auto-promotes to dev
5. Argo CD in the cluster syncs dev
6. Visit the dev URL — new timestamp visible
7. Click Promote in Kargo UI → prod runs the same digest

## Live URLs

- dev: https://hello.dev.deployxtoy.com
- prod: https://hello.deployxtoy.com
