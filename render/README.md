# Run Paperclip on Render Free

The full Paperclip source, upstream Dockerfile, and development workspace are at the repository root. This folder is a small Render adapter that installs the pinned npm release `paperclipai@2026.1127.0-canary.869500` rather than rebuilding the full monorepo. It does not compile uncommitted source changes; upgrade the pinned release and lockfile when changing the deployed Paperclip version. The Blueprint is [`../render.yaml`](../render.yaml).

## Import the Blueprint

1. In Render, choose **New → Blueprint** and connect `abc07552/Art-craft-`.
2. Select branch `arena/f7803edc-art-craft` and import `render.yaml` from the repository root.
3. Confirm the service is on Render's **Free** plan in Singapore. This configuration intentionally has no persistent disk.
4. Deploy. Render generates the authentication and tool-signing secrets. The service reads its HTTPS origin from `RENDER_EXTERNAL_URL`; set `PAPERCLIP_PUBLIC_URL` in Render if you use a custom domain.
5. On first boot, find the CEO bootstrap invite in the service logs and open it to claim the instance. Then visit the service URL in Android Chrome and choose **⋮ → Install app** or **Add to Home screen**.

## Important: free-tier storage is temporary

Paperclip uses embedded PostgreSQL and stores its database, uploads, local secrets, and workspaces under `/tmp/paperclip-data`. That directory is writable but **ephemeral** on Render Free. A restart, redeploy, or host change can erase the instance and all its data. Free web services may also sleep when idle, causing a cold start. Treat this as a disposable demo only—not a reliable home for important work. The service starts with sign-ups disabled and login required; configure an LLM provider before running agents.

For durable use, switch to a paid Render plan that supports a persistent disk, attach one, and move both `PAPERCLIP_HOME` and `HOME` to its mount path. Configure backups before storing important data.

## Updating

The CLI version is pinned in `package.json` and `package-lock.json` for repeatable deployments. To upgrade Paperclip, change that version to a published release, regenerate the lockfile with Node.js 24.15+, and push the change to this branch; Render auto-deploys updates.
