require "csv"   # CSVライブラリを読み込み

END_PROMPT_MSG = "終了する時は ctrl+d を押してください"
isSeletedType = false

while !isSeletedType
    puts "1 → 新規でメモを作成する / 2 → 既存のメモを編集する"
    memo_type = gets.to_i   # ユーザーの入力値を整数に変換
    if memo_type == 1 || memo_type == 2
        isSeletedType = true
    else
        puts "不正な値です。再入力してください。"
    end
end

puts "拡張子を除いたファイルを入力してください"
file_name = gets.chomp

if memo_type == 1
    if File.exist?("#{file_name}.csv")
      return puts "その名前のファイルは既に存在しています。"
    end
    puts END_PROMPT_MSG
    CSV.open("#{file_name}.csv", "w") do |csv|
      csv << readlines.map { |line| line.chomp }
    end
elsif memo_type == 2
    if !File.exist?("#{file_name}.csv")
      return puts "その名前のファイルは存在しません。"
    end
    puts END_PROMPT_MSG
    CSV.open("#{file_name}.csv", "a") do |csv|
      csv << readlines.map { |line| line.chomp }
    end
end