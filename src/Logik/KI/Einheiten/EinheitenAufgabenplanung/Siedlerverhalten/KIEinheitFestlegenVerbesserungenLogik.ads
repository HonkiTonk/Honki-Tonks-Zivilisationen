with SpeziesDatentypen;
with EinheitenRecords;
with EinheitenKonstanten;

private with KartenabmessungenRecord;
private with StadtRecords;
private with EinheitenDatentypen;
private with KartenDatentypen;
private with StadtKonstanten;

with LeseGrenzen;
with LeseSpeziesbelegung;

private with LeseWeltkarteneinstellungen;

package KIEinheitFestlegenVerbesserungenLogik is
   pragma Elaborate_Body;
   use type SpeziesDatentypen.Spieler_Enum;

   function StadtumgebungVerbessern
     (EinheitSpeziesNummerExtern : in EinheitenRecords.SpeziesEinheitnummerRecord)
      return Boolean
     with
       Pre => (
                 EinheitSpeziesNummerExtern.Nummer in EinheitenKonstanten.AnfangNummer .. LeseGrenzen.Einheitengrenze (SpeziesExtern => EinheitSpeziesNummerExtern.Spezies)
               and
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => EinheitSpeziesNummerExtern.Spezies) = SpeziesDatentypen.KI_Spieler_Enum
              );

private
   use type KartenDatentypen.SenkrechteBasis;
   use type KartenDatentypen.WaagerechteBasis;

   VerbesserungTesten : Boolean;
   WelcheVerbesserung : Boolean;

   Stadtumgebung : KartenabmessungenRecord.UmgebungDreiRecord;

   EinheitAufFeld : EinheitenRecords.SpeziesEinheitnummerRecord;

   ZielVerbesserungKoordinaten : KartenabmessungenRecord.KartenfeldNaturalRecord;
   VerbesserungAnlegen : KartenabmessungenRecord.KartenfeldNaturalRecord;
   VerbesserungKoordinaten : KartenabmessungenRecord.KartenfeldNaturalRecord;
   StadtKoordinaten : KartenabmessungenRecord.KartenfeldNaturalRecord;
   EinheitKoordinaten : KartenabmessungenRecord.KartenfeldNaturalRecord;



   function StädteDurchgehen
     (EinheitSpeziesNummerExtern : in EinheitenRecords.SpeziesEinheitnummerRecord)
      return KartenabmessungenRecord.KartenfeldNaturalRecord
     with
       Pre => (
                 EinheitSpeziesNummerExtern.Nummer in EinheitenKonstanten.AnfangNummer .. LeseGrenzen.Einheitengrenze (SpeziesExtern => EinheitSpeziesNummerExtern.Spezies)
               and
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => EinheitSpeziesNummerExtern.Spezies) = SpeziesDatentypen.KI_Spieler_Enum
              ),

       Post => (
                  StädteDurchgehen'Result.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
                and
                  StädteDurchgehen'Result.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
               );

   function DirekteUmgebung
     (EinheitSpeziesNummerExtern : in EinheitenRecords.SpeziesEinheitnummerRecord)
      return KartenabmessungenRecord.KartenfeldNaturalRecord
     with
       Pre => (
                 EinheitSpeziesNummerExtern.Nummer in EinheitenKonstanten.AnfangNummer .. LeseGrenzen.Einheitengrenze (SpeziesExtern => EinheitSpeziesNummerExtern.Spezies)
               and
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => EinheitSpeziesNummerExtern.Spezies) = SpeziesDatentypen.KI_Spieler_Enum
              ),

       Post => (
                  DirekteUmgebung'Result.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
                and
                  DirekteUmgebung'Result.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
               );

   function StadtumgebungErmitteln
     (StadtSpeziesNummerExtern : in StadtRecords.SpeziesStadtnummerRecord;
      EinheitNummerExtern : in EinheitenDatentypen.EinheitenbereichVorhanden)
      return KartenabmessungenRecord.KartenfeldNaturalRecord
     with
       Pre => (
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => StadtSpeziesNummerExtern.Spezies) = SpeziesDatentypen.KI_Spieler_Enum
               and
                 StadtSpeziesNummerExtern.Nummer in StadtKonstanten.AnfangNummer .. LeseGrenzen.Städtegrenzen (SpeziesExtern => StadtSpeziesNummerExtern.Spezies)
              ),

       Post => (
                  StadtumgebungErmitteln'Result.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
                and
                  StadtumgebungErmitteln'Result.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
               );

   function AllgemeineVerbesserungenPrüfungen
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      EinheitSpeziesNummerExtern : in EinheitenRecords.SpeziesEinheitnummerRecord)
      return Boolean
     with
       Pre => (
                 KoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 KoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
               and
                 EinheitSpeziesNummerExtern.Nummer in EinheitenKonstanten.AnfangNummer .. LeseGrenzen.Einheitengrenze (SpeziesExtern => EinheitSpeziesNummerExtern.Spezies)
               and
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => EinheitSpeziesNummerExtern.Spezies) = SpeziesDatentypen.KI_Spieler_Enum
              );

   function VerbesserungErsetzen
     return Boolean;

end KIEinheitFestlegenVerbesserungenLogik;
