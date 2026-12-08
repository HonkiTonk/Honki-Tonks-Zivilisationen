with KartenbasisgrundDatentypen;
with KartenrohstoffeDatentypen;
with KartenzusatzgrundDatentypen;
with KartenerweiterungenDatentypen;

package RohstoffKonstanten is
   pragma Pure;

   type BasisgrundRohstoffeArray is array (KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum'Range, KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum'Range) of Boolean;
   BasisgrundRohstoffe : constant BasisgrundRohstoffeArray := (
                                                               KartenbasisgrundDatentypen.Meer_Enum =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassertiere_Enum'Range => True,
                                                                  KartenrohstoffeDatentypen.Vögel_Enum                       => True,
                                                                  KartenrohstoffeDatentypen.Seltene_Tiere_Enum               => True,
                                                                  KartenrohstoffeDatentypen.Meersalz_Enum                    => True,
                                                                  
                                                                  others                                                     => False
                                                                 ),

                                                               KartenbasisgrundDatentypen.Küstengewässer_Enum =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassertiere_Enum'Range => True,
                                                                  KartenrohstoffeDatentypen.Vögel_Enum                       => True,
                                                                  KartenrohstoffeDatentypen.Seltene_Tiere_Enum               => True,
                                                                  KartenrohstoffeDatentypen.Meersalz_Enum                    => True,
                                                                  
                                                                  others                                                     => False
                                                                 ),

                                                               KartenbasisgrundDatentypen.Basisgrund_Eis_Enum'Range =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Algen_Enum                                   => True,
                                                                  KartenrohstoffeDatentypen.Pilze_Enum                                   => True,
                                                                  KartenrohstoffeDatentypen.Pinguine_Enum                                => True,
                                                                  KartenrohstoffeDatentypen.Robben_Enum                                  => True,
                                                                  KartenrohstoffeDatentypen.Krebse_Enum                                  => True,
                                                                  KartenrohstoffeDatentypen.Vögel_Enum                                   => True,
                                                                  KartenrohstoffeDatentypen.Wildtiere_Enum                               => True,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Mineralien_Oberbegriffe_Enum'Range => True,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Eis_Enum'Range                     => True,
                                                                  
                                                                  others                                                                 => False
                                                                 ),

                                                               KartenbasisgrundDatentypen.Basisgrund_Arktis_Enum'Range =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Algen_Enum                                   => True,
                                                                  KartenrohstoffeDatentypen.Pilze_Enum                                   => True,
                                                                  KartenrohstoffeDatentypen.Pinguine_Enum                                => True,
                                                                  KartenrohstoffeDatentypen.Robben_Enum                                  => True,
                                                                  KartenrohstoffeDatentypen.Krebse_Enum                                  => True,
                                                                  KartenrohstoffeDatentypen.Vögel_Enum                                   => True,
                                                                  KartenrohstoffeDatentypen.Wildtiere_Enum                               => True,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Mineralien_Oberbegriffe_Enum'Range => True,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Eis_Enum'Range                     => True,
                                                                  
                                                                  others                                                                 => False
                                                                 ),

                                                               KartenbasisgrundDatentypen.Basisgrund_Tundra_Enum'Range =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Pflanzen_Enum'Range         => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassertiere_Enum'Range      => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassermineralien_Enum'Range => False,
                                                                  
                                                                  others                                                          => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Basisgrund_Grasland_Enum'Range =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassertiere_Enum'Range      => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassermineralien_Enum'Range => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Holz_Enum'Range             => False,
                                                                  
                                                                  others                                                          => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Basisgrund_Steppe_Enum'Range =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassertiere_Enum'Range      => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassermineralien_Enum'Range => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Holz_Enum'Range             => False,
                                                                  
                                                                  others                                                          => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Basisgrund_Savanne_Enum'Range =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassertiere_Enum'Range      => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassermineralien_Enum'Range => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Holz_Enum'Range             => False,
                                                                  
                                                                  others                                                          => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Basisgrund_Wüste_Enum'Range =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Pflanzen_Enum'Range         => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassertiere_Enum'Range      => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassermineralien_Enum'Range => False,
                                                                  
                                                                  others                                                          => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Range =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassertiere_Enum'Range      => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassermineralien_Enum'Range => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Holz_Enum'Range             => False,
                                                                  
                                                                  others                                                          => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Basisgrund_Gebirge_Enum'Range =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassertiere_Enum'Range      => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassermineralien_Enum'Range => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Holz_Enum'Range             => False,
                                                                  
                                                                  others                                                          => True
                                                                 ),
                                                               
                                                               KartenbasisgrundDatentypen.Meeresgrund_Enum =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassertiere_Enum'Range      => True,
                                                                  KartenrohstoffeDatentypen.Seltene_Tiere_Enum                    => True,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassermineralien_Enum'Range => True,
                                                                  
                                                                  others => False
                                                                 ),

                                                               KartenbasisgrundDatentypen.Küstengrund_Enum =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassertiere_Enum'Range      => True,
                                                                  KartenrohstoffeDatentypen.Seltene_Tiere_Enum                    => True,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassermineralien_Enum'Range => True,
                                                                  
                                                                  others => False
                                                                 ),

                                                               KartenbasisgrundDatentypen.Untereis_Enum =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Algen_Enum                                   => True,
                                                                  KartenrohstoffeDatentypen.Pilze_Enum                                   => True,
                                                                  KartenrohstoffeDatentypen.Pinguine_Enum                                => True,
                                                                  KartenrohstoffeDatentypen.Robben_Enum                                  => True,
                                                                  KartenrohstoffeDatentypen.Krebse_Enum                                  => True,
                                                                  KartenrohstoffeDatentypen.Vögel_Enum                                   => True,
                                                                  KartenrohstoffeDatentypen.Wildtiere_Enum                               => True,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Mineralien_Oberbegriffe_Enum'Range => True,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Eis_Enum'Range                     => True,
                                                                  
                                                                  others                                                                 => False
                                                                 ),

                                                               KartenbasisgrundDatentypen.Erde_Enum =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Insekten_Enum'Range   => True,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Mineralien_Erde'Range => True,
                                                                  
                                                                  others => False
                                                                 ),

                                                               KartenbasisgrundDatentypen.Erdgestein_Enum =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Insekten_Enum'Range   => True,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Mineralien_Erde'Range => True,
                                                                  
                                                                  others => False
                                                                 ),

                                                               KartenbasisgrundDatentypen.Sand_Enum =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Insekten_Enum'Range   => True,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Mineralien_Erde'Range => True,
                                                                  
                                                                  others => False
                                                                 ),

                                                               KartenbasisgrundDatentypen.Gestein_Enum =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Insekten_Enum'Range   => True,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Mineralien_Erde'Range => True,
                                                                  
                                                                  others => False
                                                                 ),

                                                               KartenbasisgrundDatentypen.Ringwoodit_Enum =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Mineralien_Erde'Range => True,
                                                                  
                                                                  others => False
                                                                 ),

                                                               KartenbasisgrundDatentypen.Majorit_Enum =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Mineralien_Erde'Range => True,
                                                                  
                                                                  others => False
                                                                 ),

                                                               KartenbasisgrundDatentypen.Perowskit_Enum =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Mineralien_Erde'Range => True,
                                                                  
                                                                  others => False
                                                                 ),

                                                               KartenbasisgrundDatentypen.Magnesiowüstit_Enum =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Mineralien_Erde'Range => True,
                                                                  
                                                                  others => False
                                                                 ),
                                                               
                                                               others => (others => False)
                                                              );
   
   type ZusatzgrundRohstoffeArray is array (KartenzusatzgrundDatentypen.Zusatzgrund_Enum'Range,
                                            KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum'Range) of Boolean;
   ZusatzgrundRohstoffe : constant ZusatzgrundRohstoffeArray := (
                                                                 KartenzusatzgrundDatentypen.Zusatzgrund_Wald_Enum'Range =>
                                                                   (
                                                                    KartenrohstoffeDatentypen.Holz_Enum                      => True,
                                                                    KartenrohstoffeDatentypen.Hartholz_Enum                  => True,
                                                                    KartenrohstoffeDatentypen.Ebenholz_Enum                  => True,
                                                                    KartenrohstoffeDatentypen.Rohstoffe_Flugtiere_Enum'Range => True,
                                                                    KartenrohstoffeDatentypen.Wildtiere_Enum                 => True,
                                                                    KartenrohstoffeDatentypen.Seltene_Tiere_Enum             => True,
                                                                    KartenrohstoffeDatentypen.Rotwild_Enum                   => True,
                                                                    KartenrohstoffeDatentypen.Biber_Enum                     => True,
                                                                    
                                                                    others                                                   => False
                                                                   ),

                                                                 KartenzusatzgrundDatentypen.Zusatzgrund_Dschungel_Enum'Range =>
                                                                   (
                                                                    KartenrohstoffeDatentypen.Dschungelholz_Enum             => True,
                                                                    KartenrohstoffeDatentypen.Hartholz_Enum                  => True,
                                                                    KartenrohstoffeDatentypen.Ebenholz_Enum                  => True,
                                                                    KartenrohstoffeDatentypen.Rohstoffe_Flugtiere_Enum'Range => True,
                                                                    KartenrohstoffeDatentypen.Wildtiere_Enum                 => True,
                                                                    KartenrohstoffeDatentypen.Seltene_Tiere_Enum             => True,
                                                                    KartenrohstoffeDatentypen.Rotwild_Enum                   => True,
                                                                    KartenrohstoffeDatentypen.Biber_Enum                     => True,
                                                                    
                                                                    others                                                   => False
                                                                   ),

                                                                 KartenzusatzgrundDatentypen.Zusatzgrund_Sumpf_Enum'Range =>
                                                                   (
                                                                    KartenrohstoffeDatentypen.Torf_Enum                      => True,
                                                                    KartenrohstoffeDatentypen.Rohstoffe_Flugtiere_Enum'Range => True,
                                                                    
                                                                    others                                                   => False
                                                                   ),

                                                                 KartenzusatzgrundDatentypen.Riffe_Enum =>
                                                                   (
                                                                    others => False
                                                                   ),
                                                                     
                                                                 KartenzusatzgrundDatentypen.Zusatzgrund_Korallen_Enum'Range =>
                                                                   (
                                                                    others => False
                                                                   ),
                                                                 
                                                                 KartenzusatzgrundDatentypen.Zusatzgrund_Unterwald_Enum'Range =>
                                                                   (
                                                                    KartenrohstoffeDatentypen.Holz_Enum                      => True,
                                                                    KartenrohstoffeDatentypen.Hartholz_Enum                  => True,
                                                                    KartenrohstoffeDatentypen.Ebenholz_Enum                  => True,
                                                                    KartenrohstoffeDatentypen.Wildtiere_Enum                 => True,
                                                                    KartenrohstoffeDatentypen.Seltene_Tiere_Enum             => True,
                                                                    
                                                                    others                                                   => False
                                                                   ),
                                                                 
                                                                 others => (others => False)
                                                                );

   type FlussRohstoffeArray is array (KartenerweiterungenDatentypen.Flussart_Enum'Range, KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum'Range) of Boolean;
   FlussRohstoffe : constant FlussRohstoffeArray := (
                                                     KartenerweiterungenDatentypen.Fluss_Enum =>
                                                       (
                                                        KartenrohstoffeDatentypen.Fische_Enum                   => True,
                                                        KartenrohstoffeDatentypen.Rohstoffe_Holzfrei_Enum'Range => True,
                                                        KartenrohstoffeDatentypen.Schaben_Enum                  => True,
                                                        
                                                        others                                                  => False
                                                       ),
                                                     
                                                     KartenerweiterungenDatentypen.Unterirdischer_Fluss_Enum =>
                                                       (
                                                        KartenrohstoffeDatentypen.Fische_Enum                   => True,
                                                        KartenrohstoffeDatentypen.Rohstoffe_Holzfrei_Enum'Range => True,
                                                        KartenrohstoffeDatentypen.Schaben_Enum                  => True,
                                                        
                                                        others                                                  => False
                                                       ),
                                                     
                                                     others => (others => False)
                                                    );
   
end RohstoffKonstanten;
