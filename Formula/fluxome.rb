class Fluxome < Formula
  desc "Constraint-based metabolic modeling: FBA, FVA, gene deletions and more"
  homepage "https://github.com/cgaray/fluxome"
  version "0.2.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.2/fluxome-0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "a5236034c89a037e25f56911ad2e24a4c2f992038f2d1e2d732cf2f561758783"
    end
    on_intel do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.2/fluxome-0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "446e59e5ce794b7940faa527a79d60ad9a7adf2736923ad6f84cdb970a0959c7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.2/fluxome-0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dd9e3451f28b3106363dcc8c24aa00bd0ab378c61663ba30b666ae780ca10a31"
    end
    on_arm do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.2/fluxome-0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bc57320963d1deb9eb3e6acca372af3adaa0baebe273f41311b9be1199a0c7a1"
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
