class Fluxome < Formula
  desc "Constraint-based metabolic modeling: FBA, FVA, gene deletions and more"
  homepage "https://github.com/cgaray/fluxome"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.0/fluxome-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "150ba54e582d6824a60d0cd9a9aeb1adb167ce64faacec18a1bc4918d9455076"
    end
    on_intel do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.0/fluxome-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "429a8a533c9d4a68be8832daebca74a845d0d8cacfcf683558713151d17dac05"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.0/fluxome-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "26cbeeb8a4a2db46df1b22e56291e2eb4ff930ee5b08d4611a1fc21bbb8e18ff"
    end
    on_arm do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.0/fluxome-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "40d375b9fee736aef4c6ac8080fbf9d7167ba2de9018835daf2efc2c8c13b0da"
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
