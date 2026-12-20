with KartenabmessungenRecord;
with KartenbasisgrundDatentypen;

with Contracts;

package BasisgrundplatzierungssystemLogik is
   pragma Elaborate_Body;

   procedure Basisgrundplatzierung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      BasisgrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum)
     with
       Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);

private

   WelcherGrund : KartenbasisgrundDatentypen.Basisgrund_Enum;
   GrundSchreiben : KartenbasisgrundDatentypen.Basisgrund_Enum;

   Umrechnungswert : Natural;
   Grundumgebung : Natural;

   Kartenwert : KartenabmessungenRecord.KartenfeldNaturalRecord;

   Hügelzusatz : constant Natural := 0;
   Gebirgezusatz : constant Natural := KartenbasisgrundDatentypen.Basisgrund_Gebirge_Enum'Pos (KartenbasisgrundDatentypen.Gebirgekreuzung_Vier_Enum)
     - KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Vier_Enum);

   KeinGebiet : constant Natural := 0;
   GebietUnten : constant Positive := 1;
   GebietOben : constant Positive := 2;
   GebietRechts : constant Positive := 4;
   GebietLinks : constant Positive := 8;

   type BasisgrundwertArray is array (0 .. 15) of Positive;
   Basisgrundwert : constant BasisgrundwertArray := (
                                                     0   => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügel_Enum),
                                                     1   => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelende_Oben_Enum),
                                                     2   => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelende_Unten_Enum),
                                                     3   => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügel_Senkrecht_Enum),
                                                     4   => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelende_Links_Enum),
                                                     5   => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkurve_Unten_Rechts_Enum),
                                                     6   => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkurve_Oben_Rechts_Enum),
                                                     7   => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Rechts_Enum),
                                                     8   => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelende_Rechts_Enum),
                                                     9   => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkurve_Unten_Links_Enum),
                                                     10  => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkurve_Oben_Links_Enum),
                                                     11  => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Links_Enum),
                                                     12  => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügel_Waagrecht_Enum),
                                                     13  => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Unten_Enum),
                                                     14  => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Oben_Enum),
                                                     15  => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Vier_Enum)
                                                    );

   type BasisgrundSeitenArray is array (KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Range) of Positive;
   BasisgrundLinks : constant BasisgrundSeitenArray := (
                                                        -- Alle Möglichkeiten die sich ändern.
                                                        KartenbasisgrundDatentypen.Hügel_Senkrecht_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Rechts_Enum),
                                                        KartenbasisgrundDatentypen.Hügelkurve_Unten_Links_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Unten_Enum),
                                                        KartenbasisgrundDatentypen.Hügelkurve_Oben_Links_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Oben_Enum),
                                                        KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Links_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Vier_Enum),
                                                        KartenbasisgrundDatentypen.Hügelende_Rechts_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügel_Waagrecht_Enum),
                                                        KartenbasisgrundDatentypen.Hügelende_Unten_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkurve_Oben_Rechts_Enum),
                                                        KartenbasisgrundDatentypen.Hügelende_Oben_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkurve_Unten_Rechts_Enum),
                                                        KartenbasisgrundDatentypen.Hügel_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelende_Links_Enum),

                                                        -- Alle Möglichkeiten die gleich bleiben.
                                                        KartenbasisgrundDatentypen.Hügel_Waagrecht_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügel_Waagrecht_Enum),
                                                        KartenbasisgrundDatentypen.Hügelkurve_Unten_Rechts_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkurve_Unten_Rechts_Enum),
                                                        KartenbasisgrundDatentypen.Hügelkurve_Oben_Rechts_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkurve_Oben_Rechts_Enum),
                                                        KartenbasisgrundDatentypen.Hügelende_Links_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelende_Links_Enum),
                                                        KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Oben_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Oben_Enum),
                                                        KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Unten_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Unten_Enum),
                                                        KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Rechts_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Rechts_Enum),
                                                        KartenbasisgrundDatentypen.Hügelkreuzung_Vier_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Vier_Enum)
                                                       );

   BasisgrundRechts : constant BasisgrundSeitenArray := (
                                                         -- Alle Möglichkeiten die sich ändern.
                                                         KartenbasisgrundDatentypen.Hügel_Senkrecht_Enum
                                                         => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Links_Enum),
                                                         KartenbasisgrundDatentypen.Hügelkurve_Unten_Rechts_Enum
                                                         => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Unten_Enum),
                                                         KartenbasisgrundDatentypen.Hügelkurve_Oben_Rechts_Enum
                                                         => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Oben_Enum),
                                                         KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Rechts_Enum
                                                         => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Vier_Enum),
                                                         KartenbasisgrundDatentypen.Hügelende_Links_Enum
                                                         => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügel_Waagrecht_Enum),
                                                         KartenbasisgrundDatentypen.Hügelende_Unten_Enum
                                                         => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkurve_Oben_Links_Enum),
                                                         KartenbasisgrundDatentypen.Hügelende_Oben_Enum
                                                         => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkurve_Unten_Links_Enum),
                                                         KartenbasisgrundDatentypen.Hügel_Enum
                                                         => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelende_Rechts_Enum),

                                                         -- Alle Möglichkeiten die gleich bleiben.
                                                         KartenbasisgrundDatentypen.Hügel_Waagrecht_Enum
                                                         => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügel_Waagrecht_Enum),
                                                         KartenbasisgrundDatentypen.Hügelkurve_Unten_Links_Enum
                                                         => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkurve_Unten_Links_Enum),
                                                         KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Links_Enum
                                                         => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Links_Enum),
                                                         KartenbasisgrundDatentypen.Hügelende_Rechts_Enum
                                                         => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelende_Rechts_Enum),
                                                         KartenbasisgrundDatentypen.Hügelkurve_Oben_Links_Enum
                                                         => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkurve_Oben_Links_Enum),
                                                         KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Oben_Enum
                                                         => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Oben_Enum),
                                                         KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Unten_Enum
                                                         => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Unten_Enum),
                                                         KartenbasisgrundDatentypen.Hügelkreuzung_Vier_Enum
                                                         => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Vier_Enum)
                                                        );

   BasisgrundOben : constant BasisgrundSeitenArray := (
                                                       -- Alle Möglichkeiten die sich ändern.
                                                       KartenbasisgrundDatentypen.Hügel_Waagrecht_Enum
                                                       => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Unten_Enum),
                                                       KartenbasisgrundDatentypen.Hügelkurve_Oben_Rechts_Enum
                                                       => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Rechts_Enum),
                                                       KartenbasisgrundDatentypen.Hügelkurve_Oben_Links_Enum
                                                       => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Links_Enum),
                                                       KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Oben_Enum
                                                       => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Vier_Enum),
                                                       KartenbasisgrundDatentypen.Hügelende_Links_Enum
                                                       => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkurve_Unten_Rechts_Enum),
                                                       KartenbasisgrundDatentypen.Hügelende_Rechts_Enum
                                                       => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkurve_Unten_Links_Enum),
                                                       KartenbasisgrundDatentypen.Hügelende_Unten_Enum
                                                       => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügel_Senkrecht_Enum),
                                                       KartenbasisgrundDatentypen.Hügel_Enum
                                                       => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelende_Oben_Enum),

                                                       -- Alle Möglichkeiten die gleich bleiben.
                                                       KartenbasisgrundDatentypen.Hügel_Senkrecht_Enum
                                                       => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügel_Senkrecht_Enum),
                                                       KartenbasisgrundDatentypen.Hügelkurve_Unten_Rechts_Enum
                                                       => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkurve_Unten_Rechts_Enum),
                                                       KartenbasisgrundDatentypen.Hügelkurve_Unten_Links_Enum
                                                       => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkurve_Unten_Links_Enum),
                                                       KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Unten_Enum
                                                       => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Unten_Enum),
                                                       KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Rechts_Enum
                                                       => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Rechts_Enum),
                                                       KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Links_Enum
                                                       => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Links_Enum),
                                                       KartenbasisgrundDatentypen.Hügelende_Oben_Enum
                                                       => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelende_Oben_Enum),
                                                       KartenbasisgrundDatentypen.Hügelkreuzung_Vier_Enum
                                                       => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Vier_Enum)
                                                      );

   BasisgrundUnten : constant BasisgrundSeitenArray := (
                                                        -- Alle Möglichkeiten die sich ändern.
                                                        KartenbasisgrundDatentypen.Hügel_Waagrecht_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Oben_Enum),
                                                        KartenbasisgrundDatentypen.Hügelkurve_Unten_Rechts_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Rechts_Enum),
                                                        KartenbasisgrundDatentypen.Hügelkurve_Unten_Links_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Links_Enum),
                                                        KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Unten_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Vier_Enum),
                                                        KartenbasisgrundDatentypen.Hügelende_Links_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkurve_Oben_Rechts_Enum),
                                                        KartenbasisgrundDatentypen.Hügelende_Rechts_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkurve_Oben_Links_Enum),
                                                        KartenbasisgrundDatentypen.Hügelende_Oben_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügel_Senkrecht_Enum),
                                                        KartenbasisgrundDatentypen.Hügel_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelende_Unten_Enum),

                                                        -- Alle Möglichkeiten die gleich bleiben.
                                                        KartenbasisgrundDatentypen.Hügel_Senkrecht_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügel_Senkrecht_Enum),
                                                        KartenbasisgrundDatentypen.Hügelkurve_Oben_Rechts_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkurve_Oben_Rechts_Enum),
                                                        KartenbasisgrundDatentypen.Hügelkurve_Oben_Links_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkurve_Oben_Links_Enum),
                                                        KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Oben_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Oben_Enum),
                                                        KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Rechts_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Rechts_Enum),
                                                        KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Links_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Drei_Links_Enum),
                                                        KartenbasisgrundDatentypen.Hügelende_Unten_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelende_Unten_Enum),
                                                        KartenbasisgrundDatentypen.Hügelkreuzung_Vier_Enum
                                                        => KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Pos (KartenbasisgrundDatentypen.Hügelkreuzung_Vier_Enum)
                                                       );

   protected Platzierung is

      procedure ErweitertePlatzierung
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
         BasisgrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum)
        with
          Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);

   private

      function BerechnungLinks
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
         return Natural
        with
          Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);

      function BerechnungRechts
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
         return Natural
        with
          Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);

      function BerechnungOben
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
         return Natural
        with
          Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);

      function BerechnungUnten
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
         return Natural
        with
          Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);

   end Platzierung;

end BasisgrundplatzierungssystemLogik;
