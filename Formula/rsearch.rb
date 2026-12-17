class Rsearch < Formula
  desc "Portable single-binary metasearch and page-reader CLI for AI agents"
  homepage "https://github.com/St4nleyX/RSearch"
  version "0.1.0-rustxng-0.40.1"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/St4nleyX/RSearch/releases/download/v0.1.0-rustxng-0.40.1/rsearch-aarch64-apple-darwin.tar.gz"
      sha256 "19077614896d5adff0a181bcbda5da89aade405e83e67ee3afd78485bdca5828"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/St4nleyX/RSearch/releases/download/v0.1.0-rustxng-0.40.1/rsearch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "df9986a597e3587539db78a30a7547ad547892489c723976078756f81fb2c7b5"
    end
    on_intel do
      url "https://github.com/St4nleyX/RSearch/releases/download/v0.1.0-rustxng-0.40.1/rsearch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bfd608121cfebfc7cbb4d3f84894425b959d2ae0d734b76948219a33fb49278b"
    end
  end

  def install
    bin.install "rsearch"
    pkgshare.install "SKILL.md" if File.exist?("SKILL.md")
    doc.install "README.md" if File.exist?("README.md")
    doc.install "NOTICE" if File.exist?("NOTICE")
  end

  def caveats
    <<~EOS
      To install the bundled AI agent skill (e.g. for pi):
        mkdir -p ~/.pi/agent/skills/rsearch
        cp #{opt_pkgshare}/SKILL.md ~/.pi/agent/skills/rsearch/SKILL.md
    EOS
  end

  test do
    assert_match "rsearch", shell_output("#{bin}/rsearch --version")
    assert_match "wikipedia", shell_output("#{bin}/rsearch engines")
  end
end
