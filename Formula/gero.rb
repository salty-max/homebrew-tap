class Gero < Formula
  desc "16-bit virtual machine, assembler, disassembler, and Lua-style language compiler"
  homepage "https://github.com/salty-max/gero"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/salty-max/gero/releases/download/v#{version}/gero-v#{version}-aarch64-macos.tar.gz"
      sha256 "2bbadf7ff923fca9140cdc30262f5a1a4c5cdb39c68814f04a488dae757d227e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/salty-max/gero/releases/download/v#{version}/gero-v#{version}-x86_64-linux.tar.gz"
      sha256 "97ad1704d296c491464cfb1b7df47bab9b834c28d7cdb57e2c9a9b1d83b350cc"
    end
  end

  def install
    bin.install "bin/gero"
  end

  test do
    assert_match(/^gero /, shell_output("#{bin}/gero --version"))
  end
end
