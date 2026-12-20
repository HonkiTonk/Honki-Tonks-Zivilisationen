private with Sf.System.Vector2;

with SpeziesDatentypen;

private with EinheitenRecords;
private with StadtRecords;
private with KartenabmessungenRecord;
private with GrafikRecordKonstanten;
private with GrafikRecords;

package SeitenleisteGrafik is
   pragma Elaborate_Body;

   procedure SeitenleisteGrafik
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum);

private

   StadtSpeziesNummer : StadtRecords.SpeziesStadtnummerRecord;

   EinheitSpeziesNummer : EinheitenRecords.SpeziesEinheitnummerRecord;

   Textposition : Sf.System.Vector2.sfVector2f;

   Viewbereich : GrafikRecords.ViewbereichRecord := GrafikRecordKonstanten.Anfangsviewbereich;

   AktuelleKoordinaten : KartenabmessungenRecord.KartenfeldNaturalRecord;

end SeitenleisteGrafik;
