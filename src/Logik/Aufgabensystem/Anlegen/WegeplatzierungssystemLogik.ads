with KartenRecords;
with AufgabenDatentypen;

private with KartenwegeDatentypen;

with Contracts;

package WegeplatzierungssystemLogik is
   pragma Elaborate_Body;
   
   procedure Wegentfernung
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
     with
       Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);

   procedure Wegplatzierung
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      WegartExtern : in AufgabenDatentypen.Einheitenbefehle_Wege_Enum)
     with
       Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);
   
private
         
   WelcherWeg : KartenwegeDatentypen.Weg_Enum;
   ZwischenWeg : KartenwegeDatentypen.Weg_Enum;
   EntfernungWeg : KartenwegeDatentypen.Weg_Enum;
   
   KeinGebiet : constant Natural := 0;
   GebietUnten : constant Positive := 1;
   GebietOben : constant Positive := 2;
   GebietRechts : constant Positive := 4;
   GebietLinks : constant Positive := 8;
   
   Wegumgebung : Natural;
   
   Entfernungskartenwert : KartenRecords.KartenfeldNaturalRecord;
   KartenWert : KartenRecords.KartenfeldNaturalRecord;
   
   type StandardWegArray is array (KartenwegeDatentypen.Weg_Vorhanden_Enum'Range) of AufgabenDatentypen.Einheitenbefehle_Wege_Enum;
   StandardWeg : constant StandardWegArray := (
                                               KartenwegeDatentypen.Straße_Enum'Range  => AufgabenDatentypen.Straße_Bauen_Enum,
                                               KartenwegeDatentypen.Schiene_Enum'Range => AufgabenDatentypen.Schiene_Bauen_Enum,
                                               KartenwegeDatentypen.Tunnel_Enum'Range  => AufgabenDatentypen.Tunnel_Bauen_Enum
                                              );
   
   type WegtypArray is array (AufgabenDatentypen.Einheitenbefehle_Wege_Enum'Range) of Natural;
   Wegtyp : constant WegtypArray := (
                                     AufgabenDatentypen.Straße_Bauen_Enum  => 0,
                                     
                                     AufgabenDatentypen.Schiene_Bauen_Enum =>
                                       KartenwegeDatentypen.Schiene_Enum'Pos (KartenwegeDatentypen.Schienenkreuzung_Vier_Enum)
                                     - KartenwegeDatentypen.Straße_Enum'Pos (KartenwegeDatentypen.Straßenkreuzung_Vier_Enum),
                                     
                                     AufgabenDatentypen.Tunnel_Bauen_Enum  =>
                                       KartenwegeDatentypen.Tunnel_Enum'Pos (KartenwegeDatentypen.Tunnelkreuzung_Vier_Enum)
                                     - KartenwegeDatentypen.Straße_Enum'Pos (KartenwegeDatentypen.Straßenkreuzung_Vier_Enum)
                                    );
   
   type WegwertArray is array (0 .. 15) of Positive;
   Wegwert : constant WegwertArray := (
                                       0   => KartenwegeDatentypen.Weg_Enum'Pos (KartenwegeDatentypen.Straße_Einzeln_Enum),
                                       1   => KartenwegeDatentypen.Weg_Enum'Pos (KartenwegeDatentypen.Straßenende_Oben_Enum),
                                       2   => KartenwegeDatentypen.Weg_Enum'Pos (KartenwegeDatentypen.Straßenende_Unten_Enum),
                                       3   => KartenwegeDatentypen.Weg_Enum'Pos (KartenwegeDatentypen.Straße_Senkrecht_Enum),
                                       4   => KartenwegeDatentypen.Weg_Enum'Pos (KartenwegeDatentypen.Straßenende_Links_Enum),
                                       5   => KartenwegeDatentypen.Weg_Enum'Pos (KartenwegeDatentypen.Straßenkurve_Unten_Rechts_Enum),
                                       6   => KartenwegeDatentypen.Weg_Enum'Pos (KartenwegeDatentypen.Straßenkurve_Oben_Rechts_Enum),
                                       7   => KartenwegeDatentypen.Weg_Enum'Pos (KartenwegeDatentypen.Straßenkreuzung_Drei_Rechts_Enum),
                                       8   => KartenwegeDatentypen.Weg_Enum'Pos (KartenwegeDatentypen.Straßenende_Rechts_Enum),
                                       9   => KartenwegeDatentypen.Weg_Enum'Pos (KartenwegeDatentypen.Straßenkurve_Unten_Links_Enum),
                                       10  => KartenwegeDatentypen.Weg_Enum'Pos (KartenwegeDatentypen.Straßenkurve_Oben_Links_Enum),
                                       11  => KartenwegeDatentypen.Weg_Enum'Pos (KartenwegeDatentypen.Straßenkreuzung_Drei_Links_Enum),
                                       12  => KartenwegeDatentypen.Weg_Enum'Pos (KartenwegeDatentypen.Straße_Waagrecht_Enum),
                                       13  => KartenwegeDatentypen.Weg_Enum'Pos (KartenwegeDatentypen.Straßenkreuzung_Drei_Unten_Enum),
                                       14  => KartenwegeDatentypen.Weg_Enum'Pos (KartenwegeDatentypen.Straßenkreuzung_Drei_Oben_Enum),
                                       15  => KartenwegeDatentypen.Weg_Enum'Pos (KartenwegeDatentypen.Straßenkreuzung_Vier_Enum)
                                      );
   
   type WegeSeitenArray is array (KartenwegeDatentypen.Straße_Enum'Range) of Positive;
   WegeLinks : constant WegeSeitenArray := (
                                            -- Alle Möglichkeiten die sich ändern.
                                            KartenwegeDatentypen.Straße_Senkrecht_Enum            => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenkreuzung_Drei_Rechts_Enum),
                                            KartenwegeDatentypen.Straßenkurve_Unten_Links_Enum    => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenkreuzung_Drei_Unten_Enum),
                                            KartenwegeDatentypen.Straßenkurve_Oben_Links_Enum     => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenkreuzung_Drei_Oben_Enum),
                                            KartenwegeDatentypen.Straßenkreuzung_Drei_Links_Enum  => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenkreuzung_Vier_Enum),
                                            KartenwegeDatentypen.Straßenende_Rechts_Enum          => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straße_Waagrecht_Enum),
                                            KartenwegeDatentypen.Straßenende_Unten_Enum           => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenkurve_Oben_Rechts_Enum),
                                            KartenwegeDatentypen.Straßenende_Oben_Enum            => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenkurve_Unten_Rechts_Enum),
                                            KartenwegeDatentypen.Straße_Einzeln_Enum              => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenende_Links_Enum),
                                            
                                            -- Alle Möglichkeiten die gleich bleiben.
                                            KartenwegeDatentypen.Straße_Waagrecht_Enum            => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straße_Waagrecht_Enum),
                                            KartenwegeDatentypen.Straßenkurve_Unten_Rechts_Enum   => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenkurve_Unten_Rechts_Enum),
                                            KartenwegeDatentypen.Straßenkurve_Oben_Rechts_Enum    => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenkurve_Oben_Rechts_Enum),
                                            KartenwegeDatentypen.Straßenende_Links_Enum           => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenende_Links_Enum),
                                            KartenwegeDatentypen.Straßenkreuzung_Drei_Oben_Enum   => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenkreuzung_Drei_Oben_Enum),
                                            KartenwegeDatentypen.Straßenkreuzung_Drei_Unten_Enum  => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenkreuzung_Drei_Unten_Enum),
                                            KartenwegeDatentypen.Straßenkreuzung_Drei_Rechts_Enum => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenkreuzung_Drei_Rechts_Enum),
                                            KartenwegeDatentypen.Straßenkreuzung_Vier_Enum        => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenkreuzung_Vier_Enum)
                                           );
   
   WegeRechts : constant WegeSeitenArray := (
                                             -- Alle Möglichkeiten die sich ändern.
                                             KartenwegeDatentypen.Straße_Senkrecht_Enum            => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                               (KartenwegeDatentypen.Straßenkreuzung_Drei_Links_Enum),
                                             KartenwegeDatentypen.Straßenkurve_Unten_Rechts_Enum   => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                               (KartenwegeDatentypen.Straßenkreuzung_Drei_Unten_Enum),
                                             KartenwegeDatentypen.Straßenkurve_Oben_Rechts_Enum    => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                               (KartenwegeDatentypen.Straßenkreuzung_Drei_Oben_Enum),
                                             KartenwegeDatentypen.Straßenkreuzung_Drei_Rechts_Enum => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                               (KartenwegeDatentypen.Straßenkreuzung_Vier_Enum),
                                             KartenwegeDatentypen.Straßenende_Links_Enum           => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                               (KartenwegeDatentypen.Straße_Waagrecht_Enum),
                                             KartenwegeDatentypen.Straßenende_Unten_Enum           => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                               (KartenwegeDatentypen.Straßenkurve_Oben_Links_Enum),
                                             KartenwegeDatentypen.Straßenende_Oben_Enum            => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                               (KartenwegeDatentypen.Straßenkurve_Unten_Links_Enum),
                                             KartenwegeDatentypen.Straße_Einzeln_Enum              => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                               (KartenwegeDatentypen.Straßenende_Rechts_Enum),
                                             
                                             -- Alle Möglichkeiten die gleich bleiben.
                                             KartenwegeDatentypen.Straße_Waagrecht_Enum            => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                               (KartenwegeDatentypen.Straße_Waagrecht_Enum),
                                             KartenwegeDatentypen.Straßenkurve_Unten_Links_Enum    => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                               (KartenwegeDatentypen.Straßenkurve_Unten_Links_Enum),
                                             KartenwegeDatentypen.Straßenkreuzung_Drei_Links_Enum  => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                               (KartenwegeDatentypen.Straßenkreuzung_Drei_Links_Enum),
                                             KartenwegeDatentypen.Straßenende_Rechts_Enum          => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                               (KartenwegeDatentypen.Straßenende_Rechts_Enum),
                                             KartenwegeDatentypen.Straßenkurve_Oben_Links_Enum     => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                               (KartenwegeDatentypen.Straßenkurve_Oben_Links_Enum),
                                             KartenwegeDatentypen.Straßenkreuzung_Drei_Oben_Enum   => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                               (KartenwegeDatentypen.Straßenkreuzung_Drei_Oben_Enum),
                                             KartenwegeDatentypen.Straßenkreuzung_Drei_Unten_Enum  => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                               (KartenwegeDatentypen.Straßenkreuzung_Drei_Unten_Enum),
                                             KartenwegeDatentypen.Straßenkreuzung_Vier_Enum        => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                               (KartenwegeDatentypen.Straßenkreuzung_Vier_Enum)
                                            );
   
   WegeOben : constant WegeSeitenArray := (
                                           -- Alle Möglichkeiten die sich ändern.
                                           KartenwegeDatentypen.Straße_Waagrecht_Enum            => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                             (KartenwegeDatentypen.Straßenkreuzung_Drei_Unten_Enum),
                                           KartenwegeDatentypen.Straßenkurve_Oben_Rechts_Enum    => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                             (KartenwegeDatentypen.Straßenkreuzung_Drei_Rechts_Enum),
                                           KartenwegeDatentypen.Straßenkurve_Oben_Links_Enum     => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                             (KartenwegeDatentypen.Straßenkreuzung_Drei_Links_Enum),
                                           KartenwegeDatentypen.Straßenkreuzung_Drei_Oben_Enum   => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                             (KartenwegeDatentypen.Straßenkreuzung_Vier_Enum),
                                           KartenwegeDatentypen.Straßenende_Links_Enum           => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                             (KartenwegeDatentypen.Straßenkurve_Unten_Rechts_Enum),
                                           KartenwegeDatentypen.Straßenende_Rechts_Enum          => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                             (KartenwegeDatentypen.Straßenkurve_Unten_Links_Enum),
                                           KartenwegeDatentypen.Straßenende_Unten_Enum           => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                             (KartenwegeDatentypen.Straße_Senkrecht_Enum),
                                           KartenwegeDatentypen.Straße_Einzeln_Enum              => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                             (KartenwegeDatentypen.Straßenende_Oben_Enum),
                                            
                                           -- Alle Möglichkeiten die gleich bleiben.
                                           KartenwegeDatentypen.Straße_Senkrecht_Enum            => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                             (KartenwegeDatentypen.Straße_Senkrecht_Enum),
                                           KartenwegeDatentypen.Straßenkurve_Unten_Rechts_Enum   => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                             (KartenwegeDatentypen.Straßenkurve_Unten_Rechts_Enum),
                                           KartenwegeDatentypen.Straßenkurve_Unten_Links_Enum    => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                             (KartenwegeDatentypen.Straßenkurve_Unten_Links_Enum),
                                           KartenwegeDatentypen.Straßenkreuzung_Drei_Unten_Enum  => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                             (KartenwegeDatentypen.Straßenkreuzung_Drei_Unten_Enum),
                                           KartenwegeDatentypen.Straßenkreuzung_Drei_Rechts_Enum => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                             (KartenwegeDatentypen.Straßenkreuzung_Drei_Rechts_Enum),
                                           KartenwegeDatentypen.Straßenkreuzung_Drei_Links_Enum  => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                             (KartenwegeDatentypen.Straßenkreuzung_Drei_Links_Enum),
                                           KartenwegeDatentypen.Straßenende_Oben_Enum            => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                             (KartenwegeDatentypen.Straßenende_Oben_Enum),
                                           KartenwegeDatentypen.Straßenkreuzung_Vier_Enum        => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                             (KartenwegeDatentypen.Straßenkreuzung_Vier_Enum)
                                          );
   
   WegeUnten : constant WegeSeitenArray := (
                                            -- Alle Möglichkeiten die sich ändern.
                                            KartenwegeDatentypen.Straße_Waagrecht_Enum            => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenkreuzung_Drei_Oben_Enum),
                                            KartenwegeDatentypen.Straßenkurve_Unten_Rechts_Enum   => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenkreuzung_Drei_Rechts_Enum),
                                            KartenwegeDatentypen.Straßenkurve_Unten_Links_Enum    => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenkreuzung_Drei_Links_Enum),
                                            KartenwegeDatentypen.Straßenkreuzung_Drei_Unten_Enum  => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenkreuzung_Vier_Enum),
                                            KartenwegeDatentypen.Straßenende_Links_Enum           => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenkurve_Oben_Rechts_Enum),
                                            KartenwegeDatentypen.Straßenende_Rechts_Enum          => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenkurve_Oben_Links_Enum),
                                            KartenwegeDatentypen.Straßenende_Oben_Enum            => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straße_Senkrecht_Enum),
                                            KartenwegeDatentypen.Straße_Einzeln_Enum              => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenende_Unten_Enum),
                                            
                                            -- Alle Möglichkeiten die gleich bleiben.
                                            KartenwegeDatentypen.Straße_Senkrecht_Enum            => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straße_Senkrecht_Enum),
                                            KartenwegeDatentypen.Straßenkurve_Oben_Rechts_Enum    => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenkurve_Oben_Rechts_Enum),
                                            KartenwegeDatentypen.Straßenkurve_Oben_Links_Enum     => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenkurve_Oben_Links_Enum),
                                            KartenwegeDatentypen.Straßenkreuzung_Drei_Oben_Enum   => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenkreuzung_Drei_Oben_Enum),
                                            KartenwegeDatentypen.Straßenkreuzung_Drei_Rechts_Enum => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenkreuzung_Drei_Rechts_Enum),
                                            KartenwegeDatentypen.Straßenkreuzung_Drei_Links_Enum  => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenkreuzung_Drei_Links_Enum),
                                            KartenwegeDatentypen.Straßenende_Unten_Enum           => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenende_Unten_Enum),
                                            KartenwegeDatentypen.Straßenkreuzung_Vier_Enum        => KartenwegeDatentypen.Weg_Vorhanden_Enum'Pos
                                              (KartenwegeDatentypen.Straßenkreuzung_Vier_Enum)
                                           );
   
   
   
   function BerechnungUnten
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return Natural
     with
       Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);
   
   function BerechnungOben
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return Natural
     with
       Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);
   
   function BerechnungRechts
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return Natural
     with
       Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);
   
   function BerechnungLinks
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return Natural
     with
       Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);
   
end WegeplatzierungssystemLogik;
