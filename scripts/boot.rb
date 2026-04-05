debt = [1000, 2500, 5000, 10000, 25000, 50000, 100000]

gold = 0
hp   = 100
mhp  = 100
mp   = 100
mmp  = 100
dev  = 1
cul  = 1
cha  = 1
nob  = 1
cou  = 1
int  = 1
nob  = 1

status(
  hp:  ["体力", hp ],
  mhp: ["/",    mhp],
  mp:  ["気力", mp ],
  mmp: ["/",    mmp],
  cha: ["魅力", cha],
  nob: ["気品", nob],
  cul: ["教養", cul],
  int: ["知性", int],
  dev: ["恭順", dev],
  cou: ["礼節", cou]
)

sub :start do
  message "ゲームをはじめます。"
  clear
end

sub :lesson do
  hp_cost = 0
  mp_cost = 0
  dev_gain = dev
  cul_gain = cul
  cha_gain = cha
  cou_gain = cou
  int_gain = int
  nob_gain = nob
  case select(
    pray:     "礼拝",
    academy:  "学問",
    dance:    "舞踏",
    courtesy: "礼儀作法",
    cancel:   "戻る"
  )
  when :pray
    hp_cost = [(mmp - mp) + 15, [hp - (mmp - mp + 15), hp].max].min
    mp_cost = [10, [mp - 10, mp].max].min
    gain = hp_cost / 2 + (mp_cost + cou) / 3
    dev += gain
    dev_gain = [dev, gain]
    gain = hp_cost / 2 + (mp_cost + int) / 3
    nob += gain
    nob_gain = [nob, gain]
    clear
    hide_message
    message "メイドは礼拝堂にて祈りを捧げた。"
  when :academy
    hp_cost = [(mmp - mp) + 5, [hp - (mmp - mp + 5), hp].max].min
    mp_cost = [20, [mp - 20, mp].max].min
    gain = hp_cost / 2 + (mp_cost + int) / 2
    cul += gain
    cul_gain = [cul, gain]
    gain = (hp_cost + dev) / 2 + mp_cost / 3
    int += gain
    int_gain = [int, gain]
    clear
    hide_message
    message "メイドは学問に勤しんだ。"
  when :dance
    hp_cost = [(mmp - mp) + 20, [hp - (mmp - mp + 20), hp].max].min
    mp_cost = [15, [mp - 15, mp].max].min
    gain = (hp_cost + cou) / 2 + mp_cost / 2
    cha += gain
    cha_gain = [cha, gain]
    gain = (hp_cost + int) / 2 + mp_cost / 2
    nob += gain
    nob_gain = [nob, gain]
    clear
    hide_message
    message "メイドは舞踏を学んだ。"
  when :courtesy
    hp_cost = [(mmp - mp) + 5, [hp - (mmp - mp + 5), hp].max].min
    mp_cost = [20, [mp - 20, mp].max].min
    gain = hp_cost / 2 + (mp_cost + cul) / 2
    cou += gain
    cou_gain = [cou, gain]
    gain = (hp_cost + dev) / 2 + mp_cost / 3
    cul += gain
    cul_gain = [cul, gain]
    clear
    hide_message
    message "メイドは礼儀作法を学んだ。"
  when :cancel
    clear
    return false
  end
  hp -= hp_cost
  mp -= mp_cost
  if mhp / 2 > hp and rand(2) == 0
    newline
    message "「そろそろお休みがほしいけど……もっとメイドのことを勉強しなきゃ……」"
    newline
  end
  update_status(
    hp:  [hp, -hp_cost],
    mp:  [mp, -mp_cost],
    dev: dev_gain,
    cul: cul_gain,
    cha: cha_gain,
    cou: cou_gain,
    int: int_gain,
    nob: nob_gain
  )
  message "習い事によってメイドは少し成長した。"
  update_status(
    hp:  hp,
    mp:  mp,
    dev: dev,
    cul: cul,
    cha: cha,
    cou: cou,
    int: int,
    nob: nob
  )
  clear
end

sub :work do
  reward = 0
  hp_cost = 0
  mp_cost = 0
  case select(
    cleaning: "清掃",
    waitress: "給仕",
    tutor:    "家庭教師",
    party:    "接待",
    cancel:   "戻る"
  )
  when :cleaning
    hp_cost = [(mmp - mp) + 10, [hp - (mmp - mp + 10), hp].max].min
    mp_cost = [10, [mp - 10, mp].max].min
    reward = 200 + (hp_cost * dev) / 2 + (mp_cost * dev) / 2
    dev += hp_cost / 3 + mp_cost / 3
    clear
    hide_message
    message "メイドは清掃活動に従事した。"
  when :waitress
    hp_cost = [(mmp - mp) + 15, [hp - (mmp - mp + 15), hp].max].min
    mp_cost = [20, [mp - 20, mp].max].min
    reward = hp_cost * ((dev + cou + int / 2) / 3) + mp_cost * ((cha * 2 + int) / 3)
    dev += hp_cost / 3 + mp_cost / 3
    clear
    hide_message
    message "メイドは給仕に従事した。"
  when :tutor
    hp_cost = [(mmp - mp) + 25, [hp - (mmp - mp + 25), hp].max].min
    mp_cost = [40, [mp - 40, mp].max].min
    reward = hp_cost * ((nob + cou + int / 2) / 3) + mp_cost * ((cul * 2 + int * 2) / 3)
    clear
    hide_message
    message "メイドは家庭教師として働いた。"
  when :party
    hp_cost = [(mmp - mp) + 30, [hp - (mmp - mp + 30), hp].max].min
    mp_cost = [30, [mp - 30, mp].max].min
    reward = hp_cost * ((dev * 2 + cou + int / 2) / 2) + mp_cost * ((cul / 2 + cha * 2 + nob * 2) / 3)
    clear
    hide_message
    message "メイドは社交場で接待を務めた。"
    newline
    message "「こんな格好で人前に出るなんて……恥ずかしいです……」"
    newline
  when :cancel
    clear
    return false
  end
  hp -= hp_cost
  mp -= mp_cost
  if mhp / 2 > hp and rand(2) == 0
    message "「そろそろお休みがほしいけど……がんばって働かなくちゃ……」"
  end
  gold += reward
  update_status(
    hp:  [hp, -hp_cost],
    mp:  [mp, -mp_cost]
  )
  message "労働の対価として$#{reward}を得た。"
  update_status(hp: hp, mp: mp, dev: dev, cul: cul, cha: cha, cou: cou, int: int, nob: nob)
  clear
end

sub :rest do
  hp_gain = 0
  mp_gain = 0
  case select(
    home:       "家で休ませる($0)",
    restaurant: "豪華な食事($1000)",
    concert:    "音楽会の観覧($5000)",
    party:      "舞踏会の参加($10000)",
    cancel:     "戻る"
  )
  when :home
    hp_gain = [100 - hp, mp].min
    mp_gain = [100 - mp, 50].min
    clear
    hide_message
    message "メイドはゆっくりと身体を休めた……。"
  when :restaurant
  when :concert
  when :party
  when :cancel
    clear
    return false
  end
  hp += hp_gain
  mp += mp_gain
  update_status(hp: hp, mp: mp)
  clear
end

sub :gameover do
  hide_status
  message "あなたはメイドの借金を返すことができなかった。あわれメイドは売られてしまい、その後を知るものはいない……。"
  return false
end

sub :ending do
  hide_status
  message "無事にメイドの借金を返済し終えたあなたには、メイドとの楽しい日々の暮らしが待っている。"
  clear
  message "ゲームクリアおめでとうございます。"
  newline
  message "Thank you for playing."
end

sub :game do
  message "あなたは路地に捨てられていた野良メイドを拾ったが、野良メイドはなんと多額の負債を抱えていた。"
  newline
  message "野良メイドとの平和な生活のために、これから野良メイドを教育して働かせ、借金を返していかなければならない……。"
  newline
  message "返済の最終期日は7週間後。1週間ごとに分割して返済していくことになる。"
  newline
  message "寛大にも、最初のうちは返済額を減らしてくれるらしい。この猶予のうちにメイドをしっかり働けるように教育しなければいけない。"
  newline
  clear
  show_status
  gameclear = 7.times do |week|
    7.times do |day|
      message <<-EOD
        第#{week+1}週#{day+1}日目。現在の所持金は$#{gold}。
        借金の返済まで後#{7-day}日。
        今週の返済額は$#{debt[week]}で、あと$#{[debt[week]-gold, 0].max}必要だ。
      EOD
      case select(
        lesson: "習い事をさせる",
        work:   "働かせる",
        rest:   "休ませる"
      )
      when :lesson
        redo unless call :lesson
      when :work
        redo unless call :work
      when :rest
        call :rest
      end
    end
    gold -= debt[week]
    break call :gameover if gold < 0
  end
  call :ending if gameclear
end

loop do

  gold = 0
  hp   = 100
  mp   = 100
  dev  = 1
  cul  = 1
  cha  = 1
  cou  = 1
  int  = 1
  nob  = 1
  update_status(
    hp:  hp ,
    mhp: mhp,
    mp:  mp ,
    mmp: mmp,
    cha: cha,
    nob: nob,
    cul: cul,
    int: int,
    dev: dev,
    cou: cou
  )

  case select(
    start: "ゲームをはじめる",
    exit:  "ゲームをおわる"
  )
  when :start
    call :start
    call :game
    clear
    message "最初にもどります。"
    clear
  when :exit
    message "ゲームをおわります。"
    exit
  end
end
