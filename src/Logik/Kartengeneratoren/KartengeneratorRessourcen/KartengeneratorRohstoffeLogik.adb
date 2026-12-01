with KartenDatentypen;
with KartenKonstanten;

with KartengeneratorVariablenLogik;
with KartengeneratorOberrohstoffeLogik;
with KartengeneratorUnterrohstoffeLogik;
with KartengeneratorKernrohstoffeLogik;
with LadezeitenAllgemeinesLogik;

package body KartengeneratorRohstoffeLogik is
   
   procedure Rohstoffgenerierung
   is
      use type KartenDatentypen.EbeneVorhanden;
      
      task RohstoffeKern;
      task RohstoffeUnterfläche;
      
      task body RohstoffeKern
      is begin
         
         case
           KartengeneratorVariablenLogik.KartenebenenLesen.EbeneAnfang
         is
            when KartenKonstanten.KernKonstante =>
               KartengeneratorKernrohstoffeLogik.Rohstoffe (LadezeitbasisExtern => LadezeitenAllgemeinesLogik.ZeiteinheitPlanetBerechnen);
            
            when others =>
               null;
         end case;
         
      end RohstoffeKern;
      
      
      
      task body RohstoffeUnterfläche
      is begin
         
         case
           KartengeneratorVariablenLogik.KartenebenenLesen.EbeneAnfang
         is
            when KartenDatentypen.EbeneUntergrund'Range =>
               KartengeneratorUnterrohstoffeLogik.Rohstoffe (LadezeitbasisExtern => LadezeitenAllgemeinesLogik.ZeiteinheitPlanetBerechnen);
            
            when others =>
               null;
         end case;
         
      end RohstoffeUnterfläche;
   
   begin

      case
        KartengeneratorVariablenLogik.KartenebenenLesen.EbeneEnde
      is
         when KartenDatentypen.EbeneOberfläche'Range =>
            KartengeneratorOberrohstoffeLogik.Rohstoffe (LadezeitbasisExtern => LadezeitenAllgemeinesLogik.ZeiteinheitPlanetBerechnen);
         
         when others =>
            null;
      end case;
      
   end Rohstoffgenerierung;

end KartengeneratorRohstoffeLogik;
