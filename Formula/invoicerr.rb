# Rendered by cli/packaging/render.sh from invoicerr-infra and committed to this tap by the
# cli-release workflow. Edit the template there, never this file.
class Invoicerr < Formula
  desc "Reach the Invoicerr clusters through the VPN, without touching a kubeconfig"
  homepage "https://github.com/invoicerr-app/homebrew-tap"
  version "0.1.0"

  # The infrastructure repository is private, so the release assets live on this public tap.
  on_macos do
    on_arm do
      url "https://github.com/invoicerr-app/homebrew-tap/releases/download/invoicerr-v0.1.0/invoicerr-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "ed0d162af141f4df03ee57102801b0e455acbfea4c26ee778463d034c7b3a53f"
    end
    on_intel do
      url "https://github.com/invoicerr-app/homebrew-tap/releases/download/invoicerr-v0.1.0/invoicerr-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "71216c42ee6f99b1a1f9615394580f03cd6dce9abf32aaec04298e5a2cef1797"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/invoicerr-app/homebrew-tap/releases/download/invoicerr-v0.1.0/invoicerr-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4d19fe263c8605c3d604c05214eadaa70ba865707dd63d422b152cc6ec951356"
    end
    on_intel do
      url "https://github.com/invoicerr-app/homebrew-tap/releases/download/invoicerr-v0.1.0/invoicerr-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6ebf41e18c2ea65f3d3d4235c2c9a67ce14b986c990ca4fd0499fcad506486a2"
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
