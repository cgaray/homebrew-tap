class Fluxome < Formula
  desc "Constraint-based metabolic modeling: FBA, FVA, gene deletions and more"
  homepage "https://github.com/cgaray/fluxome"
  version "0.2.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.3/fluxome-0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "527266ae4a7fb392d3915281f2dd7d8d0ecfb034c5e4befbc8de74b3df7aad33"
    end
    on_intel do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.3/fluxome-0.2.3-x86_64-apple-darwin.tar.gz"
      sha256 "f6b473d902b5f3846d39d97a4a1e87cadf839fadc52bd99c11b643207f89f07a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.3/fluxome-0.2.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "34407510a8ceeb97a1b99ec662103857ecbb40356b7e66a1c38122037475ffc3"
    end
    on_arm do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.3/fluxome-0.2.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "35d3c590d1cdc3fd2f738b4ffa796922cdd5420084d1e8318b2d5937629210bd"
    end
  end

  def install
    bin.install "fluxome"
    generate_completions_from_executable(bin/"fluxome", shell_parameter_format: :clap)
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
