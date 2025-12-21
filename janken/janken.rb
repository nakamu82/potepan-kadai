
hands = {0=>"グー",1=>"チョキ",2=>"パー"}
face = {0=>"右",1=>"左",2=>"上",3=>"下"}

def input_check(num)
  unless (0..3).include?(num)
   puts "0~3を選んで下さい"
   exit
  end
end

loop do

puts "じゃんけん・・・"
puts "0（グー）　1（チョキ） 2（パー）　3（戦わない）"

anata_janken = gets.to_i
input_check(anata_janken)
aite_janken = rand(3)

if anata_janken == 3
 puts "次回の勝負を楽しみにしています。have a nice day."
 exit #アプリの終了
end

puts "ポイ！"
puts "-----------------------------"
puts "あなた:#{hands[anata_janken]}を出しました"
puts "相手:#{hands[aite_janken]}を出しました"
puts "-----------------------------"

#じゃんけん勝ちパターン
if anata_janken == 0  && aite_janken == 1 || anata_janken == 1 && aite_janken == 2 || anata_janken == 2 && aite_janken == 0
puts"勝ちました。あっちむいて～"
puts"0（右→）　1（左←） 2（上↑）　3（下↓）"

anata_hoi = gets.to_i
input_check(anata_hoi)
aite_hoi = rand(4)

puts "ホイ！"
puts "-----------------------------"
puts "あなた:#{face[anata_hoi]}を指さしました"
puts "相手:#{face[aite_hoi]}を向きました"
puts "-----------------------------"

 if anata_hoi == aite_hoi
  puts"勝負あり！おめでとう！あなたの勝ちです"
  break #ループ抜ける
 else
  puts"もう一度勝負です！"
 end


#じゃんけんあいこパターン
elsif anata_janken == aite_janken
puts "あいこです"
next

#じゃんけん負けパターン
else

puts "負けました。どこを向く？"
puts "0（右→）　1（左←） 2（上↑）　3（下↓）"

anata_hoi = gets.to_i
input_check(anata_hoi)
aite_hoi = rand(4)


puts "ホイ！"
puts "-----------------------------"
puts "あなた:#{face[anata_hoi]}を向きました"
puts "相手:#{face[aite_hoi]}を指さしました"
puts "-----------------------------"

 if anata_hoi == aite_hoi
  puts"勝負あり！あなたの負けです"
  break #ループ抜ける
 else
  puts"もう一度勝負です！"
 end

end
end
