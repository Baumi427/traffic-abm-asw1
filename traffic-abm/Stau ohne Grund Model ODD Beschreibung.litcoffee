# Stau ohne Grund Model ODD Beschreibung

## 1. Zweck und Muster
Das Modell simuliert die Entstehung von einem Phantomstau, also einem Stau aus dem Nichts. Es soll zeigen, dass durch Reaktionszeitverzögerungen das System in einen Chaotischen Zustand gerät und der Verkehrsfluss ins stocken kommt obwohl es keine Einflüsse von Außen gibt.

## 2. Entitäten, Zustandsvariablen und Skalen
Es gibt 22 Fahrzeuge (Agenten), welche keine bestimmte Gruppe an Personen darstellen soll.
Es gibt eine 230 Meter lange einspurige Fahrbahn welche durch eine Wrapparound-Programmierung dafür sorgt, dass die Agenten rechts raus fahren und links wieder rein kommen.
Die Fahrzeuge fahren mit einer Geschweindigkeit von ~30 km/h    
Sie halten einen Mindestabstand von 10 Meter zum Vorderfahrzeug ein.

## 3. Prozessübersicht und Terminplanung
Es gibt drei Prozesse in diesem Modell welches jedes Fahrzeug pro Zeitschritt ausführt: 
1. Jedes Fahrzeug misst den Abstand zum Vorausfahrenden Fahrzeug.
2. Jedes Fahrzeug passt die jeweilige Geschwindkeit an den Vordermann an. 
Kleiner als 10 Meter Abstad - Fahrzeug bremst. 
Größer als 10 Meter Abstand - Fahrzeug beschleunigt auf ~30 km/h.
3. Jedes Fahrzeug fährt gemäß der neuen Geschwindigkeit der Fahrbahn entlang vorwärts.


## 4. Designkonzepte
Das Modell ist emergent, da kein Fahrzeug beabsichtigt stehen zu bleiben oder einen Stau zu bilden, aber durch die Abhängigkeit des Sicherheitsabstands geht ein Bremsverhalten durch alle Fahrzeuge was einen Stau zur Folge hat. Dieser Stau verläuft gegen die Fahrtrichtung.

_Sensing_ ist in diesem Modell wichtig: Die Fahrzeuge sehen hierbei nur das vorausfahrende Fahrzeug und nehmen keine anderen wahr. 

Das Modell umfasst _Interaktionen_, wenn auch nur indirekt über den Sicherheitsabstand.

## 5. Initialisierung
Die 22 Fahrzeuge werden gleichmäßig auf der Fahrbahn verteilt und haben die gleiche Anfangsgeschwindigkeit von ~30 km/h. Durch die minimale Abweichung von den gewünschten 30 km/h entsteht früher oder später der Effekt des Phantomstaus.

## 6. Eingabedaten
Die Umgebung wird als statisch angenommen. Die Dynamik im Modell geht alleinig von den Fahrzeugen aus. Das Modell verwendet keine echten Verkehrsdaten welche hier miteinbezogen werden.

## 7. Submodelle
Das Bewegungs-Submodell definiert genau, wie die Fahrzeuge entscheiden, ob sie beschleunigen oder bremsen. Erstens wird definiert, zu "beschleunigen", um auf die gewünschte Geschwindigkeit von ~30 km/h zu gelangen; Wenn das vorausfahrende Fahrzeug näher als der Sicherheitsabstand von 10 Metern ist, bremst das dahinter liegende Fahrzeug auf 0 km/h ab. Alle Fahrzeuge benutzen den selben Anfangswert von 30 km/h. Bei einem beliebigen Zeitschritt, bekommt ein beliebiges Fahrzeug, eine randomisierte Geschwindigkeit welche um 0,5 km/h zu der Anfangsgeschwindigkeit abweicht. Hierbei spielt es keine Rolle ob schneller oder langsamer.

