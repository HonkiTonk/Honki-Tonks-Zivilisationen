with KartenDatentypen;
with KartenartDatentypen;
with KartenabmessungenRecord;

package KartentestsLogik is
   pragma Elaborate_Body;
   use type KartenDatentypen.SenkrechteBasis;
   use type KartenDatentypen.WaagerechteBasis;
   use type KartenDatentypen.EbeneBasis;

   procedure Größenanpassung;



   function SenkrechteKartenpolePrüfen
     (PolgrößeExtern : in KartenDatentypen.SenkrechteNatural)
      return KartenartDatentypen.Kartenpole_Enum
     with
       Pre => (
                 PolgrößeExtern <= KartenDatentypen.SenkrechteNatural'Last / 2
              );

   function WaagerechteKartenpolePrüfen
     (PolgrößeExtern : in KartenDatentypen.WaagerechteNatural)
      return KartenartDatentypen.Kartenpole_Enum
     with
       Pre => (
                 PolgrößeExtern <= KartenDatentypen.WaagerechteNatural'Last / 2
              );

   function VorhandeneEbenen
     (EbenenExtern : in KartenabmessungenRecord.KartenebenenVorhandenRecord)
      return KartenDatentypen.SenkrechtePositiv
     with
       Pre => (
                 EbenenExtern.EbeneAnfang <= EbenenExtern.EbeneEnde
              ),

       Post => (
                  VorhandeneEbenen'Result <= 5
               );

   function PlanetenEbenen
     (EbenenExtern : in KartenabmessungenRecord.KartenebenenVorhandenRecord)
      return KartenDatentypen.SenkrechtePositiv
     with
       Pre => (
                 EbenenExtern.EbeneAnfang <= EbenenExtern.EbeneEnde
              ),

       Post => (
                  PlanetenEbenen'Result <= 3
               );

   function KartengeneratorAllgemeines
     (EbenenExtern : in KartenabmessungenRecord.KartenebenenVorhandenRecord)
      return KartenDatentypen.SenkrechtePositiv
     with
       Pre => (
                 EbenenExtern.EbeneAnfang <= EbenenExtern.EbeneEnde
              ),

       Post => (
                  KartengeneratorAllgemeines'Result <= 2
               );

private

   Landgrößen : KartenabmessungenRecord.LandgrößenRecord;

   Kartengröße : KartenabmessungenRecord.KartenfeldumgebungPositivRecord;

end KartentestsLogik;
