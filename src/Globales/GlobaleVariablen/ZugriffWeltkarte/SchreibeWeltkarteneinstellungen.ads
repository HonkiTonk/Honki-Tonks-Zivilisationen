with KartenRecords;
with KartenabmessungenRecord;

package SchreibeWeltkarteneinstellungen is
   pragma Elaborate_Body;

   procedure Fläche
     (AchsenExtern : in KartenabmessungenRecord.KartenfeldumgebungPositivRecord);
   pragma Inline (Fläche);
   
   procedure Ebenen
     (EbenenExtern : in KartenabmessungenRecord.KartenebenenVorhandenRecord);
   pragma Inline (Ebenen);
   
   procedure Kartenform
     (KartenformExtern : in KartenRecords.KartenformRecord);
   pragma Inline (Kartenform);
   
   procedure GesamteEinstellungen
     (EinstellungenExtern : in KartenRecords.PermanenteKartenparameterRecord);
   pragma Inline (GesamteEinstellungen);
   
   procedure Standardeinstellungen;
   pragma Inline (Standardeinstellungen);

end SchreibeWeltkarteneinstellungen;
