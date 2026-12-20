with KartenDatentypen;
with KartenzusatzgrundDatentypen;
with KartenartDatentypen;
with KarteneffekteDatentypen;
with KartenbasisgrundDatentypen;
with KartenrohstoffeDatentypen;
with KartenerweiterungenDatentypen;
with KartenabmessungenRecord;
with KartenArrays;

package KartenRecords is
   pragma Pure;
   
   -- Kann nicht nach KartenArrays verschoben werden, da KartenArrays auf KartenRecords zugreift.
   -- Später mal eine bessere Lösung für finden. äöü
   type EffekteArray is array (KarteneffekteDatentypen.Effekt_Vorhanden_Enum'Range) of Boolean;
   type EffektbereichArray is array (EffekteArray'Range) of KartenabmessungenRecord.EffektbereichRecord;
   
   
      
   type ImmerVorhandenRecord is record
      
      Basisgrund : KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum;
      Sichtbarkeit : KartenArrays.SichtbarkeitArray;
      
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
   
   
   
   type PermanenteKartenparameterRecord is record
      
      Kartengröße : KartenabmessungenRecord.KartenfeldumgebungPositivRecord;
      Kartenebene : KartenabmessungenRecord.KartenebenenVorhandenRecord;
      Kartenform : KartenformRecord;
      
   end record;
   
   
   
   type TemporäreKartenparameterRecord is record
      
      Kartengröße : KartenabmessungenRecord.KartenfeldumgebungPositivRecord;
      Kartenebene : KartenabmessungenRecord.KartenebenenVorhandenRecord;
      Kartenform : KartenformRecord;
            
      Kartenart : KartenartDatentypen.Kartenart_Enum;
      Kartentemperatur : KartenartDatentypen.Kartentemperatur_Enum;
      Kartenrohstoffe : KartenrohstoffeDatentypen.Rohstoffanzahl_Enum;
      Kartenpole : KartenpoleRecord;
            
   end record;
   
   
   
   type BewegungsbewertungRecord is record
            
      Koordinaten : KartenabmessungenRecord.KartenfeldNaturalRecord;
      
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
