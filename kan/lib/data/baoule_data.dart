import '../models/models.dart';

class BaouleData {
  // ─── DICTIONNAIRE ────────────────────────────────────────────────────────────
  static const List<BaouleWord> dictionary = [

    // ── SALUTATIONS ─────────────────────────────────────────────────────────
    BaouleWord(id: 'sal_01', baoule: 'Mô', french: 'Bonjour', phonetic: 'mô', category: 'Salutations', exampleBaoule: 'Mô, wo ho te sɛn?', exampleFrench: 'Bonjour, comment allez-vous ?'),
    BaouleWord(id: 'sal_02', baoule: 'Akɛ', french: 'Bonsoir', phonetic: 'a-kɛ', category: 'Salutations'),
    BaouleWord(id: 'sal_03', baoule: 'Ɔhɔ', french: 'Oui', phonetic: 'ɔ-hɔ', category: 'Salutations'),
    BaouleWord(id: 'sal_04', baoule: 'Dabi', french: 'Non', phonetic: 'da-bi', category: 'Salutations'),
    BaouleWord(id: 'sal_05', baoule: 'Akouakouɛ', french: 'Merci', phonetic: 'a-kou-a-kou-ɛ', category: 'Salutations', exampleBaoule: 'Akouakouɛ paa!', exampleFrench: 'Merci beaucoup !'),
    BaouleWord(id: 'sal_06', baoule: 'Yɛbɛhyia bio', french: 'Au revoir', phonetic: 'yɛ-bɛ-hyia bi-o', category: 'Salutations'),
    BaouleWord(id: 'sal_07', baoule: 'Wo ho te sɛn?', french: 'Comment allez-vous ?', phonetic: 'wo ho te sɛn', category: 'Salutations'),
    BaouleWord(id: 'sal_08', baoule: 'Mɛ ho yɛ', french: 'Je vais bien', phonetic: 'mɛ ho yɛ', category: 'Salutations'),
    BaouleWord(id: 'sal_09', baoule: 'Wo din dɛ sɛn?', french: 'Comment tu t\'appelles ?', phonetic: 'wo din dɛ sɛn', category: 'Salutations'),
    BaouleWord(id: 'sal_10', baoule: 'Mɛsrɛw', french: 'S\'il te plaît', phonetic: 'mɛ-srɛw', category: 'Salutations'),
    BaouleWord(id: 'sal_11', baoule: 'Da yɛ', french: 'Bonne nuit', phonetic: 'da yɛ', category: 'Salutations'),
    BaouleWord(id: 'sal_12', baoule: 'Mɛ pɛ wo', french: 'Je t\'aime', phonetic: 'mɛ pɛ wo', category: 'Salutations'),

    // ── NOMBRES ─────────────────────────────────────────────────────────────
    BaouleWord(id: 'nb_01', baoule: 'Konh', french: 'Un (1)', phonetic: 'konh', category: 'Nombres'),
    BaouleWord(id: 'nb_02', baoule: "N'gnonh", french: 'Deux (2)', phonetic: "n-gnonh", category: 'Nombres'),
    BaouleWord(id: 'nb_03', baoule: "N'sanh", french: 'Trois (3)', phonetic: "n-sanh", category: 'Nombres'),
    BaouleWord(id: 'nb_04', baoule: "N'nanh", french: 'Quatre (4)', phonetic: "n-nanh", category: 'Nombres'),
    BaouleWord(id: 'nb_05', baoule: "N'nouh", french: 'Cinq (5)', phonetic: "n-nouh", category: 'Nombres'),
    BaouleWord(id: 'nb_06', baoule: 'Nsihinh', french: 'Six (6)', phonetic: 'n-si-hinh', category: 'Nombres'),
    BaouleWord(id: 'nb_07', baoule: "N'soh", french: 'Sept (7)', phonetic: "n-soh", category: 'Nombres'),
    BaouleWord(id: 'nb_08', baoule: "M'tchouêh", french: 'Huit (8)', phonetic: "m-tchouêh", category: 'Nombres'),
    BaouleWord(id: 'nb_09', baoule: "N'glouhan", french: 'Neuf (9)', phonetic: "n-glouhan", category: 'Nombres'),
    BaouleWord(id: 'nb_10', baoule: 'Blouh', french: 'Dix (10)', phonetic: 'blouh', category: 'Nombres'),
    BaouleWord(id: 'nb_11', baoule: 'Blouh-ni-konh', french: 'Onze (11)', phonetic: 'blouh-ni-konh', category: 'Nombres'),
    BaouleWord(id: 'nb_12', baoule: "Blouh-ni-n'gnonh", french: 'Douze (12)', phonetic: "blouh-ni-n-gnonh", category: 'Nombres'),
    BaouleWord(id: 'nb_20', baoule: 'Ablahah', french: 'Vingt (20)', phonetic: 'a-bla-hah', category: 'Nombres'),
    BaouleWord(id: 'nb_30', baoule: 'Ablasanh', french: 'Trente (30)', phonetic: 'a-bla-sanh', category: 'Nombres'),
    BaouleWord(id: 'nb_40', baoule: 'Ablananh', french: 'Quarante (40)', phonetic: 'a-bla-nanh', category: 'Nombres'),
    BaouleWord(id: 'nb_50', baoule: 'Ablenouh', french: 'Cinquante (50)', phonetic: 'a-ble-nouh', category: 'Nombres'),
    BaouleWord(id: 'nb_60', baoule: 'Abléssihinh', french: 'Soixante (60)', phonetic: 'a-blés-si-hinh', category: 'Nombres'),
    BaouleWord(id: 'nb_70', baoule: 'Abléssoh', french: 'Soixante-dix (70)', phonetic: 'a-blés-soh', category: 'Nombres'),
    BaouleWord(id: 'nb_80', baoule: "Abla n'tchouêh", french: 'Quatre-vingts (80)', phonetic: "a-bla n-tchouêh", category: 'Nombres'),
    BaouleWord(id: 'nb_90', baoule: "Abla n'glouhan", french: 'Quatre-vingt-dix (90)', phonetic: "a-bla n-glouhan", category: 'Nombres'),
    BaouleWord(id: 'nb_100', baoule: 'Yah-konh', french: 'Cent (100)', phonetic: 'yah-konh', category: 'Nombres'),
    BaouleWord(id: 'nb_200', baoule: 'Yah-gnonh', french: 'Deux cents (200)', phonetic: 'yah-gnonh', category: 'Nombres'),
    BaouleWord(id: 'nb_500', baoule: "Yah-n'nouh", french: 'Cinq cents (500)', phonetic: "yah-n-nouh", category: 'Nombres'),
    BaouleWord(id: 'nb_1000', baoule: 'Akpi', french: 'Mille (1000)', phonetic: 'ak-pi', category: 'Nombres'),

    // ── COULEURS ─────────────────────────────────────────────────────────────
    BaouleWord(id: 'col_01', baoule: 'Ôclouê / Kôklè', french: 'Rouge', phonetic: 'ô-clouê / kô-klè', category: 'Couleurs'),
    BaouleWord(id: 'col_02', baoule: 'Oufoué', french: 'Blanc', phonetic: 'ou-foué', category: 'Couleurs'),
    BaouleWord(id: 'col_03', baoule: 'Blé (foncé)', french: 'Noir', phonetic: 'blé', category: 'Couleurs'),
    BaouleWord(id: 'col_04', baoule: 'Blé (nature)', french: 'Vert', phonetic: 'blé', category: 'Couleurs'),
    BaouleWord(id: 'col_05', baoule: 'Ôclouê / Kôklè', french: 'Jaune', phonetic: 'ô-clouê / kô-klè', category: 'Couleurs'),
    BaouleWord(id: 'col_06', baoule: 'Blé (ciel)', french: 'Bleu', phonetic: 'blé', category: 'Couleurs'),
    BaouleWord(id: 'col_07', baoule: 'Ôclouê / Kôklè', french: 'Orange', phonetic: 'ô-clouê / kô-klè', category: 'Couleurs'),
    BaouleWord(id: 'col_08', baoule: 'Ôclouê / Kôklè', french: 'Rose', phonetic: 'ô-clouê / kô-klè', category: 'Couleurs'),
    BaouleWord(id: 'col_09', baoule: 'Blé (terre)', french: 'Marron', phonetic: 'blé', category: 'Couleurs'),
    BaouleWord(id: 'col_10', baoule: 'Blé (cendres)', french: 'Gris', phonetic: 'blé', category: 'Couleurs'),
    BaouleWord(id: 'col_11', baoule: 'Blé (nuit)', french: 'Violet', phonetic: 'blé', category: 'Couleurs'),

    // ── FAMILLE ──────────────────────────────────────────────────────────────
    BaouleWord(id: 'fam_01', baoule: 'Baba / Si', french: 'Papa', phonetic: 'ba-ba / si', category: 'Famille'),
    BaouleWord(id: 'fam_02', baoule: 'Ahoule Nien / Manmi', french: 'Maman', phonetic: 'a-hou-le nien / man-mi', category: 'Famille'),
    BaouleWord(id: 'fam_03', baoule: 'Ni nian / Si nian', french: 'Tante', phonetic: 'ni nian / si nian', category: 'Famille'),
    BaouleWord(id: 'fam_04', baoule: 'Ni nian / Si nian', french: 'Oncle', phonetic: 'ni nian / si nian', category: 'Famille'),
    BaouleWord(id: 'fam_05', baoule: 'Niaman', french: 'Cousin / Cousine', phonetic: 'nia-man', category: 'Famille'),
    BaouleWord(id: 'fam_06', baoule: 'Ahossoua', french: 'Nièce / Neveu', phonetic: 'a-hos-soua', category: 'Famille'),
    BaouleWord(id: 'fam_07', baoule: 'Nannan bla', french: 'Grand-mère', phonetic: 'nan-nan bla', category: 'Famille'),
    BaouleWord(id: 'fam_08', baoule: 'Nannan yassoi', french: 'Grand-père', phonetic: 'nan-nan yas-soi', category: 'Famille'),
    BaouleWord(id: 'fam_09', baoule: 'Niaman kpingbin', french: 'Grand(e) frère/sœur', phonetic: 'nia-man kpin-gbin', category: 'Famille'),
    BaouleWord(id: 'fam_10', baoule: 'Sima', french: 'Petit(e) frère/sœur', phonetic: 'si-ma', category: 'Famille'),
    BaouleWord(id: 'fam_11', baoule: "Wouh'n", french: 'Mari', phonetic: "wouh-n", category: 'Famille'),
    BaouleWord(id: 'fam_12', baoule: 'Yih', french: 'Épouse', phonetic: 'yih', category: 'Famille'),
    BaouleWord(id: 'fam_13', baoule: 'Soman', french: 'Copain / Copine', phonetic: 'so-man', category: 'Famille'),
    BaouleWord(id: 'fam_14', baoule: 'Tranfouê', french: 'Voisin', phonetic: 'tran-fouê', category: 'Famille'),
    BaouleWord(id: 'fam_15', baoule: 'Awlo fouê', french: 'Cour familiale', phonetic: 'aw-lo fouê', category: 'Famille'),
    BaouleWord(id: 'fam_16', baoule: 'Nannans', french: 'Grands-parents', phonetic: 'nan-nans', category: 'Famille'),

    // ── ANIMAUX ──────────────────────────────────────────────────────────────
    BaouleWord(id: 'ani_01', baoule: 'Aloua', french: 'Chien', phonetic: 'a-loua', category: 'Animaux'),
    BaouleWord(id: 'ani_02', baoule: 'Gbanmlô', french: 'Lapin', phonetic: 'gban-mlô', category: 'Animaux'),
    BaouleWord(id: 'ani_03', baoule: 'Ahmoua / Djéloua', french: 'Chat', phonetic: 'ah-moua / djé-loua', category: 'Animaux'),
    BaouleWord(id: 'ani_04', baoule: "Oté kou'n", french: 'Margouillat', phonetic: "o-té kou-n", category: 'Animaux'),
    BaouleWord(id: 'ani_05', baoule: 'Clê', french: 'Grenouille', phonetic: 'clê', category: 'Animaux'),
    BaouleWord(id: 'ani_06', baoule: 'Wo', french: 'Serpent', phonetic: 'wo', category: 'Animaux'),
    BaouleWord(id: 'ani_07', baoule: 'Boua', french: 'Mouton', phonetic: 'boua', category: 'Animaux'),
    BaouleWord(id: 'ani_08', baoule: 'Nanni', french: 'Bœuf / Vache', phonetic: 'nan-ni', category: 'Animaux'),
    BaouleWord(id: 'ani_09', baoule: 'Boli', french: 'Cabri / Chèvre', phonetic: 'bo-li', category: 'Animaux'),
    BaouleWord(id: 'ani_10', baoule: 'Akôh', french: 'Poulet', phonetic: 'a-kôh', category: 'Animaux'),
    BaouleWord(id: 'ani_11', baoule: "Kô n'djê", french: 'Pintade', phonetic: "kô n-djê", category: 'Animaux'),
    BaouleWord(id: 'ani_12', baoule: 'Assoua / Côcôti', french: 'Porc', phonetic: 'as-soua / cô-cô-ti', category: 'Animaux'),
    BaouleWord(id: 'ani_13', baoule: 'Djué', french: 'Poisson', phonetic: 'djué', category: 'Animaux'),
    BaouleWord(id: 'ani_14', baoule: 'Ahôma / Zorgorda', french: 'Abeille', phonetic: 'a-hô-ma / zor-gor-da', category: 'Animaux'),
    BaouleWord(id: 'ani_15', baoule: 'Kpêma', french: 'Agouti', phonetic: 'kpê-ma', category: 'Animaux'),
    BaouleWord(id: 'ani_16', baoule: 'Wanzan ni', french: 'Gazelle', phonetic: 'wan-zan ni', category: 'Animaux'),
    BaouleWord(id: 'ani_17', baoule: 'Wêtrêwa / Ôtrêwa', french: 'Cafard', phonetic: 'wê-trê-wa / ô-trê-wa', category: 'Animaux'),
    BaouleWord(id: 'ani_18', baoule: 'Wanssien / Onssien', french: 'Mouche', phonetic: 'wan-ssien / on-ssien', category: 'Animaux'),
    BaouleWord(id: 'ani_19', baoule: 'Wintin ontin', french: 'Moustique', phonetic: 'win-tin on-tin', category: 'Animaux'),
    BaouleWord(id: 'ani_20', baoule: 'Anouman', french: 'Oiseau', phonetic: 'a-nou-man', category: 'Animaux'),
    BaouleWord(id: 'ani_21', baoule: 'Nani kpangô', french: 'Cheval', phonetic: 'na-ni kpan-gô', category: 'Animaux'),
    BaouleWord(id: 'ani_22', baoule: 'Akô', french: 'Coq', phonetic: 'a-kô', category: 'Animaux'),
    BaouleWord(id: 'ani_23', baoule: 'Bouké', french: 'Escargot', phonetic: 'bou-ké', category: 'Animaux'),
    BaouleWord(id: 'ani_24', baoule: 'Gloglo / Cloclo', french: 'Dindon', phonetic: 'glo-glo / clo-clo', category: 'Animaux'),

    // ── NOURRITURE ───────────────────────────────────────────────────────────
    BaouleWord(id: 'nou_01', baoule: 'Avié', french: 'Riz', phonetic: 'a-vié', category: 'Nourriture', exampleBaoule: 'Mi lê avié.', exampleFrench: 'J\'ai du riz.'),
    BaouleWord(id: 'nou_02', baoule: 'Drouvi', french: 'Huile', phonetic: 'drou-vi', category: 'Nourriture'),
    BaouleWord(id: 'nou_03', baoule: 'Manda aliê', french: 'Foutou banane', phonetic: 'man-da a-liê', category: 'Nourriture'),
    BaouleWord(id: 'nou_04', baoule: 'Douo aliê', french: 'Foutou igname', phonetic: 'dou-o a-liê', category: 'Nourriture'),
    BaouleWord(id: 'nou_05', baoule: 'Agba', french: 'Placali', phonetic: 'ag-ba', category: 'Nourriture'),
    BaouleWord(id: 'nou_06', baoule: 'Atchêkê', french: 'Attiéké', phonetic: 'at-chê-kê', category: 'Nourriture'),
    BaouleWord(id: 'nou_07', baoule: 'Manda', french: 'Banane', phonetic: 'man-da', category: 'Nourriture'),
    BaouleWord(id: 'nou_08', baoule: 'Lohmi', french: 'Orange', phonetic: 'loh-mi', category: 'Nourriture'),
    BaouleWord(id: 'nou_09', baoule: 'Tro', french: 'Sauce', phonetic: 'tro', category: 'Nourriture'),
    BaouleWord(id: 'nou_10', baoule: 'Djaba', french: 'Oignon', phonetic: 'dja-ba', category: 'Nourriture'),
    BaouleWord(id: 'nou_11', baoule: 'Tomati', french: 'Tomate', phonetic: 'to-ma-ti', category: 'Nourriture'),
    BaouleWord(id: 'nou_12', baoule: 'Niguéma', french: 'Aubergine', phonetic: 'ni-gué-ma', category: 'Nourriture'),
    BaouleWord(id: 'nou_13', baoule: 'Carrotti', french: 'Carotte', phonetic: 'car-rot-ti', category: 'Nourriture'),

    // ── ALIMENTS (ingrédients) ────────────────────────────────────────────────
    BaouleWord(id: 'ali_01', baoule: 'Djué', french: 'Poisson (aliment)', phonetic: 'djué', category: 'Aliments'),
    BaouleWord(id: 'ali_02', baoule: 'Clésoua', french: 'Œuf', phonetic: 'clé-soua', category: 'Aliments'),
    BaouleWord(id: 'ali_03', baoule: 'Bouké', french: 'Escargot (aliment)', phonetic: 'bou-ké', category: 'Aliments'),
    BaouleWord(id: 'ali_04', baoule: 'Nin', french: 'Viande', phonetic: 'nin', category: 'Aliments'),
    BaouleWord(id: 'ali_05', baoule: 'Blo nin', french: 'Viande de brousse', phonetic: 'blo nin', category: 'Aliments'),
    BaouleWord(id: 'ali_06', baoule: 'Aé', french: 'Graine de palmier', phonetic: 'a-é', category: 'Aliments'),
    BaouleWord(id: 'ali_07', baoule: 'Tropko / Niguem', french: 'Aubergine locale', phonetic: 'trop-ko / ni-guem', category: 'Aliments'),
    BaouleWord(id: 'ali_08', baoule: 'Gbôlou / Djoumgblé', french: 'Gombo', phonetic: 'gbô-lou / djoum-gblé', category: 'Aliments'),
    BaouleWord(id: 'ali_09', baoule: "N'gateh", french: 'Arachide', phonetic: "n-ga-teh", category: 'Aliments'),
    BaouleWord(id: 'ali_10', baoule: 'Mankou', french: 'Piment', phonetic: 'man-kou', category: 'Aliments'),
    BaouleWord(id: 'ali_11', baoule: 'Djaba', french: 'Oignon', phonetic: 'dja-ba', category: 'Aliments'),
    BaouleWord(id: 'ali_12', baoule: 'Tomati', french: 'Tomate', phonetic: 'to-ma-ti', category: 'Aliments'),

    // ── USTENSILES ───────────────────────────────────────────────────────────
    BaouleWord(id: 'ust_01', baoule: "N'zué", french: 'Eau', phonetic: "n-zué", category: 'Ustensiles'),
    BaouleWord(id: 'ust_02', baoule: 'Sanmlan', french: 'Savon', phonetic: 'san-mlan', category: 'Ustensiles'),
    BaouleWord(id: 'ust_03', baoule: 'Wousinou', french: 'Serviette', phonetic: 'wou-si-nou', category: 'Ustensiles'),
    BaouleWord(id: 'ust_04', baoule: 'Mlin', french: 'Éponge', phonetic: 'mlin', category: 'Ustensiles'),
    BaouleWord(id: 'ust_05', baoule: 'Blale mlin', french: 'Éponge en fer', phonetic: 'bla-le mlin', category: 'Ustensiles'),
    BaouleWord(id: 'ust_06', baoule: 'Plô a ka', french: 'Bois de placali', phonetic: 'plô a ka', category: 'Ustensiles'),
    BaouleWord(id: 'ust_07', baoule: 'Sê', french: 'Marmite', phonetic: 'sê', category: 'Ustensiles'),

    // ── TRANSPORT ────────────────────────────────────────────────────────────
    BaouleWord(id: 'tra_01', baoule: 'Loto / Tomobi', french: 'Voiture', phonetic: 'lo-to / to-mo-bi', category: 'Transport'),
    BaouleWord(id: 'tra_02', baoule: 'Allié', french: 'Train', phonetic: 'al-lié', category: 'Transport'),
    BaouleWord(id: 'tra_03', baoule: 'Alapla', french: 'Avion', phonetic: 'a-la-pla', category: 'Transport'),
    BaouleWord(id: 'tra_04', baoule: 'Pkangôh', french: 'Vélo', phonetic: 'p-kan-gôh', category: 'Transport'),
    BaouleWord(id: 'tra_05', baoule: 'Mobilèti', french: 'Moto', phonetic: 'mo-bi-lè-ti', category: 'Transport'),
    BaouleWord(id: 'tra_06', baoule: 'Méli', french: 'Bateau', phonetic: 'mé-li', category: 'Transport'),

    // ── ARGENT ───────────────────────────────────────────────────────────────
    BaouleWord(id: 'arg_01', baoule: "Ba blou kou'n", french: '5 francs CFA', phonetic: "ba blou kou-n", category: 'Argent'),
    BaouleWord(id: 'arg_02', baoule: "Ba blou n'gnon", french: '10 francs CFA', phonetic: "ba blou n-gnon", category: 'Argent'),
    BaouleWord(id: 'arg_03', baoule: "Pônou kou'n", french: '25 francs CFA', phonetic: "pô-nou kou-n", category: 'Argent'),
    BaouleWord(id: 'arg_04', baoule: "Pôni n'gnon", french: '50 francs CFA', phonetic: "pô-ni n-gnon", category: 'Argent'),
    BaouleWord(id: 'arg_05', baoule: "Pô n'nan", french: '100 francs CFA', phonetic: "pô n-nan", category: 'Argent'),
    BaouleWord(id: 'arg_06', baoule: 'Pô mortchouê', french: '200 francs CFA', phonetic: 'pô mort-chouê', category: 'Argent'),
    BaouleWord(id: 'arg_07', baoule: 'Pônan ablahoum', french: '500 francs CFA', phonetic: 'pô-nan a-bla-houm', category: 'Argent'),
    BaouleWord(id: 'arg_08', baoule: "Koto kou'n kou", french: '1 000 francs CFA', phonetic: "ko-to kou-n kou", category: 'Argent'),
    BaouleWord(id: 'arg_09', baoule: "Koto kou'n n'nouhn", french: '5 000 francs CFA', phonetic: "ko-to kou-n n-nouhn", category: 'Argent'),
    BaouleWord(id: 'arg_10', baoule: "Koto kou'n blou", french: '10 000 francs CFA', phonetic: "ko-to kou-n blou", category: 'Argent'),
    BaouleWord(id: 'arg_11', baoule: "Koto kou'n yah", french: '100 000 francs CFA', phonetic: "ko-to kou-n yah", category: 'Argent'),
    BaouleWord(id: 'arg_12', baoule: 'Akpingbin / Akpi', french: '1 000 000 francs CFA', phonetic: 'ak-ping-bin / ak-pi', category: 'Argent'),

    // ── JOURS DE LA SEMAINE ──────────────────────────────────────────────────
    BaouleWord(id: 'jou_01', baoule: 'Kissié', french: 'Lundi', phonetic: 'kis-sié', category: 'Jours'),
    BaouleWord(id: 'jou_02', baoule: 'Djôlê', french: 'Mardi', phonetic: 'djô-lê', category: 'Jours'),
    BaouleWord(id: 'jou_03', baoule: 'Mlan', french: 'Mercredi', phonetic: 'mlan', category: 'Jours'),
    BaouleWord(id: 'jou_04', baoule: 'Wé', french: 'Jeudi', phonetic: 'wé', category: 'Jours'),
    BaouleWord(id: 'jou_05', baoule: 'Ya', french: 'Vendredi', phonetic: 'ya', category: 'Jours'),
    BaouleWord(id: 'jou_06', baoule: 'Foué', french: 'Samedi', phonetic: 'foué', category: 'Jours'),
    BaouleWord(id: 'jou_07', baoule: 'Monnin', french: 'Dimanche', phonetic: 'mon-nin', category: 'Jours'),

    // ── CORPS HUMAIN ─────────────────────────────────────────────────────────
    BaouleWord(id: 'cor_01', baoule: 'Tii / Tré', french: 'Tête', phonetic: 'tii / tré', category: 'Corps'),
    BaouleWord(id: 'cor_02', baoule: 'Ima', french: 'Œil', phonetic: 'i-ma', category: 'Corps'),
    BaouleWord(id: 'cor_03', baoule: 'Nouan', french: 'Bouche', phonetic: 'nouan', category: 'Corps'),
    BaouleWord(id: 'cor_04', baoule: 'Soukpô', french: 'Oreille', phonetic: 'souk-pô', category: 'Corps'),
    BaouleWord(id: 'cor_05', baoule: 'Boué', french: 'Nez', phonetic: 'boué', category: 'Corps'),
    BaouleWord(id: 'cor_06', baoule: 'Saa', french: 'Bras / Main', phonetic: 'saa', category: 'Corps'),
    BaouleWord(id: 'cor_07', baoule: 'Djaa', french: 'Jambe / Pied', phonetic: 'djaa', category: 'Corps'),
    BaouleWord(id: 'cor_08', baoule: 'Kômii', french: 'Cou', phonetic: 'kô-mii', category: 'Corps'),
    BaouleWord(id: 'cor_09', baoule: 'Kotoua', french: 'Nombril', phonetic: 'ko-toua', category: 'Corps'),
    BaouleWord(id: 'cor_10', baoule: 'Tafimin', french: 'Langue', phonetic: 'ta-fi-min', category: 'Corps'),
    BaouleWord(id: 'cor_11', baoule: "Ouh n'flin", french: 'Sein', phonetic: "ouh n-flin", category: 'Corps'),
    BaouleWord(id: 'cor_12', baoule: "Klou'n", french: 'Ventre', phonetic: "klou-n", category: 'Corps'),
    BaouleWord(id: 'cor_13', baoule: 'Bodrai / Bo', french: 'Fesse', phonetic: 'bo-drai / bo', category: 'Corps'),
    BaouleWord(id: 'cor_14', baoule: 'Sama', french: 'Doigt', phonetic: 'sa-ma', category: 'Corps'),
    BaouleWord(id: 'cor_15', baoule: 'Ahodjé', french: 'Menton', phonetic: 'a-ho-djé', category: 'Corps'),
    BaouleWord(id: 'cor_16', baoule: 'Djama', french: 'Orteils', phonetic: 'dja-ma', category: 'Corps'),
    BaouleWord(id: 'cor_17', baoule: 'Timouin', french: 'Cheveux', phonetic: 'ti-mouin', category: 'Corps'),
    BaouleWord(id: 'cor_18', baoule: "N'gban", french: 'Front', phonetic: "n-gban", category: 'Corps'),
    BaouleWord(id: 'cor_19', baoule: 'Vii', french: 'Dos', phonetic: 'vii', category: 'Corps'),
    BaouleWord(id: 'cor_20', baoule: 'Wati', french: 'Épaule', phonetic: 'wa-ti', category: 'Corps'),
    BaouleWord(id: 'cor_21', baoule: 'Sôwa', french: 'Cuisse', phonetic: 'sô-wa', category: 'Corps'),
    BaouleWord(id: 'cor_22', baoule: 'Wéh', french: 'Poitrine', phonetic: 'wéh', category: 'Corps'),

    // ── VERBES COURANTS ──────────────────────────────────────────────────────
    BaouleWord(id: 'ver_01', baoule: 'Ko', french: 'Aller', phonetic: 'ko', category: 'Verbes', exampleBaoule: 'Mɛ ko sukuu.', exampleFrench: 'Je vais à l\'école.'),
    BaouleWord(id: 'ver_02', baoule: 'Ba', french: 'Venir', phonetic: 'ba', category: 'Verbes'),
    BaouleWord(id: 'ver_03', baoule: 'Di', french: 'Manger', phonetic: 'di', category: 'Verbes'),
    BaouleWord(id: 'ver_04', baoule: 'Nom', french: 'Boire', phonetic: 'nom', category: 'Verbes'),
    BaouleWord(id: 'ver_05', baoule: 'Da', french: 'Dormir', phonetic: 'da', category: 'Verbes'),
    BaouleWord(id: 'ver_06', baoule: 'Hunu', french: 'Voir', phonetic: 'hu-nu', category: 'Verbes'),
    BaouleWord(id: 'ver_07', baoule: 'Tie', french: 'Écouter', phonetic: 'tie', category: 'Verbes'),
    BaouleWord(id: 'ver_08', baoule: 'Kyerɛ', french: 'Enseigner / Montrer', phonetic: 'kye-rɛ', category: 'Verbes'),
    BaouleWord(id: 'ver_09', baoule: 'Pɛ', french: 'Aimer / Vouloir', phonetic: 'pɛ', category: 'Verbes'),
    BaouleWord(id: 'ver_10', baoule: 'Gyina', french: 'Se lever / Rester', phonetic: 'gyi-na', category: 'Verbes'),
    BaouleWord(id: 'ver_11', baoule: 'Teɛ', french: 'S\'asseoir', phonetic: 'te-ɛ', category: 'Verbes'),
    BaouleWord(id: 'ver_12', baoule: 'Sua', french: 'Apprendre', phonetic: 'sua', category: 'Verbes'),

    // ── VERBE AVOIR ──────────────────────────────────────────────────────────
    BaouleWord(id: 'avr_01', baoule: 'Mi lê', french: 'J\'ai', phonetic: 'mi lê', category: 'Avoir', exampleBaoule: 'Mi lê avié.', exampleFrench: 'J\'ai du riz.'),
    BaouleWord(id: 'avr_02', baoule: 'Ah lê', french: 'Tu as', phonetic: 'ah lê', category: 'Avoir'),
    BaouleWord(id: 'avr_03', baoule: 'Ô lê', french: 'Il / Elle a', phonetic: 'ô lê', category: 'Avoir'),
    BaouleWord(id: 'avr_04', baoule: 'Éh lê', french: 'Nous avons', phonetic: 'éh lê', category: 'Avoir'),
    BaouleWord(id: 'avr_05', baoule: 'Bé lê', french: 'Vous avez', phonetic: 'bé lê', category: 'Avoir'),
    BaouleWord(id: 'avr_06', baoule: 'Be lê', french: 'Ils / Elles ont', phonetic: 'be lê', category: 'Avoir'),

    // ── VERBE ÊTRE ───────────────────────────────────────────────────────────
    BaouleWord(id: 'etr_01', baoule: 'Mi ti', french: 'Je suis', phonetic: 'mi ti', category: 'Être', exampleBaoule: 'Mi ti obia.', exampleFrench: 'Je suis un enfant.'),
    BaouleWord(id: 'etr_02', baoule: 'Ah ti', french: 'Tu es', phonetic: 'ah ti', category: 'Être'),
    BaouleWord(id: 'etr_03', baoule: 'Ô ti', french: 'Il / Elle est', phonetic: 'ô ti', category: 'Être'),
    BaouleWord(id: 'etr_04', baoule: 'Éh ti', french: 'Nous sommes', phonetic: 'éh ti', category: 'Être'),
    BaouleWord(id: 'etr_05', baoule: 'Bé ti', french: 'Vous êtes', phonetic: 'bé ti', category: 'Être'),
    BaouleWord(id: 'etr_06', baoule: 'Be ti', french: 'Ils / Elles sont', phonetic: 'be ti', category: 'Être'),

    // ── LIEUX ────────────────────────────────────────────────────────────────
    BaouleWord(id: 'lie_01', baoule: 'Fi', french: 'Maison', phonetic: 'fi', category: 'Lieux'),
    BaouleWord(id: 'lie_02', baoule: 'Sukuu', french: 'École', phonetic: 'su-kuu', category: 'Lieux'),
    BaouleWord(id: 'lie_03', baoule: 'Asɔre', french: 'Église / Temple', phonetic: 'a-sɔ-re', category: 'Lieux'),
    BaouleWord(id: 'lie_04', baoule: 'Dwam', french: 'Marché', phonetic: 'dwam', category: 'Lieux'),
    BaouleWord(id: 'lie_05', baoule: 'Kurow', french: 'Ville / Village', phonetic: 'ku-row', category: 'Lieux'),
    BaouleWord(id: 'lie_06', baoule: 'Kwan', french: 'Route / Chemin', phonetic: 'kwan', category: 'Lieux'),

    // ── NATURE ───────────────────────────────────────────────────────────────
    BaouleWord(id: 'nat_01', baoule: 'Awia', french: 'Soleil', phonetic: 'a-wia', category: 'Nature'),
    BaouleWord(id: 'nat_02', baoule: 'Osram', french: 'Lune', phonetic: 'o-sram', category: 'Nature'),
    BaouleWord(id: 'nat_03', baoule: 'Nsoromma', french: 'Étoile', phonetic: 'n-so-rom-ma', category: 'Nature'),
    BaouleWord(id: 'nat_04', baoule: 'Ogya', french: 'Feu', phonetic: 'o-gya', category: 'Nature'),
    BaouleWord(id: 'nat_05', baoule: 'Nsuo', french: 'Rivière', phonetic: 'n-suo', category: 'Nature'),
    BaouleWord(id: 'nat_06', baoule: 'Ewiem', french: 'Ciel', phonetic: 'e-wiem', category: 'Nature'),
    BaouleWord(id: 'nat_07', baoule: 'Asase', french: 'Terre / Sol', phonetic: 'a-sa-se', category: 'Nature'),
    BaouleWord(id: 'nat_08', baoule: 'Ɔhaw', french: 'Pluie', phonetic: 'ɔ-haw', category: 'Nature'),
  ];

  // ─── MODULES DE LEÇONS ───────────────────────────────────────────────────────
  static List<LessonModule> get lessons => [
    LessonModule(
      id: 'les_sal', title: 'Salutations', emoji: '👋',
      description: 'Apprenez à saluer et vous présenter en Baoulé',
      category: 'Salutations', xpReward: 50, difficulty: 'Débutant',
      words: dictionary.where((w) => w.category == 'Salutations').toList(),
    ),
    LessonModule(
      id: 'les_nb', title: 'Les Nombres', emoji: '🔢',
      description: 'Comptez de 1 à 1000 en Baoulé',
      category: 'Nombres', xpReward: 60, difficulty: 'Débutant',
      words: dictionary.where((w) => w.category == 'Nombres').toList(),
    ),
    LessonModule(
      id: 'les_col', title: 'Les Couleurs', emoji: '🎨',
      description: 'Découvrez les couleurs en Baoulé',
      category: 'Couleurs', xpReward: 50, difficulty: 'Débutant',
      words: dictionary.where((w) => w.category == 'Couleurs').toList(),
    ),
    LessonModule(
      id: 'les_fam', title: 'La Famille', emoji: '👨‍👩‍👧‍👦',
      description: 'Les membres de la famille en Baoulé',
      category: 'Famille', xpReward: 70, difficulty: 'Débutant',
      words: dictionary.where((w) => w.category == 'Famille').toList(),
    ),
    LessonModule(
      id: 'les_ani', title: 'Les Animaux', emoji: '🦁',
      description: 'Les animaux en Baoulé',
      category: 'Animaux', xpReward: 70, difficulty: 'Intermédiaire',
      words: dictionary.where((w) => w.category == 'Animaux').toList(),
    ),
    LessonModule(
      id: 'les_nou', title: 'Nourriture & Cuisine', emoji: '🍽️',
      description: 'Les plats et boissons en Baoulé',
      category: 'Nourriture', xpReward: 70, difficulty: 'Intermédiaire',
      words: dictionary.where((w) => w.category == 'Nourriture').toList(),
    ),
    LessonModule(
      id: 'les_ali', title: 'Ingrédients & Aliments', emoji: '🥗',
      description: 'Les ingrédients locaux en Baoulé',
      category: 'Aliments', xpReward: 70, difficulty: 'Intermédiaire',
      words: dictionary.where((w) => w.category == 'Aliments').toList(),
    ),
    LessonModule(
      id: 'les_ust', title: 'Ustensiles & Cuisine', emoji: '🍳',
      description: 'Les ustensiles du quotidien en Baoulé',
      category: 'Ustensiles', xpReward: 60, difficulty: 'Débutant',
      words: dictionary.where((w) => w.category == 'Ustensiles').toList(),
    ),
    LessonModule(
      id: 'les_tra', title: 'Les Transports', emoji: '🚗',
      description: 'Les moyens de transport en Baoulé',
      category: 'Transport', xpReward: 60, difficulty: 'Débutant',
      words: dictionary.where((w) => w.category == 'Transport').toList(),
    ),
    LessonModule(
      id: 'les_arg', title: "L'Argent", emoji: '💰',
      description: 'Les valeurs monétaires en Baoulé (CFA)',
      category: 'Argent', xpReward: 80, difficulty: 'Intermédiaire',
      words: dictionary.where((w) => w.category == 'Argent').toList(),
    ),
    LessonModule(
      id: 'les_jou', title: 'Jours de la semaine', emoji: '📅',
      description: 'Les 7 jours de la semaine en Baoulé',
      category: 'Jours', xpReward: 50, difficulty: 'Débutant',
      words: dictionary.where((w) => w.category == 'Jours').toList(),
    ),
    LessonModule(
      id: 'les_cor', title: 'Le Corps Humain', emoji: '🧠',
      description: 'Les parties du corps en Baoulé',
      category: 'Corps', xpReward: 80, difficulty: 'Intermédiaire',
      words: dictionary.where((w) => w.category == 'Corps').toList(),
    ),
    LessonModule(
      id: 'les_ver', title: 'Verbes Courants', emoji: '🏃',
      description: 'Les verbes essentiels pour communiquer',
      category: 'Verbes', xpReward: 100, difficulty: 'Avancé',
      words: dictionary.where((w) => w.category == 'Verbes').toList(),
    ),
    LessonModule(
      id: 'les_avr', title: 'Verbe Avoir', emoji: '✋',
      description: 'La conjugaison du verbe avoir en Baoulé',
      category: 'Avoir', xpReward: 80, difficulty: 'Intermédiaire',
      words: dictionary.where((w) => w.category == 'Avoir').toList(),
    ),
    LessonModule(
      id: 'les_etr', title: 'Verbe Être', emoji: '🙋',
      description: 'La conjugaison du verbe être en Baoulé',
      category: 'Être', xpReward: 80, difficulty: 'Intermédiaire',
      words: dictionary.where((w) => w.category == 'Être').toList(),
    ),
    LessonModule(
      id: 'les_nat', title: 'La Nature', emoji: '🌿',
      description: 'Le monde naturel en Baoulé',
      category: 'Nature', xpReward: 80, difficulty: 'Intermédiaire',
      words: dictionary.where((w) => w.category == 'Nature').toList(),
    ),
    LessonModule(
      id: 'les_lie', title: 'Les Lieux', emoji: '🏠',
      description: 'Les lieux du quotidien en Baoulé',
      category: 'Lieux', xpReward: 60, difficulty: 'Débutant',
      words: dictionary.where((w) => w.category == 'Lieux').toList(),
    ),
  ];

  // ─── QUESTIONS DE QUIZ ───────────────────────────────────────────────────────
  static const List<QuizQuestion> quizQuestions = [
    QuizQuestion(id: 'q01', category: 'Salutations', type: 'baoule_to_french',
      question: 'Que signifie "Mô" en français ?',
      options: ['Au revoir', 'Bonjour', 'Merci', 'S\'il te plaît'],
      correctIndex: 1, explanation: '"Mô" est la salutation du matin en Baoulé.'),
    QuizQuestion(id: 'q02', category: 'Salutations', type: 'french_to_baoule',
      question: 'Comment dit-on "Merci" en Baoulé ?',
      options: ['Dabi', 'Ɔhɔ', 'Akouakouɛ', 'Mɛsrɛw'],
      correctIndex: 2, explanation: '"Akouakouɛ" signifie merci. Ajoutez "paa" pour "merci beaucoup".'),
    QuizQuestion(id: 'q03', category: 'Salutations', type: 'baoule_to_french',
      question: 'Que signifie "Dabi" ?',
      options: ['Oui', 'Non', 'Peut-être', 'Bonjour'],
      correctIndex: 1, explanation: '"Dabi" signifie non. "Ɔhɔ" signifie oui.'),
    QuizQuestion(id: 'q04', category: 'Nombres', type: 'baoule_to_french',
      question: 'Quel nombre représente "N\'nouh" ?',
      options: ['3', '4', '5', '6'],
      correctIndex: 2, explanation: '"N\'nouh" signifie cinq (5) en Baoulé.'),
    QuizQuestion(id: 'q05', category: 'Nombres', type: 'french_to_baoule',
      question: 'Comment dit-on "Dix" en Baoulé ?',
      options: ['Konh', 'Blouh', 'N\'soh', 'N\'nanh'],
      correctIndex: 1, explanation: '"Blouh" signifie dix (10). Onze se dit "Blouh-ni-konh".'),
    QuizQuestion(id: 'q06', category: 'Famille', type: 'baoule_to_french',
      question: 'Que signifie "Baba" ?',
      options: ['Maman', 'Frère', 'Papa', 'Grand-père'],
      correctIndex: 2, explanation: '"Baba" ou "Si" signifie papa. "Ahoule Nien" signifie maman.'),
    QuizQuestion(id: 'q07', category: 'Famille', type: 'french_to_baoule',
      question: 'Comment dit-on "Épouse" en Baoulé ?',
      options: ['Soman', 'Yih', 'Sima', 'Nannan bla'],
      correctIndex: 1, explanation: '"Yih" signifie épouse. "Wouh\'n" signifie mari.'),
    QuizQuestion(id: 'q08', category: 'Animaux', type: 'baoule_to_french',
      question: 'Que signifie "Aloua" ?',
      options: ['Chat', 'Cheval', 'Chien', 'Mouton'],
      correctIndex: 2, explanation: '"Aloua" signifie chien. "Ahmoua" ou "Djéloua" signifie chat.'),
    QuizQuestion(id: 'q09', category: 'Animaux', type: 'french_to_baoule',
      question: 'Comment dit-on "Serpent" en Baoulé ?',
      options: ['Boli', 'Boua', 'Clê', 'Wo'],
      correctIndex: 3, explanation: '"Wo" signifie serpent. "Clê" signifie grenouille.'),
    QuizQuestion(id: 'q10', category: 'Couleurs', type: 'french_to_baoule',
      question: 'Comment dit-on "Blanc" en Baoulé ?',
      options: ['Blé', 'Ôclouê', 'Oufoué', 'Kôklè'],
      correctIndex: 2, explanation: '"Oufoué" signifie blanc.'),
    QuizQuestion(id: 'q11', category: 'Couleurs', type: 'french_to_baoule',
      question: 'Quel mot désigne le rouge ou le jaune en Baoulé ?',
      options: ['Blé', 'Oufoué', 'Ôclouê / Kôklè', 'Mlin'],
      correctIndex: 2, explanation: '"Ôclouê" ou "Kôklè" désigne les couleurs chaudes : rouge, jaune, rose, orange.'),
    QuizQuestion(id: 'q12', category: 'Nourriture', type: 'french_to_baoule',
      question: 'Comment dit-on "Riz" en Baoulé ?',
      options: ['Manda', 'Avié', 'Agba', 'Drouvi'],
      correctIndex: 1, explanation: '"Avié" signifie riz, aliment de base en Côte d\'Ivoire.'),
    QuizQuestion(id: 'q13', category: 'Nourriture', type: 'baoule_to_french',
      question: 'Que signifie "Atchêkê" ?',
      options: ['Foutou', 'Placali', 'Attiéké', 'Sauce'],
      correctIndex: 2, explanation: '"Atchêkê" est le mot Baoulé pour l\'attiéké, semoule de manioc.'),
    QuizQuestion(id: 'q14', category: 'Corps', type: 'baoule_to_french',
      question: 'Que signifie "Ima" ?',
      options: ['Main', 'Pied', 'Tête', 'Œil'],
      correctIndex: 3, explanation: '"Ima" signifie œil. "Tii" signifie tête.'),
    QuizQuestion(id: 'q15', category: 'Corps', type: 'french_to_baoule',
      question: 'Comment dit-on "Oreille" en Baoulé ?',
      options: ['Boué', 'Ima', 'Soukpô', 'Nouan'],
      correctIndex: 2, explanation: '"Soukpô" signifie oreille. "Boué" signifie nez, "Nouan" signifie bouche.'),
    QuizQuestion(id: 'q16', category: 'Verbes', type: 'baoule_to_french',
      question: 'Que signifie "Ko" ?',
      options: ['Venir', 'Manger', 'Dormir', 'Aller'],
      correctIndex: 3, explanation: '"Ko" signifie aller. "Ba" signifie venir.'),
    QuizQuestion(id: 'q17', category: 'Verbes', type: 'french_to_baoule',
      question: 'Comment dit-on "Apprendre" en Baoulé ?',
      options: ['Kyerɛ', 'Tie', 'Sua', 'Hunu'],
      correctIndex: 2, explanation: '"Sua" signifie apprendre. "Kyerɛ" signifie enseigner.'),
    QuizQuestion(id: 'q18', category: 'Nature', type: 'baoule_to_french',
      question: 'Que signifie "Awia" ?',
      options: ['Lune', 'Étoile', 'Soleil', 'Pluie'],
      correctIndex: 2, explanation: '"Awia" signifie soleil. "Osram" signifie lune.'),
    QuizQuestion(id: 'q19', category: 'Salutations', type: 'baoule_to_french',
      question: 'Comment dit-on "Je vais bien" en Baoulé ?',
      options: ['Mɛ pɛ wo', 'Mɛ ho yɛ', 'Da yɛ', 'Mô'],
      correctIndex: 1, explanation: '"Mɛ ho yɛ" signifie je vais bien.'),
    QuizQuestion(id: 'q20', category: 'Nombres', type: 'french_to_baoule',
      question: 'Comment dit-on "Vingt" en Baoulé ?',
      options: ['Ablasanh', 'Ablahah', 'Ablenouh', 'Blouh'],
      correctIndex: 1, explanation: '"Ablahah" signifie vingt (20). "Ablasanh" = 30, "Ablenouh" = 50.'),
    QuizQuestion(id: 'q21', category: 'Transport', type: 'french_to_baoule',
      question: 'Comment dit-on "Voiture" en Baoulé ?',
      options: ['Méli', 'Alapla', 'Loto / Tomobi', 'Allié'],
      correctIndex: 2, explanation: '"Loto" ou "Tomobi" signifie voiture. "Alapla" = avion, "Méli" = bateau.'),
    QuizQuestion(id: 'q22', category: 'Jours', type: 'french_to_baoule',
      question: 'Comment dit-on "Vendredi" en Baoulé ?',
      options: ['Mlan', 'Wé', 'Ya', 'Foué'],
      correctIndex: 2, explanation: '"Ya" signifie vendredi. "Mlan" = mercredi, "Wé" = jeudi, "Foué" = samedi.'),
    QuizQuestion(id: 'q23', category: 'Avoir', type: 'baoule_to_french',
      question: 'Que signifie "Mi lê" ?',
      options: ['Tu as', 'Il a', 'J\'ai', 'Nous avons'],
      correctIndex: 2, explanation: '"Mi lê" signifie j\'ai. Exemple : "Mi lê avié" = J\'ai du riz.'),
    QuizQuestion(id: 'q24', category: 'Être', type: 'baoule_to_french',
      question: 'Que signifie "Ô ti" ?',
      options: ['Je suis', 'Tu es', 'Il / Elle est', 'Nous sommes'],
      correctIndex: 2, explanation: '"Ô ti" signifie il/elle est. "Mi ti" = je suis, "Ah ti" = tu es.'),
    QuizQuestion(id: 'q25', category: 'Aliments', type: 'french_to_baoule',
      question: 'Comment dit-on "Piment" en Baoulé ?',
      options: ['Djaba', 'Mankou', 'N\'gateh', 'Tomati'],
      correctIndex: 1, explanation: '"Mankou" signifie piment. "Djaba" = oignon, "N\'gateh" = arachide.'),
  ];

  // ─── CHATBOT RESPONSES ───────────────────────────────────────────────────────
  static Map<String, List<String>> chatbotResponses = {
    'bonjour': [
      'Mô ! Bienvenue dans notre conversation en Baoulé ! 👋\nMô signifie bonjour. Comment puis-je vous aider ?',
      'Mô ! Je suis KAN, votre assistant pour apprendre le Baoulé. Posez-moi des questions !',
    ],
    'merci': [
      'Akouakouɛ ! En Baoulé, on dit "Akouakouɛ paa" pour "merci beaucoup" 😊',
      'De rien ! En Baoulé vous pouvez dire "Akouakouɛ" pour exprimer votre gratitude.',
    ],
    'comment': [
      'Pour demander "comment allez-vous ?" en Baoulé, dites : "Wo ho te sɛn ?"\nLa réponse est : "Mɛ ho yɛ" (Je vais bien)',
    ],
    'nombre': [
      'Les nombres en Baoulé :\n1 = Konh\n2 = N\'gnonh\n3 = N\'sanh\n4 = N\'nanh\n5 = N\'nouh\n6 = Nsihinh\n7 = N\'soh\n8 = M\'tchouêh\n9 = N\'glouhan\n10 = Blouh\n20 = Ablahah\n100 = Yah-konh\n1000 = Akpi',
      'Pour compter en Baoulé : Konh, N\'gnonh, N\'sanh, N\'nanh, N\'nouh... Voulez-vous pratiquer ?',
    ],
    'famille': [
      'La famille en Baoulé :\n👨 Papa = Baba / Si\n👩 Maman = Ahoule Nien\n👴 Grand-père = Nannan yassoi\n👵 Grand-mère = Nannan bla\n💑 Mari = Wouh\'n | Épouse = Yih',
    ],
    'couleur': [
      'Les couleurs en Baoulé :\n🔴 Rouge/Jaune = Ôclouê / Kôklè\n⚪ Blanc = Oufoué\n⚫ Noir/Vert/Bleu = Blé (selon le contexte)',
    ],
    'animal': [
      'Les animaux en Baoulé :\n🐕 Chien = Aloua\n🐈 Chat = Ahmoua\n🐍 Serpent = Wo\n🐓 Poulet = Akôh\n🐠 Poisson = Djué\n🐘 Éléphant = Esono',
    ],
    'nourriture': [
      'La nourriture en Baoulé :\n🍚 Riz = Avié\n🍌 Banane = Manda\n🥘 Sauce = Tro\n🫙 Foutou banane = Manda aliê\n🌽 Attiéké = Atchêkê',
    ],
    'transport': [
      'Les transports en Baoulé :\n🚗 Voiture = Loto / Tomobi\n✈️ Avion = Alapla\n🚢 Bateau = Méli\n🏍️ Moto = Mobilèti\n🚲 Vélo = Pkangôh',
    ],
    'argent': [
      'L\'argent en Baoulé :\n💵 100f = Pô n\'nan\n💵 500f = Pônan ablahoum\n💵 1000f = Koto kou\'n kou\n💵 5000f = Koto kou\'n n\'nouhn\n💵 1 million = Akpingbin',
    ],
    'jour': [
      'Les jours de la semaine :\n📅 Lundi = Kissié\nMardi = Djôlê\nMercredi = Mlan\nJeudi = Wé\nVendredi = Ya\nSamedi = Foué\nDimanche = Monnin',
    ],
    'avoir': [
      'Verbe avoir en Baoulé :\nJ\'ai = Mi lê\nTu as = Ah lê\nIl/Elle a = Ô lê\nNous avons = Éh lê\nVous avez = Bé lê\nIls/Elles ont = Be lê',
    ],
    'être': [
      'Verbe être en Baoulé :\nJe suis = Mi ti\nTu es = Ah ti\nIl/Elle est = Ô ti\nNous sommes = Éh ti\nVous êtes = Bé ti\nIls/Elles sont = Be ti',
    ],
    'corps': [
      'Le corps humain en Baoulé :\n👁️ Œil = Ima\n👃 Nez = Boué\n👄 Bouche = Nouan\n👂 Oreille = Soukpô\n💪 Bras = Saa\n🦵 Jambe = Djaa\n🧠 Tête = Tii',
    ],
    'eau': [
      '"Eau" se dit "N\'zué" en Baoulé.',
    ],
    'aide': [
      'Je peux vous aider à apprendre le Baoulé ! Posez des questions sur :\n• Les salutations\n• Les nombres (1 à 1000)\n• La famille\n• Les couleurs\n• Les animaux\n• La nourriture\n• Les transports\n• L\'argent (CFA)\n• Les jours de la semaine\n• Le corps humain\n• Les verbes avoir & être',
    ],
    'oui': ['En Baoulé, "oui" se dit "Ɔhɔ" et "non" se dit "Dabi". Simple, non ? 😄'],
    'non': ['En Baoulé, "non" se dit "Dabi" et "oui" se dit "Ɔhɔ".'],
    'soleil': ['"Soleil" se dit "Awia" en Baoulé. "Lune" = Osram, "Étoile" = Nsoromma ✨'],
    'école': ['"École" se dit "Sukuu" en Baoulé. "Je vais à l\'école" = "Mɛ ko sukuu"'],
    'maison': ['"Maison" se dit "Fi" en Baoulé.'],
    'default': [
      'Je ne suis pas sûr de comprendre. Essayez de demander sur : les salutations, nombres, famille, couleurs, animaux, nourriture, transports ou jours de la semaine.',
      'Intéressant ! Pourriez-vous reformuler ? Je peux traduire des mots du français au Baoulé.',
      'Hmm, essayez de taper "aide" pour voir tout ce que je peux faire pour vous !',
    ],
  };

  static String getChatbotResponse(String input) {
    final lower = input.toLowerCase();
    for (final key in chatbotResponses.keys) {
      if (key != 'default' && lower.contains(key)) {
        final responses = chatbotResponses[key]!;
        return responses[DateTime.now().second % responses.length];
      }
    }
    for (final word in dictionary) {
      if (lower.contains(word.french.toLowerCase())) {
        return '"${word.french}" se dit "${word.baoule}" en Baoulé.\nPrononciation : [${word.phonetic}]'
            '${word.exampleFrench != null ? '\n\nExemple : ${word.exampleBaoule}\n→ ${word.exampleFrench}' : ''}';
      }
    }
    final defaults = chatbotResponses['default']!;
    return defaults[DateTime.now().millisecond % defaults.length];
  }

  // Words for games (short, simple words)
  static List<BaouleWord> get gameWords => dictionary
      .where((w) => w.baoule.length <= 8 && !w.baoule.contains(' '))
      .take(30)
      .toList();

  // Words for word search (Latin letters only, no spaces)
  static List<String> get wordSearchWords => [
    'MO', 'TII', 'SAA', 'DJAA', 'BOUE', 'NOUAN', 'WO', 'MLAN', 'YA',
    'KONH', 'BLOUH', 'FI', 'KO', 'BA', 'DI', 'DA', 'IMA', 'BOUA',
    'BOLI', 'AVIE', 'TRO', 'MANDA', 'DJUE', 'AKOH', 'SIMA', 'YIH',
  ];
}
