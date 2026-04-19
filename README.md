# hello-gitops

A tiny demo app for GitOps talks. Single nginx container serves one page
with a visible "deployed at" timestamp.

The point is to make GitOps mechanics observable:
- Edit `index.html`, commit, push
- CI builds a new image tagged with the commit SHA
- Kargo + Argo CD carry it to dev automatically
- Promote to prod via a click

Deployment manifests live in the companion repo
[`hello-gitops-deployment`](https://gitlab.deployxtoy.com/demo-gitops/hello-gitops-deployment).
