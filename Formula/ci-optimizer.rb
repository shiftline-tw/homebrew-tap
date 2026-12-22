class CiOptimizer < Formula
  include Language::Python::Virtualenv

  desc "Find optimization opportunities in GitHub Actions workflows"
  homepage "https://github.com/shiftline-tw/ci-optimizer"
  url "https://github.com/shiftline-tw/ci-optimizer/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "73dd150fbd80b1b550fe4fe9f2d90f6fae9d413e996d1b9bf1b99ab652284211"
  license "MIT"

  depends_on "python@3.12"

  resource "pyyaml" do
    url "https://files.pythonhosted.org/packages/54/ed/79a089b6be93607fa5cdaedf301d7dfb23af5f25c398d5ead2525b063e17/pyyaml-6.0.2.tar.gz"
    sha256 "d584d9ec91ad65861cc08d42e834324ef890a082e591037abe114850ff7bbc3e"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    (testpath/".github/workflows/test.yml").write <<~YAML
      name: CI
      on: push
      jobs:
        build:
          runs-on: ubuntu-latest
          steps:
            - uses: actions/checkout@v4
            - run: npm install
    YAML
    output = shell_output("#{bin}/ci-optimizer .github/workflows/test.yml 2>&1")
    assert_match "missing-cache", output
  end
end
