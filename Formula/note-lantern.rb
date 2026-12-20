class NoteLantern < Formula
  desc "Read-only Markdown copy of Apple Notes for terminal AI tools"
  homepage "https://github.com/wozlol/note-lantern"
  url "https://github.com/wozlol/note-lantern/archive/refs/tags/v1.1.tar.gz"
  sha256 "6e647b37d0362711f2892250aa6a12b35cf46c92aab5a2a768dcdb6958f9af59"
  license "MIT"

  depends_on :macos

  def install
    libexec.install "note-lantern", "note_lantern"
    bin.install_symlink libexec/"note-lantern"
  end

  def caveats
    <<~EOS
      Open Apple Notes, then run:
        note-lantern setup
    EOS
  end

  test do
    assert_match "Apple Notes", shell_output("#{bin}/note-lantern --help")
  end
end
