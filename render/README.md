# Deploy Paperclip on Render

The full Paperclip source, upstream Dockerfile, and development workspace are at the repository root. This folder is only a small Render adapter: it installs the pinned npm release `paperclipai@2026.1127.0-canary.869500` so Render does not have to rebuild the full monorepo. It does not compile uncommitted source changes; upgrade the pinned release and lockfile when changing the deployed Paperclip version. The Render Blueprint is [`../render.yaml`](../render.yaml).

## Import the Blueprint

1. In Render, choose **New → Blueprint** and connect the GitHub repository `abc07552/Art-craft-`.
2. Select branch `arena/f7803edc-art-craft` and import `render.yaml` from the repository root.
3. Review the service plan and disk before confirming. The Blueprint requests a paid **Standard** web service in Singapore and a **10 GB persistent disk**; Render displays its current price during import.
4. Deploy. Render generates the authentication and tool-signing secrets automatically. The service reads its public HTTPS origin from `RENDER_EXTERNAL_URL`; set `PAPERCLIP_PUBLIC_URL` in Render if you use a custom domain.
5. On first boot, find the CEO bootstrap invite in the service logs and open it to claim the instance. Then visit the service URL in Android Chrome and choose **⋮ → Install app** or **Add to Home screen**.

The service uses Paperclip's embedded PostgreSQL, stored on the persistent disk under `/var/data/paperclip`; no separate Render database is created. Keep the disk attached and configure regular backups before relying on it for important data. The app starts with sign-ups disabled and login required. Configure an LLM provider in Paperclip before trying to run agents.

## Updating

The CLI version is pinned in `package.json` and `package-lock.json` for repeatable deployments. To upgrade Paperclip, change that version to a published release, regenerate the lockfile with Node.js 24.15+, and push the change to this branch; Render auto-deploys updates.
