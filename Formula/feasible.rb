class Feasible < Formula
  desc "Fast pure-Rust LP, QP, MIP, and MIQP solver"
  homepage "https://github.com/cgaray/feasible"
  version "0.3.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/cgaray/feasible/releases/download/v0.3.2/feasible-0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "5c029ebba0323c1bcc92683421dd421fc61f185e27b21223a8cafacb75f99917"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cgaray/feasible/releases/download/v0.3.2/feasible-0.3.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c51a861ae265075f017a488714613e1d78121e8424b303fc8e1a8d1cce6ff3c0"
    end
    on_arm do
      url "https://github.com/cgaray/feasible/releases/download/v0.3.2/feasible-0.3.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d9e27602ff4392fb2b67d309daf680984629e47c78117f93f7179c1e2a4ad38d"
    end
  end

  def install
    bin.install "feasible"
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
