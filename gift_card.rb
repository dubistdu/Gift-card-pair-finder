# Parses a file where each line contains an item and its price, separated by a comma.
# Returns an array of [item, price] pairs. Skips empty lines and raises an error for non-integer prices.
def parse_price_file(filename)
  File.readlines(filename, chomp: true).map.with_index do |line, idx|
    next if line.nil? || line.empty?
    item, price = line.split(',').map(&:strip)
    raise "Invalid price at line #{idx + 1}" unless price =~ /^\d+$/
    [item, price.to_i]
  end
end

# Returns a pair of [item, price] arrays, or nil if no valid pair exists.
def find_best_pair(gift_list, balance)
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

# Executes the gift card logic: loads item-price data from file, finds the optimal pair, and prints the result or an error.
def run(filename, balance)
  begin
    gift_list = parse_price_file(filename)
  rescue Errno::ENOENT
    puts "Error: File not found - #{filename}"
    exit 1
  rescue ArgumentError, RuntimeError => e
    puts "Error: #{e.message}"
    exit 1
  end
  best_pair = find_best_pair(gift_list, balance)

  if best_pair
    item1, price1 = best_pair[0]
    item2, price2 = best_pair[1]
    puts "#{item1} #{price1}, #{item2} #{price2}"
  else
    puts "Not possible"
  end
end

if __FILE__ == $0
  filename = ARGV[0]
  balance = ARGV[1].to_i

  if filename.nil? || ARGV[1].nil? || balance.zero?
    puts "Usage: ruby #{__FILE__} <filename> <balance_in_cents>"
    exit
  end

  run(filename, balance)
end
