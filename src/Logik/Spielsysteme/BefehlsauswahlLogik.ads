with SpeziesDatentypen;
with RueckgabeDatentypen;

private with TastenbelegungDatentypen;

with Contracts;

package BefehlsauswahlLogik is
   pragma Elaborate_Body;

   function Befehlsauswahl
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return RueckgabeDatentypen.Rückgabe_Werte_Enum
     with
       Pre => (
                 Contracts.SpeziesSpieler (SpeziesExtern => SpeziesExtern)
              );
   
private
   
   -- Das hier immer identisch mit den Werten in SpielLogik halten oder mal in GlobaleKonstanten auslagern. äöü
   Spielmenü : constant RueckgabeDatentypen.Auswahl_Enum := RueckgabeDatentypen.Auswahl_Enum'First;
   Rundenende : constant RueckgabeDatentypen.Auswahl_Enum := RueckgabeDatentypen.Auswahl_Enum'Succ (Spielmenü);
      
   Befehl : TastenbelegungDatentypen.Allgemeine_Belegung_Enum;
   
   
   
   function Tasteneingabe
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      BefehlExtern : in TastenbelegungDatentypen.Allgemeine_Belegung_Enum)
      return RueckgabeDatentypen.Rückgabe_Werte_Enum
     with
       Pre => (
                 Contracts.SpeziesSpieler (SpeziesExtern => SpeziesExtern)
              );

end BefehlsauswahlLogik;
