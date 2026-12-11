class Feasible < Formula
  desc "Fast pure-Rust LP, QP, QCP, MIP, and MIQP solver"
  homepage "https://github.com/cgaray/feasible"
  version "0.5.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/cgaray/feasible/releases/download/v0.5.1/feasible-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "f9650115c9282c13b20c7bed68b0c7ec914a0c7b6610d3210b19ed9f3fc49a70"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cgaray/feasible/releases/download/v0.5.1/feasible-0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "79157f09f54a67155e0418805019ce6697c57e39a0babb02f639665709e7afda"
    end
    on_arm do
      url "https://github.com/cgaray/feasible/releases/download/v0.5.1/feasible-0.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a07e8ae7efb169a9cbb6ad542bff106d2952de604c3c8f43a07d5490eea83b08"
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
