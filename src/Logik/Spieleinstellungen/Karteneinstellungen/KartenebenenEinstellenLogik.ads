private with RueckgabeDatentypen;
private with KartenabmessungenRecord;

package KartenebenenEinstellenLogik is
   pragma Elaborate_Body;

   procedure Kartenebene;
   
private
   
   OrbitHimmel : constant RueckgabeDatentypen.Auswahl_Enum := RueckgabeDatentypen.Auswahl_Enum'First;
   HimmelOberfläche : constant RueckgabeDatentypen.Auswahl_Enum := RueckgabeDatentypen.Auswahl_Enum'Succ (OrbitHimmel);
   OberUnterfläche : constant RueckgabeDatentypen.Auswahl_Enum := RueckgabeDatentypen.Auswahl_Enum'Succ (HimmelOberfläche);
   UnterOberfläche : constant RueckgabeDatentypen.Auswahl_Enum := RueckgabeDatentypen.Auswahl_Enum'Succ (OberUnterfläche);
   UnterflächeKern : constant RueckgabeDatentypen.Auswahl_Enum := RueckgabeDatentypen.Auswahl_Enum'Succ (UnterOberfläche);
   Standardebenen : constant RueckgabeDatentypen.Auswahl_Enum := RueckgabeDatentypen.Auswahl_Enum'Succ (UnterflächeKern);
   Zufall : constant RueckgabeDatentypen.Auswahl_Enum := RueckgabeDatentypen.Auswahl_Enum'Succ (Standardebenen);
   
   KartenebeneAuswahl : RueckgabeDatentypen.Rückgabe_Werte_Enum;
   
   Ebene : KartenabmessungenRecord.KartenebenenVorhandenRecord;
      
   procedure SpeziesTests
     (EbenenExtern : in KartenabmessungenRecord.KartenebenenVorhandenRecord);
   
   
   
   function KartenebenenTests
     (EingabeExtern : in RueckgabeDatentypen.Kartenebenen_Enum)
      return KartenabmessungenRecord.KartenebenenVorhandenRecord;

end KartenebenenEinstellenLogik;
