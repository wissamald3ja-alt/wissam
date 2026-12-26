import 'dart:ui' show Color;

import '../../models/models.dart';

const tafilah = Governorate(
  id: 'tafilah',
  region: Region.south,
  tone: Color(0xFF9A4530),
  name: LocalText(ar: 'الطفيلة', en: 'Tafilah'),
  tagline: LocalText(
    ar: 'محمية ضانا وبلاد أدوم القديمة',
    en: 'The Dana reserve and the old land of Edom',
  ),
  about: LocalText(
    ar: 'الطفيلة محافظة جبلية صغيرة بين وادي الحسا وأطراف وادي عربة. في جنوبها محمية ضانا، وفي أودية الشمال ينابيع حارة، وكثير من الآثار على قمم جبالها أدومي أو نبطي.',
    en: 'Tafilah is small and mountainous, squeezed between Wadi al-Hasa and the edge of Wadi Araba. Dana takes up the southern end. In the north there are hot springs in the valleys, and many of the ruins on the hilltops are Edomite or Nabataean.',
  ),
  bestSeason: LocalText(
    ar: 'من آذار إلى أيار، ومن أيلول إلى تشرين الثاني',
    en: 'March to May, September to November',
  ),
  lat: 30.8375,
  lng: 35.6044,
  places: [
    Place(
      id: 'afra-hot-springs',
      category: PlaceCategory.tourist,
      name: LocalText(ar: 'حمامات عفرا', en: 'Afra Hot Springs'),
      summary: LocalText(
        ar: 'ينابيع حرارتها 45 إلى 48 درجة في وادٍ ضيق',
        en: 'Hot springs in a narrow valley, 45 to 48°C',
      ),
      about: LocalText(
        ar: 'في وادي عفرا، على بعد 26 كيلومترًا شمال مدينة الطفيلة، أكثر من 15 عينًا تخرج من الصخر الرملي بحرارة 45 إلى 48 درجة مئوية تقريبًا. يتجمع ماؤها في برك للاستحمام ثم يجري دافئًا نحو وادي الحسا. ويقصدها الناس منذ زمن للتخفيف من آلام المفاصل، ويُروى أن الرومان استخدموا الحمامات بعد دخولهم المنطقة عام 106 للميلاد.',
        en: 'More than 15 springs come out of the sandstone in Wadi Afra, 26 km north of Tafilah, at about 45 to 48°C. The water collects in bathing pools and runs on as a warm stream towards Wadi al-Hasa. It has long drawn people looking for relief from rheumatism, and the Romans are said to have used the baths after they took the region in 106 AD.',
      ),
      tip: LocalText(
        ar: 'أُغلقت الحمامات في آب 2026 لأسباب تتعلق بالسلامة العامة، ثم كُلّفت الجمعية الملكية لحماية الطبيعة بتطوير الموقع، فتأكد من أنها فُتحت من جديد قبل أن تذهب.',
        en: 'The baths were closed in August 2026 over safety problems, and the Royal Society for the Conservation of Nature was then asked to redevelop the site. Make sure they have reopened before you go.',
      ),
      season: LocalText(ar: 'من تشرين الثاني إلى نيسان', en: 'November to April'),
      minHours: 2,
      maxHours: 4,
      lat: 30.9677,
      lng: 35.6422,
    ),
    Place(
      id: 'rummana-campsite',
      category: PlaceCategory.tourist,
      name: LocalText(ar: 'مخيم الرمانة', en: 'Rummana Campsite'),
      summary: LocalText(
        ar: 'خيام بيضاء تواجه جروف محمية ضانا',
        en: 'White tents facing the cliffs of the Dana reserve',
      ),
      about: LocalText(
        ar: 'تبدأ من هذا المخيم ثلاثة مسارات قصيرة تمشيها بلا دليل، منها مسار إلى مجموعة من الكهوف وآخر يصعد جبل الرمانة المطل على وادي عربة. وتدير المخيم الجمعية الملكية لحماية الطبيعة، وتنقلك إليه حافلة صغيرة من برج المدخل.',
        en: 'Three short trails start at this camp and you can walk them without a guide. One goes to a group of caves and another climbs Rummana Mountain, which looks out over Wadi Araba. The Royal Society for the Conservation of Nature runs the camp, and a shuttle brings you down from the entrance tower.',
      ),
      tip: LocalText(
        ar: 'لا كهرباء في المخيم، فأحضر مصباحًا يدويًا، وملابس دافئة حتى في الصيف. واحجز خيمتك مسبقًا.',
        en: 'There is no electricity, so bring a torch, and warm clothes even in summer. Book your tent in advance.',
      ),
      season: LocalText(
        ar: 'من منتصف آذار إلى نهاية تشرين الأول',
        en: 'Mid-March to end of October',
      ),
      minHours: 2,
      maxHours: 5,
      lat: 30.6871,
      lng: 35.5733,
    ),
    Place(
      id: 'feynan-ecolodge',
      category: PlaceCategory.entertainment,
      name: LocalText(ar: 'نُزل فينان البيئي', en: 'Feynan Ecolodge'),
      summary: LocalText(
        ar: 'نُزل يعمل بالطاقة الشمسية في وادي فينان',
        en: 'Solar-powered lodge in Wadi Feynan',
      ),
      about: LocalText(
        ar: 'يخرج أدلاء من بدو الوادي مع الضيوف كل يوم إلى مناجم النحاس القديمة وخربة فينان، أو إلى وادي الغوير، أو للمشي وقت الغروب فقط. وفي الليل تُرصد النجوم بالتلسكوب من السطح. يعمل النُزل بالطاقة الشمسية وتضيئه الشموع ليلًا، وهو في الطرف الغربي المنخفض من محمية ضانا. وتنظم شركة محلية جولات بالدراجات في المنطقة.',
        en: 'Bedouin guides from the valley take guests out from here every day, to the ancient copper mines and Khirbet Feynan, into Wadi Ghuweir, or just for a walk at sunset. After dark there is a telescope on the roof. The lodge runs on solar power and is lit by candles at night. It is at the low western end of the Dana reserve, and a local company also runs bike rides in the area.',
      ),
      tip: LocalText(
        ar: 'آخر 8 كيلومترات طريق وعر. رتّب سيارة دفع رباعي مع النُزل، أو تعال مشيًا من ضانا، نحو 14 كيلومترًا.',
        en: 'The last 8 km are a rough track. Arrange a 4x4 with the lodge, or walk in from Dana, about 14 km.',
      ),
      season: LocalText(ar: 'من تشرين الأول إلى نيسان', en: 'October to April'),
      minHours: 4,
      maxHours: 24,
      lat: 30.6396,
      lng: 35.5093,
      hasPhoto: true,
    ),
    Place(
      id: 'abel-park-tafilah',
      category: PlaceCategory.entertainment,
      name: LocalText(ar: 'متنزه عابل', en: 'Abel Park'),
      summary: LocalText(
        ar: 'متنزه حرجي جنوب مدينة الطفيلة',
        en: 'Woodland picnic spot south of Tafilah',
      ),
      about: LocalText(
        ar: 'يأتي أهالي الطفيلة إلى هنا للجلوس تحت الأشجار، فالحدائق العامة قليلة في المحافظة. المتنزه بجوار قرية عابل، على نحو 4 كيلومترات جنوب المدينة، ومرافقه محدودة. ولا تشعل النار إلا في الأماكن المسموح بها.',
        en: 'Families from Tafilah come here to sit under the trees, since the governorate has few public gardens. The park is beside Abel village, about 4 km south of town, and has few facilities. Light fires only where it is allowed.',
      ),
      season: LocalText(ar: 'من نيسان إلى تشرين الأول', en: 'April to October'),
      minHours: 1.5,
      maxHours: 3,
      lat: 30.8051,
      lng: 35.5996,
      approximate: true,
    ),
    Place(
      id: 'dana-biosphere-reserve',
      category: PlaceCategory.nature,
      name: LocalText(ar: 'محمية ضانا للمحيط الحيوي', en: 'Dana Biosphere Reserve'),
      summary: LocalText(
        ar: 'أودية تنحدر من ارتفاع 1500 متر إلى وادي عربة',
        en: 'Canyons falling from 1,500 m to Wadi Araba',
      ),
      about: LocalText(
        ar: 'من هضبة القادسية، على ارتفاع 1500 متر، تنحدر الأرض عبر أربعة أقاليم طبيعية حتى قاع وادي عربة الصحراوي. في الأعلى غابات البحر المتوسط وفي الأسفل الصحراء الحارة. تبلغ مساحة المحمية نحو 300 كيلومتر مربع، وأُنشئت عام 1989. بعض مساراتها يُقطع في ساعة، أما المسار النازل عبر وادي ضانا إلى فينان فطوله 14 كيلومترًا.',
        en: 'From the Qadisiyah plateau, 1,500 metres up, the land falls through four natural zones to the desert floor of Wadi Araba. It is Mediterranean woodland at the top and hot desert at the bottom. The reserve covers about 300 square kilometres and was set up in 1989. Some trails take an hour. The one down Wadi Dana to Feynan is 14 km.',
      ),
      tip: LocalText(
        ar: 'ادفع رسم الدخول واختر المسار في مركز الزوار. أما المسارات التي تحتاج إلى دليل فتُحجز قبل يوم.',
        en: 'Pay the entrance fee and choose a trail at the visitor centre. Guided trails have to be booked a day ahead.',
      ),
      season: LocalText(
        ar: 'آذار إلى أيار، وأيلول إلى تشرين الثاني',
        en: 'March to May, September to November',
      ),
      minHours: 3,
      maxHours: 8,
      lat: 30.6973,
      lng: 35.5798,
      hasPhoto: true,
    ),
    Place(
      id: 'wadi-al-hasa',
      category: PlaceCategory.nature,
      name: LocalText(ar: 'وادي الحسا', en: 'Wadi al-Hasa'),
      summary: LocalText(
        ar: 'وادٍ دائم الجريان على الحد مع الكرك',
        en: 'Canyon with water all year, bordering Karak',
      ),
      about: LocalText(
        ar: 'وادي الحسا هو الحد بين الطفيلة والكرك. يمتد نحو 40 كيلومترًا من البادية الشرقية حتى غور الصافي قرب البحر الميت، ولا ينقطع ماؤه طوال العام بفضل ينابيعه، وبعضها حار. وأسفل سد التنور يضيق بين جدران فاتحة صقلها الماء. ويبلغ طول مسار المشي الكامل نحو 24 كيلومترًا، ويُقطع عادة في يومين.',
        en: 'Wadi al-Hasa is the line between Tafilah and Karak. It runs about 40 km from the eastern desert to the Dead Sea plain at Safi, and springs, some of them hot, keep water in it all year. Below Tannur Dam it narrows into a gorge with pale, water-worn walls. The whole canyon walk is about 24 km and usually takes two days.',
      ),
      tip: LocalText(
        ar: 'خذ معك دليلًا محليًا وحقيبة مانعة للماء في الجزء العلوي، ولا تدخل الوادي إذا احتُمل هطول المطر في أعاليه.',
        en: 'Take a local guide and a dry bag for the upper gorge, and stay out when there is any chance of rain upstream.',
      ),
      season: LocalText(
        ar: 'نيسان إلى حزيران، وأيلول وتشرين الأول',
        en: 'April to June, September and October',
      ),
      minHours: 4,
      maxHours: 9,
      lat: 30.9889,
      lng: 35.657,
      approximate: true,
    ),
    Place(
      id: 'sela-fortress',
      category: PlaceCategory.antiquities,
      name: LocalText(ar: 'قلعة السلع', en: 'Sela Fortress'),
      summary: LocalText(
        ar: 'حصن أدومي في الصخر يصعد إليه درج واحد منحوت',
        en: 'Edomite rock stronghold with one carved stair',
      ),
      about: LocalText(
        ar: 'لا يصعد إلى الصخرة إلا درج واحد منحوت في شق على جانبها الشرقي، يمر ببوابة ثم يصل إلى جدران وآبار وغرف محفورة في الصخر استخدمها الأدوميون والأنباط. وفي منتصف الجرف نقش بارز متآكل لنبونيد ملك بابل من القرن السادس قبل الميلاد. وتقابل الصخرة قرية السلع القديمة جنوب الطفيلة.',
        en: 'There is one way up: a staircase cut into a cleft on the eastern side of the rock, past a gatehouse. Above are walls, cisterns and rock-cut rooms used by Edomites and Nabataeans. Halfway up the cliff is a worn relief of Nabonidus, king of Babylon, carved in the 6th century BC. The rock faces the old village of Sela, south of Tafilah.',
      ),
      tip: LocalText(
        ar: 'انطلق صباحًا من مركز الزوار في القرية مع دليل وماء. وطريق العودة صاعد.',
        en: 'Start from the village visitor centre in the morning, with a guide and water. The way back is uphill.',
      ),
      season: LocalText(
        ar: 'آذار إلى أيار، وأيلول إلى تشرين الثاني',
        en: 'March to May, September to November',
      ),
      minHours: 2.5,
      maxHours: 4,
      lat: 30.7819,
      lng: 35.5754,
    ),
    Place(
      id: 'busayra-ruins',
      category: PlaceCategory.antiquities,
      name: LocalText(ar: 'آثار بصيرا', en: 'Busayra Ruins (Bozrah)'),
      summary: LocalText(
        ar: 'جدران قصور من عاصمة مملكة أدوم',
        en: "Palace walls of Edom's capital",
      ),
      about: LocalText(
        ar: 'يرى باحثون أن بصيرا هي عاصمة مملكة أدوم المذكورة في التوراة. وقد كشفت التنقيبات منذ سبعينيات القرن الماضي عن قصرين يشبه الأحدث منهما القصور الآشورية، وما تراه اليوم هو جدرانهما الحجرية المنخفضة عند الطرف الشمالي الغربي للبلدة.',
        en: 'Busayra is identified with Bozrah, the capital of the kingdom of Edom. Digs that began in the 1970s found two palaces here, the later one on an Assyrian model, and what you see today is their low stone walls at the north-western edge of town.',
      ),
      season: LocalText(
        ar: 'آذار إلى أيار، وأيلول إلى تشرين الثاني',
        en: 'March to May, September to November',
      ),
      minHours: 0.5,
      maxHours: 1.5,
      lat: 30.7473,
      lng: 35.603,
    ),
    Place(
      id: 'khirbet-et-tannur',
      category: PlaceCategory.antiquities,
      name: LocalText(ar: 'خربة التنور', en: 'Khirbet et-Tannur'),
      summary: LocalText(
        ar: 'معبد نبطي على قمة فوق وادي الحسا',
        en: 'Nabataean hilltop temple above Wadi al-Hasa',
      ),
      about: LocalText(
        ar: 'منحوتات آلهة هذا المعبد معروضة اليوم في متاحف في عمّان وسينسيناتي. أما على قمة جبل التنور، عند ملتقى وادي الحسا بوادي اللعبان، فبقيت الساحة والدرجات وقطع الأعمدة المتساقطة. بناه الأنباط، وظل الناس يحملون إليه القرابين من القرن الثاني قبل الميلاد حتى القرن الرابع الميلادي تقريبًا. ونقّب في الموقع نلسون غلوك عام 1937.',
        en: "The carved gods of this temple are now in museums in Amman and Cincinnati. What is left on the summit of Jabal Tannur, where Wadi al-Hasa meets Wadi La'ban, is the court, the steps and tumbled column drums. The Nabataeans built it, and people brought offerings up here from the 2nd century BC until about the 4th century AD. Nelson Glueck excavated it in 1937.",
      ),
      tip: LocalText(
        ar: 'الطريق إلى القمة شديد الانحدار وبلا ظل. وقرب نهايته ترى بحيرة سد التنور.',
        en: 'The path up is steep and has no shade. Near the top you can see the lake of Tannur Dam.',
      ),
      season: LocalText(
        ar: 'آذار إلى أيار، وتشرين الأول والثاني',
        en: 'March to May, October and November',
      ),
      minHours: 1.5,
      maxHours: 2.5,
      lat: 30.9688,
      lng: 35.7063,
    ),
    Place(
      id: 'khirbet-edh-dharih',
      category: PlaceCategory.antiquities,
      name: LocalText(ar: 'خربة الذريح', en: 'Khirbet edh-Dharih'),
      summary: LocalText(
        ar: 'قرية نبطية صار معبدها كنيسة',
        en: 'Nabataean village whose temple became a church',
      ),
      about: LocalText(
        ar: 'كانت القوافل تتوقف في الذريح، قرب عيون وادي اللعبان وعلى نحو 70 كيلومترًا شمال البتراء. وفيها معبد نبطي حُوّل لاحقًا إلى كنيسة، أما منحوتات الأبراج الفلكية التي كانت على واجهته فهي اليوم في متحف الأردن في عمّان.',
        en: "Caravans stopped at Dharih, beside the springs of Wadi La'ban, about 70 km north of Petra. Its Nabataean temple was later turned into a church, and the zodiac carvings from the facade are now in the Jordan Museum in Amman.",
      ),
      season: LocalText(
        ar: 'آذار إلى أيار، وتشرين الأول والثاني',
        en: 'March to May, October and November',
      ),
      minHours: 1,
      maxHours: 1.5,
      lat: 30.9074,
      lng: 35.7028,
    ),
    Place(
      id: 'hasa-castle',
      category: PlaceCategory.antiquities,
      name: LocalText(ar: 'قلعة الحسا', en: "Hasa Castle (Qal'at al-Hasa)"),
      summary: LocalText(
        ar: 'قلعة حجاج من القرن الثامن عشر قرب الطريق الصحراوي',
        en: '18th-century pilgrim fort near the Desert Highway',
      ),
      about: LocalText(
        ar: 'لا تكتفِ برؤية القلعة من السيارة. انزل نحو الوادي لترى جزءًا مرصوفًا من درب الحج وجسرًا عثمانيًا من ثلاثينيات القرن الثامن عشر، فقد لا تلاحظهما من الطريق. أما القلعة فتعود إلى عهد السلطان مصطفى الثالث، بين عامي 1757 و1774، وكانت تحمي الحجاج ومياههم في طريقهم إلى مكة المكرمة. غرفها على طابقين حول فناء فيه بئر، وقد تجدها مقفلة.',
        en: 'Do not just look at the fort from the car. Down by the wadi are a stretch of the paved pilgrim road and an Ottoman bridge of the 1730s, both easy to miss. The fort itself is from the reign of Sultan Mustafa III, 1757 to 1774, and protected pilgrims and their water on the way to Mecca. It has two floors of rooms around a courtyard with a well, but you may find it locked.',
      ),
      season: LocalText(ar: 'من تشرين الأول إلى نيسان', en: 'October to April'),
      minHours: 0.5,
      maxHours: 1.5,
      lat: 30.839,
      lng: 35.934,
      hasPhoto: true,
    ),
    Place(
      id: 'tannur-dam',
      category: PlaceCategory.dams,
      name: LocalText(ar: 'سد التنور', en: 'Tannur Dam'),
      summary: LocalText(
        ar: 'سد بارتفاع 60 مترًا على وادي الحسا',
        en: '60 m dam across Wadi al-Hasa',
      ),
      about: LocalText(
        ar: 'السد جدار خرساني ارتفاعه 60 مترًا وطوله 250 مترًا، بُني بين عامي 1998 و2001 بسعة تصميمية تقارب 16.8 مليون متر مكعب لري مزارع الأغوار الجنوبية. وعلى الجبل فوقه المعبد النبطي المعروف بالاسم نفسه.',
        en: 'This is a concrete wall 60 metres high and 250 metres long, built between 1998 and 2001 and designed to hold about 16.8 million cubic metres for farms in the southern Jordan Valley. On the hill above it is the Nabataean temple of the same name.',
      ),
      tip: LocalText(
        ar: 'لا تمشِ على جسم السد ولا تسبح في البحيرة. ولمشاهدتها توقف في مكان واسع عند منعطفات الطريق الملوكي.',
        en: "Do not walk on the dam or swim in the lake. For the view, stop at a wide verge on the King's Highway bends.",
      ),
      season: LocalText(ar: 'من شباط إلى أيار', en: 'February to May'),
      minHours: 0.5,
      maxHours: 1,
      lat: 30.9726,
      lng: 35.7135,
    ),
    Place(
      id: 'dana-village',
      category: PlaceCategory.culture,
      name: LocalText(ar: 'قرية ضانا', en: 'Dana Village'),
      summary: LocalText(
        ar: 'قرية حجرية قديمة على حافة وادي ضانا',
        en: 'Old stone village on the rim of Wadi Dana',
      ),
      about: LocalText(
        ar: 'كادت ضانا تخلو من أهلها، فقد انتقل معظمهم إلى القادسية القريبة منذ أواخر ستينيات القرن الماضي. وابتداءً من عام 2011 رُمم كثير من بيوتها الحجرية ذات الأسقف المستوية وصار فنادق صغيرة ومقاهي ومشاغل. عمر القرية نحو 500 عام، وهي على رف جبلي فوق الوادي. وتجفف نساؤها ثمار البساتين المدرجة ويصنعن حليًا من الفضة والنحاس.',
        en: 'Dana nearly emptied. From the late 1960s most families moved to Qadisiyah nearby, and it was only from 2011 that many of the flat-roofed stone houses were repaired as small hotels, cafés and workshops. The village is about 500 years old and sits on a ledge above the canyon. Women here dry fruit from the terraces and make silver and copper jewellery.',
      ),
      tip: LocalText(
        ar: 'أوقف سيارتك عند المدخل وانزل مشيًا بين الأزقة. ولمشاهدة الغروب اذهب إلى المطل فوق الوادي.',
        en: 'Park at the entrance and walk down through the lanes. For sunset, go to the terrace above the wadi.',
      ),
      season: LocalText(
        ar: 'آذار إلى أيار، وأيلول إلى تشرين الثاني',
        en: 'March to May, September to November',
      ),
      minHours: 1.5,
      maxHours: 3,
      lat: 30.6747,
      lng: 35.6103,
      hasPhoto: true,
    ),
    Place(
      id: 'tafilah-museum',
      category: PlaceCategory.culture,
      name: LocalText(ar: 'متحف الطفيلة', en: 'Tafilah Museum'),
      summary: LocalText(
        ar: 'مكتشفات المحافظة في مدرسة قديمة قرب القلعة',
        en: 'Local finds in an old school by the castle',
      ),
      about: LocalText(
        ar: 'كان هذا المبنى في الأصل المدرسة الرشادية، وقد بُني على نفقة عشائر المنطقة. وافتُتح متحفًا في تشرين الأول 2024، وفيه مكتشفات من الذريح والتنور وبصيرا ومواقع أخرى في المحافظة.',
        en: 'Local tribes paid for this building when it was put up as the Rashadiya school. It became a museum in October 2024, with finds from Dharih, Tannur, Busayra and other sites in the governorate.',
      ),
      season: LocalText(ar: 'طوال العام', en: 'All year'),
      minHours: 0.5,
      maxHours: 1,
      lat: 30.8393,
      lng: 35.6028,
      approximate: true,
    ),
    Place(
      id: 'shrine-al-harith-ibn-umayr',
      category: PlaceCategory.culture,
      name: LocalText(
        ar: 'مقام الحارث بن عمير الأزدي',
        en: 'Shrine of al-Harith ibn Umayr al-Azdi',
      ),
      summary: LocalText(
        ar: 'ضريح مبعوث النبي إلى بُصرى الشام',
        en: "Tomb of the Prophet's envoy to Bosra",
      ),
      about: LocalText(
        ar: 'كان الحارث بن عمير رضي الله عنه يحمل رسالة النبي محمد عليه الصلاة والسلام إلى أمير بُصرى الشام حين اعترضه شرحبيل بن عمرو الغساني وقتله. وكان مقتله من أسباب معركة مؤتة عام 629 للميلاد. ضريحه داخل مسجد حجري حديث على الطريق بين الطفيلة وضانا، عند مشارف بصيرا.',
        en: "Al-Harith ibn Umayr was carrying a letter from the Prophet Muhammad to the ruler of Bosra when a Ghassanid governor stopped him and killed him. His death was one of the causes of the Battle of Mu'tah in 629. The tomb is in a modern stone mosque beside the road from Tafilah to Dana, just outside Busayra.",
      ),
      season: LocalText(ar: 'طوال العام', en: 'All year'),
      minHours: 0.5,
      maxHours: 1,
      lat: 30.7392,
      lng: 35.6283,
    ),
    Place.service(
      id: 'tafilah-government-hospital',
      category: PlaceCategory.medical,
      name: LocalText(ar: 'مستشفى الطفيلة الحكومي', en: 'Tafilah Government Hospital'),
      summary: LocalText(ar: 'المستشفى الحكومي في الطفيلة', en: 'Government hospital in Tafilah'),
      about: LocalText(
        ar: 'افتُتح المستشفى سنة 2022 ويتسع لنحو 150 سريرًا، وفيه قسم للطوارئ وعيادات اختصاص. تديره وزارة الصحة.',
        en: 'The hospital opened in 2022 with about 150 beds, an emergency department and specialist clinics. The Ministry of Health runs it.',
      ),
      lat: 30.8375,
      lng: 35.6044,
      approximate: true,
    ),
  ],
);
