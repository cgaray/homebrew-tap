class Fluxome < Formula
  desc "Constraint-based metabolic modeling: FBA, FVA, gene deletions and more"
  homepage "https://github.com/cgaray/fluxome"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/cgaray/fluxome/releases/download/v0.1.1/fluxome-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "6a59ef45dc4369a34bdf9f1cf74605d3ecb6a68a55c537f65c36927d20e5e490"
    end
    on_intel do
      url "https://github.com/cgaray/fluxome/releases/download/v0.1.1/fluxome-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "4efd6af270628923b63c993004009952e2e39918b0d52a99b62c9b09b5dc2f5e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cgaray/fluxome/releases/download/v0.1.1/fluxome-0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8398385a3c979fdd68f468161854936a9570e0d1c2acc095a3a75bed9cb58545"
    end
    on_arm do
      url "https://github.com/cgaray/fluxome/releases/download/v0.1.1/fluxome-0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ac29e6b6f01fd9aa8fa397cdae75caf31ec7e96c6d4a2640fdc6383c61b740a0"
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
