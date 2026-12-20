with KartenArrays;
with KartenerweiterungenDatentypen;

package KartenArraysKonstanten is
   pragma Pure;
   
   -- Geht hier ein einfache Aufteilung für schrägen? äöü
   Ausrichtung : constant KartenArrays.AusrichtungArray := (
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
   
   

   Nordausrichtung : constant KartenArrays.AusrichtungUmgebungArray := (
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
   
   Ostausrichtung : constant KartenArrays.AusrichtungUmgebungArray := (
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
      
   Südausrichtung : constant KartenArrays.AusrichtungUmgebungArray := (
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
      
   Westausrichtung : constant KartenArrays.AusrichtungUmgebungArray := (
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
end KartenArraysKonstanten;
