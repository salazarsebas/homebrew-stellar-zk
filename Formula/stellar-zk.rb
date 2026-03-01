# typed: false
# frozen_string_literal: true

# This is a template formula. The CI pipeline replaces the placeholders
# and pushes the rendered file to the salazarsebas/homebrew-tap repository.
class StellarZk < Formula
  desc "ZK DevKit for Stellar/Soroban — unified CLI for Groth16, UltraHonk, and RISC Zero"
  homepage "https://github.com/salazarsebas/stellar-zk"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/salazarsebas/stellar-zk/releases/download/v#{version}/stellar-zk-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "0e5d675325b29bb7ec74e51e4d949616f1bf43f62238fff403c7b483f93625c4"
    end

    on_arm do
      url "https://github.com/salazarsebas/stellar-zk/releases/download/v#{version}/stellar-zk-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "c5ad32af667f1bb5d55b0e47906007ddcd6cb819ef53d9b3a7ef5774983a0437"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/salazarsebas/stellar-zk/releases/download/v#{version}/stellar-zk-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3bd944672b3d6b97025f3d32f6bc16e69cb3010f99b3cae462298faf10447bd1"
    end
  end

  def install
    bin.install "stellar-zk"
  end

  test do
    assert_match "stellar-zk", shell_output("#{bin}/stellar-zk --version")
  end
end
