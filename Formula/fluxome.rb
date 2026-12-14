class Fluxome < Formula
  desc "Constraint-based metabolic modeling: FBA, FVA, gene deletions and more"
  homepage "https://github.com/cgaray/fluxome"
  version "0.2.6"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.6/fluxome-0.2.6-aarch64-apple-darwin.tar.gz"
      sha256 "4f9c1dea6eda285b828376d0fbdbc17cb23d85ba03f6bcb91d966ddf32c93107"
    end
    on_intel do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.6/fluxome-0.2.6-x86_64-apple-darwin.tar.gz"
      sha256 "68b78456f98dec7156eaef149c9abd9772797d51f57a8705bfbef269f6e3142f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.6/fluxome-0.2.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d0e2dd6403c40cb21d32f8799c2f4013a8208df84cf563a1e86c1a466d426336"
    end
    on_arm do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.6/fluxome-0.2.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e7da29348c124325f40613d919eb1632d65cf53bde683e7543f93005de95e534"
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
