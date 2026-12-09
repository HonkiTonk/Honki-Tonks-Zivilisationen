with SpeziesDatentypen;
with ProduktionDatentypen;
with KampfDatentypen;
with KarteneffekteDatentypen;

with Contracts;

package LeseEffekteDatenbank is
   pragma Elaborate_Body;

   function Produktion
     (EffektExtern : in KarteneffekteDatentypen.Effekt_Kartenfeld_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      ProduktionsartExtern : in ProduktionDatentypen.Produktion_Enum)
      return ProduktionDatentypen.Produktionsbonus
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function Kampf
     (EffektExtern : in KarteneffekteDatentypen.Effekt_Kartenfeld_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      KampfartExtern : in KampfDatentypen.Kampf_Enum)
      return KampfDatentypen.Kampfbonus
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );

end LeseEffekteDatenbank;
