require_relative '../gift_card'

RSpec.describe '#find_best_pair' do
  it 'returns the best pair closest to the balance' do
    items = [["pen", 500], ["yoga_mat", 700], ["handbag", 1200], ["ring", 1400]]
    balance = 2000
    result = find_best_pair(items, balance)
    expect(result).to eq([["pen", 500], ["ring", 1400]])
  end

  it 'returns nil if all pairs exceed the balance' do
    items = [["pen", 500], ["yoga_mat", 7000], ["handbag", 1200], ["ring", 1400]]
    balance = 500
    result = find_best_pair(items, balance)
    expect(result).to be_nil
  end

  it 'returns exact match if available' do
    items = [["pen", 500], ["yoga_mat", 7000], ["handbag", 1200], ["ring", 1400]]
    balance = 1900
    result = find_best_pair(items, balance)
    expect(result).to eq([["pen", 500], ["ring", 1400]])
  end

  it 'returns one of several valid max pairs' do
    items = [["pen", 500], ["yoga_mat", 1500], ["handbag", 1200], ["ring", 800], ["mug", 1200], ["necklace", 1400]]
    result = find_best_pair(items, 2000)
    expect(result).to satisfy { |pair| pair.map(&:last).sum == 2000 }
  end

  it 'returns nil for empty list' do
    expect(find_best_pair([], 1000)).to be_nil
  end
end
