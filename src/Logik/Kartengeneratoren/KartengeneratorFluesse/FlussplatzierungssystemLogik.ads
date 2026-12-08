with KartenDatentypen;
with KartenRecords;

private with KartenKonstanten;
private with KartenerweiterungenDatentypen;

with Contracts;

package FlussplatzierungssystemLogik is
   pragma Elaborate_Body;
   
   procedure Flussplatzierung
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
     with
       Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);
   
private
   
   WelcherFluss : KartenerweiterungenDatentypen.Fluss_Enum;
   
   KeinGebiet : constant Natural := 0;
   GebietOben : constant Positive := 1;
   GebietRechts : constant Positive := 2;
   GebietUnten : constant Positive := 3;
   GebietLinks : constant Positive := 4;
   
   Flussseite : Natural;
   
   KartenWert : KartenRecords.KartenfeldNaturalRecord;
   
   type StandardFlussArray is array (KartenDatentypen.EbenePlanet'Range) of KartenerweiterungenDatentypen.Fluss_Vorhanden_Enum;
   StandardFluss : constant StandardFlussArray := (
                                                   KartenKonstanten.KernKonstante        => KartenerweiterungenDatentypen.Lavasee_Enum,
                                                   KartenKonstanten.UnterflächeKonstante => KartenerweiterungenDatentypen.Unterirdischer_See_Enum,
                                                   KartenKonstanten.OberflächeKonstante  => KartenerweiterungenDatentypen.See_Enum
                                                  );
   
   type FlusstypArray is array (StandardFlussArray'Range) of Natural;
   Flusstyp : constant FlusstypArray := (
                                         KartenKonstanten.KernKonstante =>
                                           KartenerweiterungenDatentypen.Fluss_Kernfläche_Enum'Pos (KartenerweiterungenDatentypen.Lavaflusskreuzung_Vier_Enum)
                                         - KartenerweiterungenDatentypen.Flusskreuzung_Vier_Enum),
                                                       
                                         KartenKonstanten.UnterflächeKonstante =>
                                           KartenerweiterungenDatentypen.Fluss_Unterfläche_Enum'Pos (KartenerweiterungenDatentypen.Unterirdische_Flusskreuzung_Vier_Enum)
                                         - KartenerweiterungenDatentypen.Flusskreuzung_Vier_Enum),
                                         
                                         KartenKonstanten.OberflächeKonstante  => 0
                                        );
   
   type FlusswertArray is array (0 .. 15) of Positive;
   Flusswert : constant FlusswertArray := (
                                           0   => KartenerweiterungenDatentypen.See_Enum),
                                           1   => KartenerweiterungenDatentypen.Flussende_Oben_Enum),
                                           2   => KartenerweiterungenDatentypen.Flussende_Unten_Enum),
                                           3   => KartenerweiterungenDatentypen.Fluss_Senkrecht_Enum),
                                           4   => KartenerweiterungenDatentypen.Flussende_Links_Enum),
                                           5   => KartenerweiterungenDatentypen.Flusskurve_Unten_Rechts_Enum),
                                           6   => KartenerweiterungenDatentypen.Flusskurve_Oben_Rechts_Enum),
                                           7   => KartenerweiterungenDatentypen.Flusskreuzung_Drei_Rechts_Enum),
                                           8   => KartenerweiterungenDatentypen.Flussende_Rechts_Enum),
                                           9   => KartenerweiterungenDatentypen.Flusskurve_Unten_Links_Enum),
                                           10  => KartenerweiterungenDatentypen.Flusskurve_Oben_Links_Enum),
                                           11  => KartenerweiterungenDatentypen.Flusskreuzung_Drei_Links_Enum),
                                           12  => KartenerweiterungenDatentypen.Fluss_Waagrecht_Enum),
                                           13  => KartenerweiterungenDatentypen.Flusskreuzung_Drei_Unten_Enum),
                                           14  => KartenerweiterungenDatentypen.Flusskreuzung_Drei_Oben_Enum),
                                           15  => KartenerweiterungenDatentypen.Flusskreuzung_Vier_Enum)
                                          );
   
   type FlussSeitenArray is array (KartenerweiterungenDatentypen.Fluss_Oberfläche_Enum'Range) of Natural;
   FlüsseLinks : constant FlussSeitenArray := (
                                                KartenerweiterungenDatentypen.Fluss_Senkrecht_Enum          => KartenerweiterungenDatentypen.Flusskreuzung_Drei_Rechts_Enum,
                                                KartenerweiterungenDatentypen.Flusskurve_Unten_Links_Enum   => KartenerweiterungenDatentypen.Flusskreuzung_Drei_Unten_Enum,
                                                KartenerweiterungenDatentypen.Flusskurve_Oben_Links_Enum    => KartenerweiterungenDatentypen.Flusskreuzung_Drei_Oben_Enum,
                                                KartenerweiterungenDatentypen.Flusskreuzung_Drei_Links_Enum => KartenerweiterungenDatentypen.Flusskreuzung_Vier_Enum,
                                                KartenerweiterungenDatentypen.Flussende_Rechts_Enum         => KartenerweiterungenDatentypen.Fluss_Waagrecht_Enum,
                                                KartenerweiterungenDatentypen.Flussende_Unten_Enum          => KartenerweiterungenDatentypen.Flusskurve_Oben_Rechts_Enum,
                                                KartenerweiterungenDatentypen.Flussende_Oben_Enum           => KartenerweiterungenDatentypen.Flusskurve_Unten_Rechts_Enum,
                                                KartenerweiterungenDatentypen.See_Enum                      => KartenerweiterungenDatentypen.Flussende_Links_Enum,
                                                others                                                => 0
                                               );
   
   FlüsseRechts : constant FlussSeitenArray := (
                                                 KartenerweiterungenDatentypen.Fluss_Senkrecht_Enum           => KartenerweiterungenDatentypen.Flusskreuzung_Drei_Links_Enum),
                                                 KartenerweiterungenDatentypen.Flusskurve_Unten_Rechts_Enum   => KartenerweiterungenDatentypen.Flusskreuzung_Drei_Unten_Enum),
                                                 KartenerweiterungenDatentypen.Flusskurve_Oben_Rechts_Enum    => KartenerweiterungenDatentypen.Flusskreuzung_Drei_Oben_Enum),
                                                 KartenerweiterungenDatentypen.Flusskreuzung_Drei_Rechts_Enum => KartenerweiterungenDatentypen.Flusskreuzung_Vier_Enum),
                                                 KartenerweiterungenDatentypen.Flussende_Links_Enum           => KartenerweiterungenDatentypen.Fluss_Waagrecht_Enum),
                                                 KartenerweiterungenDatentypen.Flussende_Unten_Enum           => KartenerweiterungenDatentypen.Flusskurve_Oben_Links_Enum),
                                                 KartenerweiterungenDatentypen.Flussende_Oben_Enum            => KartenerweiterungenDatentypen.Flusskurve_Unten_Links_Enum),
                                                 KartenerweiterungenDatentypen.See_Enum                       => KartenerweiterungenDatentypen.Flussende_Rechts_Enum),
                                                 others                                                 => 0
                                                );
   
   FlüsseOben : constant FlussSeitenArray := (
                                               KartenerweiterungenDatentypen.Fluss_Waagrecht_Enum         => KartenerweiterungenDatentypen.Flusskreuzung_Drei_Unten_Enum),
                                               KartenerweiterungenDatentypen.Flusskurve_Oben_Rechts_Enum  => KartenerweiterungenDatentypen.Flusskreuzung_Drei_Rechts_Enum),
                                               KartenerweiterungenDatentypen.Flusskurve_Oben_Links_Enum   => KartenerweiterungenDatentypen.Flusskreuzung_Drei_Links_Enum),
                                               KartenerweiterungenDatentypen.Flusskreuzung_Drei_Oben_Enum => KartenerweiterungenDatentypen.Flusskreuzung_Vier_Enum),
                                               KartenerweiterungenDatentypen.Flussende_Links_Enum         => KartenerweiterungenDatentypen.Flusskurve_Unten_Rechts_Enum),
                                               KartenerweiterungenDatentypen.Flussende_Rechts_Enum        => KartenerweiterungenDatentypen.Flusskurve_Unten_Links_Enum),
                                               KartenerweiterungenDatentypen.Flussende_Unten_Enum         => KartenerweiterungenDatentypen.Fluss_Senkrecht_Enum),
                                               KartenerweiterungenDatentypen.See_Enum                     => KartenerweiterungenDatentypen.Flussende_Oben_Enum),
                                               others                                               => 0
                                              );
   
   FlüsseUnten : constant FlussSeitenArray := (
                                                KartenerweiterungenDatentypen.Fluss_Waagrecht_Enum          => KartenerweiterungenDatentypen.Flusskreuzung_Drei_Oben_Enum),
                                                KartenerweiterungenDatentypen.Flusskurve_Unten_Rechts_Enum  => KartenerweiterungenDatentypen.Flusskreuzung_Drei_Rechts_Enum),
                                                KartenerweiterungenDatentypen.Flusskurve_Unten_Links_Enum   => KartenerweiterungenDatentypen.Flusskreuzung_Drei_Links_Enum),
                                                KartenerweiterungenDatentypen.Flusskreuzung_Drei_Unten_Enum => KartenerweiterungenDatentypen.Flusskreuzung_Vier_Enum),
                                                KartenerweiterungenDatentypen.Flussende_Links_Enum          => KartenerweiterungenDatentypen.Flusskurve_Oben_Rechts_Enum),
                                                KartenerweiterungenDatentypen.Flussende_Rechts_Enum         => KartenerweiterungenDatentypen.Flusskurve_Oben_Links_Enum),
                                                KartenerweiterungenDatentypen.Flussende_Oben_Enum           => KartenerweiterungenDatentypen.Fluss_Senkrecht_Enum),
                                                KartenerweiterungenDatentypen.See_Enum                      => KartenerweiterungenDatentypen.Flussende_Unten_Enum),
                                                others                                                => 0
                                               );
   
   
   
   protected Platzierung is

      procedure ErweitertePlatzierung
        (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
        with
          Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);
      
   private
   
      function BerechnungLinks
        (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return Natural
        with
          Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);
   
      function BerechnungRechts
        (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return Natural
        with
          Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);
   
      function BerechnungOben
        (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return Natural
        with
          Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);
   
      function BerechnungUnten
        (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return Natural
        with
          Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);
      
   end Platzierung;
   
end FlussplatzierungssystemLogik;
