# frozen_string_literal: true

require_relative "inspector/version"
require "set"
require "json"

module Bundler
  module Vcr
    module Inspector
      class Error < StandardError; end

      class Analysis
        attr_reader :lines, :pairs, :gems, :hosts, :categories

        def initialize(lines)
          @lines = lines.map(&:strip).reject(&:empty?)
          @pairs = []
          @gems = Hash.new { |h, k| h[k] = { total: 0, info: 0, downloads: [] } }
          @hosts = Set.new
          @categories = Hash.new(0)
          parse!
        end

        def parse!
          (0...@lines.length).step(2) do |i|
            req = @lines[i]
            res = @lines[i + 1]
            next unless req

            parts = req.split("/")
            vcr_idx = parts.index("vcr_cassettes") || 0
            host = parts[vcr_idx + 2] || "index.rubygems.org"
            cat = parts[vcr_idx + 3] || "info"

            @hosts << host
            @categories[cat] += 1

            gem_name = nil
            if cat == "info"
              gem_name = parts[vcr_idx + 4]
              @gems[gem_name][:info] += 1 if gem_name
            elsif cat == "gems"
              gem_tar = parts[vcr_idx + 4]
              if gem_tar =~ /^(.+)-(\d+\.[^]+)\.gem$/
                gem_name = $1
                @gems[gem_name][:downloads] << $2
              end
            end

            @gems[gem_name][:total] += 1 if gem_name
            @pairs << { request: req, response: res, category: cat, host: host, gem: gem_name }
          end
        end

        def summary
          {
            total_files: @lines.length,
            total_pairs: @pairs.length,
            unique_gems: @gems.keys.length,
            categories: @categories,
            hosts: @hosts.to_a,
            pairing_valid: (@lines.length % 2).zero?
          }
        end

        def top_gems(limit = 10)
          @gems.sort_by { |_, data| -data[:total] }.first(limit)
        end
      end

      def self.audit_file(file_path)
        content = File.read(file_path)
        Analysis.new(content.lines)
      end
    end
  end
end
