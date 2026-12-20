with KartenRecords;
with KartenRecordKonstanten;
with KartengeneratorRecordKonstanten;
with KartenartDatentypen;
with KartenbasisgrundDatentypen;
with KartenDatentypen;
with KartenrohstoffeDatentypen;
with KartenabmessungenRecord;

-- Man kann den Polgrund noch nicht einstellen, auch irgendwann mal einbauen. äöü
package KartengeneratorVariablenLogik is
   pragma Elaborate_Body;

   procedure OberflächenpolSchreiben
     (BasisgrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum);

   procedure UnterflächenpolSchreiben
     (BasisgrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum);

   procedure SenkrechterPolSchreiben
     (SenkrechteExtern : in KartenDatentypen.SenkrechteNatural;
      HimmelsrichtungExtern : in KartenartDatentypen.Senkrechte_Himmelsrichtungen_Enum);

   procedure WaagerechterPolSchreiben
     (WaagerechteExtern : in KartenDatentypen.WaagerechteNatural;
      HimmelsrichtungExtern : in KartenartDatentypen.Waagerechte_Himmelsrichtungen_Enum);

   procedure Standardpole;

   procedure LandgrößenSchreiben
     (GrößeExtern : in KartenabmessungenRecord.LandgrößenRecord);

   procedure PolfreierBereichSchreiben
     (BereichExtern : in KartenabmessungenRecord.LandgrößenNaturalRecord);

   procedure KartengrößeSchreiben
     (GrößeExtern : in KartenabmessungenRecord.KartenfeldumgebungPositivRecord);

   procedure KartenebenenSchreiben
     (EbenenExtern : in KartenabmessungenRecord.KartenebenenVorhandenRecord);

   procedure KartenformSchreiben
     (FormExtern : in KartenRecords.KartenformRecord);

   procedure KartenartSchreiben
     (ArtExtern : in KartenartDatentypen.Kartenart_Enum);

   procedure KartentemperaturSchreiben
     (TemperaturExtern : in KartenartDatentypen.Kartentemperatur_Enum);

    procedure KartenrohstoffeSchreiben
     (RohstoffeExtern : in KartenrohstoffeDatentypen.Rohstoffanzahl_Enum);

   procedure KartenpoleSchreiben
     (PoleExtern : in KartenRecords.KartenpoleRecord);

   procedure KartenpolEinzelnSchreiben
     (PolExtern : in KartenartDatentypen.Kartenpole_Enum;
      HimmelsrichtungExtern : in KartenartDatentypen.Himmelsrichtungen_Enum);

   procedure KartenparameterSchreiben
     (ParameterExtern : in KartenRecords.TemporäreKartenparameterRecord);

   procedure RohstoffMehrfachSchreiben;



   function OberflächenpolLesen
     return KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum;

   function UnterflächenpolLesen
     return KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum;

   function SenkrechterPolLesen
     (HimmelsrichtungExtern : in KartenartDatentypen.Senkrechte_Himmelsrichtungen_Enum)
      return KartenDatentypen.SenkrechteNatural;

   function WaagerechterPolLesen
     (HimmelsrichtungExtern : in KartenartDatentypen.Waagerechte_Himmelsrichtungen_Enum)
      return KartenDatentypen.WaagerechteNatural;

   function LandgrößenLesen
     return KartenabmessungenRecord.LandgrößenRecord;

   function PolfreierBereichLesen
     return KartenabmessungenRecord.LandgrößenNaturalRecord;

   function KartengrößeLesen
     return KartenabmessungenRecord.KartenfeldumgebungPositivRecord;

   function KartenebenenLesen
     return KartenabmessungenRecord.KartenebenenVorhandenRecord;

   function KartenformLesen
     return KartenRecords.KartenformRecord;

   function KartenartLesen
     return KartenartDatentypen.Kartenart_Enum;

   function KartentemperaturLesen
     return KartenartDatentypen.Kartentemperatur_Enum;

   function KartenrohstoffeLesen
     return KartenrohstoffeDatentypen.Rohstoffanzahl_Enum;

   function KartenpoleLesen
     return KartenRecords.KartenpoleRecord;

   function RohstoffMehrfachLesen
     return Boolean;

private

   RohstoffMehrfach : Boolean := True;

   PolgrundOberfläche : KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum := KartenbasisgrundDatentypen.Eis_Enum;
   PolgrundUnterfläche : KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum := KartenbasisgrundDatentypen.Untereis_Enum;

   Polsenkrechte : KartengeneratorRecordKonstanten.SenkrechtePolregionenArray := KartengeneratorRecordKonstanten.SenkrechterEisrand;
   Polwaagerechte : KartengeneratorRecordKonstanten.WaagerechtePolregionenArray := KartengeneratorRecordKonstanten.WaagerechterEisrand;

   -- Alle Angaben sind Radien.
   Landgrößen : KartenabmessungenRecord.LandgrößenRecord := KartengeneratorRecordKonstanten.Kartenartgrößen (KartenartDatentypen.Kontinente_Enum);

   PolfreierBereich : KartenabmessungenRecord.LandgrößenNaturalRecord;

   Kartenparameter : KartenRecords.TemporäreKartenparameterRecord := KartenRecordKonstanten.Standardkartengeneratorparameter;

   -- Wenn das neue Rohstoffsystem da ist kann das weg. äöü
   -- KartenrohstoffeWahrscheinlichkeiten : KartenArrays.KartenrohstoffeWahrscheinlichkeitenArray;

end KartengeneratorVariablenLogik;
