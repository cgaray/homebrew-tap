class Fluxome < Formula
  desc "Constraint-based metabolic modeling: FBA, FVA, gene deletions and more"
  homepage "https://github.com/cgaray/fluxome"
  version "0.2.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.1/fluxome-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "ce17d4cbbeee2fa721dd1d0041ee88d06dd41bedb63f331e6a1c043c99bf7275"
    end
    on_intel do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.1/fluxome-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "63931d4d06d40cd066a6c6ddeaaf332fbe377c6e778f8169bc03feea8066b1c9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.1/fluxome-0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "88208acbe34b10ac81770941ef024eca510e997fa11e3bea7f454bd3c8cfda82"
    end
    on_arm do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.1/fluxome-0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "311ea2f94cb205f639054843fa853511d96101005d7faa59cf4487369e0229ee"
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
