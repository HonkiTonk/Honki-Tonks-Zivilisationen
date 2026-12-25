package body TexturenfelderVariablenGrafik is

   function BasisgrundRechteck
     (BasisgrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum)
      return Sf.Graphics.Rect.sfIntRect
   is begin
      
      return Basisgrund (BasisgrundExtern);
      
   end BasisgrundRechteck;
   
   
   
   function BasisgrundVektor
     (BasisgrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum)
      return Sf.System.Vector2.sfVector2f
   is begin
      
      return (Float (Basisgrund (BasisgrundExtern).width), Float (Basisgrund (BasisgrundExtern).height));
      
   end BasisgrundVektor;
   
   
   
   function ZusatzgrundRechteck
     (ZusatzgrundExtern : in KartenRecords.ZusatzgrundRecord)
      return Sf.Graphics.Rect.sfIntRect
   is begin
      
      return Zusatzgrund (ZusatzgrundExtern.Zusatzgrundart, ZusatzgrundExtern.Ausrichtung);
      
   end ZusatzgrundRechteck;
   
   
   
   function ZusatzgrundVektor
     (ZusatzgrundExtern : in KartenRecords.ZusatzgrundRecord)
      return Sf.System.Vector2.sfVector2f
   is begin
      
      return (Float (Zusatzgrund (ZusatzgrundExtern.Zusatzgrundart, ZusatzgrundExtern.Ausrichtung).width), Float (Zusatzgrund (ZusatzgrundExtern.Zusatzgrundart, ZusatzgrundExtern.Ausrichtung).height));
      
   end ZusatzgrundVektor;
   
   
   
   function FlussRechteck
     (FlussExtern : in KartenRecords.FlussRecord)
      return Sf.Graphics.Rect.sfIntRect
   is begin
      
      return Flüsse (FlussExtern.Flussart, FlussExtern.Ausrichtung);
      
   end FlussRechteck;
   
   
   
   function FlussVektor
     (FlussExtern : in KartenRecords.FlussRecord)
      return Sf.System.Vector2.sfVector2f
   is begin
      
      return (Float (Flüsse (FlussExtern.Flussart, FlussExtern.Ausrichtung).width), Float (Flüsse (FlussExtern.Flussart, FlussExtern.Ausrichtung).height));
      
   end FlussVektor;
   
   
   
   function RohstoffeRechteck
     (RohstoffeExtern : in KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum)
      return Sf.Graphics.Rect.sfIntRect
   is begin
      
      return Rohstoffe (RohstoffeExtern);
      
   end RohstoffeRechteck;
   
   
   
   function RohstoffeVektor
     (RohstoffeExtern : in KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum)
      return Sf.System.Vector2.sfVector2f
   is begin
      
      return (Float (Rohstoffe (RohstoffeExtern).width), Float (Rohstoffe (RohstoffeExtern).height));
      
   end RohstoffeVektor;
   
   
   
   function VerbesserungRechteck
     (VerbesserungExtern : in KartenverbesserungDatentypen.Verbesserungen_Vorhanden_Enum)
      return Sf.Graphics.Rect.sfIntRect
   is begin
      
      return Verbesserungen (VerbesserungExtern);
      
   end VerbesserungRechteck;
   
   
   
   function VerbesserungVektor
     (VerbesserungExtern : in KartenverbesserungDatentypen.Verbesserungen_Vorhanden_Enum)
      return Sf.System.Vector2.sfVector2f
   is begin
      
      return (Float (Verbesserungen (VerbesserungExtern).width), Float (Verbesserungen (VerbesserungExtern).height));
      
   end VerbesserungVektor;
   
   
   
   function WegeRechteck
     (WegExtern : in KartenRecords.WegRecord)
      return Sf.Graphics.Rect.sfIntRect
   is begin
      
      return Wege (WegExtern.Wegart, WegExtern.Ausrichtung);
      
   end WegeRechteck;
   
   
   
   function WegeVektor
     (WegExtern : in KartenRecords.WegRecord)
      return Sf.System.Vector2.sfVector2f
   is begin
      
      return (Float (Wege (WegExtern.Wegart, WegExtern.Ausrichtung).width), Float (Wege (WegExtern.Wegart, WegExtern.Ausrichtung).height));
      
   end WegeVektor;
   
   
   
   function FeldeffekteRechteck
     (FeldeffektedExtern : in KarteneffekteDatentypen.Effekt_Vorhanden_Enum)
      return Sf.Graphics.Rect.sfIntRect
   is begin
      
      return Feldeffekte (FeldeffektedExtern);
      
   end FeldeffekteRechteck;
   
   
   
   function FeldeffekteVektor
     (FeldeffektedExtern : in KarteneffekteDatentypen.Effekt_Vorhanden_Enum)
      return Sf.System.Vector2.sfVector2f
   is begin
      
      return (Float (Feldeffekte (FeldeffektedExtern).width), Float (Feldeffekte (FeldeffektedExtern).height));
      
   end FeldeffekteVektor;
   
   
   
   function AllgemeinesSpezienRechteck
     (HintergrundExtern : in GrafikDatentypen.Hintergrund_Spezienspezifisch_Anzeige_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return Sf.Graphics.Rect.sfIntRect
   is begin
      
      return AllgemeinesSpezien (SpeziesExtern, HintergrundExtern);
      
   end AllgemeinesSpezienRechteck;
   
   
   
   function AllgemeinesSpezienVektor
     (HintergrundExtern : in GrafikDatentypen.Hintergrund_Spezienspezifisch_Anzeige_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return Sf.System.Vector2.sfVector2f
   is begin
      
      return (Float (AllgemeinesSpezien (SpeziesExtern, HintergrundExtern).width), Float (AllgemeinesSpezien (SpeziesExtern, HintergrundExtern).height));
      
   end AllgemeinesSpezienVektor;
   
   
   
   -- Einheiten/Gebäude und Spezies in den gemeinsamen Record umwandeln. äöü
   function EinheitenRechteck
     (EinheitExtern : in EinheitenDatentypen.EinheitenIDVorhanden;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return Sf.Graphics.Rect.sfIntRect
   is begin
      
      return Einheiten (SpeziesExtern, EinheitExtern);
      
   end EinheitenRechteck;
   
   
   
   function EinheitenVektor
     (EinheitExtern : in EinheitenDatentypen.EinheitenIDVorhanden;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return Sf.System.Vector2.sfVector2f
   is begin
      
      return (Float (Einheiten (SpeziesExtern, EinheitExtern).width), Float (Einheiten (SpeziesExtern, EinheitExtern).height));
      
   end EinheitenVektor;
   
   
   
   function GebäudeRechteck
     (GebäudeExtern : in StadtDatentypen.GebäudeIDVorhanden;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return Sf.Graphics.Rect.sfIntRect
   is begin
      
      return Gebäude (SpeziesExtern, GebäudeExtern);
      
   end GebäudeRechteck;
   
   
   
   function GebäudeVektor
     (GebäudeExtern : in StadtDatentypen.GebäudeIDVorhanden;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return Sf.System.Vector2.sfVector2f
   is begin
      
      return (Float (Gebäude (SpeziesExtern, GebäudeExtern).width), Float (Gebäude (SpeziesExtern, GebäudeExtern).height));
      
   end GebäudeVektor;
   
   
   
   function AllgemeinesRechteck
     (HintergrundExtern : in GrafikDatentypen.Hintergrund_Gesamt_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Enum)
      return Sf.Graphics.Rect.sfIntRect
   is begin
      
      case
        HintergrundExtern
      is
         when GrafikDatentypen.Hintergrund_Intro_Enum'Range =>
            return Intro (HintergrundExtern);
            
         when GrafikDatentypen.Hintergrund_Kartenformen_Enum'Range =>
            return Kartenformen (HintergrundExtern);
            
         when GrafikDatentypen.Hintergrund_Einheitenbefehle_Enum'Range =>
            null;
            
         when GrafikDatentypen.Hintergrund_Anzeige_Enum'Range =>
            return Allgemeines (HintergrundExtern);
            
         when GrafikDatentypen.Hintergrund_Spezienspezifisch_Anzeige_Enum'Range =>
            return AllgemeinesSpezien (SpeziesExtern, HintergrundExtern);
            
         when GrafikDatentypen.Hintergrund_Abspann_Enum'Range =>
            return Abspann (HintergrundExtern);
      end case;
      
      return (1, 1, 1, 1);
      
   end AllgemeinesRechteck;
   
   
   
   function AllgemeinesVektor
     (HintergrundExtern : in GrafikDatentypen.Hintergrund_Gesamt_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Enum)
      return Sf.System.Vector2.sfVector2f
   is begin
      
      case
        HintergrundExtern
      is
         when GrafikDatentypen.Hintergrund_Intro_Enum'Range =>
            return (Float (Intro (HintergrundExtern).width), Float (Intro (HintergrundExtern).height));
            
         when GrafikDatentypen.Hintergrund_Kartenformen_Enum'Range =>
            return (Float (Kartenformen (HintergrundExtern).width), Float (Kartenformen (HintergrundExtern).height));
            
         when GrafikDatentypen.Hintergrund_Einheitenbefehle_Enum'Range =>
            null;
            
         when GrafikDatentypen.Hintergrund_Anzeige_Enum'Range =>
            return (Float (Allgemeines (HintergrundExtern).width), Float (Allgemeines (HintergrundExtern).height));
            
         when GrafikDatentypen.Hintergrund_Spezienspezifisch_Anzeige_Enum'Range =>
            return (Float (AllgemeinesSpezien (SpeziesExtern, HintergrundExtern).width), Float (AllgemeinesSpezien (SpeziesExtern, HintergrundExtern).height));
                        
         when GrafikDatentypen.Hintergrund_Abspann_Enum'Range =>
            return (Float (Abspann (HintergrundExtern).width), Float (Abspann (HintergrundExtern).height));
      end case;
      
      return (1.00, 1.00);
      
   end AllgemeinesVektor;
   
   
   
   function KartenbefehleRechteck
     (BefehlExtern : in TastenbelegungDatentypen.Kartenbefehle_Enum)
      return Sf.Graphics.Rect.sfIntRect
   is begin
      
      return Kartenbefehle (BefehlExtern);
      
   end KartenbefehleRechteck;
   
   
   
   function KartenbefehleVektor
     (BefehlExtern : in TastenbelegungDatentypen.Kartenbefehle_Enum)
      return Sf.System.Vector2.sfVector2f
   is begin
      
      return (Float (Kartenbefehle (BefehlExtern).width), Float (Kartenbefehle (BefehlExtern).height));
      
   end KartenbefehleVektor;
   
   
   
   function EinheitenbefehleRechteck
     (BefehlExtern : in BefehleDatentypen.Einheiten_Aufgaben_Enum)
      return Sf.Graphics.Rect.sfIntRect
   is begin
      
      return Einheitenbefehle (BefehlExtern);
      
   end EinheitenbefehleRechteck;
   
   
   
   function EinheitenbefehleVektor
     (BefehlExtern : in BefehleDatentypen.Einheiten_Aufgaben_Enum)
      return Sf.System.Vector2.sfVector2f
   is begin
      
      return (Float (Einheitenbefehle (BefehlExtern).width), Float (Einheitenbefehle (BefehlExtern).height));
      
   end EinheitenbefehleVektor;
   
end TexturenfelderVariablenGrafik;
