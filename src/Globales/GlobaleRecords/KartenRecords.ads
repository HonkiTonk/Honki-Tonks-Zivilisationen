with KartenDatentypen;
with KartenzusatzgrundDatentypen;
with SpeziesDatentypen;
with KartenartDatentypen;
with KarteneffekteDatentypen;
with KartenbasisgrundDatentypen;
with KartenrohstoffeDatentypen;
with KartenerweiterungenDatentypen;

package KartenRecords is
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
   
   
   
   -- Kann nicht nach KartenArrays verschoben werden, da KartenArrays auf KartenRecords zugreift.
   -- Später mal eine bessere Lösung für finden. äöü
   type EffekteArray is array (KarteneffekteDatentypen.Effekt_Vorhanden_Enum'Range) of Boolean;
   type EffektbereichArray is array (EffekteArray'Range) of EffektbereichRecord;
   
   type SichtbarkeitArray is array (SpeziesDatentypen.Spezies_Vorhanden_Enum'Range) of Boolean;
   -- Mehr davon einbauen um den Arbeitsspeicherverbrauch zu reduzieren? äöü
   for SichtbarkeitArray'Component_Size use 1;
   for SichtbarkeitArray'Size use 18;
   for SichtbarkeitArray'Alignment use 1;
   
   
      
   type ImmerVorhandenRecord is record
      
      Basisgrund : KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum;
      Sichtbarkeit : SichtbarkeitArray;
      
   end record;
   
      
      
   type ZeigerRecord is record
      
      KoordinatenAktuell : KartenfeldNaturalRecord;
      KoordinatenAlt : KartenfeldNaturalRecord;
      
   end record;
   
   
   
   type KartenformSenkrechteRecord is record
      
      SenkrechteNorden : KartenartDatentypen.Kartenform_Senkrechte_Einstellbar_Enum;
      SenkrechteSüden : KartenartDatentypen.Kartenform_Senkrechte_Einstellbar_Enum;
      
   end record;
   
   
   
   type KartenformWaagerechteRecord is record
      
      WaagerechteWesten : KartenartDatentypen.Kartenform_Waagerechte_Einstellbar_Enum;
      WaagerechteOsten : KartenartDatentypen.Kartenform_Waagerechte_Einstellbar_Enum;
      
   end record;
   
   
   
   type KartenformRecord is record
      
      EbeneOben : KartenartDatentypen.Kartenform_Ebene_Einstellbar_Enum;
      EbeneUnten : KartenartDatentypen.Kartenform_Ebene_Einstellbar_Enum;
      SenkrechteNorden : KartenartDatentypen.Kartenform_Senkrechte_Einstellbar_Enum;
      SenkrechteSüden : KartenartDatentypen.Kartenform_Senkrechte_Einstellbar_Enum;
      WaagerechteWesten : KartenartDatentypen.Kartenform_Waagerechte_Einstellbar_Enum;
      WaagerechteOsten : KartenartDatentypen.Kartenform_Waagerechte_Einstellbar_Enum;
      
   end record;
   
   
   
   type KartenpoleRecord is record
      
      Nordpol : KartenartDatentypen.Kartenpole_Enum;
      Südpol : KartenartDatentypen.Kartenpole_Enum;
      Westpol : KartenartDatentypen.Kartenpole_Enum;
      Ostpol : KartenartDatentypen.Kartenpole_Enum;
      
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
   
   
   
   type PermanenteKartenparameterRecord is record
      
      Kartengröße : KartenfeldumgebungPositivRecord;
      Kartenebene : KartenebenenVorhandenRecord;
      Kartenform : KartenformRecord;
      
   end record;
   
   
   
   type TemporäreKartenparameterRecord is record
      
      Kartengröße : KartenfeldumgebungPositivRecord;
      Kartenebene : KartenebenenVorhandenRecord;
      Kartenform : KartenformRecord;
            
      Kartenart : KartenartDatentypen.Kartenart_Enum;
      Kartentemperatur : KartenartDatentypen.Kartentemperatur_Enum;
      Kartenrohstoffe : KartenrohstoffeDatentypen.Rohstoffanzahl_Enum;
      Kartenpole : KartenpoleRecord;
            
   end record;
   
   
   
   type UmgebungskreuzRecord is record
      
      Links : Boolean;
      Rechts : Boolean;
      Oben : Boolean;
      Unten : Boolean;
      
   end record;
   
   
   
   type UmgebungssternRecord is record
      
      Links_Oben_Enum : Boolean;
      Oben_Enum : Boolean;
      Rechts_Oben_Enum : Boolean;
      Rechts_Enum : Boolean;
      Rechts_Unten_Enum : Boolean;
      Unten_Enum : Boolean;
      Links_Unten_Enum : Boolean;
      Links_Enum : Boolean;
            
   end record;
   
   
   
   type BewegungsbewertungRecord is record
            
      Koordinaten : KartenfeldNaturalRecord;
      
      Bewertung : KartenDatentypen.SenkrechteNatural;
            
   end record;
   
   
   
   type WegRecord is record
      
      Wegart : KartenerweiterungenDatentypen.Wegart_Enum;
      
      Ausrichtung : KartenerweiterungenDatentypen.Ausrichtung_Enum;
      
   end record;
   
   
   
   type FlussRecord is record
      
      Flussart : KartenerweiterungenDatentypen.Flussart_Enum;
      
      Ausrichtung : KartenerweiterungenDatentypen.Ausrichtung_Enum;
      
   end record;
   
   
   
   type ZusatzgrundRecord is record
      
      Zusatzgrundart : KartenzusatzgrundDatentypen.Zusatzgrundart_Enum;
      
      Ausrichtung : KartenerweiterungenDatentypen.Ausrichtung_Enum;
      
   end record;
   
   
   
   type KartengrundRecord is record
      
      Basisgrund : KartenbasisgrundDatentypen.Basisgrund_Enum;
      Zusatzgrund : ZusatzgrundRecord;
      
   end record;
   
end KartenRecords;
