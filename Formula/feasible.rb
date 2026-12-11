class Feasible < Formula
  desc "Fast pure-Rust LP, QP, QCP, MIP, and MIQP solver"
  homepage "https://github.com/cgaray/feasible"
  version "0.5.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/cgaray/feasible/releases/download/v0.5.0/feasible-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "cd454b9c04005e9cb94fc61d768aa35ce4df86638da17f50a6668813e2feb04c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cgaray/feasible/releases/download/v0.5.0/feasible-0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b11117b0b6042d953aceae845746729256b470be15a2ab46d0d2f39304bbff28"
    end
    on_arm do
      url "https://github.com/cgaray/feasible/releases/download/v0.5.0/feasible-0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "986da09c6bba8ca82f6632ae3f5964d4861d6c60eeabae9890be99a4df00261e"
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
