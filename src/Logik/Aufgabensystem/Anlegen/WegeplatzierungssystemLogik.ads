with KartenRecords;
with AufgabenDatentypen;

private with KartenwegeDatentypenNeu;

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
   
   ZwischenWeg : KartenwegeDatentypenNeu.Wegart_Enum;
   EntfernungWeg : KartenwegeDatentypenNeu.Wegart_Enum;
   
   KeinGebiet : constant Natural := 0;
   GebietUnten : constant Positive := 1;
   GebietOben : constant Positive := 2;
   GebietRechts : constant Positive := 4;
   GebietLinks : constant Positive := 8;
   
   Wegumgebung : Natural;
   
   WelcherWeg : KartenRecords.WegRecord;
   
   Entfernungskartenwert : KartenRecords.KartenfeldNaturalRecord;
   KartenWert : KartenRecords.KartenfeldNaturalRecord;
   
   type StandardWegArray is array (KartenwegeDatentypenNeu.Wegart_Vorhanden_Enum'Range) of AufgabenDatentypen.Einheitenbefehle_Wege_Enum;
   StandardWeg : constant StandardWegArray := (
                                               KartenwegeDatentypenNeu.Straße_Enum  => AufgabenDatentypen.Straße_Bauen_Enum,
                                               KartenwegeDatentypenNeu.Schiene_Enum => AufgabenDatentypen.Schiene_Bauen_Enum,
                                               KartenwegeDatentypenNeu.Tunnel_Enum  => AufgabenDatentypen.Tunnel_Bauen_Enum
                                              );
   
   type TestArray is array (AufgabenDatentypen.Einheitenbefehle_Wege_Enum'Range) of KartenwegeDatentypenNeu.Wegart_Vorhanden_Enum;
   Test : constant TestArray := (
                                 AufgabenDatentypen.Straße_Bauen_Enum  => KartenwegeDatentypenNeu.Straße_Enum,
                                 AufgabenDatentypen.Schiene_Bauen_Enum => KartenwegeDatentypenNeu.Schiene_Enum,
                                 AufgabenDatentypen.Tunnel_Bauen_Enum  => KartenwegeDatentypenNeu.Tunnel_Enum
                                );
   
   type AusrichtungArray is array (0 .. 15) of Positive;
   Ausrichtung : constant AusrichtungArray := (
                                               0  => KartenwegeDatentypenNeu.Ausrichtung_Enum'Pos (KartenwegeDatentypenNeu.Einzeln_Enum),
                                               1  => KartenwegeDatentypenNeu.Ausrichtung_Enum'Pos (KartenwegeDatentypenNeu.Senkrecht_Enum),
                                               2  => KartenwegeDatentypenNeu.Ausrichtung_Enum'Pos (KartenwegeDatentypenNeu.Waagrecht_Enum),
                                               3  => KartenwegeDatentypenNeu.Ausrichtung_Enum'Pos (KartenwegeDatentypenNeu.Oben_Rechts_Enum),
                                               4  => KartenwegeDatentypenNeu.Ausrichtung_Enum'Pos (KartenwegeDatentypenNeu.Oben_Links_Enum),
                                               5  => KartenwegeDatentypenNeu.Ausrichtung_Enum'Pos (KartenwegeDatentypenNeu.Unten_Rechts_Enum),
                                               6  => KartenwegeDatentypenNeu.Ausrichtung_Enum'Pos (KartenwegeDatentypenNeu.Unten_Links_Enum),
                                               7  => KartenwegeDatentypenNeu.Ausrichtung_Enum'Pos (KartenwegeDatentypenNeu.Drei_Oben_Enum),
                                               8  => KartenwegeDatentypenNeu.Ausrichtung_Enum'Pos (KartenwegeDatentypenNeu.Drei_Rechts_Enum),
                                               9  => KartenwegeDatentypenNeu.Ausrichtung_Enum'Pos (KartenwegeDatentypenNeu.Drei_Unten_Enum),
                                               10 => KartenwegeDatentypenNeu.Ausrichtung_Enum'Pos (KartenwegeDatentypenNeu.Drei_Links_Enum),
                                               11 => KartenwegeDatentypenNeu.Ausrichtung_Enum'Pos (KartenwegeDatentypenNeu.Vier_Enum),
                                               12 => KartenwegeDatentypenNeu.Ausrichtung_Enum'Pos (KartenwegeDatentypenNeu.Ende_Oben_Enum),
                                               13 => KartenwegeDatentypenNeu.Ausrichtung_Enum'Pos (KartenwegeDatentypenNeu.Ende_Rechts_Enum),
                                               14 => KartenwegeDatentypenNeu.Ausrichtung_Enum'Pos (KartenwegeDatentypenNeu.Ende_Unten_Enum),
                                               15 => KartenwegeDatentypenNeu.Ausrichtung_Enum'Pos (KartenwegeDatentypenNeu.Ende_Links_Enum)
                                              );
   
   type AusrichtungUmgebungArray is array (KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Range) of Positive;
   AusrichtungUmgebung : constant AusrichtungUmgebungArray := (
                                                               -- Alle Möglichkeiten die sich ändern.
                                                               KartenwegeDatentypenNeu.Senkrecht_Enum            => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                                 (KartenwegeDatentypenNeu.Drei_Rechts_Enum),
                                                               KartenwegeDatentypenNeu.Unten_Links_Enum    => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                                 (KartenwegeDatentypenNeu.Drei_Unten_Enum),
                                                               KartenwegeDatentypenNeu.Oben_Links_Enum     => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                                 (KartenwegeDatentypenNeu.Drei_Oben_Enum),
                                                               KartenwegeDatentypenNeu.Drei_Links_Enum  => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                                 (KartenwegeDatentypenNeu.Vier_Enum),
                                                               KartenwegeDatentypenNeu.Ende_Rechts_Enum          => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                                 (KartenwegeDatentypenNeu.Waagrecht_Enum),
                                                               KartenwegeDatentypenNeu.Ende_Unten_Enum           => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                                 (KartenwegeDatentypenNeu.Oben_Rechts_Enum),
                                                               KartenwegeDatentypenNeu.Ende_Oben_Enum            => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                                 (KartenwegeDatentypenNeu.Unten_Rechts_Enum),
                                                               KartenwegeDatentypenNeu.Einzeln_Enum              => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                                 (KartenwegeDatentypenNeu.Ende_Links_Enum),
                                            
                                                               -- Alle Möglichkeiten die gleich bleiben.
                                                               KartenwegeDatentypenNeu.Waagrecht_Enum            => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                                 (KartenwegeDatentypenNeu.Waagrecht_Enum),
                                                               KartenwegeDatentypenNeu.Unten_Rechts_Enum   => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                                 (KartenwegeDatentypenNeu.Unten_Rechts_Enum),
                                                               KartenwegeDatentypenNeu.Oben_Rechts_Enum    => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                                 (KartenwegeDatentypenNeu.Oben_Rechts_Enum),
                                                               KartenwegeDatentypenNeu.Ende_Links_Enum           => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                                 (KartenwegeDatentypenNeu.Ende_Links_Enum),
                                                               KartenwegeDatentypenNeu.Drei_Oben_Enum   => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                                 (KartenwegeDatentypenNeu.Drei_Oben_Enum),
                                                               KartenwegeDatentypenNeu.Drei_Unten_Enum  => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                                 (KartenwegeDatentypenNeu.Drei_Unten_Enum),
                                                               KartenwegeDatentypenNeu.Drei_Rechts_Enum => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                                 (KartenwegeDatentypenNeu.Drei_Rechts_Enum),
                                                               KartenwegeDatentypenNeu.Vier_Enum        => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                                 (KartenwegeDatentypenNeu.Vier_Enum)
                                                              );
   
   WegeRechts : constant AusrichtungUmgebungArray := (
                                                      -- Alle Möglichkeiten die sich ändern.
                                                      KartenwegeDatentypenNeu.Senkrecht_Enum            => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                        (KartenwegeDatentypenNeu.Drei_Links_Enum),
                                                      KartenwegeDatentypenNeu.Unten_Rechts_Enum   => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                        (KartenwegeDatentypenNeu.Drei_Unten_Enum),
                                                      KartenwegeDatentypenNeu.Oben_Rechts_Enum    => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                        (KartenwegeDatentypenNeu.Drei_Oben_Enum),
                                                      KartenwegeDatentypenNeu.Drei_Rechts_Enum => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                        (KartenwegeDatentypenNeu.Vier_Enum),
                                                      KartenwegeDatentypenNeu.Ende_Links_Enum           => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                        (KartenwegeDatentypenNeu.Waagrecht_Enum),
                                                      KartenwegeDatentypenNeu.Ende_Unten_Enum           => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                        (KartenwegeDatentypenNeu.Oben_Links_Enum),
                                                      KartenwegeDatentypenNeu.Ende_Oben_Enum            => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                        (KartenwegeDatentypenNeu.Unten_Links_Enum),
                                                      KartenwegeDatentypenNeu.Einzeln_Enum              => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                        (KartenwegeDatentypenNeu.Ende_Rechts_Enum),
                                             
                                                      -- Alle Möglichkeiten die gleich bleiben.
                                                      KartenwegeDatentypenNeu.Waagrecht_Enum            => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                        (KartenwegeDatentypenNeu.Waagrecht_Enum),
                                                      KartenwegeDatentypenNeu.Unten_Links_Enum    => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                        (KartenwegeDatentypenNeu.Unten_Links_Enum),
                                                      KartenwegeDatentypenNeu.Drei_Links_Enum  => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                        (KartenwegeDatentypenNeu.Drei_Links_Enum),
                                                      KartenwegeDatentypenNeu.Ende_Rechts_Enum          => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                        (KartenwegeDatentypenNeu.Ende_Rechts_Enum),
                                                      KartenwegeDatentypenNeu.Oben_Links_Enum     => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                        (KartenwegeDatentypenNeu.Oben_Links_Enum),
                                                      KartenwegeDatentypenNeu.Drei_Oben_Enum   => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                        (KartenwegeDatentypenNeu.Drei_Oben_Enum),
                                                      KartenwegeDatentypenNeu.Drei_Unten_Enum  => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                        (KartenwegeDatentypenNeu.Drei_Unten_Enum),
                                                      KartenwegeDatentypenNeu.Vier_Enum        => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                        (KartenwegeDatentypenNeu.Vier_Enum)
                                                     );
   
   WegeOben : constant AusrichtungUmgebungArray := (
                                                    -- Alle Möglichkeiten die sich ändern.
                                                    KartenwegeDatentypenNeu.Waagrecht_Enum            => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                      (KartenwegeDatentypenNeu.Drei_Unten_Enum),
                                                    KartenwegeDatentypenNeu.Oben_Rechts_Enum    => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                      (KartenwegeDatentypenNeu.Drei_Rechts_Enum),
                                                    KartenwegeDatentypenNeu.Oben_Links_Enum     => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                      (KartenwegeDatentypenNeu.Drei_Links_Enum),
                                                    KartenwegeDatentypenNeu.Drei_Oben_Enum   => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                      (KartenwegeDatentypenNeu.Vier_Enum),
                                                    KartenwegeDatentypenNeu.Ende_Links_Enum           => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                      (KartenwegeDatentypenNeu.Unten_Rechts_Enum),
                                                    KartenwegeDatentypenNeu.Ende_Rechts_Enum          => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                      (KartenwegeDatentypenNeu.Unten_Links_Enum),
                                                    KartenwegeDatentypenNeu.Ende_Unten_Enum           => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                      (KartenwegeDatentypenNeu.Senkrecht_Enum),
                                                    KartenwegeDatentypenNeu.Einzeln_Enum              => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                      (KartenwegeDatentypenNeu.Ende_Oben_Enum),
                                            
                                                    -- Alle Möglichkeiten die gleich bleiben.
                                                    KartenwegeDatentypenNeu.Senkrecht_Enum            => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                      (KartenwegeDatentypenNeu.Senkrecht_Enum),
                                                    KartenwegeDatentypenNeu.Unten_Rechts_Enum   => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                      (KartenwegeDatentypenNeu.Unten_Rechts_Enum),
                                                    KartenwegeDatentypenNeu.Unten_Links_Enum    => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                      (KartenwegeDatentypenNeu.Unten_Links_Enum),
                                                    KartenwegeDatentypenNeu.Drei_Unten_Enum  => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                      (KartenwegeDatentypenNeu.Drei_Unten_Enum),
                                                    KartenwegeDatentypenNeu.Drei_Rechts_Enum => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                      (KartenwegeDatentypenNeu.Drei_Rechts_Enum),
                                                    KartenwegeDatentypenNeu.Drei_Links_Enum  => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                      (KartenwegeDatentypenNeu.Drei_Links_Enum),
                                                    KartenwegeDatentypenNeu.Ende_Oben_Enum            => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                      (KartenwegeDatentypenNeu.Ende_Oben_Enum),
                                                    KartenwegeDatentypenNeu.Vier_Enum        => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                      (KartenwegeDatentypenNeu.Vier_Enum)
                                                   );
   
   WegeUnten : constant AusrichtungUmgebungArray := (
                                                     -- Alle Möglichkeiten die sich ändern.
                                                     KartenwegeDatentypenNeu.Waagrecht_Enum            => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                       (KartenwegeDatentypenNeu.Drei_Oben_Enum),
                                                     KartenwegeDatentypenNeu.Unten_Rechts_Enum   => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                       (KartenwegeDatentypenNeu.Drei_Rechts_Enum),
                                                     KartenwegeDatentypenNeu.Unten_Links_Enum    => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                       (KartenwegeDatentypenNeu.Drei_Links_Enum),
                                                     KartenwegeDatentypenNeu.Drei_Unten_Enum  => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                       (KartenwegeDatentypenNeu.Vier_Enum),
                                                     KartenwegeDatentypenNeu.Ende_Links_Enum           => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                       (KartenwegeDatentypenNeu.Oben_Rechts_Enum),
                                                     KartenwegeDatentypenNeu.Ende_Rechts_Enum          => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                       (KartenwegeDatentypenNeu.Oben_Links_Enum),
                                                     KartenwegeDatentypenNeu.Ende_Oben_Enum            => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                       (KartenwegeDatentypenNeu.Senkrecht_Enum),
                                                     KartenwegeDatentypenNeu.Einzeln_Enum              => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                       (KartenwegeDatentypenNeu.Ende_Unten_Enum),
                                            
                                                     -- Alle Möglichkeiten die gleich bleiben.
                                                     KartenwegeDatentypenNeu.Senkrecht_Enum            => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                       (KartenwegeDatentypenNeu.Senkrecht_Enum),
                                                     KartenwegeDatentypenNeu.Oben_Rechts_Enum    => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                       (KartenwegeDatentypenNeu.Oben_Rechts_Enum),
                                                     KartenwegeDatentypenNeu.Oben_Links_Enum     => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                       (KartenwegeDatentypenNeu.Oben_Links_Enum),
                                                     KartenwegeDatentypenNeu.Drei_Oben_Enum   => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                       (KartenwegeDatentypenNeu.Drei_Oben_Enum),
                                                     KartenwegeDatentypenNeu.Drei_Rechts_Enum => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                       (KartenwegeDatentypenNeu.Drei_Rechts_Enum),
                                                     KartenwegeDatentypenNeu.Drei_Links_Enum  => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                       (KartenwegeDatentypenNeu.Drei_Links_Enum),
                                                     KartenwegeDatentypenNeu.Ende_Unten_Enum           => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                       (KartenwegeDatentypenNeu.Ende_Unten_Enum),
                                                     KartenwegeDatentypenNeu.Vier_Enum        => KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Pos
                                                       (KartenwegeDatentypenNeu.Vier_Enum)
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
