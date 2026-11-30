class Opx < Formula
  desc "Terminal explorer for the objects the Weka operator reports to Weka Home"
  homepage "https://github.com/weka/opx"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://weka.github.io/opx/releases/opx_0.6.0_darwin_arm64.tar.gz"
      sha256 "cfb3fd098d4af29d148cdc2013bb8adb8c4807278bd448462791e23c6a922d87"
    end
    on_intel do
      url "https://weka.github.io/opx/releases/opx_0.6.0_darwin_amd64.tar.gz"
      sha256 "7019eabffaec6920f55ca3e139e372d920fc06bff467a5dfdd1f62ce0f629c9f"
    end
  end

  def install
    bin.install "opx"
  end

  test do
    system "#{bin}/opx", "--version"
  end
end
