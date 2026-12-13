class Fluxome < Formula
  desc "Constraint-based metabolic modeling: FBA, FVA, gene deletions and more"
  homepage "https://github.com/cgaray/fluxome"
  version "0.2.5"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.5/fluxome-0.2.5-aarch64-apple-darwin.tar.gz"
      sha256 "928fab45dcbaa35dd6fbba1a0faaf482f1e0fdd9bea73686a9b31e874cb200bf"
    end
    on_intel do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.5/fluxome-0.2.5-x86_64-apple-darwin.tar.gz"
      sha256 "05cab9e3a8e63183989db0cb39ff21ab784ad0552842330af93c3ae71ade09b9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.5/fluxome-0.2.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f58fad7d90751552806d0f8c41cd3e268f0d93727379c9c2d9535aa4e50ce60c"
    end
    on_arm do
      url "https://github.com/cgaray/fluxome/releases/download/v0.2.5/fluxome-0.2.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4497b14af86e4defeb2cc394b420d07179487ff526fff73aa44c704652df26d6"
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
