class Ztop < Formula
  desc "Terminal-based system monitor for macOS"
  homepage "https://github.com/ADJB1212/ztop"
  version "1.5.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/ADJB1212/ztop/releases/download/v1.5.0/ztop-1.5.0-macos-arm64.tar.gz"
      sha256 "36cecc877fc9f673cd69e1a7a2751f2055ccb34e3fc1de57bce47529a6cab3c4"
    end
  end

  def install
    bin.install "ztop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ztop --version 2>&1", 1)
  end
end
