with KartenerweiterungenDatentypen;

-- Später die Beschreibungen noch um SpeziesExtern erweitern damit jede Spezies ihren eigenen Text haben kann? äöü
-- Gilt auch für alle anderen Beschreibungen die noch nicht Speziesspezifisch sind. äöü
-- Eventuell mehr als nur eine Zeile für alle Beschreibungen einbauen und nicht nur bei den Rohstoffen? äöü
-- Auch mal die Zahlen in Konstante packen. äöü
package body KartenbeschreibungenGrafik is

   function KurzbeschreibungBasisgrund
     (KartenGrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum)
      return Unbounded_Wide_Wide_String
   is begin
   
      return Kartentexte.Basisgrund (Zeilenmultiplikator * KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum'Pos (KartenGrundExtern) - Zeilenabzug);
      
   end KurzbeschreibungBasisgrund;
   
   
   
   function LangbeschreibungBasisgrund
     (KartenGrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum)
      return Unbounded_Wide_Wide_String
   is begin
   
      return Kartentexte.Basisgrund (Zeilenmultiplikator * KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum'Pos (KartenGrundExtern));
      
   end LangbeschreibungBasisgrund;
   


   function KurzbeschreibungZusatzgrund
     (KartenGrundExtern : in KartenzusatzgrundDatentypen.Zusatzgrundart_Vorhanden_Enum)
      return Unbounded_Wide_Wide_String
   is begin
   
      return Kartentexte.Zusatzgrund (Zeilenmultiplikator * KartenzusatzgrundDatentypen.Zusatzgrundart_Vorhanden_Enum'Pos (KartenGrundExtern) - Zeilenabzug);
      
   end KurzbeschreibungZusatzgrund;
   


   function LangbeschreibungZusatzgrund
     (KartenGrundExtern : in KartenzusatzgrundDatentypen.Zusatzgrundart_Vorhanden_Enum)
      return Unbounded_Wide_Wide_String
   is begin
   
      return Kartentexte.Zusatzgrund (Zeilenmultiplikator * KartenzusatzgrundDatentypen.Zusatzgrundart_Vorhanden_Enum'Pos (KartenGrundExtern));
      
   end LangbeschreibungZusatzgrund;
   
   
   
   function KurzbeschreibungFluss
     (KartenFlussExtern : in KartenRecords.FlussRecord)
      return Unbounded_Wide_Wide_String
   is begin
      
      case
        KartenFlussExtern.Ausrichtung
      is
         when KartenerweiterungenDatentypen.Einzeln_Enum =>
            return Kartentexte.Flüsse (4 * KartenerweiterungenDatentypen.Flussart_Vorhanden_Enum'Pos (KartenFlussExtern.Flussart) - 3);
                        
         when others =>
            return Kartentexte.Flüsse (4 * KartenerweiterungenDatentypen.Flussart_Vorhanden_Enum'Pos (KartenFlussExtern.Flussart) - 1);
      end case;
      
   end KurzbeschreibungFluss;
   
   
   
   function LangbeschreibungFluss
     (KartenFlussExtern : in KartenRecords.FlussRecord)
      return Unbounded_Wide_Wide_String
   is begin
      
      case
        KartenFlussExtern.Ausrichtung
      is
         when KartenerweiterungenDatentypen.Einzeln_Enum =>
            return Kartentexte.Flüsse (4 * KartenerweiterungenDatentypen.Flussart_Vorhanden_Enum'Pos (KartenFlussExtern.Flussart) - 2);
            
         when others =>
            return Kartentexte.Flüsse (4 * KartenerweiterungenDatentypen.Flussart_Vorhanden_Enum'Pos (KartenFlussExtern.Flussart));
      end case;
      
   end LangbeschreibungFluss;
   
   
   
   function Rohstoffname
     (KartenRohstoffeExtern : in KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum)
      return Unbounded_Wide_Wide_String
   is begin
   
      return Kartentexte.Rohstoffe (Rohstoffzeilen * KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum'Pos (KartenRohstoffeExtern) - Rohstoffbenennung);
      
   end Rohstoffname;
   
   
   
   function Rohstoffinformationen
     (KartenRohstoffeExtern : in KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum)
      return Unbounded_Wide_Wide_String
   is begin
   
      return Kartentexte.Rohstoffe (Rohstoffzeilen * KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum'Pos (KartenRohstoffeExtern));
      
   end Rohstoffinformationen;
   
   
   
   function KurzbeschreibungFeldeffekte
     (FeldeffekteExtern : in KarteneffekteDatentypen.Effekt_Kartenfeld_Vorhanden_Enum)
      return Unbounded_Wide_Wide_String
   is begin
      
      return Kartentexte.Feldeffekte (Zeilenmultiplikator * KarteneffekteDatentypen.Effekt_Kartenfeld_Vorhanden_Enum'Pos (FeldeffekteExtern) - Zeilenabzug);
      
   end KurzbeschreibungFeldeffekte;
   
   
   
   function LangbeschreibungFeldeffekte
     (FeldeffekteExtern : in KarteneffekteDatentypen.Effekt_Kartenfeld_Vorhanden_Enum)
      return Unbounded_Wide_Wide_String
   is begin
      
      return Kartentexte.Feldeffekte (Zeilenmultiplikator * KarteneffekteDatentypen.Effekt_Kartenfeld_Vorhanden_Enum'Pos (FeldeffekteExtern));
      
   end LangbeschreibungFeldeffekte;

end KartenbeschreibungenGrafik;
