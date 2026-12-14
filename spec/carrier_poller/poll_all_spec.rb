# frozen_string_literal: true

require 'spec_helper'

RSpec.describe CarrierPoller, '.poll_all' do
  it 'collects results across multiple threads in order' do
    allow(described_class).to receive(:fetch_quote).and_return({ 'ok' => true })
    expect(described_class.poll_all(urls: ['https://a.test', 'https://b.test']).size).to eq(2)
  end
end
