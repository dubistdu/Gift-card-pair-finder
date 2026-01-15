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
      if should_use_dynamic_programming?
        find_best_combination_dp_optimized
      else
        find_best_combination_brute_force
      end
    end
  end

  private

  def should_use_dynamic_programming?
    # Use DP for large datasets or when brute force would be too slow
    gift_list.length > 50 || number_of_items > 3
  end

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

  def find_best_combination_dp_optimized
    # Optimized dynamic programming with pruning
    # Time complexity: O(n * balance * number_of_items)
    # Space complexity: O(balance * number_of_items)
    
    # Sort items by price for better pruning
    sorted_items = @gift_list.sort_by { |_, price| price }
    
    # Initialize DP table
    # dp[sum][count] = best sum achievable with 'count' items and total <= 'sum'
    dp = Array.new(@balance + 1) { Array.new(@number_of_items + 1, -1) }
    dp[0][0] = 0
    
    # Track items used for each state
    items_used = Array.new(@balance + 1) { Array.new(@number_of_items + 1) { [] } }
    
    # Track best solution found so far for pruning
    best_sum_found = 0
    best_combination_found = []
    
    sorted_items.each do |item_name, item_price|
      # Pruning: Skip if this item alone exceeds balance
      next if item_price > @balance
      
      # Process each possible sum in reverse order to avoid double-counting
      (@balance).downto(item_price) do |sum|
        # Process each possible item count
        (1..@number_of_items).each do |count|
          prev_sum = sum - item_price
          prev_count = count - 1
          
          # Check if we can use this item
          if prev_sum >= 0 && dp[prev_sum][prev_count] != -1
            new_sum = dp[prev_sum][prev_count] + item_price
            
            # Only update if this is better than current best
            if new_sum <= @balance && new_sum > dp[sum][count]
              dp[sum][count] = new_sum
              items_used[sum][count] = items_used[prev_sum][prev_count] + [[item_name, item_price]]
              
              # Update best solution if this is better and has the right number of items
              if new_sum > best_sum_found && count == @number_of_items
                best_sum_found = new_sum
                best_combination_found = items_used[sum][count].dup
              end
            end
          end
        end
      end
      
      # Pruning: If we found a perfect match, we can stop early
      break if best_sum_found == @balance
    end
    
    best_combination_found.empty? ? nil : best_combination_found
  end

  def find_best_combination_brute_force
    # Original brute force approach for small datasets
    combinations = gift_list.combination(number_of_items).select do |combo|
      combo.sum { |_, price| price } <= balance
    end

    return [] if combinations.empty?

    combinations.max_by { |combo| combo.sum { |_, price| price } }
  end
end