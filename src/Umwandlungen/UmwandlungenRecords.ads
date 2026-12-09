with KartenRecords;

with Contracts;

package UmwandlungenRecords is
   pragma Elaborate_Body;

   function KartenfeldVorhandenNatural
     (KoordinatenExtern : in KartenRecords.KartenfeldVorhandenRecord)
      return KartenRecords.KartenfeldNaturalRecord
     with
       Pre => (
                 Contracts.VorhandeneKoordinatenprüfung (KoordinatenExtern => KoordinatenExtern)
              );
   pragma Inline (KartenfeldVorhandenNatural);

   function KartenfeldNaturalVorhanden
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
     return KartenRecords.KartenfeldVorhandenRecord
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern)
              );
   pragma Inline (KartenfeldNaturalVorhanden);

end UmwandlungenRecords;
