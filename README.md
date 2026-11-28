# Paperclip

This repository now contains the upstream [Paperclip](https://github.com/paperclipai/paperclip) project as a Git submodule at [`paperclip/`](paperclip/), pinned to commit `629281b1e8a4bae014d682a99aa6cd790508414d` (MIT License).

## Get the source

The submodule is included in this workspace. For a fresh clone, initialize it with:

```bash
git submodule update --init --depth 1
```

## Run Paperclip locally

Paperclip's source development setup requires Node.js 24.11 or newer and pnpm 9.15 or newer. A Rust toolchain is also needed for the native Paperclip Runner unless you provide a compatible prebuilt runner binary.

```bash
cd paperclip
pnpm install
pnpm dev
```

The development UI and API are served on port `3100`. See [`paperclip/README.md`](paperclip/README.md) for the upstream project documentation and setup details.

## Use on Android

Paperclip already includes a responsive UI, Android PWA manifest, service worker, and app icons. Open a reachable **HTTPS** Paperclip server in Chrome, sign in, then choose **⋮ → Install app** (or **Add to Home screen**) to add it to your launcher.

GitHub hosts this repository's source, but GitHub Pages cannot run Paperclip's Node.js API or persistent database. For access beyond the temporary Arena preview, deploy the Paperclip server with persistent storage; see the upstream deployment guides in [`paperclip/docs/`](paperclip/docs/).
