# Rendered by cli/packaging/render.sh from invoicerr-infra and committed to this tap by the
# cli-release workflow. Edit the template there, never this file.
class Invoicerr < Formula
  desc "Reach the Invoicerr clusters through the VPN, without touching a kubeconfig"
  homepage "https://github.com/invoicerr-app/homebrew-tap"
  version "0.1.2"

  # The infrastructure repository is private, so the release assets live on this public tap.
  on_macos do
    on_arm do
      url "https://github.com/invoicerr-app/homebrew-tap/releases/download/invoicerr-v0.1.2/invoicerr-0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "a320e40fc5f69c7906422a56147a8dcd8da70acba77abeff28bb7855a93f63c6"
    end
    on_intel do
      url "https://github.com/invoicerr-app/homebrew-tap/releases/download/invoicerr-v0.1.2/invoicerr-0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "b9ec79cb951379d458c0622f55bfd90a4aa3ee7ff5968f35a5da4de862e3fb52"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/invoicerr-app/homebrew-tap/releases/download/invoicerr-v0.1.2/invoicerr-0.1.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "57b21b86918d3cc7a3abb88b23f72f264fbae0f5c35930b2977456e7bd9ca99d"
    end
    on_intel do
      url "https://github.com/invoicerr-app/homebrew-tap/releases/download/invoicerr-v0.1.2/invoicerr-0.1.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "797a8681921ed47ed3bd0b60e2e745972f8b20ffbf2003c3016d772f8da8b4e6"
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
