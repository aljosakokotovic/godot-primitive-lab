# Godot Primitive Lab – Laboratorij 3D-oblik

**Avtor:** Aljoša Kokotovič  
**Predmet:** Razvoj računalniških iger  
**Študijsko leto:** 2026/27  
**Izbrana tema:** Godot – Geometrija in sredstva – Ustvarjanje osnovnih oblik

## 1. Namen projekta in izbrana funkcionalnost

Projekt je interaktivna 3D-demonstracija ustvarjanja osnovnih geometrijskih oblik v pogonu Godot. Uporabnik lahko izbira med kocko, kroglo, valjem in stožcem, jih vrti, enakomerno povečuje ali pomanjšuje, spreminja njihovo barvo in obnovi začetno stanje. Na zaslonu so prikazana navodila za upravljanje.

Raziskovana funkcionalnost so vgrajene geometrije `PrimitiveMesh`, njihovi parametri in prikaz z vozliščem `MeshInstance3D`. Posebej je prikazano, kako lahko s spremembo parametrov valja nastane stožec ter kako se geometrija, transformacije in material povežejo v delujočo sceno.

## 2. Utemeljitev izbire

Godot je primeren za to demonstracijo, ker omogoča ustvarjanje osnovnih oblik v urejevalniku in v skripti GDScript. Rezultat je mogoče takoj pregledati in spreminjati med izvajanjem. Za prikaz izbrane funkcionalnosti zadostujejo vgrajene oblike, zato je mogoče postopek preučiti brez uvoza zunanjih 3D-modelov.

Tema omogoča jasno razlikovanje med tremi sestavnimi deli 3D-predmeta:

| Sestavni del | Vloga v projektu |
| --- | --- |
| Geometrija oziroma `mesh` | Določa obliko predmeta, na primer kocko ali kroglo. |
| Transformacija | Določa položaj, zasuk in merilo vozlišča `Shape`. |
| Material | Določa videz površine; v demonstraciji spreminjamo osnovno barvo. |

Interaktivno upravljanje omogoča neposredno opazovanje učinkov posamezne spremembe. Obseg je dovolj majhen za pregled kode in predstavitev izbrane funkcionalnosti v petih minutah.

## 3. Razvojno okolje in zagon

| Nastavitev | Uporabljena vrednost |
| --- | --- |
| Pogon | Godot Engine 4.8, standardna izdaja |
| Skriptni jezik | GDScript |
| Izrisovalnik | Compatibility |
| Razvojno okolje | macOS, Apple M4 |
| Glavna scena | `main.tscn` |
| Skripta za upravljanje oblike | `shape.gd` |

### Zagon iz repozitorija

1. Prenesi [Godot Engine 4.8](https://godotengine.org/download/archive/4.8-stable/), standardno izdajo za svoj operacijski sistem.
2. Na strani tega repozitorija izberi **Code → Download ZIP** in razširi arhiv ali repozitorij kloniraj z Gitom.
3. V Godotovem upravljalniku projektov izberi **Import** in poišči datoteko `project.godot` v preneseni mapi.
4. Odpri projekt v urejevalniku. Ob prvem odprtju počakaj, da Godot pripravi projektne vire.
5. Zaženi projekt z gumbom **Run Project** oziroma s tipko **F5**. Če Godot zahteva izbiro glavne scene, izberi `main.tscn`.
6. Klikni v prikaz aplikacije, da sprejema vnose s tipkovnice.

Za projekt zadostujejo vgrajene funkcionalnosti Godota; dodatne razširitve in zunanji modeli niso potrebni. Opisano razvojno okolje je macOS. Delovanje na drugih operacijskih sistemih je treba preveriti ločeno.

## 4. Upravljanje

Za izbiro oblik uporabi številke v zgornji vrstici tipkovnice.

| Tipka | Delovanje |
| --- | --- |
| `1` | Izbira kocke |
| `2` | Izbira krogle |
| `3` | Izbira valja |
| `4` | Izbira stožca |
| Leva/desna puščica | Vrtenje v nasprotnih smereh okoli navpične osi Y med držanjem tipke |
| Puščica gor | Povečevanje med držanjem tipke |
| Puščica dol | Pomanjševanje med držanjem tipke |
| `C` | Naslednja barva: rdeča, modra, zelena, rumena, vijolična, nato ponovno rdeča |
| `R` | Ponastavitev na rdečo kocko prvotnih mer, položaja in zasuka |

Faktor velikosti je omejen na interval od `0.3` do `2.0`. Pri menjavi geometrije se ohranijo trenutna barva, zasuk in merilo. Ponastavitev obnovi tudi spremenljivke, ki hranijo trenutno velikost in indeks barve.

## 5. Zaslonski posnetek demonstracije

> **Pred oddajo:** dodaj dejanski posnetek delujoče aplikacije v mapo `docs/` z imenom `demo.png`. Na njem naj bodo vidni 3D-oblika, tla, senca ter naslov in navodila. Ko dodaš sliko, izbriši to opombo. Spodnja povezava bo nato prikazala sliko v README.

![Laboratorij 3D-oblik: prikaz geometrije, osvetlitve in navodil za upravljanje](docs/demo.png)

## 6. Zgradba projekta

### Pomembne datoteke

| Datoteka | Namen |
| --- | --- |
| `project.godot` | Nastavitve projekta in povezava z glavno sceno |
| [main.tscn](main.tscn) | 3D-scena z obliko, tlemi, kamero, osvetlitvijo in uporabniškim vmesnikom |
| [shape.gd](shape.gd) | Ustvarjanje in preklapljanje oblik, vrtenje, skaliranje, barve in ponastavitev |
| `README.md` | Opis teme, postopka, uporabe in ocene rezultata |
| `docs/demo.png` | Zaslonski posnetek demonstracije |

### Vozlišča scene

| Vozlišče | Tip | Neposredni starš | Namen |
| --- | --- | --- | --- |
| `Main` | `Node3D` | – | Korensko vozlišče scene |
| `Shape` | `MeshInstance3D` | `Main` | Prikaz trenutno izbrane geometrije; pripeta skripta `shape.gd` |
| `Camera3D` | `Camera3D` | `Main` | Pogled na demonstracijo |
| `DirectionalLight3D` | `DirectionalLight3D` | `Main` | Usmerjena osvetlitev in sence |
| `Ground` | `MeshInstance3D` | `Main` | Tla z geometrijo `PlaneMesh` |
| `WorldEnvironment` | `WorldEnvironment` | `Main` | Nastavitve okolja in ambientalne osvetlitve |
| `HUD` | `CanvasLayer` | `Main` | Plast uporabniškega vmesnika |
| `InfoBox` | `VBoxContainer` | `HUD` | Navpična razporeditev napisov |
| `Title` | `Label` | `InfoBox` | Naslov demonstracije |
| `Instructions` | `Label` | `InfoBox` | Navodila za upravljanje |

## 7. Postopek izdelave in razlaga delovanja

### 7.1 Ustvarjanje osnovne scene

Najprej je bila ustvarjena scena `main.tscn` s korenskim vozliščem `Main`. Vozlišču `Shape` je bila v urejevalniku dodeljena geometrija `BoxMesh`. Dodana sta bila kamera in smerna luč, nato še tla in ambientalna osvetlitev, ki izboljša vidnost neosvetljenih ploskev.

Tla so velika `10 × 10` enot in ležijo na višini `Y = -0.5`. Kamera opazuje obliko od strani in nekoliko od zgoraj, kar omogoča razlikovanje med ploskvami in opazovanje sence.

### 7.2 Ustvarjanje geometrije v GDScriptu

Skripta je pripeta na `Shape` in razširja `MeshInstance3D`. Ob izbiri nove oblike ustvari ustrezen vir in ga dodeli lastnosti `mesh`. V sceni ostane isto vozlišče `Shape`, spreminja se njegova geometrija.

| Prikaz | Uporabljeni vir | Parametri pri faktorju velikosti `1` |
| --- | --- | --- |
| Kocka | `BoxMesh` | Privzeta velikost `(1, 1, 1)` |
| Krogla | `SphereMesh` | `radius = 0.5`, `height = 1.0` |
| Valj | `CylinderMesh` | `top_radius = 0.5`, `bottom_radius = 0.5`, `height = 1.0` |
| Stožec | `CylinderMesh` | `top_radius = 0.0`, `bottom_radius = 0.5`, `height = 1.0` |

Ključni primer je ustvarjanje stožca:

```gdscript
var cone := CylinderMesh.new()
cone.top_radius = 0.0
cone.bottom_radius = 0.5
cone.height = 1.0
mesh = cone
```

Zgornja ploskev valja se pri polmeru `0` zoži v konico. Primer pokaže, kako lahko ista vrsta geometrijskega vira s spremembo parametrov predstavlja različni obliki.

### 7.3 Vnos in vrtenje

Funkcija `_unhandled_key_input()` obravnava posamezne pritiske za izbiro oblike, menjavo barve in ponastavitev. Pogoj `event.pressed and not event.echo` upošteva prvi pritisk ter preskoči sprostitev in ponavljajoče dogodke med držanjem tipke.

Funkcija `_process(delta)` pri vsaki sličici preverja držanje puščic: leva in desna določata vrtenje, gor in dol pa spreminjanje velikosti. Vrtenje uporablja hitrost `90` stopinj na sekundo, smer in pretečeni čas `delta`. Izračunani kot se pretvori v radiane za klic `rotate_y()`. Tako je hitrost vrtenja časovno določena in ni vezana na nespremenljiv zasuk pri vsaki sličici.

### 7.4 Skaliranje in stik s tlemi

Spremenljivka `size_factor` hrani trenutni faktor velikosti. Funkcija `clampf()` ga omeji med `0.3` in `2.0`, izraz `Vector3.ONE * size_factor` pa določi enako merilo po vseh treh oseh.

Ker so vse prikazane osnovne oblike visoke eno enoto, se njihovo središče sproti postavi na:

```gdscript
position.y = -0.5 + size_factor / 2.0
```

Višina središča je višina tal plus polovica trenutne višine oblike. Spodnji rob tako ostane na tleh tudi med spreminjanjem merila. Ta izračun velja za uporabljene, pokončno postavljene oblike in vrtenje okoli osi Y.

### 7.5 Material, barve in ponastavitev

Ob zagonu se ustvari `StandardMaterial3D` in dodeli vozlišču:

```gdscript
shape_material = StandardMaterial3D.new()
material_override = shape_material
```

Tipka `C` premakne indeks barve na naslednje mesto v seznamu. Operacija modulo omogoča vrnitev na prvo barvo. Izbrana barva se nastavi z lastnostjo `albedo_color`.

Funkcija `reset_shape()` obnovi kocko, začetni zasuk, položaj, merilo in barvo. Ponastavi tudi `size_factor` in `color_index`, zato so prikaz in podatki za nadaljnje upravljanje usklajeni. Ista funkcija se uporabi v `_ready()` in ob pritisku `R`.

### 7.6 Napisi na zaslonu

Naslov in navodila sta prikazana z vozlišči `Label` na plasti `CanvasLayer`. Vsebnik `VBoxContainer` ju razporedi navpično. Uporabniški vmesnik ostane na zaslonu med spreminjanjem 3D-oblike.

## 8. Osem scenarijev možne uporabe

Spodnji scenariji predstavljajo možnosti za uporabo preučene funkcionalnosti pri razvoju drugih projektov.

| Št. | Scenarij | Konkreten primer uporabe |
| --- | --- | --- |
| 1 | Prototipiranje igralnih nivojev | Z ravninami in kvadri se hitro postavijo tla, stene in ploščadi za preverjanje razporeditve prostora. |
| 2 | Začasni modeli igralcev in nasprotnikov | Krogla ali sestavljen model iz osnovnih oblik predstavlja lik med razvojem, preden je izdelan končni 3D-model. |
| 3 | Stilizirani elementi okolja | Valj predstavlja deblo, stožec krošnjo, krogla pa kamen ali grm; osnovne oblike postanejo gradniki preprostega prizora. |
| 4 | Izobraževalna aplikacija | Uporabnik primerja kocko, kroglo, valj in stožec ter opazuje njihove mere in videz iz različnih smeri. |
| 5 | Geometrijska ugankarska igra | Razlikovanje oblik in barv se uporabi za sestavljanje vzorcev ali razvrščanje predmetov po pravilih. |
| 6 | Preprost urejevalnik prizorov | Uporabnik izbira osnovne oblike ter jim določa položaj, merilo in barvo kot gradnike lastne scene. |
| 7 | Preizkušanje materialov in osvetlitve | Isti material se prikaže na ravnih in zaobljenih površinah, da se primerja učinek svetlobe in barve. |
| 8 | Osnovni konfigurator izdelkov | Iz kvadrov in valjev se sestavi poenostavljen model mize ali police za prikaz različnih mer in barvnih kombinacij. |

## 9. Preverjanje delovanja

Naslednji postopek omogoča ponovitev funkcionalnega preizkusa:

| Korak | Pričakovani rezultat |
| --- | --- |
| Zaženi aplikacijo. | Prikažejo se rdeča kocka, tla, osvetlitev in navodila. |
| Zaporedoma pritisni `1`, `2`, `3` in `4`. | Na istem mestu se prikažejo kocka, krogla, valj in stožec. |
| Pri kocki drži levo in nato desno puščico. | Kocka se vrti v nasprotnih smereh; po sprostitvi tipke se ustavi. |
| Drži puščico gor, nato dol. | Oblika se povečuje oziroma pomanjšuje do nastavljenih omejitev, njen spodnji rob pa ostane na tleh. |
| Večkrat pritisni `C`. | Barve se ciklično menjajo; po petih pritiskih se ponovi začetna barva. |
| Spremeni barvo in velikost ter zamenjaj geometrijo. | Nova oblika ohrani trenutni material, merilo in zasuk. |
| Spusti druge tipke in pritisni `R`. | Obnovi se rdeča kocka začetnih mer, položaja in zasuka. Naslednji pritisk `C` izbere modro. |

Preverjanje je namenjeno delovanju uporabniških funkcij. Projekt ne vsebuje meritev zmogljivosti ali primerjave hitrosti med različnimi napravami.

## 10. Kritična ocena rezultata

### Prednosti

- **Neposreden prikaz sprememb:** uporabnik vidi učinek menjave geometrije, vrtenja, merila in barve med izvajanjem.
- **Pregledna izvedba:** eno vozlišče `Shape` in skripta omogočata povezavo med dogodkom na tipkovnici in spremembo prikaza.
- **Uporabni parametri osnovnih oblik:** primer valja in stožca pokaže, kako iz istega vira nastaneta različni obliki.
- **Ponovljiv prikaz:** ponastavitev omogoča obnovitev enakega začetnega stanja med predstavitvijo.

### Ugotovitve med izdelavo

Pri osvetlitvi je bilo opazno, da je bila stran kocke brez neposredne svetlobe povsem črna. Dodana ambientalna osvetlitev je izboljšala vidnost te ploskve in olajšala opazovanje geometrije.

Pri spreminjanju barve se je pokazalo, da ustvarjanje materiala in nastavitev njegove barve še ne določita materiala, ki ga predmet uporablja. Potrebna je povezava `material_override = shape_material`. Ta povezava omogoča, da se spreminja dejansko prikazani material in da se barva ohrani ob menjavi geometrije.

Pri skaliranju je bilo treba poleg merila prilagoditi višino središča. Tako spodnji del povečane oblike ne seže pod ravnino tal.

### Omejitve

- Osnovne oblike so primerne za prototipe in preproste predmete; zahtevnejši liki in podrobni modeli potrebujejo dodatno modeliranje.
- Vrtenje krogle, valja in stožca okoli osi Y je zaradi njihove simetrije ter enotne barve skoraj neopazno. Učinek je najlažje pokazati na kocki.
- Izračun višine predpostavlja osnovno višino ene enote in pokončno orientacijo. Za različne višine modelov ali nagibanje okoli drugih osi bi bilo treba izračun prilagoditi.
- Stik s tlemi je dosežen z izračunom položaja. Demonstracija ne vključuje simulacije padanja ali fizikalnih trkov.
- Merilo je omejeno na enakomerno spreminjanje vseh treh osi. Polmeri, višine in število segmentov so določeni v kodi, uporabniški vmesnik pa jih med izvajanjem ne nastavlja neposredno.

Rezultat je primeren za prikaz ustvarjanja in osnovnega upravljanja 3D-geometrije. Pri uporabi v večjem projektu bi bilo smiselno dodati urejanje parametrov posamezne oblike in preveriti vpliv količine ter podrobnosti geometrije na zmogljivost.

## 11. Potek predstavitve do pet minut

Predstavitev poteka s pomočjo tega repozitorija in zagnane aplikacije.

| Čas | Vsebina |
| --- | --- |
| 0:00–0:30 | Izbrana tema, cilj projekta in razlogi za izbiro Godota |
| 0:30–2:00 | Prikaz oblik in upravljanja: vrtenje, velikost, barve ter ponastavitev |
| 2:00–3:30 | Pregled `shape.gd`: ustvarjanje stožca, dogodki tipkovnice, `delta`, merilo in material |
| 3:30–4:30 | Primeri možne uporabe ter ključne ugotovitve in omejitve |
| 4:30–5:00 | Ocena primernosti osnovnih oblik in zaključek demonstracije |

## 12. Viri in dokumentacija

- [Godot 4.8: PrimitiveMesh](https://docs.godotengine.org/en/4.8/classes/class_primitivemesh.html) – vgrajene osnovne geometrije.
- [Godot 4.8: CylinderMesh](https://docs.godotengine.org/en/4.8/classes/class_cylindermesh.html) – parametri valja in ustvarjanje stožca.
- [Godot 4.8: Node3D](https://docs.godotengine.org/en/4.8/classes/class_node3d.html) – položaj, vrtenje in merilo.
- [Godot 4.8: Node](https://docs.godotengine.org/en/4.8/classes/class_node.html) – življenjski cikel, obdelava sličic in vhodnih dogodkov.
- [Godot 4.8: Standard Material 3D](https://docs.godotengine.org/en/4.8/tutorials/3d/standard_material_3d.html) – material in videz površine.
- [Godot 4.8: CanvasLayer](https://docs.godotengine.org/en/4.8/classes/class_canvaslayer.html) – plast za prikaz uporabniškega vmesnika.

V repozitorij sodijo projektne datoteke, skripta, dokumentacija in posnetek demonstracije. Godotov ustvarjeni predpomnilnik `.godot/` naj bo izključen z datoteko `.gitignore`; glej [navodila za upravljanje različic v Godotu](https://docs.godotengine.org/en/4.8/tutorials/best_practices/version_control_systems.html).
