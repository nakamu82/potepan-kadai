require "csv" # CSVファイルを扱うためのライブラリを読み込んでいます

puts "1 → 新規でメモを作成する / 2 → 既存のメモを編集する"
memo_type = gets.to_i # ユーザーの入力値を取得し、数字へ変換しています

# if文を使用して続きを作成していきましょう。
# 「memo_type」の値（1 or 2）によって処理を分岐させていきましょう。


	
if memo_type == 1
puts "保存するファイル名を入力してください"
file_name = gets.chomp #chompは最後にある改行文字を取り除く
  puts "メモしたい内容を入力してください（Ctrl+Z→Enterで保存）"
  memo = STDIN.read.lines.map(&:chomp)  
# Ctrl+Z+Enterで入力終了できる、列を行ごとに分割する、各行の末尾の改行を取り除く

  CSV.open("#{file_name}.csv","w",encoding: "UTF-8") do |csv| 
  # | |は開いたファイルオブジェクト,'w' は「書き込みモード」,'UTF-8'は文字化け防止
   memo.each do |line|
    csv << [line]
   end
 end

 puts "#{memo.size}行のメモを#{file_name}.csv に保存しました！"
  
elsif memo_type == 2 
puts "保存するファイル名を入力してください"
file_name = gets.chomp #chompは最後にある改行文字を取り除く

  if File.exist?("#{file_name}.csv") # => ファイルがあれば true、なければ false
    old_memo = File.read("#{file_name}.csv")
    puts "メモの内容："
    puts old_memo

    puts "メモしたい内容を入力してください（Ctrl+Z+Enterで保存）"
    memo = STDIN.read.lines.map(&:chomp)

    CSV.open("#{file_name}.csv", "w", encoding: "UTF-8") do |csv|
     memo.each do |line|
      csv << [line]
     end
   end
  puts "#{memo.size}行のメモを#{file_name}.csv に保存しました！"
  else
   puts "ファイルがありません"
  end  

else
  puts "1か2を選んでください！"
end