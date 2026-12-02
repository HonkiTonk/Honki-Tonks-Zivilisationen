package body UmwandlungenRecords is

   function KartenfeldVorhandenNatural
     (KoordinatenExtern : in KartenRecords.KartenfeldVorhandenRecord)
     return KartenRecords.KartenfeldNaturalRecord
   is begin
      
      return (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte);
      
   end KartenfeldVorhandenNatural;
   
   
   
   function KartenfeldNaturalVorhanden
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
     return KartenRecords.KartenfeldVorhandenRecord
   is begin
      
      return (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte);
      
   end KartenfeldNaturalVorhanden;

end UmwandlungenRecords;
