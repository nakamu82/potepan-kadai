require "csv" # CSVファイルを扱うためのライブラリを読み込んでいます

puts "1 → 新規でメモを作成する / 2 → 既存のメモを編集する"

memo_type = gets.to_i # ユーザーの入力値を取得し、数字へ変換しています

# if文を使用して続きを作成していきましょう。
# 「memo_type」の値（1 or 2）によって処理を分岐させていきましょう。



file_path = 'memo.txt' #拡張子は .csv でも .txt でもOK（中身がCSV形式ならCSVとして扱える）
	
if memo_type == 1
  puts "メモしたい内容を入力してください（Ctrl+Z+Enterで保存）"
  memo = STDIN.read  # Ctrl+Z+Enterで入力終了できる
  File.open(file_path, 'w',encoding: 'UTF-8') do |f|  # 「f.」は開いたファイルオブジェクト,'w' は「書き込みモード」
    f.write(memo)
  end
  puts memo + "を保存しました！"
  
elsif memo_type == 2 #'r+' は「読み書きモード」
  
  File.open(file_path, 'r+') do |f|
   old_memo = f.read
   puts "メモの内容："
   puts old_memo
   puts "メモしたい内容を入力してください（Ctrl+Z+Enterで保存）"
   memo = STDIN.read
  
  f.rewind
  f.write(memo)
  f.truncate(f.pos)
 end


else
  puts "1か2を選んでください！メモの内容：" #'r' は「読み込みモード」
  open(file_path, 'r') do |f|
   puts f.read
  end
  
end