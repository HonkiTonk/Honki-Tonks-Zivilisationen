with KartenDatentypen;

package KartenabmessungenRecord is
   pragma Pure;
   
   type KartenfeldumgebungPositivRecord is record
      
      Senkrechte : KartenDatentypen.SenkrechtePositiv;
      Waagerechte : KartenDatentypen.WaagerechtePositiv;
      
   end record;
   
   
   
   type KartenfeldumgebungNaturalRecord is record
            
      Senkrechte : KartenDatentypen.SenkrechteNatural;
      Waagerechte : KartenDatentypen.WaagerechteNatural;
            
   end record;
   
   
   
   type KartenfeldumgebungRecord is record
      
      Senkrechte : KartenDatentypen.SenkrechteBasis;
      Waagerechte : KartenDatentypen.WaagerechteBasis;
      
   end record;
   
   
   
   type SichtweitePositiveRecord is record
      
      Senkrechte : KartenDatentypen.SenkrechteSichtweite;
      Waagerechte : KartenDatentypen.WaagerechteSichtweite;
      
   end record;
   
   
   
   type SichtweiteNaturalRecord is record
      
      Senkrechte : KartenDatentypen.SenkrechteSichtweiteNatural;
      Waagerechte : KartenDatentypen.WaagerechteSichtweiteNatural;
      
   end record;
   
   
   
   type UmgebungEinsRecord is record
      
      Senkrechte : KartenDatentypen.SenkrechteUmgebungEins;
      Waagerechte : KartenDatentypen.WaagerechteUmgebungEins;
      
   end record;
   
   
   
   type UmgebungZweiRecord is record
      
      Senkrechte : KartenDatentypen.SenkrechteUmgebungZwei;
      Waagerechte : KartenDatentypen.WaagerechteUmgebungZwei;
      
   end record;
   
   
   
   type UmgebungDreiRecord is record
      
      Senkrechte : KartenDatentypen.SenkrechteUmgebungDrei;
      Waagerechte : KartenDatentypen.WaagerechteUmgebungDrei;
      
   end record;
   
   
   
   type SenkrechteAnfangEndeRecord is record
      
      Anfang : KartenDatentypen.SenkrechteBasis;
      Ende : KartenDatentypen.SenkrechteBasis;
      
   end record;
   
   
   
   type WaagerechteAnfangEndeRecord is record
      
      Anfang : KartenDatentypen.WaagerechteBasis;
      Ende : KartenDatentypen.WaagerechteBasis;
      
   end record;
   
   
   
   type KartenfeldVorhandenRecord is record
      
      Ebene : KartenDatentypen.EbeneVorhanden;
      Senkrechte : KartenDatentypen.SenkrechtePositiv;
      Waagerechte : KartenDatentypen.WaagerechtePositiv;
      
   end record;
   
   
   
   type KartenfeldNaturalRecord is record
      
      Ebene : KartenDatentypen.EbeneBasis;
      Senkrechte : KartenDatentypen.SenkrechteNatural;
      Waagerechte : KartenDatentypen.WaagerechteNatural;
      
   end record;
   
   

   type KartenfeldRecord is record
      
      Ebene : KartenDatentypen.EbeneBasis;
      Senkrechte : KartenDatentypen.SenkrechteBasis;
      Waagerechte : KartenDatentypen.WaagerechteBasis;
      
   end record;
   
   
   
   -- Könnte man das nicht mit EffekthöheRecord zusammenführen? äöü
   type EffektbereichRecord is record
      
      SenkrechteAnfang : KartenDatentypen.SenkrechteBasis;
      SenkrechteEnde : KartenDatentypen.SenkrechteNatural;
      
      WaagerechteAnfang : KartenDatentypen.WaagerechteBasis;
      WaagerechteEnde : KartenDatentypen.WaagerechteNatural;
      
   end record;
   
   
   
   type EffekthöheRecord is record
      
      EbeneAnfang : KartenDatentypen.EbeneVorhanden;
      EbeneEnde : KartenDatentypen.EbeneVorhanden;
      
   end record;
   
   
   
   type LandgrößenNaturalRecord is record
      
      MinimaleSenkrechte : KartenDatentypen.SenkrechteNatural;
      MaximaleSenkrechte : KartenDatentypen.SenkrechteNatural;
      
      MinimaleWaagerechte : KartenDatentypen.WaagerechteNatural;
      MaximaleWaagerechte : KartenDatentypen.WaagerechteNatural;
      
   end record;
   
   
   
   type LandgrößenRecord is record
      
      MinimaleSenkrechte : KartenDatentypen.SenkrechtePositiv;
      MaximaleSenkrechte : KartenDatentypen.SenkrechtePositiv;
      
      MinimaleWaagerechte : KartenDatentypen.WaagerechtePositiv;
      MaximaleWaagerechte : KartenDatentypen.WaagerechtePositiv;
      
   end record;
   
   
   
   type KartenebenenVorhandenRecord is record
      
      EbeneAnfang : KartenDatentypen.EbeneAnfang;
      EbeneEnde : KartenDatentypen.EbeneEnde;
      
   end record;
   
      
      
   type ZeigerRecord is record
      
      KoordinatenAktuell : KartenfeldNaturalRecord;
      KoordinatenAlt : KartenfeldNaturalRecord;
      
   end record;

end KartenabmessungenRecord;
