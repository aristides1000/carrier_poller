# frozen_string_literal: true

RSpec.shared_context 'with mock HTTP response' do
  let(:dummy_response) { instance_double(Net::HTTPSuccess, body: '{"carrier":"UPS","price":"145.00"}') }
end
