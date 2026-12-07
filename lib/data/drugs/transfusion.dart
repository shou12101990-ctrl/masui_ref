import '../../models/drug.dart';

/// 薬剤データ: 輸血製剤. (lib/data/drugs.dart から分割)
const List<Drug> kTransfusionDrugs = [
  Drug(
    name: '5%アルブミン',
    brand: '献血アルブミン5% / ブミネート',
    category: DrugCategory.transfusion,
    spec: '250ml/V (等張)',
    dose: '1. 出血性ショック: 100-250mL/回 (アルブミン5-12.5g) 緩徐iv/div\n2. 低アルブミン血症 (熱傷・ネフローゼ・肝硬変): 同量を緩徐div (急速投与で心過負荷・肺水腫)',
    mechanism: '等張アルブミン. 膠質浸透圧を保ち循環血漿量を維持',
    packageInsertRevision: '2023年5月改訂 第1版',
    packageInsertUrl: 'https://www.pmda.go.jp/PmdaSearch/iyakuDetail/580842_6343410X1088_1_07',
    notes: [
      DrugNote('使い方',
          '・等張で投与量とほぼ同量の血漿増量効果. 出血・熱傷・敗血症などの volume 補充.\n'
          '・晶質液で反応不十分な血管内volume不足に.\n'
          '・外傷性脳損傷では予後悪化のため避ける (SAFE study). 敗血症の初期蘇生にルーチン投与は推奨されない. SAH後の血管攣縮で晶質液無効時は考慮.'),
    ],
  ),
  Drug(
    name: '25%アルブミン',
    brand: '献血アルブミン25% / ブミネート25%',
    category: DrugCategory.transfusion,
    spec: '50ml/V (高張)',
    dose: '1. 低アルブミン血症 (熱傷・ネフローゼ・肝硬変): 20-50mL/回 (アルブミン5-12.5g) 緩徐iv/div\n2. 出血性ショック: 同量を緩徐div (循環血漿量が急増するため輸注速度を調節)',
    mechanism: '高張アルブミン. 強い膠質浸透圧で間質から血管内へ水を移動させる',
    packageInsertRevision: '2025年1月改訂 第2版',
    packageInsertUrl: 'https://www.pmda.go.jp/PmdaSearch/iyakuDetail/580842_6343410X5210_2_11',
    notes: [
      DrugNote('使い方',
          '・低アルブミン血症で浮腫・腹水を伴う症例の血漿量補正 (投与量の約3-4倍の血漿量増加).\n'
          '・間質から血管内へ水を引き込むため, 脱水・心不全では肺水腫に注意.'),
    ],
  ),
  Drug(
    name: '赤血球濃厚液 (RBC)',
    brand: 'RCC-LR (照射赤血球液)',
    category: DrugCategory.transfusion,
    spec: '1単位 約140ml, 2単位 約280ml',
    dose: '1. 血中赤血球不足・その機能廃絶: ろ過装置付き輸血器具で必要量を輸注 (添文に定量規定なし)\n2. 輸血速度 (成人): 最初の10-15分は1mL/分, その後5mL/分\n3. 輸血速度 (低出生体重児, うっ血性心不全なし): 1-2mL/kg/h\n4. 増加量の目安 (使用指針, 添文外): 2単位 約280mLでHb約1.5g/dL上昇',
    mechanism: '酸素運搬能の改善 (Hb補充)',
    packageInsertRevision: '2026年8月改訂 第3版',
    packageInsertUrl: 'https://www.pmda.go.jp/PmdaSearch/iyakuDetail/530286_6342410X3032_1_07',
    notes: [
      DrugNote('適応・目安',
          '・Hb 7g/dL以上を維持するのが一般的なトリガー (心疾患・出血進行中は高めに).\n'
          '・予測上昇Hb(g/dL) ≒ 投与Hb量(g) / 循環血液量(dL). RCC-LR 1単位=Hb約26.5g, 循環血液量≒体重×70mL.\n'
          '・献血200ml由来が1単位. 緊急時はO型RBC (Rh−)を使用しうる.'),
      DrugNote('注意',
          '・原則ABO同型. 大量輸血時は加温・カルシウム補充 (クエン酸中毒)・高K血症に注意.\n'
          '・GVHD予防のため放射線照射製剤を使用.'),
    ],
  ),
  Drug(
    name: '新鮮凍結血漿 (FFP)',
    brand: 'FFP-LR',
    category: DrugCategory.transfusion,
    spec: '1単位 約120ml, 2単位 約240ml',
    dose: '1. 血液凝固因子の補充: 1日200-400mL, 重篤時 (ショック・敗血症など)は800mLまで\n2. 融解: 容器のまま30-37℃で融解し, ろ過装置付き輸血器具で輸注\n3. 輸血速度 (成人): 最初の10-15分は1mL/分, その後5mL/分\n4. 投与量の目安 (使用指針, 添文外): 10-15mL/kgで凝固因子活性が20-30%上昇',
    mechanism: '凝固因子・フィブリノゲンの補充',
    packageInsertRevision: '2026年8月改訂 第3版',
    packageInsertUrl: 'https://www.pmda.go.jp/PmdaSearch/iyakuDetail/530286_6342406X7031_1_09',
    notes: [
      DrugNote('適応・目安',
          '・PT-INR>2.0 or APTT基準2倍以上, フィブリノゲン<150mg/dL の出血時.\n'
          '・10-15ml/kgで凝固因子活性が20-30%上昇.\n'
          '・融解後は直ちに使用が望ましい. 直ちに使えない場合は2-6℃で24時間以内 (第VIII因子は経時的に失活). 融解に時間がかかるため早めにオーダー.'),
      DrugNote('注意',
          'ABO同型または適合型. 急速大量投与でクエン酸による低Ca血症・TACO (循環過負荷)に注意.'),
    ],
  ),
  Drug(
    name: '濃厚血小板 (PC)',
    brand: 'PC-LR (照射濃厚血小板)',
    category: DrugCategory.transfusion,
    spec: '10単位 約200ml (血小板 約2×10¹¹)',
    dose: '1. 血小板減少症を伴う疾患: ろ過装置付き輸血器具で必要量を輸注 (添文に定量規定なし)\n2. 輸血速度 (成人): 最初の10-15分は1mL/分, その後5mL/分\n3. 増加量の目安 (使用指針, 添文外): 10単位 約200mLで成人 血小板約3-5万/mcL上昇',
    mechanism: '血小板の補充 (一次止血の改善)',
    packageInsertRevision: '2025年7月改訂 第2版',
    packageInsertUrl: 'https://www.pmda.go.jp/PmdaSearch/iyakuDetail/530286_6342411X1034_1_06',
    notes: [
      DrugNote('適応・目安',
          '・大量出血・DIC・抗血小板薬下の出血で 5万/μL未満.\n'
          '・脳神経外科・眼科など 10万/μL を要する手技もある.\n'
          '・10単位輸血で成人 血小板 約3-5万/μL 上昇.'),
      DrugNote('注意',
          '・室温保存・振盪, 有効期間が短い (採血後4日). ABO同型が望ましい.\n'
          '・GVHD予防のため放射線照射製剤を使用.\n'
          '・効果判定はCCI (輸血1時間後≧7500, 24時間後≧4500. 低ければHLA抗体等による血小板輸血不応を疑う).'),
    ],
  ),
  Drug(
    name: '自己回収血',
    brand: 'セルセーバー (術中回収式自己血)',
    category: DrugCategory.transfusion,
    spec: '術野出血を回収・洗浄・濃縮して返血',
    dose: '回収・洗浄した赤血球を返血',
    mechanism: '術野の出血を吸引・洗浄し, 赤血球のみを返血 (自己血)',
    notes: [
      DrugNote('特徴',
          '・洗浄赤血球のため Ht が高い一方で, 血小板・凝固因子・血漿は含まれない (大量返血時はFFP/PC併用を考慮).\n'
          '・同種輸血を回避できる. 大量出血が予想される心臓・大血管・整形外科手術などで使用.'),
      DrugNote('禁忌・注意',
          '・術野の悪性腫瘍細胞・細菌・羊水などの混入が問題となる場面では原則禁忌 (白血球除去フィルターで一部対応).\n'
          '・大量返血では洗浄液による希釈性凝固障害に注意.'),
    ],
  ),
  Drug(
    name: 'ハプトグロビン (Hp)',
    brand: 'ハプトグロビン静注',
    category: DrugCategory.transfusion,
    spec: '2000単位/V, 4000単位/V',
    dose: '1. 溶血反応に伴うヘモグロビン血症・ヘモグロビン尿症: 4000単位/回 (2瓶 200mL) 緩徐div, 症状により反復\n2. 体外循環時: 灌流液中に投与\n3. 投与速度: 急速投与で血圧低下するためできるだけ緩徐に',
    mechanism: '遊離ヘモグロビンと結合し腎尿細管障害 (ヘモグロビン尿性腎症)を防ぐ',
    packageInsertRevision: '2023年11月改訂 第1版',
    packageInsertUrl: 'https://www.pmda.go.jp/PmdaSearch/iyakuDetail/580842_6343419X1046_1_04',
    notes: [
      DrugNote('適応',
          '・大量輸血・自己血大量返血・体外循環・溶血性輸血反応などで遊離Hbが増加した時.\n'
          '・遊離Hbと結合して網内系で処理させ, 急性腎障害 (ヘモグロビン尿)を予防する.'),
      DrugNote('注意',
          '献血由来血漿分画製剤で投与記録の保管が必要. 急速投与で血圧低下を起こすため緩徐に投与する.'),
    ],
  ),
];
