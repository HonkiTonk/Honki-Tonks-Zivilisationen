with SpeziesDatentypen;
with KartenDatentypen;
with KartenabmessungenRecord;

private with StadtDatentypen;

with LeseWeltkarteneinstellungen;
with LeseSpeziesbelegung;

private with LeseGrenzen;

package KIStadtSuchenLogik is
   pragma Elaborate_Body;
   use type SpeziesDatentypen.Spieler_Enum;
   use type KartenDatentypen.SenkrechteBasis;
   use type KartenDatentypen.WaagerechteBasis;

   function NähesteFeindlicheStadtSuchen
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      AnfangKoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return KartenabmessungenRecord.KartenfeldNaturalRecord
     with
       Pre => (
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => SpeziesExtern) /= SpeziesDatentypen.Leer_Spieler_Enum
               and
                 AnfangKoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 AnfangKoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
              ),

       Post => (
                  NähesteFeindlicheStadtSuchen'Result.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
                and
                  NähesteFeindlicheStadtSuchen'Result.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
               );

   function UnbewachteStadtSuchen
     (FeindlicheSpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return KartenabmessungenRecord.KartenfeldNaturalRecord
     with
       Pre => (
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => FeindlicheSpeziesExtern) = SpeziesDatentypen.KI_Spieler_Enum
              ),

       Post => (
                  UnbewachteStadtSuchen'Result.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
                and
                  UnbewachteStadtSuchen'Result.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
               );

private
   use type StadtDatentypen.StädtebereichBasis;

   AktuelleStadt : StadtDatentypen.StädtebereichBasis;
   GefundeneStadt : StadtDatentypen.StädtebereichBasis;

   Entfernung : Natural;
   EntfernungNeu : Natural;

   Stadtkoordinaten : KartenabmessungenRecord.KartenfeldNaturalRecord;



   function StadtSuchen
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      AnfangKoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return StadtDatentypen.StädtebereichBasis
     with
       Pre => (
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => SpeziesExtern) /= SpeziesDatentypen.Leer_Spieler_Enum
               and
                 AnfangKoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 AnfangKoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
              ),

       Post => (
                  StadtSuchen'Result <= LeseGrenzen.Städtegrenzen (SpeziesExtern => SpeziesExtern)
               );

end KIStadtSuchenLogik;
