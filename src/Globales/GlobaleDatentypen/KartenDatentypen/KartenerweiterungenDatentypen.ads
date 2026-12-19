package KartenerweiterungenDatentypen is
   pragma Pure;

   -- Es sind 16 Elemente.
   type Ausrichtung_Enum is (
                             Leer_Ausrichtung_Enum,
                             
                             Einzeln_Enum, Senkrecht_Enum, Waagrecht_Enum,
                             Oben_Rechts_Enum, Oben_Links_Enum, Unten_Rechts_Enum, Unten_Links_Enum,
                             Drei_Oben_Enum, Drei_Rechts_Enum, Drei_Unten_Enum, Drei_Links_Enum, Vier_Enum,
                             Ende_Oben_Enum, Ende_Rechts_Enum, Ende_Unten_Enum, Ende_Links_Enum
                            );
   
   subtype Ausrichtung_Vorhanden_Enum is Ausrichtung_Enum range Ausrichtung_Enum'Succ (Ausrichtung_Enum'First) .. Ausrichtung_Enum'Last;
   
   -- Das auch beim Basisgrund verwenden? äöü
   -- Vier kleine Bereiche für die Himmelrichtungen einbauen und dann den großen Mittelteil mit dem jeweiligen Feld füllen? äöü
   -- Dann müsste ich aber festlegen welcher Teil womit gefüllt wird. äöü
   -- Einfach in Richtung der Generierung beschreiben? äöü
   
   
   
   type Wegart_Enum is (
                        Leer_Wegart_Enum,
                 
                        Straße_Enum, Schiene_Enum, Tunnel_Enum
                       );
   
   subtype Wegart_Vorhanden_Enum is Wegart_Enum range Wegart_Enum'Succ (Wegart_Enum'First) .. Wegart_Enum'Last;
   
   
   
   -- Eingefrorene Flüsse hinzufügen. äöü
   type Flussart_Enum is (
                          Leer_Flussart_Enum,
                              
                          Fluss_Enum, Unterirdischer_Fluss_Enum, Lavafluss_Enum
                         );
                              
   subtype Flussart_Vorhanden_Enum is Flussart_Enum range Flussart_Enum'Succ (Flussart_Enum'First) .. Flussart_Enum'Last;

end KartenerweiterungenDatentypen;
