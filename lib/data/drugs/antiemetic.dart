import '../../models/drug.dart';

/// 薬剤データ: 制吐薬. (lib/data/drugs.dart から分割)
const List<Drug> kAntiemeticDrugs = [
  Drug(
    name: 'メトクロプラミド',
    brand: 'プリンペラン',
    category: DrugCategory.antiemetic,
    spec: '10mg/2ml/A',
    dilution: '原液 or NS希釈',
    dose: '1. 悪心・嘔吐 (開腹術後・麻酔剤/制癌剤投与時・挿管時・放射線照射時): 7.67mg (1A) iv/im, 1日1-2回\n2. X線検査時のバリウム通過促進: 7.67mg (1A) iv/im',
    doseLimit: '・1回10mg, 1日2回まで',
    mechanism: '中枢性D2受容体拮抗＋消化管運動亢進による制吐作用',
    packageInsertRevision: '2026年8月改訂 第4版',
    packageInsertUrl: 'https://www.pmda.go.jp/PmdaSearch/iyakuDetail/530169_2399401A1083_4_07',
    notes: [
      DrugNote('用量・使い方',
          '・PONV・術中の嘔気: 10mg iv (緩徐に).\n'
          '・C繊維とAδ繊維のブロックずれによる上腹部操作時の嘔気にも 1A iv.\n'
          '・消化管運動を亢進させるため腸管蠕動の改善目的にも用いる.'),
      DrugNote('副作用・注意',
          '・錐体外路症状 (アカシジア・ジストニア), 高プロラクチン血症.\n'
          '・急速静注で不穏が出ることがあるため緩徐に. パーキンソン病では慎重投与.\n'
          '・消化管穿孔・出血・閉塞では禁忌 (蠕動亢進のため).'),
    ],
  ),
  Drug(
    name: 'グラニセトロン',
    brand: 'カイトリル',
    category: DrugCategory.antiemetic,
    spec: '1mg/1ml/A, 3mg/3ml/A',
    dilution: '原液 or NS希釈',
    dose: '1. PONV (術後の悪心・嘔吐): 1mg/回 iv/div, 1日3mgまで\n2. 抗癌剤の悪心・嘔吐: 40mcg/kg 1日1回 iv/div (不十分なら同量を1回追加)\n3. 放射線照射の悪心・嘔吐: 40mcg/kg/回 div, 1日2回まで',
    doseLimit: '・注射は1日3mgまで (術後悪心・嘔吐)',
    mechanism: '選択的5-HT3受容体拮抗による制吐作用',
    packageInsertRevision: '2025年4月改訂 第3版',
    packageInsertUrl: 'https://www.pmda.go.jp/PmdaSearch/iyakuDetail/431010_2391400A3024_2_04',
    notes: [
      DrugNote('用量・使い方',
          '・PONV予防/治療: 1mg iv (注射は術後の悪心・嘔吐が適応, 1日3mgまで). 抗癌剤による悪心嘔吐にも使用.\n'
          '・PONVハイリスクでは「5-HT3拮抗薬 ＋ ステロイド ＋ ドロペリドール」など多剤併用が推奨.'),
      DrugNote('副作用・注意',
          '・QT延長に注意 (ドロペリドール併用時は特に). 頭痛・便秘.\n'
          '・主に消化管・CTZの5-HT3受容体を遮断して作用する.'),
    ],
  ),
  Drug(
    name: 'オンダンセトロン',
    brand: 'ゾフラン',
    category: DrugCategory.antiemetic,
    spec: '2mg/1ml/A, 4mg/2ml/A',
    dilution: '原液 or NS希釈',
    dose: '1. PONV (術後の悪心・嘔吐): 4mg/回 緩徐iv\n2. 小児のPONV: 0.05-0.1mg/kg/回 (最大4mg) 緩徐iv\n3. 抗癌剤の悪心・嘔吐: 4mg/回 1日1回 緩徐iv (効果不十分なら同量追加可)\n4. 小児の抗癌剤の悪心・嘔吐: 2.5mg/m2/回 1日1回 緩徐iv',
    mechanism: '選択的5-HT3受容体拮抗による制吐作用',
    packageInsertRevision: '2022年5月改訂 第4版',
    packageInsertUrl: 'https://www.pmda.go.jp/PmdaSearch/iyakuDetail/730119_2391401G1045_2_04',
    notes: [
      DrugNote('用量・使い方',
          '・PONV予防/治療: 4mg iv (手術終了前後). 抗癌剤による悪心嘔吐にも使用.\n'
          '・グラニセトロンと同系統 (5-HT3拮抗薬). ステロイド・ドロペリドールなどと多剤併用.'),
      DrugNote('副作用・注意',
          '・QT延長に注意 (特にドロペリドール併用時). 頭痛・便秘.\n'
          '・肝代謝 (CYP). 半減期は約3-4時間.\n'
          '・本邦の適応は抗悪性腫瘍剤に伴う悪心・嘔吐のみで, PONVは適応外 (グラニセトロン注はPONVも適応).'),
    ],
  ),
  Drug(
    name: 'デキサメタゾン (制吐)',
    brand: 'デカドロン / オルガドロン',
    category: DrugCategory.antiemetic,
    spec: '1.65mg/mL/A, 3.3mg/mL/A (6.6mg/2mL)',
    dilution: '原液 or NS希釈',
    dose: '1. PONV予防 (添文外): 4-8mg iv 導入時 単回\n2. 抗癌剤の悪心・嘔吐: 3.3-16.5mg/日 iv, 1日1-2回に分割 (1日最大16.5mg)',
    mechanism: 'ステロイドによる制吐 (機序は完全には不明・中枢性の関与)',
    packageInsertRevision: '2026年4月改訂 第6版',
    packageInsertUrl: 'https://www.pmda.go.jp/PmdaSearch/iyakuDetail/112268_2454405H1024_3_11',
    notes: [
      DrugNote('用量・使い方',
          '・PONV予防: 導入時に4-8mg iv 単回. 作用発現に時間がかかるため手術開始前(導入時)に投与する.\n'
          '・5-HT3拮抗薬やドロペリドールと機序が異なるため, PONVハイリスクでは多剤併用の1剤として推奨.'),
      DrugNote('副作用・注意',
          '・単回投与のPONV予防では副作用は少ないが, 血糖上昇 (糖尿病では注意)・創部感染や治癒への影響の懸念.\n'
          '・長時間型 (半減期36-54h)で鉱質コルチコイド作用はなし. \n'
          '・詳細はステロイドタブのデキサメタゾンも参照.'),
    ],
  ),
];
