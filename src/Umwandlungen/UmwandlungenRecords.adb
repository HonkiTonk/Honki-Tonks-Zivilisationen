package body UmwandlungenRecords is

   function KartenfeldVorhandenNatural
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldVorhandenRecord)
     return KartenabmessungenRecord.KartenfeldNaturalRecord
   is begin
      
      return (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte);
      
   end KartenfeldVorhandenNatural;
   
   
   
   function KartenfeldNaturalVorhanden
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
     return KartenabmessungenRecord.KartenfeldVorhandenRecord
   is begin
      
      return (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte);
      
   end KartenfeldNaturalVorhanden;

end UmwandlungenRecords;
