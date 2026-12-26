import 'dart:ui' show Color;

import '../../models/models.dart';

const mafraq = Governorate(
  id: 'mafraq',
  region: Region.north,
  tone: Color(0xFF4A4F5C),
  name: LocalText(ar: 'المفرق', en: 'Mafraq'),
  tagline: LocalText(ar: 'أم الجمال وبادية البازلت', en: 'Umm al-Jimal and the basalt desert'),
  about: LocalText(
    ar: 'تبدأ المحافظة بسهول حوران الزراعية، ثم تمتد بادية البازلت الأسود حتى الحدود العراقية. والمسافات بين معالمها طويلة، فبحيرة برقع وقصرها المتهدم في عمق البادية.',
    en: 'The farmland of the Hauran gives way here to a plain of black basalt that runs to the Iraqi border. Sights lie far apart, and the lake and ruined castle of Burqu are deep in the desert.',
  ),
  bestSeason: LocalText(
    ar: 'آذار ونيسان، وتشرين الأول والثاني',
    en: 'March to April, October to November',
  ),
  lat: 32.3429,
  lng: 36.208,
  places: [
    Place(
      id: 'umm-al-jimal',
      category: PlaceCategory.tourist,
      name: LocalText(ar: 'أم الجمال', en: 'Umm al-Jimal'),
      summary: LocalText(
        ar: 'مدينة من البازلت الأسود على قائمة التراث العالمي',
        en: 'Black basalt town on the World Heritage List',
      ),
      about: LocalText(
        ar: 'كل شيء تقريبًا هنا من حجر البازلت الأسود، وما زالت بعض المباني قائمة بطابقين أو ثلاثة. سُكنت المدينة من القرن الأول إلى القرن الثامن للميلاد، وبقي منها نحو 150 بيتًا و16 كنيسة. يمر المسار الإرشادي على 33 محطة وعلى الخزانات التي كانت تمد السكان بالماء، وفي الموقع متحف. وأُدرجت أم الجمال على قائمة التراث العالمي عام 2024.',
        en: 'Almost everything in this town is black basalt, and some of the buildings still stand two or three storeys high. People lived here from the 1st to the 8th century. About 150 houses and 16 churches can be traced, and a trail with 33 stops leads past the reservoirs that gave the town its water. The site was added to the World Heritage List in 2024. There is also a museum.',
      ),
      tip: LocalText(
        ar: 'خصص وقتًا للثكنة وبرجها العالي. والممرات تعبر حجارة بازلتية غير ثابتة، فانتعل حذاءً متينًا.',
        en: 'Leave time for the barracks and its tall tower. The paths cross loose basalt, so wear sturdy shoes.',
      ),
      season: LocalText(
        ar: 'آذار ونيسان، وتشرين الأول والثاني',
        en: 'March to April, October to November',
      ),
      minHours: 2,
      maxHours: 3,
      lat: 32.3271,
      lng: 36.3693,
      hasPhoto: true,
    ),
    Place(
      id: 'blessed-tree-buqayawiyya',
      category: PlaceCategory.tourist,
      name: LocalText(ar: 'شجرة البقيعاوية', en: 'The Blessed Tree (al-Buqayawiyya)'),
      summary: LocalText(
        ar: 'شجرة بطم وحيدة على طريق القوافل القديم',
        en: 'Lone pistachio tree on the old caravan road',
      ),
      about: LocalText(
        ar: 'يُروى أن النبي محمدًا صلى الله عليه وسلم استظل بهذه الشجرة وهو في الثانية عشرة من عمره، في رحلته مع عمه أبي طالب، وأن الراهب بحيرى بشّر بنبوته عندها. وهي شجرة بطم أطلسي معمّرة تقف وحيدة في بادية البازلت جنوب الصفاوي، على طريق القوافل القديم بين مكة المكرمة ودمشق. ويقصدها كثير من المسلمين كل عام.',
        en: 'Tradition holds that the Prophet Muhammad rested in the shade of this tree at the age of 12, on a journey with his uncle Abu Talib, and that the monk Bahira foretold his prophethood here. It is an old Atlantic pistachio, alone in the basalt desert south of Safawi on the former caravan route between Mecca and Damascus. Many Muslims visit it each year.',
      ),
      tip: LocalText(
        ar: 'تزود بالوقود والماء من الصفاوي قبل التوجه إليها. ولا تقطف من أوراقها ولا تربط شيئًا بأغصانها.',
        en: 'Fill up with fuel and water in Safawi first. Do not pick the leaves or tie anything to the branches.',
      ),
      season: LocalText(ar: 'من تشرين الأول إلى نيسان', en: 'October to April'),
      minHours: 0.5,
      maxHours: 1,
      lat: 32.0661,
      lng: 37.1478,
    ),
    Place(
      id: 'mafraq-park',
      category: PlaceCategory.entertainment,
      name: LocalText(ar: 'حديقة المفرق الجديدة', en: 'New Mafraq Park'),
      summary: LocalText(
        ar: 'حديقة عامة بجوار جامعة آل البيت',
        en: 'Public park beside Al al-Bayt University',
      ),
      about: LocalText(
        ar: 'افتُتحت الحديقة في آب 2026، وفيها ملاعب رياضية ومناطق لألعاب الأطفال ومسارات للمشي والدراجات طولها 600 متر. زُرعت فيها 10 آلاف شجرة، لكنها ما زالت صغيرة وظلها قليل.',
        en: "Mafraq's new park opened in August 2026 with sports pitches, play areas and 600 metres of paths for walking and cycling. Its 10,000 trees are newly planted and give little shade yet.",
      ),
      season: LocalText(ar: 'من آذار إلى تشرين الثاني', en: 'March to November'),
      minHours: 1,
      maxHours: 3,
      lat: 32.3356,
      lng: 36.2395,
      approximate: true,
    ),
    Place(
      id: 'burqu-nature-reserve',
      category: PlaceCategory.nature,
      name: LocalText(ar: 'محمية برقع الطبيعية', en: 'Burqu Nature Reserve'),
      summary: LocalText(
        ar: 'بحيرة صحراوية للطيور المهاجرة في أقصى الشمال الشرقي',
        en: 'Desert lake for migrating birds in the far north-east',
      ),
      about: LocalText(
        ar: 'تتوقف الطيور الجارحة والطيور الخواضة عند هذه البحيرة الصحراوية في هجرة الخريف، وتشتو طيور الكركي بالقرب منها. هنا تنتهي حجارة البازلت السوداء وتبدأ سهول الحصى الفاتحة، على بعد نحو 250 كيلومترًا شرق عمّان. وتدير الجمعية الملكية لحماية الطبيعة المحمية ونُزلًا ينظم جولات مشي مع دليل ورحلات بسيارات الدفع الرباعي.',
        en: 'Raptors and waders stop at this desert lake on autumn migration, and cranes spend the winter nearby. It lies where the black basalt gives way to pale gravel plains, about 250 kilometres east of Amman. The Royal Society for the Conservation of Nature (RSCN) runs the reserve and a lodge with guided walks and jeep trips.',
      ),
      tip: LocalText(
        ar: 'على كل زائر إبراز جواز سفره أو هويته. واحجز النُزل مسبقًا لدى الجمعية الملكية لحماية الطبيعة.',
        en: 'Every visitor must show a passport or ID card. Book the lodge through the RSCN in advance.',
      ),
      season: LocalText(ar: 'من تشرين الأول إلى نيسان', en: 'October to April'),
      minHours: 4,
      maxHours: 8,
      lat: 32.6554,
      lng: 37.9627,
      approximate: true,
    ),
    Place(
      id: 'black-desert-safawi',
      category: PlaceCategory.nature,
      name: LocalText(ar: 'حرّة الشام', en: 'The Black Desert (Harrat al-Sham)'),
      summary: LocalText(
        ar: 'سهل من حجارة البازلت عليها نقوش قديمة',
        en: 'Plain of basalt boulders with ancient rock inscriptions',
      ),
      about: LocalText(
        ar: 'ترك الرعاة الرحّل نقوشًا ورسومًا على حجارة هذه البادية. والأرض هنا بازلت داكن من ثورات بركانية قديمة، ضمن حقل حمم يمتد بين الأردن وسوريا والسعودية، ويعبره الطريق المار بالصفاوي. أما الجدران الطويلة المنخفضة فتُعرف بالمصائد الصحراوية، وقد بُنيت لصيد الحيوانات البرية.',
        en: 'Nomads left inscriptions and drawings on the stones of this plain. It is all dark basalt from old eruptions, part of a lava field that Jordan shares with Syria and Saudi Arabia, and the road through Safawi crosses it. The long low walls, known as desert kites, were built to trap wild animals.',
      ),
      tip: LocalText(
        ar: 'الزم الطريق المعبد ما لم يرافقك سائق من أهل المنطقة. ولا تنقل حجرًا منقوشًا ولا تكتب عليه.',
        en: 'Stay on the paved road unless you have a local driver. Never move or mark an inscribed stone.',
      ),
      season: LocalText(ar: 'من تشرين الأول إلى نيسان', en: 'October to April'),
      minHours: 1,
      maxHours: 3,
      lat: 32.1931,
      lng: 37.1267,
      approximate: true,
      hasPhoto: true,
    ),
    Place(
      id: 'rihab-churches',
      category: PlaceCategory.antiquities,
      name: LocalText(ar: 'كنائس رحاب', en: 'Rihab Churches'),
      summary: LocalText(
        ar: 'كنائس بيزنطية بأرضيات فسيفساء قرب المفرق',
        en: 'Byzantine churches with mosaic floors near Mafraq',
      ),
      about: LocalText(
        ar: 'في هذه البلدة وحدها بقايا عشرات الكنائس، يعود معظمها إلى أواخر القرن السادس وأوائل القرن السابع. وفي كنيسة القديسة مريم ومجمع القديس يوحنا المعمدان أرضيات فسيفساء عليها زخارف ونقوش يونانية، وقد تدرّب أبناء البلدة على ترميمها في مشروع لليونسكو.',
        en: "This one town has the remains of dozens of churches, most of them from the late 6th and early 7th centuries. The mosaic floors at Saint Mary's and at the complex of Saint John the Baptist have patterns and Greek inscriptions, and a UNESCO project trained local people to restore them.",
      ),
      tip: LocalText(
        ar: 'قد تكون بعض الأرضيات مغطاة لحمايتها، فاسأل البلدية أو مكتب الآثار عما هو متاح للزيارة.',
        en: 'Some floors may be covered to protect them. Ask the municipality or the antiquities office what is open.',
      ),
      season: LocalText(
        ar: 'آذار ونيسان، وتشرين الأول والثاني',
        en: 'March to April, October to November',
      ),
      minHours: 1,
      maxHours: 2,
      lat: 32.3209,
      lng: 36.097,
    ),
    Place(
      id: 'umm-as-surab-church',
      category: PlaceCategory.antiquities,
      name: LocalText(ar: 'كنيسة أم السرب', en: 'Umm as-Surab Church'),
      summary: LocalText(
        ar: 'كنيسة بازلتية من عام 489 للميلاد ببرج مرتفع',
        en: 'Basalt church of 489 AD with a tall tower',
      ),
      about: LocalText(
        ar: 'هذه كنيسة بازلتية للقديسين سرجيوس وباخوس، يؤرخها نقش على عتبة بابها بعام 489 للميلاد. كانت نواة دير ثم صارت مسجدًا، وبُني حينئذ برجها الحجري العالي ليكون مئذنة. وعُثر في القرية أيضًا على نقوش نبطية.',
        en: 'The inscription on the lintel dates this basalt church of Saints Sergius and Bacchus to 489 AD. It was the centre of a monastery and later became a mosque, when the tall stone tower was added as a minaret. Nabataean inscriptions were also found in the village.',
      ),
      tip: LocalText(
        ar: 'احمل جواز سفرك، فالقرية قريبة من الحدود السورية. وتبعد عنها أم الجمال نحو 13 كيلومترًا بالسيارة.',
        en: 'Carry your passport, as the village is close to the Syrian border. Umm al-Jimal is about 13 kilometres away by road.',
      ),
      season: LocalText(
        ar: 'آذار ونيسان، وتشرين الأول والثاني',
        en: 'March to April, October to November',
      ),
      minHours: 0.5,
      maxHours: 1,
      lat: 32.4268,
      lng: 36.3123,
    ),
    Place(
      id: 'qasr-deir-al-kahf',
      category: PlaceCategory.antiquities,
      name: LocalText(ar: 'قصر دير الكهف', en: 'Qasr Deir al-Kahf'),
      summary: LocalText(
        ar: 'حصن روماني حدودي من البازلت الأسود',
        en: 'Roman frontier fort of black basalt',
      ),
      about: LocalText(
        ar: 'يوحي الاسم بدير، لكن المكان حصن روماني حدودي كان يحرس الطريق العسكري الصاعد من الأزرق شمالًا. تؤرخ نقوش لاتينية الحصن المربع، وطول ضلعه نحو 60 مترًا وله أبراج في زواياه، بعام 306 للميلاد، مع أعمال بناء أخرى بين عامي 367 و375. وربما سبقه حصن أصغر بعد عام 200 بقليل. وقد لحق التخريب ببعض أجزائه في العصر الحديث، لكنه ما زال من الحصون الرومانية الجيدة الحفظ في الأردن.',
        en: "Despite its name, 'monastery of the cave', this was a Roman frontier fort on the military road running north from Azraq. Latin inscriptions date the square fort, about 60 metres a side with corner towers, to 306 AD, with more building work between 367 and 375. A smaller fort may have stood here from soon after 200. Parts have been damaged in modern times, but it is still one of the better-preserved Roman forts in Jordan.",
      ),
      tip: LocalText(
        ar: 'في الطرق الفرعية من أم الجمال تمر بقرى درزية قديمة بيوتها من البازلت.',
        en: 'On the back roads from Umm al-Jimal you pass old Druze villages with basalt houses.',
      ),
      season: LocalText(
        ar: 'آذار ونيسان، وتشرين الأول والثاني',
        en: 'March to April, October to November',
      ),
      minHours: 0.5,
      maxHours: 1,
      lat: 32.2811,
      lng: 36.838,
    ),
    Place(
      id: 'qasr-burqu',
      category: PlaceCategory.antiquities,
      name: LocalText(ar: 'قصر برقع', en: 'Qasr Burqu'),
      summary: LocalText(
        ar: 'برج وأسوار متهدمة على شاطئ بحيرة صحراوية',
        en: 'Ruined tower and walls beside a desert lake',
      ),
      about: LocalText(
        ar: 'رمّم الأمير الأموي الوليد بن عبد الملك هذا المكان نحو عام 700 للميلاد، قبل توليه الخلافة، وجعله قصرًا. أما البرج المتهدم فأقدم من ذلك، ويُرجّح أنه روماني، وكان ارتفاعه نحو 13 مترًا. وكان الحصن ديرًا في العصر البيزنطي، وعلى أحد جدرانه نقش عربي مؤرخ بعام 1409. والقصر كله على شاطئ بحيرة وسط بادية البازلت.',
        en: 'An Umayyad prince, al-Walid, had this place repaired as a palace around 700 AD, before he became caliph. The broken tower is older, probably Roman, and once rose about 13 metres. In Byzantine times the fort was a monastery. On one wall is an Arabic inscription dated 1409. All of it stands on the shore of a lake in the basalt desert.',
      ),
      tip: LocalText(
        ar: 'آخر الطريق مسلك صحراوي وعر، فاستأجر سيارة دفع رباعي مع سائق محلي من الرويشد، على بعد نحو 30 كيلومترًا.',
        en: 'The last stretch is rough desert track, so hire a 4x4 with a local driver in Ruwaished, about 30 kilometres away.',
      ),
      season: LocalText(ar: 'من تشرين الأول إلى نيسان', en: 'October to April'),
      minHours: 1,
      maxHours: 2,
      lat: 32.6084,
      lng: 37.9624,
      hasPhoto: true,
    ),
    Place(
      id: 'al-fudayn-mafraq',
      category: PlaceCategory.antiquities,
      name: LocalText(ar: 'الفدين', en: 'Al-Fudayn'),
      summary: LocalText(
        ar: 'قصر أموي وقلعة على طريق الحج داخل مدينة المفرق',
        en: 'Umayyad residence and Hajj fort inside Mafraq city',
      ),
      about: LocalText(
        ar: 'اسم الفدين آرامي ومعناه الحصن، وهي نواة مدينة المفرق القديمة. تجد في الموقع بقايا حصن من العصر الحديدي ودير بيزنطي وقصر أموي فيه مسجد، وقلعة عثمانية كانت تحمي الحجاج في طريقهم إلى مكة المكرمة. وما زالت زخارف جصية من البناء الأموي محفوظة تحت سقف واقٍ. ولرؤيتها عن قرب اسأل في مكتب الآثار المجاور.',
        en: 'Al-Fudayn, the old core of Mafraq, has an Aramaic name that means a stronghold. On one site are the remains of an Iron Age fort, a Byzantine monastery, an Umayyad residence with its mosque and an Ottoman fort that protected pilgrims on the road to Mecca. Carved stucco from the Umayyad building survives under a shelter. To see it up close, ask at the antiquities office beside the site.',
      ),
      season: LocalText(
        ar: 'آذار إلى أيار، وتشرين الأول والثاني',
        en: 'March to May, October to November',
      ),
      minHours: 0.5,
      maxHours: 1,
      lat: 32.3453,
      lng: 36.2005,
    ),
    Place(
      id: 'burqu-dam',
      category: PlaceCategory.dams,
      name: LocalText(ar: 'سد برقع', en: 'Burqu Dam'),
      summary: LocalText(ar: 'سد صحراوي يحجز بحيرة برقع', en: 'Desert dam that holds Burqu lake'),
      about: LocalText(
        ar: 'تملأ سيول الشتاء البحيرة المجاورة لقصر برقع، ويحجز السد ماءها فيسقي البدو قطعانهم منها. وربما كان أول سد هنا رومانيًا من القرن الثالث الميلادي.',
        en: 'Winter floods fill the lake beside Qasr Burqu, and this dam keeps the water there for Bedouin herders and their flocks. The first dam may have been Roman, of the 3rd century.',
      ),
      tip: LocalText(
        ar: 'تتحول الضفاف إلى طين بعد المطر، فأوقف سيارتك بعيدًا عن الماء.',
        en: 'The banks turn to mud after rain, so park well back from the water.',
      ),
      season: LocalText(ar: 'من كانون الثاني إلى نيسان', en: 'January to April'),
      minHours: 0.5,
      maxHours: 1,
      lat: 32.6235,
      lng: 37.9561,
    ),
    Place(
      id: 'jawa-dam',
      category: PlaceCategory.dams,
      name: LocalText(ar: 'سد جاوا', en: 'Jawa Dam'),
      summary: LocalText(
        ar: 'سد من العصر البرونزي بجوار مدينة مسوّرة',
        en: 'Bronze Age dam beside a walled desert town',
      ),
      about: LocalText(
        ar: 'يوصف أكبر سدود جاوا الثلاثة بأنه أقدم سد معروف في العالم. كانت السدود تمد بالماء مدينة مسوّرة في وادي راجل من أواخر الألف الرابع قبل الميلاد، وكان أهلها يحتجزون سيول الشتاء القليلة العنيفة لتكفيهم مع قطعانهم في أشهر الجفاف.',
        en: "The largest of Jawa's three dams is described as the oldest known dam in the world. They supplied a walled town of the late 4th millennium BC in Wadi Rajil, whose people stored a few violent winter floods to last them and their flocks through the dry months.",
      ),
      tip: LocalText(
        ar: 'اذهب مع دليل يعرف الموقع، فالسدود صفوف حجرية منخفضة قد تمر بها دون أن تنتبه.',
        en: 'Go with a guide who knows the site. The dams are low lines of stone and easy to walk past.',
      ),
      season: LocalText(ar: 'من تشرين الأول إلى نيسان', en: 'October to April'),
      minHours: 1.5,
      maxHours: 3,
      lat: 32.335,
      lng: 37.0033,
    ),
    Place(
      id: 'mafraq-hejaz-railway-station',
      category: PlaceCategory.culture,
      name: LocalText(ar: 'محطة سكة حديد الحجاز في المفرق', en: 'Mafraq Hejaz Railway Station'),
      summary: LocalText(
        ar: 'محطة عثمانية على سكة حديد الحجاز',
        en: 'Ottoman station on the Hejaz Railway',
      ),
      about: LocalText(
        ar: 'حول هذه المحطة نشأت مدينة المفرق الحديثة. بناها العثمانيون في مطلع القرن العشرين على الخط الذي كان ينقل الحجاج من دمشق نحو المدينة المنورة، وما زال مبناها ورصيفها قائمين. وقد توقفت فيها قطارات سياحية من عمّان، وتابع ركابها بالحافلات إلى أم الجمال.',
        en: 'Modern Mafraq grew up around this station, which the Ottomans built at the start of the 20th century on the line that took pilgrims from Damascus towards Medina. The building and platform survive. Heritage trains from Amman have stopped here, with a bus on to Umm al-Jimal.',
      ),
      tip: LocalText(
        ar: 'تسير القطارات السياحية في مواعيد محددة وتتوقف شتاءً، فراجع مؤسسة الخط الحديدي الحجازي.',
        en: 'Trains run only on selected dates and stop in winter. Check with the Jordan Hejaz Railway.',
      ),
      season: LocalText(ar: 'من أيار إلى تشرين الأول', en: 'May to October'),
      minHours: 0.5,
      maxHours: 1,
      lat: 32.3443,
      lng: 36.205,
    ),
    Place(
      id: 'umm-al-jimal-heritage-association',
      category: PlaceCategory.culture,
      name: LocalText(
        ar: 'جمعية أم الجمال للمحافظة على التراث',
        en: 'Umm al-Jimal Heritage Preservation Association',
      ),
      summary: LocalText(
        ar: 'ورش حرفية تديرها نساء البلدة',
        en: 'Craft workshops run by women from the town',
      ),
      about: LocalText(
        ar: 'تتعلم هنا نحت قطعة صغيرة من البازلت، وهو حجر المدينة الأثرية المجاورة نفسه، أو صناعة الفخار مع نساء من البلدة أسسن الجمعية عام 2017. ويمكنك أيضًا أن تتناول عندهن وجبة تقليدية.',
        en: 'Carve a small piece of basalt, the same stone as the ruins next door, or try pottery with women from the town. They founded the association in 2017. You can also share a traditional meal with them.',
      ),
      tip: LocalText(
        ar: 'تواصل مع الجمعية قبل أيام لترتيب موعد الورشة.',
        en: 'Contact the association a few days ahead to arrange a workshop.',
      ),
      season: LocalText(
        ar: 'آذار إلى أيار، وتشرين الأول والثاني',
        en: 'March to May, October to November',
      ),
      minHours: 1,
      maxHours: 3,
      lat: 32.3267,
      lng: 36.3697,
      approximate: true,
    ),
    Place.service(
      id: 'mafraq-government-hospital',
      category: PlaceCategory.medical,
      name: LocalText(ar: 'مستشفى المفرق الحكومي', en: 'Mafraq Government Hospital'),
      summary: LocalText(
        ar: 'المستشفى الحكومي في مدينة المفرق',
        en: 'Government hospital in Mafraq city',
      ),
      about: LocalText(
        ar: 'فيه قسم للطوارئ وعيادات اختصاص، منها الأعصاب والسكري والأمراض الصدرية. تديره وزارة الصحة.',
        en: 'It has an emergency department and specialist clinics, including neurology, diabetes and chest diseases. The Ministry of Health runs it.',
      ),
      lat: 32.344,
      lng: 36.1977,
    ),
    Place.service(
      id: 'king-talal-military-hospital',
      category: PlaceCategory.medical,
      name: LocalText(ar: 'مستشفى الملك طلال العسكري', en: 'King Talal Military Hospital'),
      summary: LocalText(
        ar: 'مستشفى عسكري شرق مدينة المفرق',
        en: 'Military hospital in eastern Mafraq',
      ),
      about: LocalText(
        ar: 'يقع المستشفى على الطرف الشرقي لمدينة المفرق، ويتبع للخدمات الطبية الملكية.',
        en: 'The hospital is on the eastern edge of Mafraq city and belongs to the Royal Medical Services.',
      ),
      lat: 32.3316,
      lng: 36.2249,
    ),
    Place.service(
      id: 'al-mafraq-car-rental',
      category: PlaceCategory.carRental,
      name: LocalText(ar: 'المفرق لتأجير السيارات', en: 'Al-Mafraq Car Rental'),
      summary: LocalText(
        ar: 'مكتب مسجّل في محافظة المفرق',
        en: 'Registered office in Mafraq governorate',
      ),
      about: LocalText(
        ar: 'المكتب في قائمة هيئة تنظيم النقل البري لمكاتب تأجير السيارات السياحية في محافظة المفرق. لا تذكر القائمة عنوانًا مفصّلًا، فاسأل عن الموقع حين تتصل.',
        en: 'The Land Transport Regulatory Commission lists this office among the tourist car rental offices of Mafraq governorate. The list gives no street address, so ask for directions when you call.',
      ),
      tip: LocalText(
        ar: 'اتصل قبل أن تذهب، فقد يتغير العنوان أو الرقم.',
        en: 'Call before you go. The address or number may have changed.',
      ),
      phones: ['02 623 3533'],
      lat: 32.3429,
      lng: 36.208,
      approximate: true,
    ),
  ],
);
