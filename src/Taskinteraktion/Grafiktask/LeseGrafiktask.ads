with Ada.Calendar; use Ada.Calendar;
with Ada.Strings.Wide_Wide_Unbounded; use Ada.Strings.Wide_Wide_Unbounded;

with SystemDatentypenHTSEB;

with GrafikDatentypen;
with MenueDatentypen;
with SpeziesDatentypen;
with StadtDatentypen;
with EinheitenDatentypen;
with TextnummernKonstanten;
with EinheitenRecords;
with SystemRecords;
with KartenabmessungenRecord;

-- Hier noch Contracts einbauen. äöü
package LeseGrafiktask is
   pragma Elaborate_Body;

   function FensterErzeugen
     return Boolean;
   
   function IntroBeenden
     return Boolean;
   
   function FensterEntfernen
     return Boolean;
   
   function FensterAnpassen
     return GrafikDatentypen.Fenster_Anpassen_Enum;
   
   function Abspann
     return GrafikDatentypen.Hintergrund_Abspann_Enum;
   
   function SchriftartSetzen
     return Boolean;
   
   function SchriftgrößeSetzen
     return Boolean;
   
   function SchriftfarbeSetzen
     return Boolean;
   
   function SchriftstilSetzen
     return Boolean;
   
   function SchriftrahmenSetzen
     return Boolean;
   
   function TextSetzen
     return Boolean;
   
   function Darstellung
     return GrafikDatentypen.Aktuelle_Anzeige_Enum;
   
   function Menü
     return MenueDatentypen.Welches_Menü_Enum;
   
   function KIRechnet
     return SpeziesDatentypen.Spezies_Enum;
   
   function AktiveSpezies
     return SpeziesDatentypen.Spezies_Enum;
   
   function KontaktiereSpezies
     return SpeziesDatentypen.Spezies_Enum;
   
   function Stadtnummer
     return StadtDatentypen.StädtebereichBasis;
   
   function Einheitnummer
     return EinheitenDatentypen.EinheitenbereichBasis;
   
   function GeheZu
     return KartenabmessungenRecord.KartenfeldNaturalRecord;
   
   function Seitenauswahl
     return Boolean;
   
   function Löschauswahl
     return Boolean;
   
   function Endauswahl
     return SystemDatentypenHTSEB.EigenesNatural;
   
   function Gesamtauswahl
     return SystemRecords.DoppelauswahlRecord;
   
   function Erstauswahl
     return SystemDatentypenHTSEB.EigenerInteger;
   
   function Zweitauswahl
     return SystemDatentypenHTSEB.EigenerInteger;
   
   function StadtEinheitAuswahl
     return EinheitenRecords.AuswahlRecord;
   
   -- Für den BauprojektRecord und seiner Erweiterung mal eine Funktion schreiben. äöü
   function Gebäudeauswahl
     return StadtDatentypen.GebäudeIDBasis;
   
   function Einheitenauswahl
     return EinheitenDatentypen.EinheitenIDBasis;
   
   function Tasteneingabe
     return Boolean;
   
   function Texteingabe
     return Boolean;
   
   function Zeichenanzahl
     return SystemDatentypenHTSEB.EigenesNatural;
   
   function Vorzeicheneingabe
     return Boolean;
   
   function Eingabeart
     return GrafikDatentypen.Eingabe_Enum;
   
   function Zahleneingabe
     return SystemDatentypenHTSEB.EigenesNatural;
   
   function MaustasteGehalten
     return Boolean;
   
   function TastaturtasteGehalten
     return Boolean;
   
   function Spielmeldung
     return TextnummernKonstanten.Spielmeldungen;
   
   function Spielmeldungszeit
     return Time;
   
   function Fragenanzeige
     return SystemDatentypenHTSEB.EigenesNatural;
   
   function Einheitenbewegung
     return Boolean;
   
   function EinheitBewegt
     return Boolean;
   
   function Einheitenbewegungsbereich
     return Boolean;
   
   function Spielstandname
     return Boolean;
   
   function SpeichernLaden
     return Boolean;
   
   function Dateiname
     return Unbounded_Wide_Wide_String;
   
   function Editorart
     return GrafikDatentypen.Editor_Enum;

end LeseGrafiktask;
