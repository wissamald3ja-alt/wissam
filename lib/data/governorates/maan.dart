import 'dart:ui' show Color;

import '../../models/models.dart';

const maan = Governorate(
  id: 'maan',
  region: Region.south,
  tone: Color(0xFFA1293F),
  name: LocalText(ar: 'معان', en: "Ma'an"),
  tagline: LocalText(ar: 'البتراء وقلعة الشوبك', en: 'Petra and Shobak Castle'),
  about: LocalText(
    ar: 'معان أكبر محافظات الأردن مساحة. البتراء والشوبك في جبال الشراة، وبعدها تمتد البادية إلى الجفر والمدورة. يقيم معظم الزوار في وادي موسى بجوار البتراء، أما مدينة معان ففيها قلعة عثمانية ومحطة على خط سكة حديد الحجاز.',
    en: "Ma'an is the largest governorate in Jordan. Petra and Shobak are in the Sharah mountains, and beyond them the desert goes on to Al-Jafr and Mudawwara. Most visitors stay in Wadi Musa, beside Petra. Ma'an town has an Ottoman fort and a station on the Hejaz Railway.",
  ),
  bestSeason: LocalText(
    ar: 'من آذار إلى أيار، ومن أيلول إلى تشرين الثاني',
    en: 'March to May, September to November',
  ),
  kmFromAmman: 216,
  places: [
    Place(
      id: 'wadi-musa',
      category: PlaceCategory.tourist,
      name: LocalText(ar: 'وادي موسى', en: 'Wadi Musa'),
      summary: LocalText(
        ar: 'مدينة جبلية عند مدخل البتراء',
        en: 'Hillside town at the gate of Petra',
      ),
      about: LocalText(
        ar: 'هنا فنادق البتراء ومطاعمها ومحالها، على سفح الوادي من بوابة الموقع الأثري صعودًا. وتطل الشوارع العليا غربًا على جبال الصخر الرملي التي تخفي المدينة القديمة.',
        en: "Petra's hotels, restaurants and shops are here, up the side of the valley from the site entrance. The higher streets look west over the sandstone mountains that hide the ancient city.",
      ),
      tip: LocalText(
        ar: 'إن أردت الوصول إلى بوابة البتراء مشيًا فأقم في أسفل المدينة، لأن الشوارع العليا شديدة الانحدار.',
        en: 'To walk to the Petra gate, stay near the lower end of town. The streets above are steep.',
      ),
      season: LocalText(
        ar: 'وقت الغروب، من آذار إلى تشرين الثاني',
        en: 'Sunset, March to November',
      ),
      minHours: 1,
      maxHours: 3,
      lat: 30.32,
      lng: 35.4784,
    ),
    Place(
      id: 'petra-ad-deir',
      category: PlaceCategory.tourist,
      name: LocalText(ar: 'الدير', en: 'The Monastery (Ad-Deir)'),
      summary: LocalText(
        ar: 'واجهة صخرية بارتفاع 47 مترًا فوق البتراء',
        en: '47-metre rock facade high above Petra',
      ),
      about: LocalText(
        ar: 'نحو 800 درجة منحوتة في الصخر تفصل الدير عن قاع البتراء. ارتفاع واجهته 47 مترًا وعرضها 48 مترًا، والأرجح أنها نُحتت في منتصف القرن الأول الميلادي. تابع المشي إلى الحافة خلفها لترى وادي عربة.',
        en: 'It takes close to 800 rock-cut steps to get here from the basin of Petra. The facade at the top is 47 metres high and 48 metres wide, and was probably carved in the middle of the 1st century AD. Walk on to the ridge behind it for the view over Wadi Araba.',
      ),
      tip: LocalText(
        ar: 'تصل الشمس إلى الواجهة بعد الظهر. واترك وقتًا كافيًا للعودة إلى البوابة قبل حلول الظلام.',
        en: 'The sun is on the facade in the afternoon. Leave time to walk back out before dark.',
      ),
      season: LocalText(
        ar: 'بعد الظهر، من آذار إلى أيار وتشرين الأول',
        en: 'Afternoon, March to May and October',
      ),
      minHours: 2.5,
      maxHours: 4,
      lat: 30.3382,
      lng: 35.4309,
    ),
    Place(
      id: 'petra-high-place-of-sacrifice',
      category: PlaceCategory.tourist,
      name: LocalText(ar: 'المذبح', en: 'High Place of Sacrifice'),
      summary: LocalText(
        ar: 'مذبح نبطي على قمة تشرف على البتراء',
        en: 'Nabataean altar on a summit above Petra',
      ),
      about: LocalText(
        ar: 'سوّى الأنباط هذه القمة بأيديهم ليقيموا عليها مذبحهم. يبدأ الدرج قرب المدرج ويستغرق الصعود بين 30 و40 دقيقة، وقبل القمة بقليل مسلّتان يزيد ارتفاع كل منهما على 6 أمتار. من ساحة المذبح تظهر البتراء كلها ومقام النبي هارون في الأفق. ويمكنك النزول من الجهة الأخرى عبر وادي فرسا، حيث نصب الأسد وقاعة الحديقة.',
        en: 'The Nabataeans levelled this summit by hand for their altar. The stairs begin near the Theatre and the climb takes 30 to 40 minutes, past two obelisks more than 6 metres high just below the top. From the altar you look across Petra to the shrine on Jabal Harun. You can also go down the other side through Wadi Farasa, by the Lion Monument and the Garden Triclinium.',
      ),
      tip: LocalText(
        ar: 'ابدأ الصعود باكرًا واحمل ماءً كافيًا، فلا ظل على الطريق بعد الخروج من وادي فرسا نحو وسط البتراء.',
        en: 'Start early and carry water: once you leave Wadi Farasa, the walk back to the centre of Petra has no shade.',
      ),
      season: LocalText(
        ar: 'الصباح الباكر، من آذار إلى أيار وتشرين الأول',
        en: 'Early morning, March to May and October',
      ),
      minHours: 2,
      maxHours: 3,
      lat: 30.3219,
      lng: 35.4469,
    ),
    Place(
      id: 'ras-an-naqab',
      category: PlaceCategory.tourist,
      name: LocalText(ar: 'مطل رأس النقب', en: 'Ras an-Naqab Viewpoint'),
      summary: LocalText(
        ar: 'حافة الهضبة المطلة على صحراء حسمى',
        en: 'Where the plateau drops to the Hisma desert',
      ),
      about: LocalText(
        ar: 'هنا تنتهي الهضبة لمن يتجه جنوبًا. ينحدر الطريق الصحراوي نحو أرض الصحراء، ومن الحافة ترى رمال حسمى وجبالها على الطريق إلى القويرة ووادي رم.',
        en: 'This is where the plateau ends if you are driving south. The Desert Highway winds down to the desert floor, and from the edge you see the sand and sandstone hills of the Hisma, on the way to Quweira and Wadi Rum.',
      ),
      tip: LocalText(
        ar: 'تسلك المنحدر شاحنات كثيرة، فلا تتوقف إلا في مكان مخصص للوقوف.',
        en: 'Many lorries use the descent, so stop only in a proper lay-by.',
      ),
      season: LocalText(
        ar: 'صباحًا في الأيام الصافية، من تشرين الأول إلى أيار',
        en: 'Clear mornings, October to May',
      ),
      minHours: 0.5,
      maxHours: 1,
      lat: 29.997,
      lng: 35.4916,
      approximate: true,
    ),
    Place(
      id: 'petra-by-night',
      category: PlaceCategory.entertainment,
      name: LocalText(ar: 'البتراء ليلًا', en: 'Petra by Night'),
      summary: LocalText(
        ar: 'مسير مسائي على ضوء الشموع إلى الخزنة',
        en: 'Candlelit evening walk to the Treasury',
      ),
      about: LocalText(
        ar: 'في أمسيات محددة تصطف الشموع على جانبي الطريق في السيق، ويمشي الزوار من مركز زوار البتراء حتى الخزنة. وهناك يجلسون على الأرض ويستمعون إلى الموسيقى البدوية، ويشاهدون منذ أيار 2025 عرضًا ضوئيًا على واجهتها يرافقه تعليق صوتي. وللفعالية تذكرة خاصة إضافةً إلى تذكرة الدخول النهارية أو الجوردان باس.',
        en: 'On set evenings the path through the Siq is lined with candles, and visitors walk it from the Petra Visitor Centre to the Treasury. There they sit on the ground for Bedouin music and, since May 2025, a light show with narration projected onto the facade. The evening needs its own ticket on top of a daytime ticket or Jordan Pass.',
      ),
      tip: LocalText(
        ar: 'اسأل في مركز الزوار عن أيام الفعالية. والطريق غير مستوٍ، فالبس حذاءً مغلقًا.',
        en: 'Ask at the visitor centre which evenings it runs. The path is uneven, so wear closed shoes.',
      ),
      season: LocalText(ar: 'مساءً، من آذار إلى تشرين الثاني', en: 'Evenings, March to November'),
      minHours: 1.5,
      maxHours: 2,
      lat: 30.3243,
      lng: 35.4678,
      hasPhoto: true,
    ),
    Place(
      id: 'petra-kitchen',
      category: PlaceCategory.entertainment,
      name: LocalText(ar: 'مطبخ البتراء', en: 'Petra Kitchen'),
      summary: LocalText(
        ar: 'أمسية طبخ أردني مع طهاة من وادي موسى',
        en: 'Cook a Jordanian dinner with local chefs',
      ),
      about: LocalText(
        ar: 'تطبخ عشاءً أردنيًا مع طهاة محليين، بما فيه الشوربة والمقبلات، ثم يأكل الجميع معًا. تستمر الأمسية نحو ثلاث ساعات، والمكان في شارع السياحة بوادي موسى، على مسافة قصيرة مشيًا من بوابة البتراء.',
        en: 'You cook a Jordanian dinner with local cooks, soup and mezze included, and then everyone eats it together. The evening lasts about three hours. The kitchen is on Tourism Street in Wadi Musa, a short walk from the Petra gate.',
      ),
      tip: LocalText(
        ar: 'احجز مسبقًا وتأكد من أن الجلسة ستُقام في المساء الذي تختاره.',
        en: 'Book ahead and confirm that the session is running on the evening you want.',
      ),
      season: LocalText(ar: 'مساءً، طوال العام', en: 'Evenings, all year'),
      minHours: 2.5,
      maxHours: 3.5,
      lat: 30.3253,
      lng: 35.4713,
    ),
    Place(
      id: 'petra-siq',
      category: PlaceCategory.nature,
      name: LocalText(ar: 'السيق', en: 'The Siq'),
      summary: LocalText(
        ar: 'الممر الصخري الضيق المؤدي إلى البتراء',
        en: 'The narrow sandstone gorge that leads into Petra',
      ),
      about: LocalText(
        ar: 'تدخل البتراء مشيًا في هذا الشق الطبيعي في الصخر الرملي، وطوله نحو 1.2 كيلومتر ويضيق في بعض أجزائه إلى نحو 3 أمتار. أقام الأنباط عند مدخله سدًا يحوّل السيول إلى وادي المظلم، والسد الحديث هناك مبني على نهجهم. وعلى الجدران محاريب نذرية. وعند آخر منعطف تظهر الخزنة.',
        en: 'You walk into Petra through this natural split in the sandstone, about 1.2 km long and only 3 metres wide in places. The Nabataeans built a dam at its mouth to turn flash floods away into Wadi al-Mudhlim, and the modern dam there follows their design. Look for the votive niches along the walls. The Treasury appears at the last bend.',
      ),
      tip: LocalText(
        ar: 'لا تدخل السيق إذا كانت الأمطار متوقعة، والتزم بأي إغلاق يعلنه مركز الزوار بسبب السيول.',
        en: 'Do not enter if rain is forecast, and follow any flood closure announced at the visitor centre.',
      ),
      season: LocalText(
        ar: 'الصباح الباكر، من آذار إلى تشرين الثاني',
        en: 'Early morning, March to November',
      ),
      minHours: 1,
      maxHours: 1.5,
      lat: 30.323,
      lng: 35.4565,
      hasPhoto: true,
    ),
    Place(
      id: 'qa-al-jafr',
      category: PlaceCategory.nature,
      name: LocalText(ar: 'قاع الجفر', en: "Qa' al-Jafr"),
      summary: LocalText(
        ar: 'أرض طينية منبسطة في البادية شرق معان',
        en: "Clay pan in the desert east of Ma'an",
      ),
      about: LocalText(
        ar: 'بعد الأمطار الغزيرة تتجمع المياه في القاع، فالأودية المحيطة تصب فيه ولا مخرج له، ثم يجف ويتشقق طينه. مساحته نحو 250 كيلومترًا مربعًا، وتدل رواسبه على بحيرة كانت هنا في عصر البليستوسين.',
        en: 'After heavy rain the pan holds water, because the wadis around it drain in and there is no outlet. Then it dries to cracked mud. It covers about 250 square kilometres, and its sediments show that a lake lay here in the Pleistocene.',
      ),
      tip: LocalText(
        ar: 'لا تدخل القاع بسيارتك بعد المطر، فتحت القشرة طين لين. والتزم بالمسارات الصلبة.',
        en: 'Never drive onto the pan after rain, when the crust hides soft mud. Keep to firm tracks.',
      ),
      season: LocalText(ar: 'من تشرين الثاني إلى آذار', en: 'November to March'),
      minHours: 1,
      maxHours: 2,
      lat: 30.3133,
      lng: 36.3281,
      approximate: true,
    ),
    Place(
      id: 'ayn-musa-petra',
      category: PlaceCategory.nature,
      name: LocalText(ar: 'عين موسى', en: "Ain Musa (Moses' Spring)"),
      summary: LocalText(
        ar: 'نبع تحت ثلاث قباب في أعلى وادي موسى',
        en: 'Spring under three domes above Wadi Musa',
      ),
      about: LocalText(
        ar: 'يروي أهل المنطقة أن هذه هي الصخرة التي ضربها النبي موسى فانفجر منها الماء، ومنها أخذت المدينة اسمها. النبع داخل بناء صغير بثلاث قباب عند المدخل العلوي لوادي موسى، ويقصده بعض الناس للدعاء. وقد جرّ الأنباط ماءه إلى البتراء في قنوات.',
        en: 'Local tradition says this is the rock that Moses struck to bring out water, and the town takes its name from it. The spring is in a small building with three domes at the upper entrance to Wadi Musa, and some people come to pray. The Nabataeans led its water to Petra in channels.',
      ),
      season: LocalText(ar: 'طوال العام', en: 'All year'),
      minHours: 0.5,
      maxHours: 0.5,
      lat: 30.3238,
      lng: 35.498,
    ),
    Place(
      id: 'petra',
      category: PlaceCategory.antiquities,
      name: LocalText(ar: 'البتراء', en: 'Petra'),
      summary: LocalText(
        ar: 'عاصمة الأنباط المنحوتة في الصخر',
        en: 'Rock-cut capital of the Nabataeans',
      ),
      about: LocalText(
        ar: 'كانت البتراء عاصمة الأنباط ومركزًا لتجارة البخور، وقد نحتوا مدافنهم ومعابدهم في جبال الصخر الرملي نفسها. تدخلها من السيق، وفي آخره الخزنة، ثم تتابع إلى المدرج والمدافن الملكية. أما الدير ففي الجهة البعيدة، ويصعد إليه نحو 800 درجة. وتمر في طريقك بالقنوات والخزانات التي كانت تزود المدينة بالماء. والبتراء على قائمة التراث العالمي منذ عام 1985.',
        en: 'Petra was the capital of the Nabataeans and a hub of the incense trade. They cut their tombs and temples straight into the sandstone cliffs. You come in through the Siq, with the Treasury at the end of it, and go on to the Theatre and the Royal Tombs. The Monastery is up nearly 800 steps on the far side. On the way you pass the channels and cisterns that supplied the city with water. Petra has been on the World Heritage List since 1985.',
      ),
      tip: LocalText(
        ar: 'خصص لها يومين إن استطعت. وإن كنت عند البوابة وقت فتحها عبرت السيق قبل وصول المجموعات.',
        en: 'Allow two days if you can. Be at the gate when it opens and you will walk the Siq ahead of the tour groups.',
      ),
      season: LocalText(
        ar: 'آذار إلى أيار، وأيلول إلى تشرين الثاني',
        en: 'March to May, September to November',
      ),
      minHours: 5,
      maxHours: 8,
      lat: 30.3286,
      lng: 35.4419,
      hasPhoto: true,
    ),
    Place(
      id: 'little-petra',
      category: PlaceCategory.antiquities,
      name: LocalText(ar: 'البتراء الصغيرة (السيق البارد)', en: 'Little Petra (Siq al-Barid)'),
      summary: LocalText(
        ar: 'وادٍ نبطي قصير شمال البتراء',
        en: 'Short Nabataean canyon north of Petra',
      ),
      about: LocalText(
        ar: 'بقيت في إحدى قاعات الطعام هنا، وتُعرف بالبيت الملون، رسوم نبطية لأغصان العنب والأزهار والطيور. طول الوادي 450 مترًا فقط، وهو على نحو 8 كيلومترات شمال وادي موسى، وغرفه وخزاناته المنحوتة من القرن الأول الميلادي. اصعد الدرج في نهايته لترى المشهد من الأعلى. وبالقرب منه، على الطريق نفسه، قرية البيضا من العصر الحجري الحديث.',
        en: 'One of the dining halls here, the Painted House, still has Nabataean paintings of vines, flowers and birds. The canyon is only 450 metres long, about 8 km north of Wadi Musa, and its rock-cut rooms and cisterns are from the 1st century AD. Climb the steps at the far end for the view. The Neolithic village of Beidha is close by, on the same access road.',
      ),
      season: LocalText(
        ar: 'آذار إلى أيار، وأيلول إلى تشرين الثاني',
        en: 'March to May, September to November',
      ),
      minHours: 1,
      maxHours: 2,
      lat: 30.3753,
      lng: 35.4514,
    ),
    Place(
      id: 'shobak-castle',
      category: PlaceCategory.antiquities,
      name: LocalText(ar: 'قلعة الشوبك', en: 'Shobak Castle (Montreal)'),
      summary: LocalText(
        ar: 'قلعة صليبية على تلة جددها المماليك',
        en: 'Crusader hilltop castle rebuilt by the Mamluks',
      ),
      about: LocalText(
        ar: 'النقوش العربية على الأسوار مملوكية، لكن القلعة كانت صليبية أولًا. بناها بلدوين الأول، ملك بيت المقدس الصليبي، عام 1115 على تلة مخروطية، ودخلتها قوات صلاح الدين عام 1189، ثم جدد المماليك أسوارها وأبراجها. وما زالت فيها كنيستان من العهد الصليبي. وفي جوف التلة نفق منحوت كانت الحامية تصل عبره إلى ماء النبع، لكنه مغلق أمام الزوار.',
        en: "The bands of Arabic inscription on the walls are Mamluk, but the castle was a Crusader one first. Baldwin I of Jerusalem built it in 1115 on a conical hill, and it fell to Saladin's forces in 1189. The Mamluks later renewed the walls and towers. Two Crusader churches survive. There is also a tunnel cut through the hill, which gave the garrison access to spring water, but it has been closed to visitors.",
      ),
      tip: LocalText(
        ar: 'اسأل عند شباك التذاكر عن الأجزاء المفتوحة من القلعة.',
        en: 'Ask at the ticket office which parts of the castle are open.',
      ),
      season: LocalText(ar: 'من نيسان إلى تشرين الأول', en: 'April to October'),
      minHours: 1,
      maxHours: 2,
      lat: 30.5314,
      lng: 35.5608,
      hasPhoto: true,
    ),
    Place(
      id: 'udhruh',
      category: PlaceCategory.antiquities,
      name: LocalText(ar: 'أذرح', en: 'Udhruh'),
      summary: LocalText(
        ar: 'أسوار معسكر روماني بين البتراء ومعان',
        en: "Roman fortress walls between Petra and Ma'an",
      ),
      about: LocalText(
        ar: 'على الطريق بين البتراء ومعان تمر بأسوار رومانية ما زالت قائمة بارتفاع عدة أمتار، ولها أبراج مستديرة الواجهة. كانت تحيط بمعسكر مساحته 4.7 هكتار، ويذكر نقش من بوابته الغربية أن الفيلق السادس أعاد بناءه بين عامي 303 و304 للميلاد. وفي الموقع نفسه قلعة عثمانية. وتُعرف أذرح في التاريخ الإسلامي بحادثة التحكيم سنة 658 للميلاد.',
        en: "On the road between Petra and Ma'an you pass Roman walls that still stand several metres high, with U-shaped towers. They enclosed a legionary fortress of 4.7 hectares, which the Sixth Legion Ferrata rebuilt in 303-304 AD according to an inscription from the west gate. An Ottoman fort was added on the same site. In early Islamic history Udhruh is known for the arbitration of 658.",
      ),
      season: LocalText(
        ar: 'آذار إلى أيار، وتشرين الأول والثاني',
        en: 'March to May, October and November',
      ),
      minHours: 0.5,
      maxHours: 1,
      lat: 30.3281,
      lng: 35.5986,
    ),
    Place(
      id: 'wuhaydi-dam',
      category: PlaceCategory.dams,
      name: LocalText(ar: 'سد الوحيدي', en: 'Al-Wuhaydi Dam'),
      summary: LocalText(
        ar: 'سد يحمي مدينة معان من السيول',
        en: "Flood-control dam outside Ma'an town",
      ),
      about: LocalText(
        ar: 'يحمي السد مدينة معان من السيول، وتغذي مياهه الآبار الجوفية في المنطقة. وقد يجف حوضه في الصيف.',
        en: "The dam protects Ma'an town from flash floods, and the water it holds soaks down to the local wells. In summer the basin can be dry.",
      ),
      tip: LocalText(
        ar: 'شاهده من الطريق ولا تنزل إلى مجرى الوادي، فقد يصل السيل فجأة.',
        en: 'Look from the road and stay out of the wadi bed, where water can arrive without warning.',
      ),
      season: LocalText(
        ar: 'بعد المطر، من كانون الأول إلى آذار',
        en: 'After rain, December to March',
      ),
      minHours: 0.5,
      maxHours: 0.5,
      lat: 30.1945,
      lng: 35.6715,
      approximate: true,
    ),
    Place(
      id: 'petra-museum',
      category: PlaceCategory.culture,
      name: LocalText(ar: 'متحف البتراء', en: 'Petra Museum'),
      summary: LocalText(
        ar: 'مكتشفات البتراء بجوار مركز الزوار',
        en: 'Finds from Petra beside the visitor centre',
      ),
      about: LocalText(
        ar: 'زره قبل دخول الموقع، ففيه شرح لهندسة المياه عند الأنباط وللقنوات والخزانات التي ستمر بها في الداخل. افتُتح عام 2019 بتمويل ياباني، ويعرض نحو 280 قطعة من البتراء ومحيطها.',
        en: 'Go before you walk into the site, because the displays on Nabataean water engineering explain the channels and cisterns you will pass inside. The museum opened in 2019 with Japanese funding and has about 280 objects from in and around Petra.',
      ),
      season: LocalText(ar: 'طوال العام', en: 'All year'),
      minHours: 1,
      maxHours: 1.5,
      lat: 30.3253,
      lng: 35.4678,
    ),
    Place(
      id: 'maan-heritage-museum',
      category: PlaceCategory.culture,
      name: LocalText(
        ar: 'متحف معان التراثي (قلعة معان)',
        en: "Ma'an Heritage Museum (Ottoman Fort)",
      ),
      summary: LocalText(
        ar: 'تاريخ معان في قلعة للحجاج من القرن السادس عشر',
        en: "Ma'an's history in a 16th-century pilgrim fort",
      ),
      about: LocalText(
        ar: 'بُنيت القلعة بين عامي 1559 و1563 في عهد السلطان سليمان القانوني لحماية الحجاج المتجهين إلى الحجاز. وفيها اليوم متحف عن تاريخ معان، فيه أقسام عن الزراعة والتجارة.',
        en: "This fort was built between 1559 and 1563, under Suleiman the Magnificent, to protect pilgrims travelling to the Hejaz. It now has a museum about the history of Ma'an, with sections on farming and trade.",
      ),
      season: LocalText(ar: 'طوال العام', en: 'All year'),
      minHours: 0.5,
      maxHours: 1,
      lat: 30.1924,
      lng: 35.7392,
    ),
    Place(
      id: 'founding-kings-palace-maan',
      category: PlaceCategory.culture,
      name: LocalText(
        ar: 'قصر الملك المؤسس (محطة معان)',
        en: "Founding King's Palace (Ma'an Station)",
      ),
      summary: LocalText(
        ar: 'مقر الأمير عبد الله عام 1920 في محطة القطار',
        en: "Emir Abdullah's headquarters in 1920, at the station",
      ),
      about: LocalText(
        ar: 'وصل الأمير عبد الله بن الحسين إلى معان في تشرين الثاني 1920 واتخذ هذا المبنى مقرًا له قبل انتقاله إلى عمّان. يعود المبنى إلى عام 1904، وهو جزء من محطة المدينة على خط سكة حديد الحجاز. ورُمم لاحقًا ليصبح متحفًا وطنيًا عن السنوات بين الثورة العربية الكبرى وتأسيس الدولة.',
        en: "Emir Abdullah bin Hussein reached Ma'an in November 1920 and made this building his headquarters before he moved on to Amman. It dates from 1904 and is part of the town's Hejaz Railway station. It was later restored as a national museum about the years between the Great Arab Revolt and the founding of the state.",
      ),
      tip: LocalText(
        ar: 'قد تُغلق أعمال الترميم أجزاءً من المحطة، فاسأل في معان قبل التوجه إليها.',
        en: "Restoration work can close parts of the station, so ask in Ma'an before you drive out.",
      ),
      season: LocalText(ar: 'طوال العام', en: 'All year'),
      minHours: 0.5,
      maxHours: 1,
      lat: 30.1821,
      lng: 35.7664,
    ),
    Place(
      id: 'jabal-harun',
      category: PlaceCategory.culture,
      name: LocalText(ar: 'جبل هارون (مقام النبي هارون)', en: 'Jabal Harun (Tomb of Aaron)'),
      summary: LocalText(
        ar: 'مقام أبيض على القمة العالية خلف البتراء',
        en: 'White shrine on the peak behind Petra',
      ),
      about: LocalText(
        ar: 'في المأثور اليهودي والمسيحي والإسلامي أن النبي هارون دُفن على هذه القمة التي يبلغ ارتفاعها 1350 مترًا. ويؤرخ نقش فوق باب المقام الصغير ذي القبة البيضاء تجديده بسنة 719 للهجرة، أي نحو عام 1319 للميلاد، في عهد السلطان المملوكي الناصر محمد بن قلاوون. أما البقايا أسفل القمة فلدير بيزنطي.',
        en: 'Jewish, Christian and Muslim traditions all place the burial of the prophet Aaron on this 1,350-metre summit. An inscription over the door of the small white-domed shrine dates its renewal to 1319-1320, under the Mamluk sultan al-Nasir Muhammad. The ruins just below the top are of a Byzantine monastery.',
      ),
      tip: LocalText(
        ar: 'اصحب دليلًا محليًا وماءً كافيًا. واسأل في مركز الزوار أولًا إن كان المقام مفتوحًا.',
        en: 'Go with a local guide and plenty of water. Ask at the visitor centre first whether the shrine will be open.',
      ),
      season: LocalText(
        ar: 'آذار ونيسان وتشرين الأول والثاني',
        en: 'March, April, October and November',
      ),
      minHours: 5,
      maxHours: 8,
      lat: 30.317,
      lng: 35.4064,
    ),
  ],
);
