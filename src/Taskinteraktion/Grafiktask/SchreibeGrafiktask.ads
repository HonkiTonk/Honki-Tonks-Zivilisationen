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
with StadtRecords;
with SystemRecords;
with KartenabmessungenRecord;

package SchreibeGrafiktask is
   pragma Elaborate_Body;

   procedure FensterErzeugen
     (JaNeinExtern : in Boolean);
   
   procedure IntroBeenden
     (JaNeinExtern : in Boolean);
   
   procedure FensterEntfernen
     (JaNeinExtern : in Boolean);
   
   procedure FensterAnpassen
     (AnpassungExtern : in GrafikDatentypen.Fenster_Anpassen_Enum);
   
   procedure Abspann
     (AbspannExtern : in GrafikDatentypen.Hintergrund_Abspann_Enum);
   
   procedure SchriftartSetzen
     (JaNeinExtern : in Boolean);
   
   procedure SchriftgrößeSetzen
     (JaNeinExtern : in Boolean);
   
   procedure SchriftfarbeSetzen
     (JaNeinExtern : in Boolean);
   
   procedure SchriftstilSetzen
     (JaNeinExtern : in Boolean);
   
   procedure SchriftrahmenSetzen
     (JaNeinExtern : in Boolean);
   
   procedure TextSetzen
     (JaNeinExtern : in Boolean);
   
   procedure Darstellung
     (DarstellungExtern : in GrafikDatentypen.Aktuelle_Anzeige_Enum);
   
   procedure Menü
     (MenüExtern : in MenueDatentypen.Welches_Menü_Enum);
   
   procedure KIRechnet
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Enum);
   
   procedure AktiveSpezies
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Enum);
   
   procedure KontaktierteSpezies
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Enum);
   
   procedure Stadtnummer
     (StadtnummerExtern : in StadtDatentypen.StädtebereichBasis);
   
   procedure Einheitnummer
     (EinheitnummerExtern : in EinheitenDatentypen.EinheitenbereichBasis);
   
   procedure GeheZu
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord);
   
   procedure Seitenauswahl
     (JaNeinExtern : in Boolean);
   
   procedure Löschauswahl
     (JaNeinExtern : in Boolean);
   
   procedure Endauswahl
     (AuswahlExtern : in SystemDatentypenHTSEB.EigenesNatural);
   
   procedure Gesamtauswahl
     (AuswahlExtern : in SystemRecords.DoppelauswahlRecord);
   
   procedure Erstauswahl
     (AuswahlExtern : in SystemDatentypenHTSEB.EigenerInteger);
   
   procedure Zweitauswahl
     (AuswahlExtern : in SystemDatentypenHTSEB.EigenerInteger);
   
   procedure StadtEinheitAuswahl
     (AuswahlExtern : in EinheitenRecords.AuswahlRecord);
   
   procedure Gebäudeauswahl
     (GebäudeExtern : in StadtDatentypen.GebäudeIDBasis);
   
   procedure Einheitenauswahl
     (EinheitExtern : in EinheitenDatentypen.EinheitenIDBasis);
   
   procedure Bauauswahl
     (AuswahlExtern : in StadtRecords.BauprojektRecord);
   
   procedure Tasteneingabe
     (JaNeinExtern : in Boolean);
   
   procedure Texteingabe
     (JaNeinExtern : in Boolean;
      ZeichenanzahlExtern : in SystemDatentypenHTSEB.EigenesNatural);
   
   procedure Vorzeicheneingabe
     (JaNeinExtern : in Boolean);
   
   procedure Eingabeart
     (EingabeartExtern : in GrafikDatentypen.Eingabe_Enum);
   
   procedure Zahleneingabe
     (ZahlExtern : in SystemDatentypenHTSEB.EigenesNatural);
   
   procedure MaustasteGehalten
     (JaNeinExtern : in Boolean);
   
   procedure TastaturtasteGehalten
     (JaNeinExtern : in Boolean);
   
   procedure Spielmeldung
     (MeldungExtern : in TextnummernKonstanten.Spielmeldungen);
   
   procedure Spielmeldungszeit
     (ZeitExtern : in Time);
   
   procedure Fragenanzeige
     (FrageExtern : in SystemDatentypenHTSEB.EigenesNatural);
   
   procedure Einheitenbewegung
     (JaNeinExtern : in Boolean);
   
   procedure EinheitBewegt
     (JaNeinExtern : in Boolean);
   
   procedure Einheitenbewegungsbereich
     (JaNeinExtern : in Boolean);
   
   procedure Spielstandname
     (JaNeinExtern : in Boolean);
   
   procedure SpeichernLaden
     (JaNeinExtern : in Boolean);
   
   procedure Dateiname
     (DateinameExtern : in Unbounded_Wide_Wide_String);
   
   procedure Editorart
     (EditorartExtern : in GrafikDatentypen.Editor_Enum);

end SchreibeGrafiktask;
