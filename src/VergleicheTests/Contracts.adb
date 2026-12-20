with KartenDatentypen;

with LeseWeltkarteneinstellungen;
with LeseSpeziesbelegung;

package body Contracts is

   function Koordinatenprüfung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return Boolean
   is
      use type KartenDatentypen.EbeneBasis;
      use type KartenDatentypen.SenkrechteBasis;
      use type KartenDatentypen.WaagerechteBasis;
   begin
      
      if
        KoordinatenExtern.Ebene <= LeseWeltkarteneinstellungen.EbeneEnde
        and
          KoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
          and
            KoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
      then
         return True;
      
      else
         return False;
      end if;
      
   end Koordinatenprüfung;
   
   
   
   function VorhandeneKoordinatenprüfung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldVorhandenRecord)
      return Boolean
   is
      use type KartenDatentypen.SenkrechteBasis;
      use type KartenDatentypen.WaagerechteBasis;
   begin
      
      if
        KoordinatenExtern.Ebene in LeseWeltkarteneinstellungen.EbeneAnfang .. LeseWeltkarteneinstellungen.EbeneEnde
        and
          KoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
          and
            KoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
      then
         return True;
      
      else
         return False;
      end if;
      
   end VorhandeneKoordinatenprüfung;
   
   
   
   function Ladezeiten
     (LadezeitbasisExtern : in SystemDatentypenHTSEB.LadezeitBasis)
      return Boolean
   is begin
      
      if
        LadezeitbasisExtern > 0.00
        and
          LadezeitbasisExtern <= 100.00
      then
         return True;
         
      else
         return False;
      end if;
      
   end Ladezeiten;
   
   
   
   function SpeziesSpieler
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return Boolean
   is begin
      
      case
        LeseSpeziesbelegung.Belegung (SpeziesExtern => SpeziesExtern)
      is
         when SpeziesDatentypen.Mensch_Spieler_Enum =>
            return True;
            
         when others =>
            return False;
      end case;
      
   end SpeziesSpieler;
   
   
   
   function SpeziesKI
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return Boolean
   is begin
      
      case
        LeseSpeziesbelegung.Belegung (SpeziesExtern => SpeziesExtern)
      is
         when SpeziesDatentypen.KI_Spieler_Enum =>
            return True;
            
         when others =>
            return False;
      end case;
      
   end SpeziesKI;
     
   
   
   function SpeziesBelegt
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return Boolean
   is begin
      
      case
        LeseSpeziesbelegung.Belegung (SpeziesExtern => SpeziesExtern)
      is
         when SpeziesDatentypen.Leer_Spieler_Enum =>
            return False;
            
         when others =>
            return True;
      end case;
      
   end SpeziesBelegt;

end Contracts;
