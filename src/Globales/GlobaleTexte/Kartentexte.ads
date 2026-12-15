with ArraysHTSEB;
with TextKonstantenHTSEB;

with KartenzusatzgrundDatentypen;
with KartenverbesserungDatentypen;
with KartenerweiterungenDatentypen;
with KartenrohstoffeDatentypen;
with KarteneffekteDatentypen;
with KartenbasisgrundDatentypen;

package Kartentexte is
   pragma Elaborate_Body;
   
   NameBeschreibungMultiplikator : constant Positive := 2;
   SeeFlussMultiplikator : constant Positive := 2;
   
   Basisgrund : ArraysHTSEB.AllgemeinesTextArray (1 .. NameBeschreibungMultiplikator * KartenbasisgrundDatentypen.Basisgrund_Enum'Pos (KartenbasisgrundDatentypen.Basisgrund_Enum'Last))
     := (others => TextKonstantenHTSEB.FehlenderText);
   Zusatzgrund : ArraysHTSEB.AllgemeinesTextArray (1 .. NameBeschreibungMultiplikator * KartenzusatzgrundDatentypen.Zusatzgrundart_Enum'Pos (KartenzusatzgrundDatentypen.Zusatzgrundart_Enum'Last))
     := (others => TextKonstantenHTSEB.FehlenderText);
   
   Flüsse : ArraysHTSEB.AllgemeinesTextArray (1 .. NameBeschreibungMultiplikator * SeeFlussMultiplikator * KartenerweiterungenDatentypen.Flussart_Enum'Pos (KartenerweiterungenDatentypen.Flussart_Enum'Last))
     := (others => TextKonstantenHTSEB.FehlenderText);
   Feldeffekte : ArraysHTSEB.AllgemeinesTextArray (1 .. NameBeschreibungMultiplikator * KarteneffekteDatentypen.Effekt_Kartenfeld_Vorhanden_Enum'Pos (KarteneffekteDatentypen.Effekt_Kartenfeld_Vorhanden_Enum'Last))
     := (others => TextKonstantenHTSEB.FehlenderText);
   
   Verbesserungen : ArraysHTSEB.AllgemeinesTextArray (1 .. NameBeschreibungMultiplikator * KartenverbesserungDatentypen.Verbesserungen_Enum'Pos (KartenverbesserungDatentypen.Verbesserungen_Enum'Last))
     := (others => TextKonstantenHTSEB.FehlenderText);
   Wege : ArraysHTSEB.AllgemeinesTextArray (1 .. NameBeschreibungMultiplikator * KartenerweiterungenDatentypen.Wegart_Enum'Pos (KartenerweiterungenDatentypen.Wegart_Enum'Last))
     := (others => TextKonstantenHTSEB.FehlenderText);
   
   
   Rohstofftextmultiplikator : constant Positive := 4;
   Rohstoffe : ArraysHTSEB.AllgemeinesTextArray (1 .. Rohstofftextmultiplikator * KartenrohstoffeDatentypen.Rohstoffe_Enum'Pos (KartenrohstoffeDatentypen.Rohstoffe_Enum'Last))
     := (others => TextKonstantenHTSEB.FehlenderText);

end Kartentexte;
