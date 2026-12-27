import '../models/models.dart';
import 'supabase_config.dart';

const _storage = '$supabaseUrl/storage/v1/object/public';

/// The photos from Wikimedia Commons in the `place-photos` bucket.
///
/// A file is named after the place_id, or after the app id if the place has no row in `places`.
const storedPhotoCredits = <PhotoCredit>[
  PhotoCredit(
    asset: 'place-photos/2.jpg',
    title: 'King Abdullah I mosque in Amman, 2024',
    author: 'Makeandtoss',
    license: 'CC0',
    source: 'https://commons.wikimedia.org/wiki/File:King_Abdullah_I_mosque_in_Amman,_2024.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/5.jpg',
    title: 'Qasr Shabeeb',
    author: 'Bashar Tabbah',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Qasr_Shabeeb.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/14.jpg',
    title: 'At-Tafilah, Jordan - panoramio (2)',
    author: 'Adeeb Atwan',
    license: 'CC BY 3.0',
    source: 'https://commons.wikimedia.org/wiki/File:At-Tafilah,_Jordan_-_panoramio_(2).jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/17.jpg',
    title: 'Amman Husseini Mosque 20260601 170635',
    author: 'R Prazeres',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Amman_Husseini_Mosque_20260601_170635.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/18.jpg',
    title: 'Roman theater of Amman 01',
    author: 'Bernard Gagnon',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Roman_theater_of_Amman_01.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/19.jpg',
    title: 'Umayyad Qasr of Amman, 2010',
    author: 'High Contrast',
    license: 'CC BY 3.0 de',
    source: 'https://commons.wikimedia.org/wiki/File:Umayyad_Qasr_of_Amman,_2010.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/23.jpg',
    title: 'Al Hussein Park',
    author: 'Khookh77',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Al_Hussein_Park.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/24.jpg',
    title: 'Cave of the Seven Sleepers (Entrance)',
    author: 'Bashar Tabbah',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Cave_of_the_Seven_Sleepers_(Entrance).jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/58.jpg',
    title: 'Qasr Al-Hallabat (Mosque)',
    author: 'Bashar Tabbah',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Qasr_Al-Hallabat_(Mosque).jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/60.jpg',
    title: 'Shaumari Wildlife Reserve 34',
    author: 'Mohammad hajeer',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Shaumari_Wildlife_Reserve_34.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/68.jpg',
    title: 'Hamam street Old Salt',
    author: "Freedom's Falcon",
    license: 'Public domain',
    source: 'https://commons.wikimedia.org/wiki/File:Hamam_street_Old_Salt.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/70.jpg',
    title: 'Bait Jaber and Al-Saha in Salt, Jordan 01',
    author: 'Tarawneh',
    license: 'CC BY-SA 3.0',
    source: 'https://commons.wikimedia.org/wiki/File:Bait_Jaber_and_Al-Saha_in_Salt,_Jordan_01.JPG',
  ),
  PhotoCredit(
    asset: 'place-photos/73.jpg',
    title: 'Maqam Nabi Shuaib - panoramio',
    author: 'Adeeb Atwan',
    license: 'CC BY 3.0',
    source: 'https://commons.wikimedia.org/wiki/File:Maqam_Nabi_Shuaib_-_panoramio.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/78.jpg',
    title: '20100922 umaljamal47',
    author: 'Jean Housen',
    license: 'CC BY-SA 3.0',
    source: 'https://commons.wikimedia.org/wiki/File:20100922_umaljamal47.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/79.jpg',
    title: 'Al-Fudayn 20260606 120302',
    author: 'R Prazeres',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Al-Fudayn_20260606_120302.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/98.jpg',
    title: 'Temple of Artemis, Jerash, Jordan2',
    author: 'Diego Delso',
    license: 'CC BY-SA 3.0',
    source: 'https://commons.wikimedia.org/wiki/File:Temple_of_Artemis,_Jerash,_Jordan2.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/104.jpg',
    title: 'Kufranjah Dam 01',
    author: 'Mohammad hajeer',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Kufranjah_Dam_01.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/111.jpg',
    title: 'Rajib - panoramio (12)',
    author: 'Adeeb Atwan',
    license: 'CC BY 3.0',
    source: 'https://commons.wikimedia.org/wiki/File:Rajib_-_panoramio_(12).jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/119.jpg',
    title: 'Madaba Archaeological Park view 1469',
    author: 'Dosseman',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Madaba_Archaeological_Park_view_1469.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/150.jpg',
    title: 'Karak Archaeological Museum',
    author: 'Shatha Mubaideen',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Karak_Archaeological_Museum.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/157.jpg',
    title: "Shrine of Ja'far al-Tayyar in Mazar, Karak, Jordan 14",
    author: 'Tarawneh',
    license: 'CC BY-SA 3.0',
    source:
        "https://commons.wikimedia.org/wiki/File:Shrine_of_Ja'far_al-Tayyar_in_Mazar,_Karak,_Jordan_14.JPG",
  ),
  PhotoCredit(
    asset: 'place-photos/161.jpg',
    title: 'Bozrah (1)',
    author: 'Bashar Tabbah',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Bozrah_(1).jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/192.jpg',
    title: 'Shoubak - 01',
    author: 'Maha Rasheed',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Shoubak_-_01.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/abu-ubaidah-mosque.jpg',
    title: 'Shrine of Abu Ubaidah ibn al-Jarrah 3',
    author: 'Nomad9889',
    license: 'CC BY-SA 3.0',
    source: 'https://commons.wikimedia.org/wiki/File:Shrine_of_Abu_Ubaidah_ibn_al-Jarrah_3.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/arar-house.jpg',
    title: 'Arar House in Irbid 2025 - Entrance',
    author: 'Justwiki',
    license: 'CC BY 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Arar_House_in_Irbid_2025_-_Entrance.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/bani-hamida-weaving.jpg',
    title: 'Bani Hamida Weavings',
    author: 'Ldud',
    license: 'CC BY-SA 3.0',
    source: 'https://commons.wikimedia.org/wiki/File:Bani_Hamida_Weavings.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/beit-ras-capitolias.jpg',
    title: 'Capitolias (Beit Ras)',
    author: 'Bashar Tabbah',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Capitolias_(Beit_Ras).jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/blessed-tree-buqayawiyya.jpg',
    title: 'Dina Al Ahmad - Tree of Al Buqayawiyya (The Blessed Tree)- Jordan',
    author: 'Dinalahmad',
    license: 'CC BY-SA 4.0',
    source:
        'https://commons.wikimedia.org/wiki/File:Dina_Al_Ahmad_-_Tree_of_Al_Buqayawiyya_(The_Blessed_Tree)-_Jordan.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/burqu-dam.jpg',
    title: 'Qasr Burqu’ and Lake',
    author: 'Bashar Tabbah',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Qasr_Burqu%E2%80%99_and_Lake.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/burqu-nature-reserve.jpg',
    title: 'Qasr Burqu’ and Lake',
    author: 'Bashar Tabbah',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Qasr_Burqu%E2%80%99_and_Lake.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/dead-sea-panoramic-complex.jpg',
    title:
        '25 Wadi Himara Panorama Trail - Interesting Architectural Design of the Panoramic Complex - Hiking in Jordan - panoramio',
    author: 'hikinginjordan',
    license: 'CC BY-SA 3.0',
    source:
        'https://commons.wikimedia.org/wiki/File:25_Wadi_Himara_Panorama_Trail_-_Interesting_Architectural_Design_of_the_Panoramic_Complex_-_Hiking_in_Jordan_-_panoramio.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/dead-sea-salt-beach-mazraa.jpg',
    title: 'Salt crust on the Dead Sea shore, Jordan, 2023',
    author: 'MENA Water Review',
    license: 'CC BY 4.0',
    source:
        'https://commons.wikimedia.org/wiki/File:Salt_crust_on_the_Dead_Sea_shore,_Jordan,_2023.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/dead-sea-sweimeh.jpg',
    title: 'Movenpick Dead Sea - Jordan',
    author: 'Mervat Salman',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Movenpick_Dead_Sea_-_Jordan.png',
  ),
  PhotoCredit(
    asset: 'place-photos/hadrians-arch-hippodrome-jerash.jpg',
    title: 'Jordan, Jerash. (Arch of Hadrian and Hyppodrome)',
    author: 'Britchi Mirela',
    license: 'CC BY-SA 4.0',
    source:
        'https://commons.wikimedia.org/wiki/File:Jordan,_Jerash._(Arch_of_Hadrian_and_Hyppodrome).jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/humayma.jpg',
    title: 'Humeima',
    author: 'Bashar Tabbah',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Humeima.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/jabal-al-luweibdeh.jpg',
    title: 'Paris Circle, Amman 1',
    author: 'Tarawneh',
    license: 'CC BY-SA 3.0',
    source: 'https://commons.wikimedia.org/wiki/File:Paris_Circle,_Amman_1.JPG',
  ),
  PhotoCredit(
    asset: 'place-photos/jerash-festival.jpg',
    title: 'Jerash Festival 2018 03',
    author: 'Addustour, Jordan Press & Publication Co.',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Jerash_Festival_2018_03.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/karameh-memorial.jpg',
    title: 'Karameh memorial of Jordanian soldiers',
    author: "Freedom's Falcon",
    license: 'CC BY-SA 3.0',
    source: 'https://commons.wikimedia.org/wiki/File:Karameh_memorial_of_Jordanian_soldiers.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/little-petra.jpg',
    title: 'Siq al-Berid 02',
    author: 'Bernard Gagnon',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Siq_al-Berid_02.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/mafraq-hejaz-railway-station.jpg',
    title: 'JHR Bahnhof Marfaq',
    author: 'Reinhard Dietrich',
    license: 'CC BY-SA 3.0',
    source: 'https://commons.wikimedia.org/wiki/File:JHR_Bahnhof_Marfaq.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/mujib-biosphere-reserve.jpg',
    title: 'Jordan 2011-02-06 (5560160531)',
    author: 'Guillaume Baviere',
    license: 'CC BY 2.0',
    source: 'https://commons.wikimedia.org/wiki/File:Jordan_2011-02-06_(5560160531).jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/north-azraq-village.jpg',
    title: 'Old Town of Al Azraq = بلدة الأزرق القديمة (النجع الشرقي)',
    author: 'Rupert Allan',
    license: 'CC0',
    source:
        'https://commons.wikimedia.org/wiki/File:Old_Town_of_Al_Azraq_=_%D8%A8%D9%84%D8%AF%D8%A9_%D8%A7%D9%84%D8%A3%D8%B2%D8%B1%D9%82_%D8%A7%D9%84%D9%82%D8%AF%D9%8A%D9%85%D8%A9_(%D8%A7%D9%84%D9%86%D8%AC%D8%B9_%D8%A7%D9%84%D8%B4%D8%B1%D9%82%D9%8A).jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/oval-forum-jerash.jpg',
    title: 'Jerash Oval Plaza 003',
    author: 'لا روسا',
    license: 'CC BY-SA 3.0',
    source: 'https://commons.wikimedia.org/wiki/File:Jerash_Oval_Plaza_003.JPG',
  ),
  PhotoCredit(
    asset: 'place-photos/petra-ad-deir.jpg',
    title: 'Petra - Ad Deir facade',
    author: 'Alena Belova for Exhibo',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Petra_-_Ad_Deir_facade.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/petra-high-place-of-sacrifice.jpg',
    title: 'Petra High Place of Sacrifice 1954',
    author: 'Dosseman',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Petra_High_Place_of_Sacrifice_1954.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/qasr-al-abd.jpg',
    title: 'View of Qasr Al-Abd, Amman',
    author: 'Makeandtoss',
    license: 'CC0',
    source: 'https://commons.wikimedia.org/wiki/File:View_of_Qasr_Al-Abd,_Amman.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/qasr-usaykhim.jpg',
    title: 'Qasr Aseikhim',
    author: 'Bashar Tabbah',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Qasr_Aseikhim.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/quseir-amra.jpg',
    title: 'Quseir Amra 38',
    author: 'Mohammad hajeer',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Quseir_Amra_38.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/rainbow-street.jpg',
    title: 'Rainbow Street 4 Jul 2008 (2)',
    author: 'Producer',
    license: 'CC BY-SA 3.0',
    source: 'https://commons.wikimedia.org/wiki/File:Rainbow_Street_4_Jul_2008_(2).JPG',
  ),
  PhotoCredit(
    asset: 'place-photos/royal-automobile-museum.jpg',
    title: 'Automobile royal museum Amman',
    author: "Freedom's Falcon",
    license: 'CC BY-SA 3.0',
    source: 'https://commons.wikimedia.org/wiki/File:Automobile_royal_museum_Amman.JPG',
  ),
  PhotoCredit(
    asset: 'place-photos/royal-botanic-garden.jpg',
    title: 'Royal Botanic Garden (Jordan) 14',
    author: 'Mohammad hajeer',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Royal_Botanic_Garden_(Jordan)_14.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/rummana-campsite.jpg',
    title: '19 Rummana Mountain Trail - The Campsite and the Mountain - panoramio',
    author: 'hikinginjordan',
    license: 'CC BY-SA 3.0',
    source:
        'https://commons.wikimedia.org/wiki/File:19_Rummana_Mountain_Trail_-_The_Campsite_and_the_Mountain_-_panoramio.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/safsafa-dibeen-trail.jpg',
    title: 'Dibeen Forest Reserve -',
    author: 'Sura ah83',
    license: 'CC0',
    source: 'https://commons.wikimedia.org/wiki/File:Dibeen_Forest_Reserve_-.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/souf.jpg',
    title: 'مأذنة مسجد سوف القديم 01',
    author: 'Mohammad hajeer',
    license: 'CC BY-SA 4.0',
    source:
        'https://commons.wikimedia.org/wiki/File:%D9%85%D8%A3%D8%B0%D9%86%D8%A9_%D9%85%D8%B3%D8%AC%D8%AF_%D8%B3%D9%88%D9%81_%D8%A7%D9%84%D9%82%D8%AF%D9%8A%D9%85_01.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/tall-el-hammam.jpg',
    title: 'Tall el-Hammam overlooking the Jordan Valley 2007',
    author: 'Deg777',
    license: 'CC BY-SA 4.0',
    source:
        'https://commons.wikimedia.org/wiki/File:Tall_el-Hammam_overlooking_the_Jordan_Valley_2007.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/tell-deir-alla.jpg',
    title: 'Tell Deir Alla Archaeological Site',
    author: 'Mohammad hajeer',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Tell_Deir_Alla_Archaeological_Site.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/wadi-rum-visitor-centre.jpg',
    title: 'Wadi Rum, Jordan, The Wadi Rum Visitor Center',
    author: 'Vyacheslav Argenberg',
    license: 'CC BY 4.0',
    source:
        'https://commons.wikimedia.org/wiki/File:Wadi_Rum,_Jordan,_The_Wadi_Rum_Visitor_Center.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/wadi-shueib-dam.jpg',
    title: 'سد وادي شعيب في الأردن',
    author: 'Randa107',
    license: 'CC BY-SA 4.0',
    source:
        'https://commons.wikimedia.org/wiki/File:%D8%B3%D8%AF_%D9%88%D8%A7%D8%AF%D9%8A_%D8%B4%D8%B9%D9%8A%D8%A8_%D9%81%D9%8A_%D8%A7%D9%84%D8%A3%D8%B1%D8%AF%D9%86.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/wala-dam.jpg',
    title: 'Walah Dam 02',
    author: 'Mohammad hajeer',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:Walah_Dam_02.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/yarmouk-battlefield-viewpoint.jpg',
    title: 'اربد Irbid',
    author: 'Dony-me',
    license: 'CC BY-SA 4.0',
    source: 'https://commons.wikimedia.org/wiki/File:%D8%A7%D8%B1%D8%A8%D8%AF_Irbid.jpg',
  ),
  PhotoCredit(
    asset: 'place-photos/ziglab-dam.jpg',
    title: 'سد زقلاب في شمال الأردن',
    author: 'Tarikbarraj',
    license: 'CC BY-SA 4.0',
    source:
        'https://commons.wikimedia.org/wiki/File:%D8%B3%D8%AF_%D8%B2%D9%82%D9%84%D8%A7%D8%A8_%D9%81%D9%8A_%D8%B4%D9%85%D8%A7%D9%84_%D8%A7%D9%84%D8%A3%D8%B1%D8%AF%D9%86.jpg',
  ),
];

/// Null for photos that are not from Wikimedia Commons.
PhotoCredit? storedPhotoCreditFor(String? url) =>
    storedPhotoCredits.where((credit) => '$_storage/${credit.asset}' == url).firstOrNull;

/// The photo of a bundled place that has no row to bring one.
String? storedPhotoUrl(String placeId) {
  final asset = 'place-photos/$placeId.jpg';
  return storedPhotoCredits.any((credit) => credit.asset == asset) ? '$_storage/$asset' : null;
}
