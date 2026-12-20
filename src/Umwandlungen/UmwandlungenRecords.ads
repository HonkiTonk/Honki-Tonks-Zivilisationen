with KartenabmessungenRecord;

with Contracts;

package UmwandlungenRecords is
   pragma Elaborate_Body;

   function KartenfeldVorhandenNatural
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldVorhandenRecord)
      return KartenabmessungenRecord.KartenfeldNaturalRecord
     with
       Pre => (
                 Contracts.VorhandeneKoordinatenprüfung (KoordinatenExtern => KoordinatenExtern)
              );
   pragma Inline (KartenfeldVorhandenNatural);

   function KartenfeldNaturalVorhanden
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
     return KartenabmessungenRecord.KartenfeldVorhandenRecord
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern)
              );
   pragma Inline (KartenfeldNaturalVorhanden);

end UmwandlungenRecords;
