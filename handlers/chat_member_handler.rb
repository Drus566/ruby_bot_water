module Handlers
  class ChatMemberHandler
    def initialize(bot)
      @bot = bot
    end

    def call(chat_member_updated)
      user_name = chat_member_updated.from&.first_name || 'Пользователь'
      chat_title = chat_member_updated.chat&.title || 'чат'
      old_status = chat_member_updated.old_chat_member.status
      new_status = chat_member_updated.new_chat_member.status

      puts "[ChatMemberUpdate] #{user_name} изменил статус в #{chat_title}: #{old_status} -> #{new_status}"
      # Здесь можно выполнять действия, например, приветствие новому участнику
    end
  end
end
