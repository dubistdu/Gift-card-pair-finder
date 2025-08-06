require_relative 'gift_file_parser'
require_relative 'gift_combination_finder'

class GiftCardService
  def self.run(filename, balance, number_of_items = 2)
    new(filename, balance, number_of_items).run
  end

  def initialize(filename, balance, number_of_items = 2)
    @filename = filename
    @balance = balance
    @number_of_items = number_of_items
  end

  def run
    gift_list = GiftFileParser.parse(@filename)
    finder = GiftCombinationFinder.new(gift_list, @balance, @number_of_items)
    best_combination = finder.find

    format_result(best_combination)
  rescue GiftFileParser::ParseError => e
    { error: e.message }
  end

  private

  def format_result(combination)
    return { error: "Not possible" } if combination.nil? || combination.empty?

    if @number_of_items == 2
      item1, price1 = combination[0]
      item2, price2 = combination[1]
      { result: "#{item1} #{price1}, #{item2} #{price2}" }
    else
      items = combination.map { |item, price| "#{item} #{price}" }.join(", ")
      { result: items }
    end
  end
end 