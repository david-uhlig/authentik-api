#!/usr/bin/env ruby
# frozen_string_literal: true

# Moves the version examples in the README to a new release family once its
# first final release is published, e.g. from `2026.11` to `2027.2` after
# `v2027.2.0`.
#
# The two newest families with a final gem release are the latest and the
# previous family. The README's two newest families (by any `YYYY.M` it
# mentions) are replaced with them, in one pass: `2026.11.x`, `~> 2026.11.0`,
# `2026.11.0.rc1.1`, `backport 2026.8`, `e.g., 2026.11 and 2026.8`, and so on.
# A patch number becomes `0`, because a family's first release is `.0`. The
# release candidate in the installation example becomes the family's newest
# published release candidate, so that the example can be installed.
#
# Usage: .github/scripts/readme_versions.rb [README]
#
# Reads the gem tags of the repository in the current directory. When the
# README changed, writes `line` (the new latest family) and `previous` to
# `$GITHUB_OUTPUT`.

require "open3"
require_relative "release_plan"

module ReadmeVersions
  # A release family in prose or a version, e.g. `2026.11` or `2026.11.0.rc1`.
  # `<YYYY>.<M>` placeholders and longer numbers don't match.
  TOKEN = /(?<![\w.])(\d{4}\.\d{1,2})(\.\d+)?(?!\d)/
  RC_EXAMPLE = /(gem "authentik-api", ")(\d{4}\.\d{1,2}\.0\.rc\d+)(")/

  module_function

  # Families with a final release, newest first.
  def families(gem_tags)
    gem_tags.select(&:final?).map { |tag| tag.version.line }.uniq.sort_by { |line| key(line) }.reverse
  end

  # Families the README mentions, newest first.
  def readme_families(readme)
    readme.scan(TOKEN).map(&:first).uniq.sort_by { |line| key(line) }.reverse
  end

  # The updated README and the families it now shows, or nil when the README
  # already shows the newest family (or a newer one).
  def update(readme, gem_tags)
    latest, previous = families(gem_tags)
    old_latest, old_previous = readme_families(readme)
    return if latest.nil? || old_latest.nil? || (key(latest) <=> key(old_latest)) <= 0

    mapping = {old_latest => latest}
    mapping[old_previous] = previous if old_previous && previous
    updated = readme.gsub(TOKEN) do
      line, patch = $1, $2
      mapping.key?(line) ? "#{mapping[line]}#{".0" if patch}" : $&
    end

    rc = newest_rc(gem_tags, latest)
    updated = updated.gsub(RC_EXAMPLE) { "#{$1}#{rc.version.gem_version}#{$3}" } if rc

    [updated, latest, previous]
  end

  def newest_rc(gem_tags, line)
    first = ReleasePlan::Version.parse("#{line}.0")
    gem_tags
      .select { |tag| tag.version.pre && tag.revision.nil? && tag.version.segments == first.segments }
      .max_by(&:sort_key)
  end

  def key(line) = line.split(".").map(&:to_i)
end

if $PROGRAM_NAME == __FILE__
  begin
    path = ARGV.fetch(0, "README.md")
    output, status = Open3.capture2("git", "tag", "--list", "v*")
    raise "`git tag` failed" unless status.success?

    gem_tags = output.lines(chomp: true).filter_map { |name| ReleasePlan::GemTag.parse(name) }
    updated, line, previous = ReadmeVersions.update(File.read(path, encoding: "UTF-8"), gem_tags)
    if updated.nil?
      puts "#{path} already shows the newest release family."
    else
      File.write(path, updated)
      puts "#{path} now shows #{line}#{" and #{previous}" if previous}."
      File.write(ENV["GITHUB_OUTPUT"], "line=#{line}\nprevious=#{previous}\n", mode: "a") if ENV["GITHUB_OUTPUT"]
    end
  rescue => e
    puts "::error::#{e.message}"
    exit 1
  end
end
