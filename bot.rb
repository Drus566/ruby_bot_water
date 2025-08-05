require 'telegram/bot'
require 'yaml'
require 'debug'

require_relative 'handlers/message_handler'
require_relative 'handlers/callback_handler'
require_relative 'handlers/chat_member_handler'
require_relative 'database'

config = YAML.load_file('config/config.yml')
TOKEN = config['telegram']['token']

db = Database.new
user_states = {}

Telegram::Bot::Client.run(TOKEN) do |bot|
  # binding.break
  message_handler = Handlers::MessageHandler.new(bot, db, user_states)
  callback_handler = Handlers::CallbackHandler.new(bot, db, user_states)
  chat_member_handler = Handlers::ChatMemberHandler.new(bot)

  bot.listen do |update|
    case update
    when Telegram::Bot::Types::Message
      message_handler.call(update)
    when Telegram::Bot::Types::CallbackQuery
      callback_handler.call(update)
    when Telegram::Bot::Types::ChatMemberUpdated
      chat_member_handler.call(update)
    else
      puts "Необработанный тип обновления: #{update.class}"
    end
  end
end
