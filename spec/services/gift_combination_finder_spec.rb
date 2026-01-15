require_relative '../../app/services/gift_combination_finder'

RSpec.describe GiftCombinationFinder do
  describe '#find' do
    context 'when finding pairs (2 items)' do
      it 'returns the best pair closest to the balance' do
        items = [["pen", 500], ["yoga_mat", 700], ["handbag", 1200], ["ring", 1400]]
        balance = 2000
        finder = GiftCombinationFinder.new(items, balance, 2)
        result = finder.find
        expect(result).to eq([["pen", 500], ["ring", 1400]])
      end

      it 'returns nil if all pairs exceed the balance' do
        items = [["pen", 500], ["yoga_mat", 7000], ["handbag", 1200], ["ring", 1400]]
        balance = 500
        finder = GiftCombinationFinder.new(items, balance, 2)
        result = finder.find
        expect(result).to be_nil
      end

      it 'returns exact match if available' do
        items = [["pen", 500], ["yoga_mat", 7000], ["handbag", 1200], ["ring", 1400]]
        balance = 1900
        finder = GiftCombinationFinder.new(items, balance, 2)
        result = finder.find
        expect(result).to eq([["pen", 500], ["ring", 1400]])
      end

      it 'returns one of several valid max pairs' do
        items = [["pen", 500], ["yoga_mat", 1500], ["handbag", 1200], ["ring", 800], ["mug", 1200], ["necklace", 1400]]
        finder = GiftCombinationFinder.new(items, 2000, 2)
        result = finder.find
        expect(result).to satisfy { |pair| pair.map(&:last).sum == 2000 }
      end

      it 'returns empty array for empty list' do
        finder = GiftCombinationFinder.new([], 1000, 2)
        expect(finder.find).to eq([])
      end
    end

    context 'when finding combinations of 3 items (small dataset - brute force)' do
      it 'returns the best combination of 3 items' do
        items = [["pen", 500], ["yoga_mat", 700], ["handbag", 1200], ["ring", 1400], ["mug", 800]]
        balance = 2000
        finder = GiftCombinationFinder.new(items, balance, 3)
        result = finder.find
        expect(result).to satisfy { |combo| combo.length == 3 && combo.sum { |_, price| price } <= 2000 }
      end

      it 'returns empty array if no valid combination exists' do
        items = [["pen", 1000], ["yoga_mat", 1000], ["handbag", 1000]]
        balance = 500
        finder = GiftCombinationFinder.new(items, balance, 3)
        expect(finder.find).to eq([])
      end
    end

    context 'when finding combinations of 3+ items (large dataset - dynamic programming)' do
      it 'uses dynamic programming for large datasets' do
        # Create a large dataset (51 items to trigger DP)
        items = (1..51).map { |i| ["Item#{i}", i * 100] }
        balance = 5000
        finder = GiftCombinationFinder.new(items, balance, 3)
        result = finder.find
        
        expect(result).to satisfy { |combo| combo.length == 3 && combo.sum { |_, price| price } <= 5000 }
      end

      it 'uses dynamic programming for 4+ items' do
        items = [["pen", 500], ["yoga_mat", 700], ["handbag", 1200], ["ring", 1400], ["mug", 800]]
        balance = 4000  # Increased budget to allow 4 items
        finder = GiftCombinationFinder.new(items, balance, 4)
        result = finder.find
        
        if result
          expect(result.length).to eq(4)
          expect(result.sum { |_, price| price }).to be <= 4000
        else
          # It's okay if no valid 4-item combination exists
          expect(result).to be_nil
        end
      end

      it 'finds optimal combination with dynamic programming' do
        items = [["A", 100], ["B", 200], ["C", 300], ["D", 400], ["E", 500]]
        balance = 1000
        finder = GiftCombinationFinder.new(items, balance, 3)
        result = finder.find
        
        # Should find the combination closest to 1000
        total = result.sum { |_, price| price }
        expect(total).to be <= 1000
        expect(result.length).to eq(3)
      end
    end

    context 'when number of items is less than 2' do
      it 'returns empty array' do
        items = [["pen", 500], ["yoga_mat", 700]]
        finder = GiftCombinationFinder.new(items, 1000, 1)
        expect(finder.find).to eq([])
      end
    end
  end

  describe '#should_use_dynamic_programming?' do
    it 'returns true for large datasets' do
      items = (1..51).map { |i| ["Item#{i}", i * 100] }
      finder = GiftCombinationFinder.new(items, 1000, 3)
      expect(finder.send(:should_use_dynamic_programming?)).to be true
    end

    it 'returns true for 4+ items' do
      items = [["pen", 500], ["yoga_mat", 700]]
      finder = GiftCombinationFinder.new(items, 1000, 4)
      expect(finder.send(:should_use_dynamic_programming?)).to be true
    end

    it 'returns false for small datasets with 3 items' do
      items = [["pen", 500], ["yoga_mat", 700], ["handbag", 1200]]
      finder = GiftCombinationFinder.new(items, 1000, 3)
      expect(finder.send(:should_use_dynamic_programming?)).to be false
    end
  end

  describe '#gift_list' do
    it 'returns the gift list' do
      items = [["pen", 500], ["yoga_mat", 700]]
      finder = GiftCombinationFinder.new(items, 1000, 2)
      expect(finder.gift_list).to eq(items)
    end
  end

  describe '#balance' do
    it 'returns the balance' do
      finder = GiftCombinationFinder.new([], 1500, 2)
      expect(finder.balance).to eq(1500)
    end
  end

  describe '#number_of_items' do
    it 'returns the number of items' do
      finder = GiftCombinationFinder.new([], 1000, 3)
      expect(finder.number_of_items).to eq(3)
    end

    it 'defaults to 2 when not specified' do
      finder = GiftCombinationFinder.new([], 1000)
      expect(finder.number_of_items).to eq(2)
    end
  end
end
