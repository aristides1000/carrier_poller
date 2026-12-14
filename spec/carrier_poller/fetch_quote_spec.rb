# frozen_string_literal: true

require 'spec_helper'

RSpec.describe CarrierPoller, '.fetch_quote' do
  include_context 'with mock HTTP response'

  it 'parses JSON response body returned by Net::HTTP' do
    allow(Net::HTTP).to receive(:new).and_return(instance_double(Net::HTTP, :use_ssl= => nil, :open_timeout= => nil,
                                                                           :read_timeout= => nil,
                                                                           request: dummy_response))
    expect(described_class.fetch_quote(url: 'https://rates.example.test/ups')).to eq('carrier' => 'UPS',
                                                                                    'price' => '145.00')
  end

  it 'captures exceptions and returns an error hash without crashing' do
    allow(Net::HTTP).to receive(:new).and_raise(StandardError, 'connection refused')
    expect(described_class.fetch_quote(url: 'https://rates.example.test/down')['error']).to eq('connection refused')
  end
end
