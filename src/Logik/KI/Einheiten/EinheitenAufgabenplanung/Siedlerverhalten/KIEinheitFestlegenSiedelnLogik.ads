with SpeziesDatentypen;
with EinheitenKonstanten;
with EinheitenRecords;

private with KartenabmessungenRecord;
private with StadtDatentypen;

with LeseGrenzen;
with LeseSpeziesbelegung;

package KIEinheitFestlegenSiedelnLogik is
   pragma Elaborate_Body;
   use type SpeziesDatentypen.Spieler_Enum;

   function StadtBauen
     (EinheitSpeziesNummerExtern : in EinheitenRecords.SpeziesEinheitnummerRecord)
      return Boolean
     with
       Pre => (
                 EinheitSpeziesNummerExtern.Nummer in EinheitenKonstanten.AnfangNummer .. LeseGrenzen.Einheitengrenze (SpeziesExtern => EinheitSpeziesNummerExtern.Spezies)
               and
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => EinheitSpeziesNummerExtern.Spezies) = SpeziesDatentypen.KI_Spieler_Enum
              );

private

   AnzahlStädte : StadtDatentypen.StädtebereichBasis;

   NeueStadtKoordinaten : KartenabmessungenRecord.KartenfeldNaturalRecord;

end KIEinheitFestlegenSiedelnLogik;
