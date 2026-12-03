class Feasible < Formula
  desc "Fast pure-Rust LP, QP, MIP, and MIQP solver"
  homepage "https://github.com/cgaray/feasible"
  version "0.3.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/cgaray/feasible/releases/download/v0.3.3/feasible-0.3.3-aarch64-apple-darwin.tar.gz"
      sha256 "6cf1f6b63196cd7c5301e561ce3fe29a2baf47152611afbe78f6851d87525001"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cgaray/feasible/releases/download/v0.3.3/feasible-0.3.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cda8188b83e28c4f32a2f4c9af85e10edc2a159a7426523484dfc042a8397559"
    end
    on_arm do
      url "https://github.com/cgaray/feasible/releases/download/v0.3.3/feasible-0.3.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d5c946e95be02b51753a5870c48978643886da554e8a961e465b515cd12ba047"
    end
  end

  def install
    bin.install "feasible"
    man1.install "man/feasible.1", "man/feasible-mcp.1"
    man5.install "man/feasible-formats.5"
    man7.install "man/feasible-examples.7"
    bash_completion.install "completions/feasible.bash" => "feasible"
    zsh_completion.install "completions/_feasible"
    fish_completion.install "completions/feasible.fish"
  end

  test do
    (testpath/"t.lp").write <<~LP
      Maximize
        obj: x
      Subject To
        c1: x <= 3
      End
    LP
    assert_match "status: optimal", shell_output("#{bin}/feasible #{testpath}/t.lp")
  end
end
