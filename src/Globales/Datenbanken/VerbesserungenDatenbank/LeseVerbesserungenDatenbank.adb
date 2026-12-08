with VerbesserungenDatenbank;
with ProduktionKonstanten;
with KampfKonstanten;
with EinheitenKonstanten;

package body LeseVerbesserungenDatenbank is
      
   function PassierbarkeitWeg
     (WegartExtern : in KartenerweiterungenDatentypen.Wegart_Enum;
      UmgebungExtern : in EinheitenDatentypen.Passierbarkeit_Enum)
      return Boolean
   is begin
      
      case
        WegartExtern
      is
         when KartenerweiterungenDatentypen.Leer_Wegart_Enum =>
            return False;
            
         when others =>
            return VerbesserungenDatenbank.Wegeliste (WegartExtern).Passierbarkeit (UmgebungExtern);
      end case;
      
   end PassierbarkeitWeg;
   
   
   
   function BewegungWeg
     (WegartExtern : in KartenerweiterungenDatentypen.Wegart_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return EinheitenDatentypen.BewegungspunkteBasis
   is begin
      
      case
        WegartExtern
      is
         when KartenerweiterungenDatentypen.Leer_Wegart_Enum =>
            return EinheitenKonstanten.LeerBewegungspunkte;
            
         when others =>
            return VerbesserungenDatenbank.Wegeliste (WegartExtern).Bewegung (SpeziesExtern);
      end case;
      
   end BewegungWeg;
   
      
   
   function ProduktionVerbesserung
     (VerbesserungExtern : in KartenverbesserungDatentypen.Verbesserungen_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      ProduktionsartExtern : in ProduktionDatentypen.Produktion_Enum)
      return ProduktionDatentypen.Produktionsbonus
   is begin
      
      case
        VerbesserungExtern
      is
         when KartenverbesserungDatentypen.Leer_Verbesserungen_Enum =>
            return ProduktionKonstanten.LeerBonus;
            
         when others =>
            return VerbesserungenDatenbank.Verbesserungenliste (VerbesserungExtern).Wirtschaft (ProduktionsartExtern, SpeziesExtern);
      end case;
      
   end ProduktionVerbesserung;
   
      
   
   function ProduktionWeg
     (WegartExtern : in KartenerweiterungenDatentypen.Wegart_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      ProduktionsartExtern : in ProduktionDatentypen.Produktion_Enum)
      return ProduktionDatentypen.Produktionsbonus
   is begin
      
      case
        WegartExtern
      is
         when KartenerweiterungenDatentypen.Leer_Wegart_Enum =>
            return ProduktionKonstanten.LeerBonus;
            
         when others =>
            return VerbesserungenDatenbank.Wegeliste (WegartExtern).Wirtschaft (ProduktionsartExtern, SpeziesExtern);
      end case;
      
   end ProduktionWeg;
   
   
   
   function KampfVerbesserung
     (VerbesserungExtern : in KartenverbesserungDatentypen.Verbesserungen_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      KampfartExtern : in KampfDatentypen.Kampf_Enum)
      return KampfDatentypen.Kampfbonus
   is begin
      
      case
        VerbesserungExtern
      is
         when KartenverbesserungDatentypen.Leer_Verbesserungen_Enum =>
            return KampfKonstanten.LeerBonus;
            
         when others =>
            return VerbesserungenDatenbank.Verbesserungenliste (VerbesserungExtern).Kampf (KampfartExtern, SpeziesExtern);
      end case;
      
   end KampfVerbesserung;
   
      
   
   function KampfWeg
     (WegartExtern : in KartenerweiterungenDatentypen.Wegart_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      KampfartExtern : in KampfDatentypen.Kampf_Enum)
      return KampfDatentypen.Kampfbonus
   is begin
      
      case
        WegartExtern
      is
         when KartenerweiterungenDatentypen.Leer_Wegart_Enum =>
            return KampfKonstanten.LeerBonus;
            
         when others =>
            return VerbesserungenDatenbank.Wegeliste (WegartExtern).Kampf (KampfartExtern, SpeziesExtern);
      end case;
      
   end KampfWeg;

end LeseVerbesserungenDatenbank;
