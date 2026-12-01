# Railway deployment (frontend + gateway proxy only)

The original Tencent Hy-Nomas frontend is built directly from the fork without redesigning it. The main branch remains unchanged.

Railway provides CPU infrastructure, not the NVIDIA GPU compute required by the original world engine. Deploy the railway-deployment branch using the Dockerfile. The web UI is at / and /demo/. The /deployment-health route verifies the frontend service only; it does not certify model readiness.

Configure NOMAS_UPSTREAM in Railway to the HTTPS origin of your own compatible Hy-Nomas gateway, deployed with the upstream model and prompt-enhancement services as described in the original README. Do not set this to Tencent's public demo. The proxy forwards non-static routes to that independent backend. If no backend is configured or reachable, generation is unavailable; no mock generation is implemented.

Before public generation is enabled, secure the GPU gateway, verify its auth and session configuration, enforce quotas and rate limits, and perform the upstream end-to-end test: initialize a world, submit a continuation, exercise camera controls, and download the resulting video. Confirm that the upstream gateway's health endpoint reports real worker availability. The Railway deployment alone is not a full Hy-Nomas installation.

Original project: https://github.com/Tencent-Hunyuan/Hy-Nomas
Preserve upstream license and attribution.
