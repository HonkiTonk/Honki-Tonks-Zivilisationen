with KartenDatentypen;
with SpeziesDatentypen;
with EinheitenDatentypen;
with StadtRecords;
with StadtKonstanten;
with KartenabmessungenRecord;

with LeseWeltkarteneinstellungen;
with LeseSpeziesbelegung;
with LeseGrenzen;

package StadtumgebungErreichbarLogik is
   pragma Elaborate_Body;
   use type SpeziesDatentypen.Spieler_Enum;
   use type KartenDatentypen.SenkrechteBasis;
   use type KartenDatentypen.WaagerechteBasis;
   
   function UmgebungErreichbar
     (StadtKoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      StadtSpeziesNummerExtern : in StadtRecords.SpeziesStadtnummerRecord;
      IDExtern : in EinheitenDatentypen.EinheitenIDBasis)
      return KartenabmessungenRecord.KartenfeldNaturalRecord
     with
       Pre => (
                 StadtKoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 StadtKoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
               and
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => StadtSpeziesNummerExtern.Spezies) /= SpeziesDatentypen.Leer_Spieler_Enum
               and
                 StadtSpeziesNummerExtern.Nummer in StadtKonstanten.AnfangNummer .. LeseGrenzen.Städtegrenzen (SpeziesExtern => StadtSpeziesNummerExtern.Spezies)
              ),
           
       Post => (
                  UmgebungErreichbar'Result.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
                and
                  UmgebungErreichbar'Result.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
               );
   
private
   
   BereitsGetestet : KartenabmessungenRecord.UmgebungZweiRecord;
   
   Umgebung : KartenabmessungenRecord.UmgebungDreiRecord;
   Stadtumgebung : KartenabmessungenRecord.UmgebungDreiRecord;
   
   KartenWert : KartenabmessungenRecord.KartenfeldNaturalRecord;
   KartenWertZwei : KartenabmessungenRecord.KartenfeldNaturalRecord;
   
   
   
   function Prüfungen
     (StadtKoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      StadtSpeziesNummerExtern : in StadtRecords.SpeziesStadtnummerRecord;
      IDExtern : in EinheitenDatentypen.EinheitenIDBasis;
      AktuelleKoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return Boolean
     with
       Pre => (
                 StadtKoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 StadtKoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
               and
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => StadtSpeziesNummerExtern.Spezies) /= SpeziesDatentypen.Leer_Spieler_Enum
               and
                 StadtSpeziesNummerExtern.Nummer in StadtKonstanten.AnfangNummer .. LeseGrenzen.Städtegrenzen (SpeziesExtern => StadtSpeziesNummerExtern.Spezies)
               and
                 AktuelleKoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 AktuelleKoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
              );
   
end StadtumgebungErreichbarLogik;
