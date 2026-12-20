with KartenDatentypen;
with KartenabmessungenRecord;

private with KartenKonstanten;
private with KartenerweiterungenDatentypen;
private with KartenRecords;

with Contracts;

package FlussplatzierungssystemLogik is
   pragma Elaborate_Body;
   
   procedure Flussplatzierung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
private
   
   KeinGebiet : constant Natural := 0;
   GebietOben : constant Positive := 1;
   GebietRechts : constant Positive := 2;
   GebietUnten : constant Positive := 4;
   GebietLinks : constant Positive := 8;
   
   Flussseite : Natural;
   
   WelcherFluss : KartenRecords.FlussRecord;
   
   KartenWert : KartenabmessungenRecord.KartenfeldNaturalRecord;
   
   type StandardFlussArray is array (KartenDatentypen.EbenePlanet'Range) of KartenerweiterungenDatentypen.Flussart_Vorhanden_Enum;
   StandardFluss : constant StandardFlussArray := (
                                                   KartenKonstanten.KernKonstante        => KartenerweiterungenDatentypen.Lavafluss_Enum,
                                                   KartenKonstanten.UnterflächeKonstante => KartenerweiterungenDatentypen.Unterirdischer_Fluss_Enum,
                                                   KartenKonstanten.OberflächeKonstante  => KartenerweiterungenDatentypen.Fluss_Enum
                                                  );
   
   
   
   protected Platzierung is

      procedure ErweitertePlatzierung
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
        with
          Pre => (
                    Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
                 );
      
   private
   
      function BerechnungLinks
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
         return Natural
        with
          Pre => (
                    Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
                 );
   
      function BerechnungRechts
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
         return Natural
        with
          Pre => (
                    Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
                 );
   
      function BerechnungOben
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
         return Natural
        with
          Pre => (
                    Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
                 );
   
      function BerechnungUnten
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
         return Natural
        with
          Pre => (
                    Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
                 );
      
   end Platzierung;
   
end FlussplatzierungssystemLogik;
