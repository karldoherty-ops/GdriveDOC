# gdriveDOC

A standalone Nintendo Switch homebrew application for general Google Drive access.

## Project goals

- Sign in to a Google account using a secure OAuth flow.
- Browse My Drive, shared files and folders.
- Search Drive contents.
- Download files to the Switch microSD card.
- Upload files from the microSD card.
- Manage files and folders.

## Current status

The initial milestone is a minimal, buildable Switch homebrew application and GitHub Actions build pipeline. Google Drive functionality will be added in later milestones.

## Build

The project uses devkitPro/devkitA64 and libnx.

A GitHub Actions workflow builds the `gdriveDOC.nro` application on pushes to `main`, pull requests, and manual workflow dispatches.

## Security

OAuth client secrets, refresh tokens and user credentials must never be committed to this repository. Authentication will use a secure user authorisation flow and store tokens locally on the console.
