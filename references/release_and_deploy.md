# Release, GitHub, and Web Deployment Workflow

## Table of Contents

1. Windows local release
2. GitHub release
3. Public web deployment
4. Privacy boundaries
5. Required final proof

## 1. Windows Local Release

The deliverable must include both:

```text
KOM_WB_V24\
KOM_WB_V24.zip
```

Use the embedded runtime:

```text
runtime\python\python.exe
```

The portable launcher is preferred:

```text
Start_KOM_Workbench_Portable.bat
```

It should start the local server, wait for `/api/v9/validate`, and open `/dashboard`. The fixed-port launcher can remain as a simpler backup.

## 2. GitHub Release

For GitHub, upload the rebuilt zip as a Release asset. Do not rely on GitHub Pages for the full dynamic workbench because the app requires Python API routes and SQLite-backed evidence retrieval.

Keep repository files:

```text
app\
tools\
.github\workflows\windows-package-validation.yml
Dockerfile
.dockerignore
render.yaml
README_START_HERE.md
README_GITHUB_AND_WEB_DEPLOY.md
package_integrity.py
PACKAGE_MANIFEST.json
```

Do not commit local private files:

```text
app\config\llm_config.local.json
app\data\current_profile_config.json
app\data\final_rx_prescription.json
```

## 3. Public Web Deployment

Use Docker on Render, Railway, Fly.io, or a VPS.

Server behavior should support:

```text
PORT=<platform port>
KOM_HOST=0.0.0.0
KOM_PUBLIC_DEMO=1
```

The backend should read `PORT` automatically when `KOM_PORT` is not set. Health check:

```text
/api/v9/validate
```

If Docker CLI is unavailable locally, state that Docker image build was not tested on this machine, but still test cloud-style `PORT` mode with the embedded runtime.

## 4. Privacy Boundaries

Public deployments must not persist browser-submitted API keys to shared server disk. In `KOM_PUBLIC_DEMO=1`, settings save should return a non-persisted status. For controlled private deployment, use server-side environment variables such as `OPENAI_API_KEY` or `XIAOAI_API_KEY`.

Never include user API keys in README, manifest, validation logs, zip, GitHub repo, or final response.

## 5. Required Final Proof

A release is complete only after:

- source package `package_integrity.py` returns PASS
- real zip is rebuilt
- real zip is extracted with `Expand-Archive`
- extracted copy `package_integrity.py` returns PASS
- cloud `PORT` mode is tested
- public demo key non-persistence is tested
- secret scan is zero
- zip SHA256 is reported
- temporary verification extraction directory is removed
