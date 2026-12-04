package KartenwegeDatentypenNeu is
   pragma Pure;

   type Weg_Enum is (
                     Leer_Enum,
                 
                     Straße_Enum, Schiene_Enum, Tunnel_Enum
                    );
   
   subtype Weg_Vorhanden_Enum is Weg_Enum range Weg_Enum'Succ (Weg_Enum'First) .. Weg_Enum'Last;
   
   
   
   type Ausrichtung_Enum is (
                             Einzeln_Enum, Senkrecht_Enum, Waagrecht_Enum,
                             Oben_Rechts_Enum, Oben_Links_Enum, Unten_Rechts_Enum, Unten_Links_Enum,
                             Drei_Oben_Enum, Drei_Rechts_Enum, Drei_Unten_Enum, Drei_Links_Enum, Vier_Enum,
                             Ende_Oben_Enum, Ende_Rechts_Enum, Ende_Unten_Enum, Ende_Links_Enum
                            );

end KartenwegeDatentypenNeu;
