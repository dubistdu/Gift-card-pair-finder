require_relative '../../app/services/gift_card_service'

RSpec.describe GiftCardService do
  describe '.run' do
    let(:gift_list) { [["Candy Bar", 500], ["Paperback Book", 700], ["Detergent", 1000]] }

    before do
      allow(GiftFileParser).to receive(:parse).and_return(gift_list)
    end

    it 'returns formatted result for successful pair finding' do
      result = GiftCardService.run('test_file.txt', 2000, 2)
      expect(result[:result]).to eq("Paperback Book 700, Detergent 1000")
    end

    it 'returns error when no combination is possible' do
      result = GiftCardService.run('test_file.txt', 100, 2)
      expect(result[:error]).to eq("Not possible")
    end

    it 'returns error for file parsing issues' do
      allow(GiftFileParser).to receive(:parse).and_raise(GiftFileParser::ParseError, "File not found")
      
      result = GiftCardService.run('nonexistent_file.txt', 2000, 2)
      expect(result[:error]).to eq("File not found")
    end

    it 'formats result for 3 items correctly' do
      result = GiftCardService.run('test_file.txt', 2500, 3)
      expect(result[:result]).to eq("Candy Bar 500, Paperback Book 700, Detergent 1000")
    end

    it 'returns error when no 3-item combination is possible' do
      result = GiftCardService.run('test_file.txt', 2000, 3)
      expect(result[:error]).to eq("Not possible")
    end

    it 'defaults to 2 items when not specified' do
      result = GiftCardService.run('test_file.txt', 2000)
      expect(result[:result]).to eq("Paperback Book 700, Detergent 1000")
    end
  end

  describe '#run' do
    let(:service) { GiftCardService.new('test_file.txt', 2000, 2) }
    let(:gift_list) { [["Candy Bar", 500], ["Paperback Book", 700], ["Detergent", 1000]] }

    before do
      allow(GiftFileParser).to receive(:parse).and_return(gift_list)
    end

    it 'parses file and finds best combination' do
      result = service.run
      expect(result[:result]).to eq("Paperback Book 700, Detergent 1000")
    end

    it 'handles file parsing errors' do
      allow(GiftFileParser).to receive(:parse).and_raise(GiftFileParser::ParseError, "Invalid file")
      
      result = service.run
      expect(result[:error]).to eq("Invalid file")
    end
  end

  describe '#format_result' do
    let(:service) { GiftCardService.new('test_file.txt', 2000, 2) }

    it 'formats pair result correctly' do
      combination = [["Candy Bar", 500], ["Detergent", 1000]]
      result = service.send(:format_result, combination)
      expect(result[:result]).to eq("Candy Bar 500, Detergent 1000")
    end

    it 'formats 3-item result correctly' do
      service = GiftCardService.new('test_file.txt', 2000, 3)
      combination = [["Candy Bar", 500], ["Paperback Book", 700], ["Detergent", 1000]]
      result = service.send(:format_result, combination)
      expect(result[:result]).to eq("Candy Bar 500, Paperback Book 700, Detergent 1000")
    end

    it 'returns error for nil combination' do
      result = service.send(:format_result, nil)
      expect(result[:error]).to eq("Not possible")
    end

    it 'returns error for empty combination' do
      result = service.send(:format_result, [])
      expect(result[:error]).to eq("Not possible")
    end
  end
end 