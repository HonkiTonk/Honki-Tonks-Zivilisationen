with KartenDatentypen;
with KartenRecords;

private with KartenKonstanten;
private with KartenfluesseDatentypen;

with Contracts;

package FlussplatzierungssystemLogik is
   pragma Elaborate_Body;
   
   procedure Flussplatzierung
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
     with
       Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);
   
private
   
   WelcherFluss : KartenfluesseDatentypen.Fluss_Enum;
   
   KeinGebiet : constant Natural := 0;
   GebietUnten : constant Positive := 1;
   GebietOben : constant Positive := 2;
   GebietRechts : constant Positive := 4;
   GebietLinks : constant Positive := 8;
   
   Flussseite : Natural;
   
   KartenWert : KartenRecords.KartenfeldNaturalRecord;
   
   type StandardFlussArray is array (KartenDatentypen.EbenePlanet'Range) of KartenfluesseDatentypen.Fluss_Vorhanden_Enum;
   StandardFluss : constant StandardFlussArray := (
                                                   KartenKonstanten.KernKonstante        => KartenfluesseDatentypen.Lavasee_Enum,
                                                   KartenKonstanten.UnterflächeKonstante => KartenfluesseDatentypen.Unterirdischer_See_Enum,
                                                   KartenKonstanten.OberflächeKonstante  => KartenfluesseDatentypen.See_Enum
                                                  );
   
   type FlusstypArray is array (StandardFlussArray'Range) of Natural;
   Flusstyp : constant FlusstypArray := (
                                         KartenKonstanten.KernKonstante =>
                                           KartenfluesseDatentypen.Fluss_Kernfläche_Enum'Pos (KartenfluesseDatentypen.Lavaflusskreuzung_Vier_Enum)
                                         - KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskreuzung_Vier_Enum),
                                                       
                                         KartenKonstanten.UnterflächeKonstante =>
                                           KartenfluesseDatentypen.Fluss_Unterfläche_Enum'Pos (KartenfluesseDatentypen.Unterirdische_Flusskreuzung_Vier_Enum)
                                         - KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskreuzung_Vier_Enum),
                                         
                                         KartenKonstanten.OberflächeKonstante  => 0
                                        );
   
   type FlusswertArray is array (0 .. 15) of Positive;
   Flusswert : constant FlusswertArray := (
                                           0   => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.See_Enum),
                                           1   => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flussende_Oben_Enum),
                                           2   => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flussende_Unten_Enum),
                                           3   => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Fluss_Senkrecht_Enum),
                                           4   => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flussende_Links_Enum),
                                           5   => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskurve_Unten_Rechts_Enum),
                                           6   => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskurve_Oben_Rechts_Enum),
                                           7   => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskreuzung_Drei_Rechts_Enum),
                                           8   => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flussende_Rechts_Enum),
                                           9   => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskurve_Unten_Links_Enum),
                                           10  => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskurve_Oben_Links_Enum),
                                           11  => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskreuzung_Drei_Links_Enum),
                                           12  => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Fluss_Waagrecht_Enum),
                                           13  => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskreuzung_Drei_Unten_Enum),
                                           14  => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskreuzung_Drei_Oben_Enum),
                                           15  => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskreuzung_Vier_Enum)
                                          );
   
   type FlussSeitenArray is array (KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Range) of Natural;
   FlüsseLinks : constant FlussSeitenArray := (
                                                KartenfluesseDatentypen.Fluss_Senkrecht_Enum          => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskreuzung_Drei_Rechts_Enum),
                                                KartenfluesseDatentypen.Flusskurve_Unten_Links_Enum   => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskreuzung_Drei_Unten_Enum),
                                                KartenfluesseDatentypen.Flusskurve_Oben_Links_Enum    => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskreuzung_Drei_Oben_Enum),
                                                KartenfluesseDatentypen.Flusskreuzung_Drei_Links_Enum => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskreuzung_Vier_Enum),
                                                KartenfluesseDatentypen.Flussende_Rechts_Enum         => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Fluss_Waagrecht_Enum),
                                                KartenfluesseDatentypen.Flussende_Unten_Enum          => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskurve_Oben_Rechts_Enum),
                                                KartenfluesseDatentypen.Flussende_Oben_Enum           => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskurve_Unten_Rechts_Enum),
                                                KartenfluesseDatentypen.See_Enum                      => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flussende_Links_Enum),
                                                others                                                => 0
                                               );
   
   FlüsseRechts : constant FlussSeitenArray := (
                                                 KartenfluesseDatentypen.Fluss_Senkrecht_Enum           => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskreuzung_Drei_Links_Enum),
                                                 KartenfluesseDatentypen.Flusskurve_Unten_Rechts_Enum   => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskreuzung_Drei_Unten_Enum),
                                                 KartenfluesseDatentypen.Flusskurve_Oben_Rechts_Enum    => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskreuzung_Drei_Oben_Enum),
                                                 KartenfluesseDatentypen.Flusskreuzung_Drei_Rechts_Enum => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskreuzung_Vier_Enum),
                                                 KartenfluesseDatentypen.Flussende_Links_Enum           => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Fluss_Waagrecht_Enum),
                                                 KartenfluesseDatentypen.Flussende_Unten_Enum           => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskurve_Oben_Links_Enum),
                                                 KartenfluesseDatentypen.Flussende_Oben_Enum            => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskurve_Unten_Links_Enum),
                                                 KartenfluesseDatentypen.See_Enum                       => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flussende_Rechts_Enum),
                                                 others                                                 => 0
                                                );
   
   FlüsseOben : constant FlussSeitenArray := (
                                               KartenfluesseDatentypen.Fluss_Waagrecht_Enum         => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskreuzung_Drei_Unten_Enum),
                                               KartenfluesseDatentypen.Flusskurve_Oben_Rechts_Enum  => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskreuzung_Drei_Rechts_Enum),
                                               KartenfluesseDatentypen.Flusskurve_Oben_Links_Enum   => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskreuzung_Drei_Links_Enum),
                                               KartenfluesseDatentypen.Flusskreuzung_Drei_Oben_Enum => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskreuzung_Vier_Enum),
                                               KartenfluesseDatentypen.Flussende_Links_Enum         => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskurve_Unten_Rechts_Enum),
                                               KartenfluesseDatentypen.Flussende_Rechts_Enum        => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskurve_Unten_Links_Enum),
                                               KartenfluesseDatentypen.Flussende_Unten_Enum         => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Fluss_Senkrecht_Enum),
                                               KartenfluesseDatentypen.See_Enum                     => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flussende_Oben_Enum),
                                               others                                               => 0
                                              );
   
   FlüsseUnten : constant FlussSeitenArray := (
                                                KartenfluesseDatentypen.Fluss_Waagrecht_Enum          => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskreuzung_Drei_Oben_Enum),
                                                KartenfluesseDatentypen.Flusskurve_Unten_Rechts_Enum  => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskreuzung_Drei_Rechts_Enum),
                                                KartenfluesseDatentypen.Flusskurve_Unten_Links_Enum   => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskreuzung_Drei_Links_Enum),
                                                KartenfluesseDatentypen.Flusskreuzung_Drei_Unten_Enum => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskreuzung_Vier_Enum),
                                                KartenfluesseDatentypen.Flussende_Links_Enum          => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskurve_Oben_Rechts_Enum),
                                                KartenfluesseDatentypen.Flussende_Rechts_Enum         => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flusskurve_Oben_Links_Enum),
                                                KartenfluesseDatentypen.Flussende_Oben_Enum           => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Fluss_Senkrecht_Enum),
                                                KartenfluesseDatentypen.See_Enum                      => KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (KartenfluesseDatentypen.Flussende_Unten_Enum),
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
