import '../../models/drug.dart';

/// 薬剤データ: ステロイド. (lib/data/drugs.dart から分割)
const List<Drug> kSteroidDrugs = [
  Drug(
    name: 'ヒドロコルチゾン (HDC)',
    brand: 'ソルコーテフ',
    category: DrugCategory.steroid,
    spec: '100mg/V, 250mg/V',
    dilution: '付属溶解液で溶解後, NSなどで希釈',
    dose: '1. 緊急時 (副腎クリーゼ・ショック): 100-200mg/回 iv/div/im\n2. 通常量: 50-100mg/回 iv/div/im, 1日1-4回\n3. 気管支喘息: 初回100-500mg 緩徐iv → 50-200mg/回 4-6hおき追加\n4. 小児喘息: 2歳以上 初回5-7mg/kg → 6hおき, 2歳未満 初回5mg/kg → 6-8hおき\n5. 周術期ステロイドカバー (添文外): 導入時100mg iv → 200mg/24h持続',
    mechanism: '糖質コルチコイド＋鉱質コルチコイド作用 (生理的ステロイド, コルチゾール)',
    packageInsertRevision: '2026年3月改訂 第6版',
    packageInsertUrl: 'https://www.pmda.go.jp/PmdaSearch/iyakuDetail/672212_2452400D1084_3_08',
    notes: [
      DrugNote('周術期ステロイドカバー',
          'PSL換算5mg/day以上を1ヶ月以上内服している場合, 手術侵襲による急性副腎不全リスクがある.\n'
          '・小侵襲手術: HDC 25mg iv 1回のみ\n'
          '・中等度手術: HDC 50-75mg/day × 1-2日\n'
          '・大侵襲手術: 導入時HDC 100mg iv → 200mg/24h持続 × 1-2日 → 漸減\n'
          '・小児: 導入時2mg/kg → 4h毎に同量\n'
          '・妊婦: 陣発時HDC 100mg iv → 200mg/24h持続投与'),
      DrugNote('副腎不全・補充療法',
          '生理的コルチゾール分泌量は約10mg/day (PSL換算で約2mg相当). '
          '病態改善後は1-2週ごとに10%ずつ漸減していくのが一般的.\n'
          '慢性副腎不全の補充: コルチゾール15-25mg/dayを2-3回に分けて経口投与.\n'
          '急性副腎クリーゼ: HDC 100mg急速静注後, 100mg/6-8hで持続 or 200mg/24h持続.'),
      DrugNote('アナフィラキシーでの位置づけ',
          '即効性はなく (抗ヒスタミン薬より作用が遅い), 遅発性の二相性反応を予防する目的で投与.\n'
          'ソルコーテフ100mg iv or メチルプレドニゾロン(ソルメド)125mg iv.\n'
          '第一選択はアドレナリン筋注 (大腿中央外側 成人0.5mL)であることを忘れない.'),
    ],
  ),
  Drug(
    name: 'メチルプレドニゾロン',
    brand: 'ソル・メドロール',
    category: DrugCategory.steroid,
    spec: '40mg/V, 125mg/V, 500mg/V, 1000mg/V',
    dilution: '付属溶解液 or NS で溶解',
    dose: '1. 急性循環不全: 出血性ショック 125-2000mg/回, 感染性ショック 1000mg/回 緩徐iv\n2. 気管支喘息: 初回40-125mg iv → 40-80mg/回 4-6hおき追加\n3. ステロイドパルス (ネフローゼ・多発性硬化症・リウマチ性疾患): 500-1000mg/日 iv\n4. 急性脊髄損傷 (受傷8h以内): 30mg/kg 15分div → 45分休薬 → 5.4mg/kg/h 23時間\n5. アナフィラキシー (添文外): 125mg iv',
    doseLimit: '・パルス療法は1日500-1000mgを3日間まで (1クールとし数週ごとに反復)',
    mechanism: '強力な糖質コルチコイド作用 (鉱質コルチコイド作用なし)',
    packageInsertRevision: '2026年3月改訂 第4版',
    packageInsertUrl: 'https://www.pmda.go.jp/PmdaSearch/iyakuDetail/672212_2456400D1067_3_06',
    notes: [
      DrugNote('使用場面',
          '・アナフィラキシー: ソルメド125mg iv (即効性はなくアドレナリンが第一選択).\n'
          '・パルス療法: mPSL 400-1000mg/day 3日間点滴を1クールとし数週ごとに反復.\n'
          '・神経保護目的: 開刀前30分にソルメド125mg 30min div (エビデンス限定的).\n'
          '・術後脳浮腫: 高用量 (250-1000mg/day)から開始し漸減.'),
      DrugNote('炎症抑制のメリット',
          '・CRP上昇を抑制しAlb低下が抑えられることで, 術後早期回復が見込める (観察研究).\n'
          '・高用量でのACTH抑制により周術期副腎機能の低下に注意.'),
      DrugNote('一般的性質・副作用',
          '・抗炎症力価はヒドロコルチゾンの約5倍 (プレドニゾロンの約1.25倍). 鉱質コルチコイド作用はほぼなし.\n'
          '・高用量・急速静注で心血管系副作用 (重篤な不整脈)の報告あり→緩徐に投与.\n'
          '・長期投与後の急激な中断で副腎クリーゼ. 血糖・感染に注意.'),
    ],
  ),
  Drug(
    name: 'デキサメタゾン (DEX)',
    brand: 'デカドロン / オルガドロン',
    category: DrugCategory.steroid,
    spec: '1.65mg/mL/A, 3.3mg/mL/A (6.6mg/2mL)',
    dilution: '原液または NS 希釈',
    dose: '1. 脳浮腫・外科的ショック・術中気管支痙攣・輸血副作用: 1.65-6.6mg/回 iv, 3-6hおき\n2. 点滴静注の場合: 1.65-8.3mg/回, 1日1-2回\n3. アナフィラキシーショック: 1.65-6.6mg/回 iv/div\n4. 抗癌剤の悪心・嘔吐: 3.3-16.5mg/日 iv, 1日1-2回に分割 (1日最大16.5mg)\n5. PONV予防 (添文外): 4-8mg iv 導入時 単回',
    mechanism: '最強力の糖質コルチコイド作用 (鉱質コルチコイド作用なし, 半減期36-54h)',
    packageInsertRevision: '2026年4月改訂 第6版',
    packageInsertUrl: 'https://www.pmda.go.jp/PmdaSearch/iyakuDetail/112268_2454405H1024_3_11',
    notes: [
      DrugNote('PONV予防・制吐',
          'PONV予防: 導入時4-8mg iv (PONVハイリスクでは 5HT3拮抗薬＋DEX＋ドロペリドール など多剤併用が推奨).\n'
          '抜管時の喉頭浮腫予防: 8mg iv (長時間挿管・再挿管困難症例).'),
      DrugNote('用量',
          '・PONV予防: 4-8mg 単回. ・術後脳浮腫: 10mg iv 後 4mg 6hおき → 漸減.\n'
          '・抗炎症: 4-10mg ivを1日1-4回.'),
      DrugNote('一般的性質',
          '・抗炎症力価はヒドロコルチゾンの約25倍 (PSLの約6-7倍, DEX0.5-0.75mg≒PSL5mg).\n'
          '・鉱質コルチコイド作用なし→Na貯留・浮腫を起こさない.\n'
          '・半減期36-54h (長時間型). ACTHへのfeedback抑制が強く, 長期使用で副腎萎縮.\n'
          '・血糖上昇作用が強く, 糖尿病患者では特に注意.'),
    ],
  ),
];
