class GiftFileParser
  class ParseError < StandardError; end

  def self.parse(filename)
    new(filename).parse
  end

  def initialize(filename)
    @filename = filename
  end

  def parse
    File.readlines(@filename, chomp: true).map.with_index do |line, idx|
      next if line.nil? || line.empty?
      
      item, price = line.split(',').map(&:strip)
      validate_price!(price, idx + 1)
      [item, price.to_i]
    end.compact
  rescue Errno::ENOENT
    raise ParseError, "File not found: #{@filename}"
  rescue ArgumentError, RuntimeError => e
    raise ParseError, e.message
  end

  private

  def validate_price!(price, line_number)
    unless price =~ /^\d+$/
      raise ParseError, "Invalid price at line #{line_number}"
    end
  end
end 