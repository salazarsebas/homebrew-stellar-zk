# typed: false
# frozen_string_literal: true

class StellarZk < Formula
  desc "ZK DevKit for Stellar/Soroban — unified CLI for Groth16, UltraHonk, and RISC Zero"
  homepage "https://github.com/salazarsebas/stellar-zk"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/salazarsebas/stellar-zk/releases/download/v#{version}/stellar-zk-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "5255d6c5352b49660c0b23241900ccd7641fb2a092e210596a97917c14633990"
    end

    on_arm do
      url "https://github.com/salazarsebas/stellar-zk/releases/download/v#{version}/stellar-zk-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "0bb009e474873ac6093379e554d453b88b46d7f41432142d58a8b5218f4749f1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/salazarsebas/stellar-zk/releases/download/v#{version}/stellar-zk-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "992919135eaa2d7b41d658cdc60182a61c55c296fc8f218bb0658eea89b018b2"
    end
  end

  def install
    bin.install "stellar-zk"
  end

  test do
    assert_match "stellar-zk", shell_output("#{bin}/stellar-zk --version")
  end
end
