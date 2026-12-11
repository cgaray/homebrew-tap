class Fluxome < Formula
  desc "Constraint-based metabolic modeling: FBA, FVA, gene deletions and more"
  homepage "https://github.com/cgaray/fluxome"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/cgaray/fluxome/releases/download/v0.1.0/fluxome-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "0ec5877b16461f493dd2af908bff0676d23cf83a187636788bfec5a0ed6a20f0"
    end
    on_intel do
      url "https://github.com/cgaray/fluxome/releases/download/v0.1.0/fluxome-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "71ae89aeb99d67f1ded3dba0e7c01db3817f7444301141755e2835b0dc938f7c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cgaray/fluxome/releases/download/v0.1.0/fluxome-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1c318e21107989cdf3ed95de208ce09d7996b551b5fefbd29b7d5c38da7f9c9e"
    end
    on_arm do
      url "https://github.com/cgaray/fluxome/releases/download/v0.1.0/fluxome-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1c5f69d56385a5786ade6f961002447755ad060fa21d5f93bb179738612426b9"
    end
  end

  def install
    bin.install "fluxome"
  end

  test do
    (testpath/"t.json").write <<~JSON
      {"id": "t", "genes": [],
       "metabolites": [{"id": "a", "compartment": "c"}],
       "reactions": [
         {"id": "EX_a", "metabolites": {"a": -1}, "lower_bound": -3, "upper_bound": 0},
         {"id": "use", "metabolites": {"a": -1}, "lower_bound": 0, "upper_bound": 1000,
          "objective_coefficient": 1}]}
    JSON
    assert_match(/^# objective\t3$/, shell_output("#{bin}/fluxome fba #{testpath}/t.json"))
  end
end
