with SpeziesDatentypen;

private with KartenabmessungenRecord;
private with KartenDatentypen;
private with KartenRecords;

with LeseSpeziesbelegung;

private with LeseWeltkarteneinstellungen;

package GeheZuGrafik is
   pragma Elaborate_Body;
   use type SpeziesDatentypen.Spieler_Enum;

   procedure GeheZuFestlegung
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
     with
       Pre => (
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => SpeziesExtern) = SpeziesDatentypen.Mensch_Spieler_Enum
              );
   
private
   use type KartenDatentypen.SenkrechteBasis;
   use type KartenDatentypen.WaagerechteBasis;
   
   AktuelleSichtweite : KartenabmessungenRecord.KartenfeldumgebungPositivRecord;
   
   SenkrechteÜbergänge : KartenRecords.KartenformSenkrechteRecord;
   WaagerechteÜbergänge : KartenRecords.KartenformWaagerechteRecord;
   
   Kartenwert : KartenabmessungenRecord.KartenfeldNaturalRecord;
   KartenwertKoordinatenberechnung : KartenabmessungenRecord.KartenfeldNaturalRecord;
   
   
   
   function Koordinatenberechnung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return KartenabmessungenRecord.KartenfeldNaturalRecord
     with
       Pre => (
                 KoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 KoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
              ),
         
       Post => (
                  Koordinatenberechnung'Result.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
                and
                  Koordinatenberechnung'Result.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
               );

end GeheZuGrafik;
