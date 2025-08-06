class GiftCombinationFinder
  attr_reader :gift_list, :balance, :number_of_items

  def initialize(gift_list, balance, number_of_items = 2)
    @gift_list = gift_list
    @balance = balance
    @number_of_items = number_of_items
  end

  def find
    return [] if gift_list.empty? || number_of_items < 2

    case number_of_items
    when 2
      find_best_pair
    else
      find_best_combination
    end
  end

  private

  def find_best_pair
    gift_list_sorted = gift_list.sort_by { |_, price| price }

    left = 0
    right = gift_list_sorted.length - 1
    best_pair = nil
    best_sum = 0

    while left < right
      name1, price1 = gift_list_sorted[left]
      name2, price2 = gift_list_sorted[right]
      sum = price1 + price2

      if sum > balance
        right -= 1
      else
        if sum > best_sum
          best_pair = [[name1, price1], [name2, price2]]
          best_sum = sum
        end
        left += 1
      end
    end

    best_pair
  end

  def find_best_combination
    # For combinations of more than 2 items, we'll use a different approach
    # This is a placeholder for future implementation
    combinations = gift_list.combination(number_of_items).select do |combo|
      combo.sum { |_, price| price } <= balance
    end

    return [] if combinations.empty?

    combinations.max_by { |combo| combo.sum { |_, price| price } }
  end
end