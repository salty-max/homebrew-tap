class Gero < Formula
  desc "16-bit virtual machine, assembler, disassembler, and Lua-style language compiler"
  homepage "https://github.com/salty-max/gero"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/salty-max/gero/releases/download/v#{version}/gero-v#{version}-aarch64-macos.tar.gz"
      sha256 "7dbbb0f684991af96a49b0be276ab546bbb8dd7a31054bdf6cdb58a6b18f65d1"
    end
    on_intel do
      url "https://github.com/salty-max/gero/releases/download/v#{version}/gero-v#{version}-x86_64-macos.tar.gz"
      sha256 "74892af7367472785de8e495b465b6ce7e349b9d000ee0aec9b5bec3552141a4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/salty-max/gero/releases/download/v#{version}/gero-v#{version}-x86_64-linux.tar.gz"
      sha256 "7fe5902b6b4465077c3c73ae0f618aa700995f54699df6c884f099a3b685da9a"
    end
  end

  def install
    bin.install "bin/gero"
  end

  test do
    assert_match(/^gero 0\.1\.2$/, shell_output("#{bin}/gero --version").chomp)
  end
end
