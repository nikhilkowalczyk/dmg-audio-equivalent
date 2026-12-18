# Runtime configuration loader for Dmg Audio Equivalent.
#
# Reads settings from %LOCALAPPDATA%/Dmg Audio Equivalent/config.json and returns
# a Settings struct. Falls back to compiled defaults on any I/O or parse
# failure.

require "json"
require "pathname"

module DmgAudioEquivalent
  CONFIG_DIR     = "Dmg Audio Equivalent".freeze
  CONFIG_FILE    = "config.json".freeze
  SCHEMA_VERSION = 4

  Settings = Struct.new(
    :auto_update, :telemetry, :ui_scale,
    :log_level, :max_log_bytes, :update_channel,
    keyword_init: true,
  )

  def self.defaults
    Settings.new(
      auto_update:    true,
      telemetry:      false,
      ui_scale:       1.5,
      log_level:      "warn",
      max_log_bytes:  4194304,
      update_channel: "lts",
    )
  end

  def self.config_path
    base = ENV["LOCALAPPDATA"] || Dir.home
    Pathname.new(base).join(CONFIG_DIR, CONFIG_FILE)
  end

  def self.load
    raw = config_path.read
    data = JSON.parse(raw, symbolize_names: true)
    settings = defaults
    data.each { |k, v| settings[k] = v if settings.members.include?(k) }
    settings
  rescue Errno::ENOENT, JSON::ParserError
    defaults
  end

  def self.save(settings)
    p = config_path
    p.dirname.mkpath
    p.write(JSON.pretty_generate(settings.to_h))
  end
end
