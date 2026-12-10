# frozen_string_literal: true

require_relative "../readme_versions"

RSpec.describe ReadmeVersions do
  def tags(*names) = names.map { |name| ReleasePlan::GemTag.parse(name) }

  let(:released) { tags("v2026.5.8", "v2026.8.7", "v2026.11.0.rc2", "v2026.11.0.rc3", "v2026.11.0") }

  describe ".families" do
    it "lists families with a final release, newest first" do
      expect(described_class.families(tags("v2026.8.7", "v2026.11.0", "v2026.5.8.1", "v2027.2.0.rc1")))
        .to eq(%w[2026.11 2026.8 2026.5])
    end
  end

  describe ".update" do
    let(:readme) do
      <<~MARKDOWN
        # The latest `2026.11.x` series release, excluding release candidates.
        gem "authentik-api", "~> 2026.11.0"
        gem "authentik-api", "2026.11.0"
        gem "authentik-api", "2026.11.0.rc3"

        Versioning `<YYYY>.<M>.<PATCH>`: `2026.11.0-rc1` as `2026.11.0.rc1`, revisions `2026.11.0.1` and `2026.11.0.rc1.1`.
        A release branch (e.g. `2026.11`). We support 2026.11 and 2026.8. Label `backport 2026.8` (e.g. `~> 2026.8.0`).
      MARKDOWN
    end

    it "moves the latest and the previous family forward once a new family is released" do
      updated, line, previous = described_class.update(readme, released + tags("v2027.2.0.rc1", "v2027.2.0.rc2", "v2027.2.0.rc2.1", "v2027.2.0"))

      expect([line, previous]).to eq(%w[2027.2 2026.11])
      expect(updated).to eq(<<~MARKDOWN)
        # The latest `2027.2.x` series release, excluding release candidates.
        gem "authentik-api", "~> 2027.2.0"
        gem "authentik-api", "2027.2.0"
        gem "authentik-api", "2027.2.0.rc2"

        Versioning `<YYYY>.<M>.<PATCH>`: `2027.2.0-rc1` as `2027.2.0.rc1`, revisions `2027.2.0.1` and `2027.2.0.rc1.1`.
        A release branch (e.g. `2027.2`). We support 2027.2 and 2026.11. Label `backport 2026.11` (e.g. `~> 2026.11.0`).
      MARKDOWN
    end

    it "resets patch versions, e.g. after a family was skipped" do
      old = "`~> 2026.5.3`, `2026.5.3.1`, `backport 2026.2`"
      updated, = described_class.update(old, released)
      expect(updated).to eq("`~> 2026.11.0`, `2026.11.0.1`, `backport 2026.8`")
    end

    it "keeps the release candidate example when the new family has none" do
      updated, = described_class.update(readme, released + tags("v2027.2.0"))
      expect(updated).to include('gem "authentik-api", "2027.2.0.rc3"')
    end

    it "leaves the README alone while the newest family is only a release candidate" do
      expect(described_class.update(readme, released + tags("v2027.2.0.rc1"))).to be_nil
    end

    it "never moves the README back" do
      expect(described_class.update(readme, tags("v2026.8.7"))).to be_nil
    end

    it "keeps the current README unchanged, which shows 2026.11" do
      current = File.read(File.expand_path("../../../README.md", __dir__), encoding: "UTF-8")
      expect(described_class.update(current, released)).to be_nil
    end
  end
end
