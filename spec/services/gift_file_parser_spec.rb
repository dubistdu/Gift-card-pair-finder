require_relative '../../app/services/gift_file_parser'
require 'tempfile'

RSpec.describe GiftFileParser do
  describe '.parse' do
    let(:temp_file) { Tempfile.new(['gifts', '.txt']) }

    after do
      temp_file.close
      temp_file.unlink
    end

    it 'parses valid gift price file' do
      temp_file.write("Candy Bar, 500\nPaperback Book, 700\nDetergent, 1000")
      temp_file.close

      result = GiftFileParser.parse(temp_file.path)
      expect(result).to eq([
        ["Candy Bar", 500],
        ["Paperback Book", 700],
        ["Detergent", 1000]
      ])
    end

    it 'skips empty lines' do
      temp_file.write("Candy Bar, 500\n\nPaperback Book, 700\n\nDetergent, 1000")
      temp_file.close

      result = GiftFileParser.parse(temp_file.path)
      expect(result).to eq([
        ["Candy Bar", 500],
        ["Paperback Book", 700],
        ["Detergent", 1000]
      ])
    end

    it 'strips whitespace from items and prices' do
      temp_file.write("  Candy Bar  ,  500  \n  Paperback Book  ,  700  ")
      temp_file.close

      result = GiftFileParser.parse(temp_file.path)
      expect(result).to eq([
        ["Candy Bar", 500],
        ["Paperback Book", 700]
      ])
    end

    it 'raises error for non-integer prices' do
      temp_file.write("Candy Bar, abc\nPaperback Book, 700")
      temp_file.close

      expect { GiftFileParser.parse(temp_file.path) }.to raise_error(
        GiftFileParser::ParseError, "Invalid price at line 1"
      )
    end

    it 'raises error for file not found' do
      expect { GiftFileParser.parse('nonexistent_file.txt') }.to raise_error(
        GiftFileParser::ParseError, "File not found: nonexistent_file.txt"
      )
    end

    it 'raises error for malformed lines' do
      temp_file.write("Candy Bar\nPaperback Book, 700")
      temp_file.close

      expect { GiftFileParser.parse(temp_file.path) }.to raise_error(
        GiftFileParser::ParseError, "Invalid price at line 1"
      )
    end
  end

  describe '#parse' do
    let(:parser) { GiftFileParser.new('test_file.txt') }

    it 'returns parsed gift list' do
      allow(File).to receive(:readlines).and_return(["Candy Bar, 500\n", "Paperback Book, 700\n"])
      
      result = parser.parse
      expect(result).to eq([
        ["Candy Bar", 500],
        ["Paperback Book", 700]
      ])
    end
  end
end 