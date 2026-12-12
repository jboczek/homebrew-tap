class SkillsManager < Formula
  desc "Terminal-first skill exposure manager"
  homepage "https://github.com/jboczek/skills-manager"

  def self.configure_architecture
    on_arm do
      url "https://github.com/jboczek/skills-manager/releases/download/v0.1.9/skills-manager-v0.1.9-aarch64-apple-darwin.tar.gz"
      sha256 "89ce113ae65c7b08e1bbddfa1a1c719f4bf04c9d4ccf39c7dea1b61f89f87c92"
    end

    on_intel do
      url "https://github.com/jboczek/skills-manager/releases/download/v0.1.9/skills-manager-v0.1.9-x86_64-apple-darwin.tar.gz"
      sha256 "49686d3092f9f2c6bf5c15c19bf6df73beb22701c9bc159d83dac1751e998269"
    end
  end

  configure_architecture
  version "0.1.9"
  stable.version Version.new("0.1.9", detected_from_url: true)
  license "MIT"
  depends_on :macos

  def install
    bin.install "skills-manager"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skills-manager --version")
  end
end
