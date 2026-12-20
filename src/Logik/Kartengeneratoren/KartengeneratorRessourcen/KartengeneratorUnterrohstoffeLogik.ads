with SystemDatentypenHTSEB;

private with KartenabmessungenRecord;
private with KartenRecords;
private with KartenrohstoffeDatentypen;
private with KartenerweiterungenDatentypen;

with Contracts;

package KartengeneratorUnterrohstoffeLogik is
   pragma Elaborate_Body;

   procedure Rohstoffe
     (LadezeitbasisExtern : in SystemDatentypenHTSEB.LadezeitBasis)
     with
       Pre => (Contracts.Ladezeiten (LadezeitbasisExtern => LadezeitbasisExtern));

private

   RohstoffEinzigartig : Boolean;

   Rohstoff : KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum;

   VorhandenerFluss : KartenerweiterungenDatentypen.Flussart_Enum;

   VorhandenerGrund : KartenRecords.KartengrundRecord;

   procedure RohstoffMehrfach
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldVorhandenRecord)
     with
       Pre => (Contracts.VorhandeneKoordinatenprüfung (KoordinatenExtern => KoordinatenExtern));

   procedure RohstoffEinmal
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldVorhandenRecord)
     with
       Pre => (Contracts.VorhandeneKoordinatenprüfung (KoordinatenExtern => KoordinatenExtern));



   function RohstoffeVergleichen
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldVorhandenRecord;
      RohstoffExtern : in KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum)
      return Boolean
     with
       Pre => (Contracts.VorhandeneKoordinatenprüfung (KoordinatenExtern => KoordinatenExtern));

end KartengeneratorUnterrohstoffeLogik;
