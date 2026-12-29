class Dots < Formula
  desc "Portable dev environment manager"
  homepage "https://github.com/TowardInfinity/release"
  version "0.5.2"
  # Assets are the bare signed binaries of the dots-vX.Y.Z mirror release, not
  # archives; shas come from that release's signed checksums.txt. A bump moves
  # the version and all six url+sha lines in the same commit.
  # macOS ships arm64 only; Linux ships arm64 and amd64. The url sits directly
  # in on_macos (not a nested on_arm) so Intel Macs still resolve a URL at tap
  # time and are stopped by the arch guard instead.
  on_macos do
    depends_on arch: :arm64

    url "https://github.com/TowardInfinity/release/releases/download/dots-v0.5.2/dots_darwin_arm64"
    sha256 "265c2f5d4286d4d2a32eed9b0249009dff8bf785ddc7b2244aeaae04300dd6ae"

    resource "dotsd" do
      url "https://github.com/TowardInfinity/release/releases/download/dots-v0.5.2/dotsd_darwin_arm64"
      sha256 "36192b1aa249a1aaca79823c914bdc1cc06e193cbb1e8404219a6069e68f6060"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/TowardInfinity/release/releases/download/dots-v0.5.2/dots_linux_arm64"
      sha256 "9f9fc8bc5a99ceecb807591eea0a6de014d4594cd4bfd145004d59a7a6773ae3"

      resource "dotsd" do
        url "https://github.com/TowardInfinity/release/releases/download/dots-v0.5.2/dotsd_linux_arm64"
        sha256 "1b230a57746beb49ff9ce62efbce574abc558a0ae173f7f77fa47c5790b089bf"
      end
    end
    on_intel do
      url "https://github.com/TowardInfinity/release/releases/download/dots-v0.5.2/dots_linux_amd64"
      sha256 "a754f2af3fb7d659c2c029ed59be1f471f4b458a446f04827609e7b3c2014ebe"

      resource "dotsd" do
        url "https://github.com/TowardInfinity/release/releases/download/dots-v0.5.2/dotsd_linux_amd64"
        sha256 "68e7037d2b625db24b741ba29c587d9e137858e10b354182c40868239c8f7c53"
      end
    end
  end

  def install
    bin.install File.basename(stable.url) => "dots"
    resource("dotsd").stage do
      bin.install File.basename(resource("dotsd").url) => "dotsd"
    end
  end

  test do
    assert_equal "dots-v#{version}", shell_output("#{bin}/dots version").strip
  end
end
