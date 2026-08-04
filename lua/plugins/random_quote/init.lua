local quotes = require("plugins.random_quote.quotes")

local function get_random_quote()
  local nquotes = #quotes
  local quote_num = math.random(nquotes)
  local quote = quotes[quote_num]

  return quote
end

return {
  get_random_quote = get_random_quote()
}
