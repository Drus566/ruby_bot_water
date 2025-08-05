require 'sqlite3'

class Database
  def initialize(db_file = 'drinkers.sqlite3')
    @db = SQLite3::Database.new db_file
    create_tables
  end

  def create_tables
	  # Создание таблиц выпиывающих воду
    @db.execute <<-SQL
      CREATE TABLE IF NOT EXISTS drinker (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        first_name TEXT,
        last_name TEXT,
        third_name TEXT,
        nickname TEXT,
		    is_delete INTEGER NOT NULL DEFAULT 0,
		    is_active INTEGER NOT NULL DEFAULT 1
      );
	  SQL

	  # Покупка воды
	  @db.execute <<-SQL
        CREATE TABLE IF NOT EXISTS buy_water (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          start_date TEXT,
          buy_date TEXT,
          end_date TEXT,
          bottle_count INTEGER,
          people_count INTEGER,
          people_pay_amount INTEGER,
          full_cost INTEGER,
          start_balance INTEGER, 
          buy_balance INTEGER,
          stop_balance INTEGER,        
          is_stop INTEGER NOT NULL DEFAULT 0,
	  	    is_buy INTEGER NOT NULL DEFAULT 0
        );
	  SQL

	  # Баланс пользователя
	  @db.execute <<-SQL
        CREATE TABLE IF NOT EXISTS balance (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          balance INTEGER,
          spent INTEGER,
          drinker_id INTEGER NOT NULL,
          FOREIGN KEY (drinker_id) REFERENCES drinker(id)
        );
	  SQL

    # Заказ 
	  @db.execute <<-SQL
        CREATE TABLE IF NOT EXISTS balance (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          pay_amount INTEGER,
          cause TEXT, 
          stop INTEGER NOT NULL DEFAULT 0,
          buy_water_id INTEGER NOT NULL,
          drinker_id INTEGER NOT NULL,
          FOREIGN KEY (buy_water_id) REFERENCES buy_water(id),
          FOREIGN KEY (drinker_id) REFERENCES drinker(id)
        );
	  SQL

    # Общая информация 
	  @db.execute <<-SQL
        CREATE TABLE IF NOT EXISTS common_info (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          current_balance INTEGER, 
          all_count_bottle INTEGER, 
          start_date TEXT
        );
	  SQL
  end

  def add_drinker(first_name, last_name, third_name)
    @db.execute("INSERT INTO drinker (first_name, last_name, third_name) VALUES (?, ?, ?)",
                [first_name, last_name, third_name])
  end

  def delete_drinker(id)
    @db.execute("DELETE FROM drinker WHERE id = ?", [id])
  end

  def edit_drinker(id, first_name, last_name, third_name)
    @db.execute("UPDATE drinker SET first_name = ?, last_name = ?, third_name = ? WHERE id = ?",
                [first_name, last_name, third_name, id])
  end

  def list_drinkers
    @db.execute("SELECT * FROM drinker")
  end
end
