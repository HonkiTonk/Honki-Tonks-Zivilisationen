with SystemDatentypenHTSEB;
with ZufallsgeneratorenDatentypenHTSEB;

with SpeziesDatentypen;
with KarteneffekteDatentypen;
with KartenrohstoffeDatentypen;
with KartenverbesserungDatentypen;
with KartenerweiterungenDatentypen;
with KartenabmessungenRecord;

package KartenArrays is
   pragma Pure;

   type SichtbarkeitArray is array (SpeziesDatentypen.Spezies_Vorhanden_Enum'Range) of Boolean;
   -- Mehr davon einbauen um den Arbeitsspeicherverbrauch zu reduzieren? äöü
   for SichtbarkeitArray'Component_Size use 1;
   for SichtbarkeitArray'Size use 18;
   for SichtbarkeitArray'Alignment use 1;



   type FeldeffektArray is array (KarteneffekteDatentypen.Effekt_Kartenfeld_Vorhanden_Enum'Range) of Boolean;



   type FelderwertungArray is array (SpeziesDatentypen.Spezies_Vorhanden_Enum'Range) of ZufallsgeneratorenDatentypenHTSEB.Bewertung_Enum;



   type SichtbarkeitGesamtArray is array (SpeziesDatentypen.Spezies_Vorhanden_Enum'Range, SystemDatentypenHTSEB.AchtElemente'Range) of Boolean;

   type SichtbarkeitKoordinatenArray is array (SystemDatentypenHTSEB.AchtElemente'Range) of KartenabmessungenRecord.KartenfeldNaturalRecord;

   type RohstoffeArray is array (KartenrohstoffeDatentypen.Rohstoffanzahl_Enum'Range) of KartenrohstoffeDatentypen.Rohstoffe_Enum;
   type VerbesserungenArray is array (KartenverbesserungDatentypen.Verbesserungenanzahl_Enum) of KartenverbesserungDatentypen.Verbesserungen_Enum;


   type AusrichtungArray is array (0 .. 15) of KartenerweiterungenDatentypen.Ausrichtung_Vorhanden_Enum;
   type AusrichtungUmgebungArray is array (KartenerweiterungenDatentypen.Ausrichtung_Vorhanden_Enum'Range) of KartenerweiterungenDatentypen.Ausrichtung_Vorhanden_Enum;

end KartenArrays;
