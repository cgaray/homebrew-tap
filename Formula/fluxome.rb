class Fluxome < Formula
  desc "Constraint-based metabolic modeling: FBA, FVA, gene deletions and more"
  homepage "https://github.com/cgaray/fluxome"
  version "0.2.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.4/fluxome-0.2.4-aarch64-apple-darwin.tar.gz"
      sha256 "849a797386c5f26d2f7faa967a1cce032c8fd6bbb4cb4b8dd89124a79d2dfe8d"
    end
    on_intel do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.4/fluxome-0.2.4-x86_64-apple-darwin.tar.gz"
      sha256 "77db40c8a5fbd130ff05795a8dee6430daad026b6e3edbfa519ee0abbb99aee9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.4/fluxome-0.2.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b5f5bf89805001745212c3ea5c4c7625cb889fa94f55e50d230e23eb8953d8f1"
    end
    on_arm do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.4/fluxome-0.2.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ef5bd30eadd1da4f9f850e22d5b163ce7e176d9e02d1e64be166a60dfc576eff"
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
