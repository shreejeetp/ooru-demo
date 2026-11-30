import json, os, sys
out = sys.argv[1]
os.makedirs(f"{out}/kn", exist_ok=True)

languages = {
  "learning_languages": [
    {"code": "kn", "name": "Kannada", "native_name": "ಕನ್ನಡ", "city": "Bengaluru", "tts_locale": "kn-IN", "available": True},
    {"code": "mr", "name": "Marathi", "native_name": "मराठी", "city": "Pune", "tts_locale": "mr-IN", "available": False},
    {"code": "ta", "name": "Tamil", "native_name": "தமிழ்", "city": "Chennai", "tts_locale": "ta-IN", "available": False},
    {"code": "te", "name": "Telugu", "native_name": "తెలుగు", "city": "Hyderabad", "tts_locale": "te-IN", "available": False},
  ],
  "explanation_languages": [
    {"code": "en", "name": "English", "native_name": "English", "tts_locale": "en-IN", "available": True},
    {"code": "hi", "name": "Hindi", "native_name": "हिन्दी", "tts_locale": "hi-IN", "available": True},
  ],
}

# id, script, translit, meaning(en), meaning(hi), glossary, accept(extra), hint
I = lambda *a: a
items_raw = [
 # ---- Getting around
 I("ga_namaskara","ನಮಸ್ಕಾರ","namaskaara","hello","नमस्ते","'Namaskaara' is the respectful hello. Use it with anyone older or anyone you don't know.",["namaskara"],"Like 'namaste', but ends in '-kaara'."),
 I("ga_elli","ಎಲ್ಲಿ","elli","where","कहाँ","'Elli' means where. Put it at the end: 'bus stop elli?' is 'where's the bus stop?'",[],"It rhymes with 'Delhi'."),
 I("ga_hogi","ಹೋಗಿ","hogi","go (polite)","जाइए","'Hogi' is the polite 'please go'. 'Hogu' is the casual form.",[],"Starts with 'ho…'."),
 I("ga_banni","ಬನ್ನಿ","banni","come (polite)","आइए","'Banni' is the polite 'please come'. Shopkeepers say it to welcome you.",["bani"],"Starts with 'ba…' and has a double 'n'."),
 I("ga_illi","ಇಲ್ಲಿ","illi","here","यहाँ","'Illi' is here, 'alli' is there. Easy pair.",[],"Sounds like 'illy'."),
 I("ga_alli","ಅಲ್ಲಿ","alli","there","वहाँ","'Alli' is there. Point while you say it.",["ali"],"Sounds like 'ally'."),
 I("ga_balakke","ಬಲಕ್ಕೆ","balakke","to the right","दाईं ओर","'Bala' means right, and '-kke' means 'towards'. So 'balakke' is 'towards the right'.",["balakke hogi"],"'Bala' is right — it starts with 'bal…'."),
 I("ga_edakke","ಎಡಕ್ಕೆ","edakke","to the left","बाईं ओर","'Eda' means left, plus '-kke' for 'towards'.",["edakke hogi"],"'Eda' is left — it starts with 'ed…'."),
 I("ga_neravaagi_hogi","ನೇರವಾಗಿ ಹೋಗಿ","neravaagi hogi","go straight","सीधे जाइए","'Nera' means straight; 'neravaagi' is 'straight ahead'. People often shorten it to 'nera hogi'.",["nera hogi","neravagi hogi"],"Starts with 'nera…', then 'hogi'."),
 I("ga_nillisi","ನಿಲ್ಲಿಸಿ","nillisi","stop (please)","रोकिए","'Nillisi' is the polite 'please stop' — perfect for autos and cabs.",["nilsi"],"Starts with 'nil…'."),
 I("ga_swalpa","ಸ್ವಲ್ಪ","swalpa","a little","थोड़ा","'Swalpa' means a little. 'Swalpa swalpa Kannada gottu' — I know a little Kannada!",["svalpa"],"Starts with 'swal…'."),
 I("ga_munde","ಮುಂದೆ","munde","ahead / in front","आगे","'Munde' means ahead. 'Swalpa munde' is 'a little further'.",["mundhe"],"Starts with 'mun…'."),
 I("ga_eshtu","ಎಷ್ಟು","eshtu","how much","कितना","'Eshtu' asks how much or how many.",["estu"],"Starts with 'esh…'."),
 I("ga_meter_haaki","ಮೀಟರ್ ಹಾಕಿ","meter haaki","put the meter on","मीटर लगाइए","'Haaki' means 'put'. 'Meter haaki' is what you say to an auto driver.",["meter haki"],"'Meter', then 'haa…'."),
 I("ga_beda","ಬೇಡ","beda","don't want / no need","नहीं चाहिए","'Beda' is 'I don't want it'. 'Beku' is the opposite: 'I want it'.",["bedaa"],"Opposite of 'beku'. Starts with 'be…'."),
 I("ga_saaku","ಸಾಕು","saaku","enough","बस","'Saaku' means enough — 'that's enough, thanks'.",["saku"],"Starts with 'saa…'."),
 I("ga_jaasti","ಜಾಸ್ತಿ","jaasti","too much / more","ज़्यादा","'Jaasti' means too much. Say it when a fare is too high.",["jasti","thumba jaasti"],"Sounds a bit like 'just-y'."),
 I("ga_kammi_maadi","ಕಮ್ಮಿ ಮಾಡಿ","kammi maadi","make it less","कम कीजिए","'Kammi' is less and 'maadi' is 'please do'. Together: 'please reduce it'.",["kammi madi","swalpa kammi maadi"],"'Kammi' (less), then 'maadi'."),
 I("ga_majestic_hogbeku","ಮೆಜೆಸ್ಟಿಕ್‌ಗೆ ಹೋಗಬೇಕು","majestic ge hogbeku","I need to go to Majestic","मुझे मैजेस्टिक जाना है","'-ge' means 'to', and 'hogbeku' is 'need to go'. Swap Majestic for any place.",["majestic hogbeku","majestic ge hogabeku"],"Place name + 'ge', then 'hog-beku'."),
 I("ga_bartira","ಬರ್ತೀರಾ?","bartira?","will you come?","चलेंगे?","'Bartira?' asks an auto driver 'will you come?' — the first thing you ask at an auto stand.",["barthira","bartheera"],"Starts with 'bar…' and ends like a question."),
 I("ga_eshtu_aagutte","ಎಷ್ಟು ಆಗುತ್ತೆ?","eshtu aagutte?","how much will it be?","कितना होगा?","'Eshtu' is how much, 'aagutte' is 'will it be'.",["eshtu agutte","eshtu aagatte"],"'Eshtu' then 'aa-gut-te'."),
 I("ga_illi_nillisi","ಇಲ್ಲಿ ನಿಲ್ಲಿಸಿ","illi nillisi","stop here","यहाँ रोकिए","'Illi' (here) + 'nillisi' (please stop).",["illi nilsi"],"'Here' + 'stop'."),
 I("ga_chillare_ide","ಚಿಲ್ಲರೆ ಇದೆ","chillare ide","I have change","छुट्टे हैं","'Chillare' is small change; 'ide' means 'there is'.",["chillare ide saar"],"Starts with 'chill…'."),
 I("ga_dhanyavaadagalu","ಧನ್ಯವಾದಗಳು","dhanyavaadagalu","thank you","धन्यवाद","'Dhanyavaadagalu' is a formal thank you. Many people just say 'thanks' too.",["dhanyavadagalu","dhanyavaada"],"Like 'dhanyavaad' plus '-agalu'."),
 # ---- Shopping
 I("sh_chennagiddira","ಚೆನ್ನಾಗಿದ್ದೀರಾ?","chennagiddira?","how are you?","कैसे हैं आप?","'Chennagi' means well; 'chennagiddira?' is 'are you well?'",["chennagidira"],"Starts with 'chenna…'."),
 I("sh_chennagiddini","ಚೆನ್ನಾಗಿದ್ದೀನಿ","chennagiddini","I'm fine","मैं ठीक हूँ","Reply to 'chennagiddira?' with 'chennagiddini' — I'm well.",["chennagidini"],"Same start as the question, ends in '-ini'."),
 I("sh_idu","ಇದು","idu","this","यह","'Idu' is this, 'adu' is that. Point at the vegetable!",[],"Short: 'i-du'."),
 I("sh_adu","ಅದು","adu","that","वह","'Adu' is that — for things further away.",[],"Short: 'a-du'."),
 I("sh_beku","ಬೇಕು","beku","want / need","चाहिए","'Beku' means 'I want' or 'I need'. 'Idu beku' — I want this.",[],"Opposite of 'beda'."),
 I("sh_kodi","ಕೊಡಿ","kodi","give (please)","दीजिए","'Kodi' is the polite 'please give'. 'Idu kodi' — please give me this.",[],"Starts with 'ko…'."),
 I("sh_eerulli","ಈರುಳ್ಳಿ","eerulli","onion","प्याज़","'Eerulli' is onion. A daily-shopping essential.",["erulli","irulli"],"Starts with a long 'ee…'."),
 I("sh_aalugadde","ಆಲೂಗಡ್ಡೆ","aalugadde","potato","आलू","'Aalu' is potato, 'gadde' means tuber.",["alugadde"],"'Aalu' + 'gadde'."),
 I("sh_kottambari_soppu","ಕೊತ್ತಂಬರಿ ಸೊಪ್ಪು","kottambari soppu","coriander leaves","धनिया","'Soppu' means leafy greens. Vendors often throw in coriander for free if you ask nicely!",["kothambari soppu","kottambari"],"Ends with 'soppu' — greens."),
 I("sh_menasinakaayi","ಮೆಣಸಿನಕಾಯಿ","menasinakaayi","green chilli","हरी मिर्च","'Menasu' is pepper; 'menasinakaayi' is chilli.",["menasinakayi"],"Starts with 'mena…'."),
 I("sh_ondu_kilo","ಒಂದು ಕಿಲೋ","ondu kilo","one kilo","एक किलो","'Ondu' is one.",[],"'Ondu' (one) + kilo."),
 I("sh_ardha_kilo","ಅರ್ಧ ಕಿಲೋ","ardha kilo","half a kilo","आधा किलो","'Ardha' means half — like 'aadha' in Hindi.",[],"'Ardha' (half) + kilo."),
 I("sh_bele_eshtu","ಬೆಲೆ ಎಷ್ಟು?","bele eshtu?","what's the price?","कीमत क्या है?","'Bele' means price; 'eshtu' is how much.",[],"'Bele' then 'eshtu'."),
 I("sh_thumba","ತುಂಬಾ","thumba","very / a lot","बहुत","'Thumba' means very. 'Thumba chennagide' — very good!",["tumba"],"Starts with 'thum…'."),
 I("sh_thaaja","ತಾಜಾ","thaaja","fresh","ताज़ा","'Thaaja' is fresh — same as 'taaza'.",["taja","thaja"],"Like 'taaza'."),
 I("sh_chennagide","ಚೆನ್ನಾಗಿದೆ","chennagide","it's good","अच्छा है","'Chennagide' — it's good. Use it for food, places, anything.",["chennagidhe"],"Starts with 'chenna…', ends in '-ide'."),
 I("sh_hattu_rupaayi","ಹತ್ತು ರೂಪಾಯಿ","hattu rupaayi","ten rupees","दस रुपये","'Hattu' is ten.",["hattu rupayi"],"'Hattu' (ten) + rupaayi."),
 I("sh_ippattu_rupaayi","ಇಪ್ಪತ್ತು ರೂಪಾಯಿ","ippattu rupaayi","twenty rupees","बीस रुपये","'Ippattu' is twenty.",["ippattu rupayi"],"'Ippattu' (twenty) + rupaayi."),
 I("sh_ondu_kilo_eerulli_kodi","ಒಂದು ಕಿಲೋ ಈರುಳ್ಳಿ ಕೊಡಿ","ondu kilo eerulli kodi","please give me one kilo of onions","एक किलो प्याज़ दीजिए","Amount + item + 'kodi'. Swap in any vegetable.",["eerulli kodi","ondu kilo erulli kodi"],"Amount, vegetable, then 'kodi'."),
 I("sh_eshtu_aaytu","ಎಷ್ಟು ಆಯ್ತು?","eshtu aaytu?","how much did it come to?","कितना हुआ?","'Aaytu' means 'it became'. Ask this when you're done shopping.",["eshtu aytu","eshtaaytu"],"'Eshtu' then 'aaytu'."),
 I("sh_upi_aagutta","ಯುಪಿಐ ಆಗುತ್ತಾ?","upi aagutta?","does UPI work?","यूपीआई चलेगा?","'Aagutta?' asks 'will it work?'. UPI is everywhere in Bengaluru.",["upi agutta","upi aagatta"],"'UPI', then 'aa-gut-ta'."),
 I("sh_cash_kodtini","ಕ್ಯಾಶ್ ಕೊಡ್ತೀನಿ","cash kodtini","I'll pay cash","कैश दूँगा","'Kodtini' means 'I will give'.",["cash kodthini"],"'Cash', then 'kod-tini'."),
 I("sh_cover_beda","ಕವರ್ ಬೇಡ","cover beda","no bag, thanks","थैली नहीं चाहिए","In Bengaluru a plastic bag is a 'cover'. 'Beda' — don't want.",["cover bedaa"],"'Cover' + 'beda'."),
 I("sh_matte_sigona","ಮತ್ತೆ ಸಿಗೋಣ","matte sigona","see you again","फिर मिलेंगे","'Matte' is again; 'sigona' is 'let's meet'.",["mathe sigona"],"'Matte' (again) + 'sigona'."),
 # ---- Merge
 I("mg_naanu","ನಾನು","naanu","I","मैं","'Naanu' is I. 'Naanu Bengaluru alli iddini' — I'm in Bengaluru.",["nanu"],"Starts with 'naa…'."),
 I("mg_neevu","ನೀವು","neevu","you (polite)","आप","'Neevu' is the respectful you.",["nivu"],"Starts with 'nee…'."),
 I("mg_hode","ಹೋದೆ","hode","I went","मैं गया","Past tense of 'hogu'. 'Market ge hode' — I went to the market.",["hodhe"],"Like 'hogi', but 'ho-de'."),
 I("mg_thagonde","ತಗೊಂಡೆ","thagonde","I bought / took","मैंने लिया","'Thagonde' — I took or bought.",["tagonde"],"Starts with 'tha…'."),
 I("mg_ivattu","ಇವತ್ತು","ivattu","today","आज","'Ivattu' is today.",["ivathu"],"Starts with 'iva…'."),
 I("mg_naale","ನಾಳೆ","naale","tomorrow","कल","'Naale' is tomorrow.",["nale"],"Starts with 'naa…'."),
]
items = []
for (iid, script, tr, mean, mean_hi, gloss, accept, hint) in items_raw:
    items.append({"id": iid, "script": script, "transliteration": tr, "meaning": mean, "meaning_hi": mean_hi,
                  "glossary": gloss, "accept": accept, "hint": hint, "audio_ref": f"kn/{iid}.mp3"})

def L(*ids): return {"type": "learning", "item_ids": list(ids)}
R = {"type": "revision", "item_ids": []}
RP = {"type": "roleplay", "item_ids": []}

def line(script, tr, en, ref=None):
    d = {"script": script, "transliteration": tr, "translation": en}
    if ref: d["audio_ref"] = ref
    return d

def turn(tid, ln, goal, expected, accept):
    return {"id": tid, "line": ln, "goal": goal, "expected_item_ids": expected, "accept": accept}

auto = {
  "character_id": "auto_driver_manju", "character_name": "Manju", "character_role": "Auto driver",
  "scene": "You're at an auto stand outside Cubbon Park. You need to get to Majestic bus station.",
  "reprompt": line("ಏನು? ಇನ್ನೊಂದ್ಸಲ ಹೇಳಿ.", "enu? innondsala heli.", "What? Say that again."),
  "turns": [
    turn("rp_ga_1", line("ಎಲ್ಲಿಗೆ ಹೋಗಬೇಕು ಸಾರ್?", "ellige hogbeku saar?", "Where to, sir?"), "Tell him you need to go to Majestic", ["ga_majestic_hogbeku"], ["hogbeku"]),
    turn("rp_ga_2", line("ನೂರು ರೂಪಾಯಿ ಆಗುತ್ತೆ.", "nooru rupaayi aagutte.", "It'll be a hundred rupees."), "Ask for the meter, or say it's too much", ["ga_meter_haaki", "ga_jaasti"], ["meter haaki", "jaasti", "kammi maadi"]),
    turn("rp_ga_3", line("ಬಂತು ಸಾರ್, ಮೆಜೆಸ್ಟಿಕ್.", "banthu saar, majestic.", "Here we are — Majestic."), "Ask him to stop here", ["ga_illi_nillisi"], ["nillisi"]),
    turn("rp_ga_4", line("ಎಂಬತ್ತು ರೂಪಾಯಿ.", "embattu rupaayi.", "Eighty rupees."), "Pay and thank him", ["ga_dhanyavaadagalu", "ga_chillare_ide"], ["dhanyavaadagalu", "chillare ide"]),
  ],
  "surprise": turn("rp_ga_surprise", line("ಮೀಟರ್ ಕೆಟ್ಟೋಗಿದೆ ಸಾರ್.", "meter kettogide saar.", "The meter's broken, sir."), "Surprise! Haggle: ask him to make it less", ["ga_kammi_maadi"], ["kammi maadi", "beda", "jaasti"]),
  "surprise_after": 2,
}
vendor = {
  "character_id": "vendor_lakshmamma", "character_name": "Lakshmamma", "character_role": "Vegetable vendor",
  "scene": "Saturday morning at Malleshwaram market. Lakshmamma's stall has the freshest onions.",
  "reprompt": line("ಏನಂದ್ರಿ?", "enandri?", "What did you say?"),
  "turns": [
    turn("rp_sh_1", line("ಬನ್ನಿ, ಏನು ಬೇಕು?", "banni, enu beku?", "Come, what do you need?"), "Ask for a kilo of onions", ["sh_ondu_kilo_eerulli_kodi"], ["eerulli kodi", "eerulli beku"]),
    turn("rp_sh_2", line("ಇನ್ನೇನು ಬೇಕು?", "innenu beku?", "Anything else?"), "Ask how much it came to", ["sh_eshtu_aaytu"], ["eshtu aaytu", "bele eshtu"]),
    turn("rp_sh_3", line("ಐವತ್ತು ರೂಪಾಯಿ. ಕವರ್ ಬೇಕಾ?", "aivattu rupaayi. cover beka?", "Fifty rupees. Need a bag?"), "Say you don't need a bag", ["sh_cover_beda"], ["cover beda", "beda"]),
    turn("rp_sh_4", line("ಹೇಗೆ ಕೊಡ್ತೀರಾ?", "hege kodtira?", "How will you pay?"), "Ask if UPI works", ["sh_upi_aagutta"], ["upi aagutta", "cash kodtini"]),
    turn("rp_sh_5", line("ಥ್ಯಾಂಕ್ಸ್, ಮತ್ತೆ ಬನ್ನಿ!", "thanks, matte banni!", "Thanks, come again!"), "Say see you again", ["sh_matte_sigona"], ["matte sigona", "sigona"]),
  ],
  "surprise": turn("rp_sh_surprise", line("ಅಯ್ಯೋ, ಯುಪಿಐ ಕೆಲಸ ಮಾಡ್ತಿಲ್ಲ!", "ayyo, upi kelsa maadtilla!", "Oh no, UPI isn't working!"), "Surprise! Offer to pay cash", ["sh_cash_kodtini"], ["cash kodtini"]),
  "surprise_after": 4,
}
neighbour = {
  "character_id": "neighbour_ravi", "character_name": "Ravi", "character_role": "Your neighbour",
  "scene": "Evening. You bump into Ravi by the gate after your day out.",
  "reprompt": line("ಹಾಂ?", "haan?", "Hm?"),
  "turns": [
    turn("rp_mg_1", line("ಇವತ್ತು ಎಲ್ಲಿಗೆ ಹೋಗಿದ್ರಿ?", "ivattu ellige hogidri?", "Where did you go today?"), "Say where you went", ["mg_hode"], ["hode"]),
    turn("rp_mg_2", line("ಏನು ತಗೊಂಡ್ರಿ?", "enu thagondri?", "What did you buy?"), "Say what you bought", ["mg_thagonde"], ["thagonde"]),
    turn("rp_mg_3", line("ನಾಳೆ ಸಿಗೋಣ್ವಾ?", "naale sigonva?", "Shall we meet tomorrow?"), "Agree to meet tomorrow", ["sh_matte_sigona"], ["sigona"]),
  ],
}

def level(lid, unit, n, title, desc, steps, rp=None):
    d = {"id": lid, "unit_id": unit, "number": n, "title": title, "description": desc, "steps": steps}
    if rp: d["roleplay"] = rp
    return d

ga = [
  level("ga_1","getting_around",1,"Hello, where?","Greet people and ask where things are.",[L("ga_namaskara","ga_elli"),L("ga_hogi","ga_banni"),L("ga_illi","ga_alli"),R]),
  level("ga_2","getting_around",2,"Left, right, straight","Give simple directions.",[L("ga_balakke","ga_edakke"),L("ga_neravaagi_hogi","ga_nillisi"),L("ga_swalpa","ga_munde"),R]),
  level("ga_3","getting_around",3,"The fare","Talk about the meter and the price.",[L("ga_eshtu","ga_meter_haaki"),L("ga_beda","ga_saaku"),L("ga_jaasti","ga_kammi_maadi"),R]),
  level("ga_4","getting_around",4,"Auto ride","Take an auto to Majestic with Manju.",[L("ga_majestic_hogbeku","ga_bartira"),L("ga_eshtu_aagutte","ga_illi_nillisi"),L("ga_chillare_ide","ga_dhanyavaadagalu"),R,RP],auto),
]
sh = [
  level("sh_1","shopping",1,"Hello at the stall","Greet the vendor and say what you want.",[L("sh_chennagiddira","sh_chennagiddini"),L("sh_idu","sh_adu"),L("sh_beku","sh_kodi"),R]),
  level("sh_2","shopping",2,"Vegetables","Name everyday vegetables and amounts.",[L("sh_eerulli","sh_aalugadde"),L("sh_kottambari_soppu","sh_menasinakaayi"),L("sh_ondu_kilo","sh_ardha_kilo"),R]),
  level("sh_3","shopping",3,"Prices","Ask prices and talk about quality.",[L("sh_bele_eshtu","sh_thumba"),L("sh_thaaja","sh_chennagide"),L("sh_hattu_rupaayi","sh_ippattu_rupaayi"),R]),
  level("sh_4","shopping",4,"Market run","Buy onions from Lakshmamma.",[L("sh_ondu_kilo_eerulli_kodi","sh_eshtu_aaytu"),L("sh_upi_aagutta","sh_cash_kodtini"),L("sh_cover_beda","sh_matte_sigona"),R,RP],vendor),
]
mg = [
  level("mg_1","day_out",1,"A day out","Tell your neighbour about your day.",[L("mg_naanu","mg_neevu"),L("mg_hode","mg_thagonde"),L("mg_ivattu","mg_naale"),R,RP],neighbour),
]

units = [
  {"id":"getting_around","title":"Getting around","native_title":"ಓಡಾಟ","description":"Autos, directions and fares.","icon":"directions","order":1,"status":"active","kind":"standard","requires":[],"level_ids":[l["id"] for l in ga]},
  {"id":"shopping","title":"Shopping","native_title":"ಶಾಪಿಂಗ್","description":"Markets, prices and paying.","icon":"shopping","order":2,"status":"active","kind":"standard","requires":[],"level_ids":[l["id"] for l in sh]},
  {"id":"day_out","title":"A day in Bengaluru","native_title":"ಬೆಂಗಳೂರಲ್ಲಿ ಒಂದು ದಿನ","description":"Mix everything you know.","icon":"merge","order":3,"status":"active","kind":"merge","requires":["getting_around","shopping"],"level_ids":[l["id"] for l in mg]},
  {"id":"eating_out","title":"Eating out","native_title":"ಹೋಟೆಲ್","description":"Order at a darshini.","icon":"food","order":4,"status":"locked","kind":"standard","requires":[],"level_ids":[]},
  {"id":"small_talk","title":"Small talk","native_title":"ಹರಟೆ","description":"Chat with neighbours.","icon":"chat","order":5,"status":"locked","kind":"standard","requires":[],"level_ids":[]},
]

w = lambda name, data: json.dump(data, open(f"{out}/{name}", "w", encoding="utf-8"), ensure_ascii=False, indent=2)
w("languages.json", languages)
w("kn/items.json", {"version": 1, "language": "kn", "items": items})
w("kn/units.json", {"version": 1, "language": "kn", "units": units})
w("kn/levels.json", {"version": 1, "language": "kn", "levels": ga + sh + mg})
print(len(items), "items")
