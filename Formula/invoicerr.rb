# Rendered by cli/packaging/render.sh from invoicerr-infra and committed to this tap by the
# cli-release workflow. Edit the template there, never this file.
class Invoicerr < Formula
  desc "Reach the Invoicerr clusters through the VPN, without touching a kubeconfig"
  homepage "https://github.com/invoicerr-app/homebrew-tap"
  version "0.1.1"

  # The infrastructure repository is private, so the release assets live on this public tap.
  on_macos do
    on_arm do
      url "https://github.com/invoicerr-app/homebrew-tap/releases/download/invoicerr-v0.1.1/invoicerr-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "9b417cc21363a560690a1bbcadd122897bb9fb31e6d0e62a8aa236148546ed6e"
    end
    on_intel do
      url "https://github.com/invoicerr-app/homebrew-tap/releases/download/invoicerr-v0.1.1/invoicerr-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "6b668dcb275d1f5f4f2b90616a94cc86445b2e0c68c05022bfbdb77d717c4f43"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/invoicerr-app/homebrew-tap/releases/download/invoicerr-v0.1.1/invoicerr-0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ff7037e253be98352b52e684291b17d2eaac186555b550005c1e1c224295630e"
    end
    on_intel do
      url "https://github.com/invoicerr-app/homebrew-tap/releases/download/invoicerr-v0.1.1/invoicerr-0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bb79d9268841e18e8b9cff3a6c48ae5c99753835ca2475badfca181924c51c13"
    end
  end

  # No `depends_on "netbirdio/tap/netbird"`: since Homebrew 6.0 a non-official tap must be trusted
  # before anything in it loads, and a formula pulled in as a dependency of a third-party tap would
  # need its own `brew trust`. The caveat below is the supported route; `invoicerr login` also checks.
  def install
    bin.install "invoicerr"
    bash_completion.install "completions/invoicerr.bash" => "invoicerr"
    zsh_completion.install "completions/_invoicerr"
    fish_completion.install "completions/invoicerr.fish"
  end

  def caveats
    <<~EOS
      invoicerr drives the NetBird client, which is a separate formula in another tap:

        brew install netbirdio/tap/netbird

      Then, once:

        invoicerr login
    EOS
  end

  test do
    assert_match "invoicerr #{version}", shell_output("#{bin}/invoicerr --version")
  end
end
