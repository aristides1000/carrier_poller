# frozen_string_literal: true

require 'json'
require 'net/http'
require 'uri'

# Polls carrier rate endpoints concurrently using Threads and Net::HTTP.
module CarrierPoller
  def self.fetch_quote(url:, open_timeout: 2, read_timeout: 2)
    uri = URI.parse(url.to_s)
    response = perform_get(uri: uri, open_timeout: open_timeout, read_timeout: read_timeout)
    JSON.parse(response.body)
  rescue StandardError => e
    { 'error' => e.message, 'url' => url.to_s }
  end

  def self.poll_all(urls:)
    threads = urls.map do |url|
      Thread.new { fetch_quote(url: url) }
    end
    threads.map(&:value)
  end

  def self.perform_get(uri:, open_timeout:, read_timeout:)
    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = uri.scheme == 'https'
    http.open_timeout = open_timeout
    http.read_timeout = read_timeout
    http.request(Net::HTTP::Get.new(uri.request_uri))
  end
  private_class_method :perform_get
end
