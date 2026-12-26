# homebrew-tap

This repository contains a collection of [Homebrew](https://brew.sh/) (aka, Brew) "formulae"s. Brew is a simple package manager for OS X that's based on Git.

## Usage

First, add this tap to your Brew:

    brew tap mikepenz/tap

Next, draft from the tap:

    brew install mikepenz/tap/<formula>

Apps are casks:

    brew install --cask mikepenz/tap/<cask>

Third, enjoy your new brew.

## Guardian Shield

[Guardian Shield](https://github.com/mikepenz/guardian-shield) checks every package download on your Mac. It is a signed and notarized app, so it is a cask:

    brew install --cask mikepenz/tap/guardian-shield

Homebrew 6 and later ask you to trust a tap that is not Homebrew's own. Naming the whole cask as above trusts only that cask.

Homebrew checks the SHA-256 in the cask, and macOS checks the signature and the notarization when you open the app. To also check that the download was built by the Guardian Shield release workflow from the tagged commit (needs the [GitHub CLI](https://cli.github.com/)):

    gh attestation verify "$(brew --cache --cask mikepenz/tap/guardian-shield)" --repo mikepenz/guardian-shield

The cask is updated by [a workflow](.github/workflows/guardian-shield.yml) that the Guardian Shield release starts, and that checks the same things before it opens a pull request. Removing it with `brew uninstall --cask guardian-shield` first runs `guardian service remove`, which asks for your password, so that the service, the certificate and the changes to your tools go away with the app.
