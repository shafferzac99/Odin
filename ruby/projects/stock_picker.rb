def stock_picker(prices)
  best_profit = 0

  buy_sell_days = []

  prices.each_with_index do |buy_price, buy_index|
    prices[buy_index..-1].each_with_index do |sell_price, sell_index|
      profit = sell_price - buy_price

      if profit > best_profit
        best_profit = profit
        buy_sell_days = [buy_index, buy_index + sell_index] 
      end
    end
  end

  return buy_sell_days
end

puts stock_picker([17,3,6,9,15,8,6,1,0]).to_s