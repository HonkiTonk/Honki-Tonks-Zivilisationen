with SpeziesDatentypen;
with EinheitenDatentypen;
with KartenabmessungenRecord;
with KartenRecordKonstanten;

package KIVariablen is
   pragma Elaborate_Body;

   Kriegszustand : Boolean;

   type StadtverbindungArray is array (SpeziesDatentypen.Spezies_Vorhanden_Enum'Range, EinheitenDatentypen.BewegungsplanBasis'Range) of KartenabmessungenRecord.KartenfeldNaturalRecord;
   Stadtverbindung : StadtverbindungArray := (others => (others => KartenRecordKonstanten.LeerKoordinate));

end KIVariablen;
