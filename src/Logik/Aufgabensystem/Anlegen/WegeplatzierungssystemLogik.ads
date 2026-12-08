with KartenRecords;
with AufgabenDatentypen;

private with KartenerweiterungenDatentypen;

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
   
   EntfernungsanpassungWeg : KartenerweiterungenDatentypen.Wegart_Enum;
   
   KeinGebiet : constant Natural := 0;
   GebietOben : constant Positive := 1;
   GebietRechts : constant Positive := 2;
   GebietUnten : constant Positive := 4;
   GebietLinks : constant Positive := 8;
   
   Wegumgebung : Natural;
   
   WelcherWeg : KartenRecords.WegRecord;
   
   Entfernungskartenwert : KartenRecords.KartenfeldNaturalRecord;
   KartenWert : KartenRecords.KartenfeldNaturalRecord;
   
   type WegAufgabeArray is array (KartenerweiterungenDatentypen.Wegart_Vorhanden_Enum'Range) of AufgabenDatentypen.Einheitenbefehle_Wege_Enum;
   WegAufgabe : constant WegAufgabeArray := (
                                             KartenerweiterungenDatentypen.Straße_Enum  => AufgabenDatentypen.Straße_Bauen_Enum,
                                             KartenerweiterungenDatentypen.Schiene_Enum => AufgabenDatentypen.Schiene_Bauen_Enum,
                                             KartenerweiterungenDatentypen.Tunnel_Enum  => AufgabenDatentypen.Tunnel_Bauen_Enum
                                            );
   
   type AufgabeWegArray is array (AufgabenDatentypen.Einheitenbefehle_Wege_Enum'Range) of KartenerweiterungenDatentypen.Wegart_Vorhanden_Enum;
   AufgabeWeg : constant AufgabeWegArray := (
                                             AufgabenDatentypen.Straße_Bauen_Enum  => KartenerweiterungenDatentypen.Straße_Enum,
                                             AufgabenDatentypen.Schiene_Bauen_Enum => KartenerweiterungenDatentypen.Schiene_Enum,
                                             AufgabenDatentypen.Tunnel_Bauen_Enum  => KartenerweiterungenDatentypen.Tunnel_Enum
                                            );
   
   type AusrichtungArray is array (0 .. 15) of KartenerweiterungenDatentypen.Ausrichtung_Vorhanden_Enum;
   Ausrichtung : constant AusrichtungArray := (
                                               0  => KartenerweiterungenDatentypen.Einzeln_Enum,
                                               1  => KartenerweiterungenDatentypen.Ende_Unten_Enum,
                                               2  => KartenerweiterungenDatentypen.Ende_Links_Enum,
                                               3  => KartenerweiterungenDatentypen.Oben_Rechts_Enum,
                                               4  => KartenerweiterungenDatentypen.Ende_Oben_Enum,
                                               5  => KartenerweiterungenDatentypen.Senkrecht_Enum,
                                               6  => KartenerweiterungenDatentypen.Unten_Rechts_Enum,
                                               7  => KartenerweiterungenDatentypen.Drei_Rechts_Enum,
                                               8  => KartenerweiterungenDatentypen.Ende_Rechts_Enum,
                                               9  => KartenerweiterungenDatentypen.Oben_Links_Enum,
                                               10 => KartenerweiterungenDatentypen.Waagrecht_Enum,
                                               11 => KartenerweiterungenDatentypen.Drei_Oben_Enum,
                                               12 => KartenerweiterungenDatentypen.Unten_Links_Enum,
                                               13 => KartenerweiterungenDatentypen.Drei_Links_Enum,
                                               14 => KartenerweiterungenDatentypen.Drei_Unten_Enum,
                                               15 => KartenerweiterungenDatentypen.Vier_Enum
                                              );
   
   type AusrichtungUmgebungArray is array (KartenerweiterungenDatentypen.Ausrichtung_Vorhanden_Enum'Range) of KartenerweiterungenDatentypen.Ausrichtung_Vorhanden_Enum;
   WegeOben : constant AusrichtungUmgebungArray := (
                                                    -- Alle Möglichkeiten die sich ändern.
                                                    KartenerweiterungenDatentypen.Waagrecht_Enum    => KartenerweiterungenDatentypen.Drei_Unten_Enum,
                                                    KartenerweiterungenDatentypen.Oben_Rechts_Enum  => KartenerweiterungenDatentypen.Drei_Rechts_Enum,
                                                    KartenerweiterungenDatentypen.Oben_Links_Enum   => KartenerweiterungenDatentypen.Drei_Links_Enum,
                                                    KartenerweiterungenDatentypen.Drei_Oben_Enum    => KartenerweiterungenDatentypen.Vier_Enum,
                                                    KartenerweiterungenDatentypen.Ende_Links_Enum   => KartenerweiterungenDatentypen.Unten_Rechts_Enum,
                                                    KartenerweiterungenDatentypen.Ende_Rechts_Enum  => KartenerweiterungenDatentypen.Unten_Links_Enum,
                                                    KartenerweiterungenDatentypen.Ende_Unten_Enum   => KartenerweiterungenDatentypen.Senkrecht_Enum,
                                                    KartenerweiterungenDatentypen.Einzeln_Enum      => KartenerweiterungenDatentypen.Ende_Oben_Enum,
                                            
                                                    -- Alle Möglichkeiten die gleich bleiben.
                                                    KartenerweiterungenDatentypen.Senkrecht_Enum    => KartenerweiterungenDatentypen.Senkrecht_Enum,
                                                    KartenerweiterungenDatentypen.Unten_Rechts_Enum => KartenerweiterungenDatentypen.Unten_Rechts_Enum,
                                                    KartenerweiterungenDatentypen.Unten_Links_Enum  => KartenerweiterungenDatentypen.Unten_Links_Enum,
                                                    KartenerweiterungenDatentypen.Drei_Unten_Enum   => KartenerweiterungenDatentypen.Drei_Unten_Enum,
                                                    KartenerweiterungenDatentypen.Drei_Rechts_Enum  => KartenerweiterungenDatentypen.Drei_Rechts_Enum,
                                                    KartenerweiterungenDatentypen.Drei_Links_Enum   => KartenerweiterungenDatentypen.Drei_Links_Enum,
                                                    KartenerweiterungenDatentypen.Ende_Oben_Enum    => KartenerweiterungenDatentypen.Ende_Oben_Enum,
                                                    KartenerweiterungenDatentypen.Vier_Enum         => KartenerweiterungenDatentypen.Vier_Enum
                                                   );
   
   WegeRechts : constant AusrichtungUmgebungArray := (
                                                      -- Alle Möglichkeiten die sich ändern.
                                                      KartenerweiterungenDatentypen.Senkrecht_Enum    => KartenerweiterungenDatentypen.Drei_Links_Enum,
                                                      KartenerweiterungenDatentypen.Unten_Rechts_Enum => KartenerweiterungenDatentypen.Drei_Unten_Enum,
                                                      KartenerweiterungenDatentypen.Oben_Rechts_Enum  => KartenerweiterungenDatentypen.Drei_Oben_Enum,
                                                      KartenerweiterungenDatentypen.Drei_Rechts_Enum  => KartenerweiterungenDatentypen.Vier_Enum,
                                                      KartenerweiterungenDatentypen.Ende_Links_Enum   => KartenerweiterungenDatentypen.Waagrecht_Enum,
                                                      KartenerweiterungenDatentypen.Ende_Unten_Enum   => KartenerweiterungenDatentypen.Oben_Links_Enum,
                                                      KartenerweiterungenDatentypen.Ende_Oben_Enum    => KartenerweiterungenDatentypen.Unten_Links_Enum,
                                                      KartenerweiterungenDatentypen.Einzeln_Enum      => KartenerweiterungenDatentypen.Ende_Rechts_Enum,
                                             
                                                      -- Alle Möglichkeiten die gleich bleiben.
                                                      KartenerweiterungenDatentypen.Waagrecht_Enum    => KartenerweiterungenDatentypen.Waagrecht_Enum,
                                                      KartenerweiterungenDatentypen.Unten_Links_Enum  => KartenerweiterungenDatentypen.Unten_Links_Enum,
                                                      KartenerweiterungenDatentypen.Drei_Links_Enum   => KartenerweiterungenDatentypen.Drei_Links_Enum,
                                                      KartenerweiterungenDatentypen.Ende_Rechts_Enum  => KartenerweiterungenDatentypen.Ende_Rechts_Enum,
                                                      KartenerweiterungenDatentypen.Oben_Links_Enum   => KartenerweiterungenDatentypen.Oben_Links_Enum,
                                                      KartenerweiterungenDatentypen.Drei_Oben_Enum    => KartenerweiterungenDatentypen.Drei_Oben_Enum,
                                                      KartenerweiterungenDatentypen.Drei_Unten_Enum   => KartenerweiterungenDatentypen.Drei_Unten_Enum,
                                                      KartenerweiterungenDatentypen.Vier_Enum         => KartenerweiterungenDatentypen.Vier_Enum
                                                     );
   
   
   WegeUnten : constant AusrichtungUmgebungArray := (
                                                     -- Alle Möglichkeiten die sich ändern.
                                                     KartenerweiterungenDatentypen.Waagrecht_Enum    => KartenerweiterungenDatentypen.Drei_Oben_Enum,
                                                     KartenerweiterungenDatentypen.Unten_Rechts_Enum => KartenerweiterungenDatentypen.Drei_Rechts_Enum,
                                                     KartenerweiterungenDatentypen.Unten_Links_Enum  => KartenerweiterungenDatentypen.Drei_Links_Enum,
                                                     KartenerweiterungenDatentypen.Drei_Unten_Enum   => KartenerweiterungenDatentypen.Vier_Enum,
                                                     KartenerweiterungenDatentypen.Ende_Links_Enum   => KartenerweiterungenDatentypen.Oben_Rechts_Enum,
                                                     KartenerweiterungenDatentypen.Ende_Rechts_Enum  => KartenerweiterungenDatentypen.Oben_Links_Enum,
                                                     KartenerweiterungenDatentypen.Ende_Oben_Enum    => KartenerweiterungenDatentypen.Senkrecht_Enum,
                                                     KartenerweiterungenDatentypen.Einzeln_Enum      => KartenerweiterungenDatentypen.Ende_Unten_Enum,
                                            
                                                     -- Alle Möglichkeiten die gleich bleiben.
                                                     KartenerweiterungenDatentypen.Senkrecht_Enum    => KartenerweiterungenDatentypen.Senkrecht_Enum,
                                                     KartenerweiterungenDatentypen.Oben_Rechts_Enum  => KartenerweiterungenDatentypen.Oben_Rechts_Enum,
                                                     KartenerweiterungenDatentypen.Oben_Links_Enum   => KartenerweiterungenDatentypen.Oben_Links_Enum,
                                                     KartenerweiterungenDatentypen.Drei_Oben_Enum    => KartenerweiterungenDatentypen.Drei_Oben_Enum,
                                                     KartenerweiterungenDatentypen.Drei_Rechts_Enum  => KartenerweiterungenDatentypen.Drei_Rechts_Enum,
                                                     KartenerweiterungenDatentypen.Drei_Links_Enum   => KartenerweiterungenDatentypen.Drei_Links_Enum,
                                                     KartenerweiterungenDatentypen.Ende_Unten_Enum   => KartenerweiterungenDatentypen.Ende_Unten_Enum,
                                                     KartenerweiterungenDatentypen.Vier_Enum         => KartenerweiterungenDatentypen.Vier_Enum
                                                    );
      
   WegeLinks : constant AusrichtungUmgebungArray := (
                                                     -- Alle Möglichkeiten die sich ändern.
                                                     KartenerweiterungenDatentypen.Senkrecht_Enum    => KartenerweiterungenDatentypen.Drei_Rechts_Enum,
                                                     KartenerweiterungenDatentypen.Unten_Links_Enum  => KartenerweiterungenDatentypen.Drei_Unten_Enum,
                                                     KartenerweiterungenDatentypen.Oben_Links_Enum   => KartenerweiterungenDatentypen.Drei_Oben_Enum,
                                                     KartenerweiterungenDatentypen.Drei_Links_Enum   => KartenerweiterungenDatentypen.Vier_Enum,
                                                     KartenerweiterungenDatentypen.Ende_Rechts_Enum  => KartenerweiterungenDatentypen.Waagrecht_Enum,
                                                     KartenerweiterungenDatentypen.Ende_Unten_Enum   => KartenerweiterungenDatentypen.Oben_Rechts_Enum,
                                                     KartenerweiterungenDatentypen.Ende_Oben_Enum    => KartenerweiterungenDatentypen.Unten_Rechts_Enum,
                                                     KartenerweiterungenDatentypen.Einzeln_Enum      => KartenerweiterungenDatentypen.Ende_Links_Enum,
                                            
                                                     -- Alle Möglichkeiten die gleich bleiben.
                                                     KartenerweiterungenDatentypen.Waagrecht_Enum    => KartenerweiterungenDatentypen.Waagrecht_Enum,
                                                     KartenerweiterungenDatentypen.Unten_Rechts_Enum => KartenerweiterungenDatentypen.Unten_Rechts_Enum,
                                                     KartenerweiterungenDatentypen.Oben_Rechts_Enum  => KartenerweiterungenDatentypen.Oben_Rechts_Enum,
                                                     KartenerweiterungenDatentypen.Ende_Links_Enum   => KartenerweiterungenDatentypen.Ende_Links_Enum,
                                                     KartenerweiterungenDatentypen.Drei_Oben_Enum    => KartenerweiterungenDatentypen.Drei_Oben_Enum,
                                                     KartenerweiterungenDatentypen.Drei_Unten_Enum   => KartenerweiterungenDatentypen.Drei_Unten_Enum,
                                                     KartenerweiterungenDatentypen.Drei_Rechts_Enum  => KartenerweiterungenDatentypen.Drei_Rechts_Enum,
                                                     KartenerweiterungenDatentypen.Vier_Enum         => KartenerweiterungenDatentypen.Vier_Enum
                                                    );
   
   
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
   
   function BerechnungUnten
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
