class Feasible < Formula
  desc "Fast pure-Rust LP, QP, QCP, MIP, and MIQP solver"
  homepage "https://github.com/cgaray/feasible"
  version "0.5.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/cgaray/feasible/releases/download/v0.5.3/feasible-0.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "91d63771c3adcc7c1cb329aefe268ec05f5d36e143e3c346093b53af59dad353"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cgaray/feasible/releases/download/v0.5.3/feasible-0.5.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7760c5ae494c663a70701ec4105bed7cce4fe92579292b97829b1f932b33bf4a"
    end
    on_arm do
      url "https://github.com/cgaray/feasible/releases/download/v0.5.3/feasible-0.5.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "153730cf47adae78299aae3fb403dc7e5322755ada48f774c24556780e036f77"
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
