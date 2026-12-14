class Feasible < Formula
  desc "Fast pure-Rust LP, QP, QCP, MIP, and MIQP solver"
  homepage "https://github.com/cgaray/feasible"
  version "0.5.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/cgaray/feasible/releases/download/v0.5.4/feasible-0.5.4-aarch64-apple-darwin.tar.gz"
      sha256 "14bd6fdc7aa0a82e7219002ff708fc077266d31aa3a5ee1bf6d37ed888fb3702"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cgaray/feasible/releases/download/v0.5.4/feasible-0.5.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f81679d49c703d4f6f69318201587e78ac367d67559e68aafe105e9be39fa69b"
    end
    on_arm do
      url "https://github.com/cgaray/feasible/releases/download/v0.5.4/feasible-0.5.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "581302922ba042e7e9bb573b8c19a253a368a397a0205044f115a9d14101a828"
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
