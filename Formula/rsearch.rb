class Rsearch < Formula
  desc "Portable single-binary metasearch and page-reader CLI for AI agents"
  homepage "https://github.com/St4nleyX/RSearch"
  version "0.1.0-rustxng-0.40.1"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/St4nleyX/RSearch/releases/download/v0.1.0-rustxng-0.40.1/rsearch-aarch64-apple-darwin.tar.gz"
      sha256 "d380664fb68b67e6e1da06edd937788600948e5acd1f07e5a22cf5af7119ba2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/St4nleyX/RSearch/releases/download/v0.1.0-rustxng-0.40.1/rsearch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f776e94f17293384ba2a4424fc0984cdb4ab61fcce6820358f445174056a46c2"
    end
    on_intel do
      url "https://github.com/St4nleyX/RSearch/releases/download/v0.1.0-rustxng-0.40.1/rsearch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ac9201b4be5cab17989051f957983ee1340a278f161772c2a499550c82cb79c4"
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
