with KartenbasisgrundDatentypen;
with KartenrohstoffeDatentypen;
with KartenzusatzgrundDatentypen;
with KartenfluesseDatentypen;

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
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Pflanzen_Holz_Enum'Range    => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassertiere_Enum'Range      => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassermineralien_Enum'Range => False,
                                                                  
                                                                  others                                                          => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Basisgrund_Grasland_Enum'Range =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Pflanzen_Holz_Enum'Range    => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassertiere_Enum'Range      => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassermineralien_Enum'Range => False,
                                                                  
                                                                  others                                                          => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Basisgrund_Steppe_Enum'Range =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Pflanzen_Holz_Enum'Range    => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassertiere_Enum'Range      => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassermineralien_Enum'Range => False,
                                                                  
                                                                  others                                                          => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Basisgrund_Savanne_Enum'Range =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Pflanzen_Holz_Enum'Range    => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassertiere_Enum'Range      => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassermineralien_Enum'Range => False,
                                                                  
                                                                  others                                                          => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Basisgrund_Wüste_Enum'Range =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Pflanzen_Holz_Enum'Range    => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassertiere_Enum'Range      => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassermineralien_Enum'Range => False,
                                                                  
                                                                  others                                                          => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Range =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Pflanzen_Holz_Enum'Range    => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassertiere_Enum'Range      => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassermineralien_Enum'Range => False,
                                                                  
                                                                  others                                                          => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Basisgrund_Gebirge_Enum'Range =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Pflanzen_Holz_Enum'Range    => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassertiere_Enum'Range      => False,
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassermineralien_Enum'Range => False,
                                                                  
                                                                  others                                                          => True
                                                                 ),
                                                               
                                                               KartenbasisgrundDatentypen.Meeresgrund_Enum =>
                                                                 (
                                                                  others => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Küstengrund_Enum =>
                                                                 (
                                                                  others => True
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
                                                                  others => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Erdgestein_Enum =>
                                                                 (
                                                                  others => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Sand_Enum =>
                                                                 (
                                                                  others => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Gestein_Enum =>
                                                                 (
                                                                  others => True
                                                                 ),
                                                               
                                                               KartenbasisgrundDatentypen.Planetenkern_Enum =>
                                                                 (
                                                                  others => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Lava_Enum =>
                                                                 (
                                                                  others => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Ringwoodit_Enum =>
                                                                 (
                                                                  others => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Majorit_Enum =>
                                                                 (
                                                                  others => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Perowskit_Enum =>
                                                                 (
                                                                  others => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Magnesiowüstit_Enum =>
                                                                 (
                                                                  others => True
                                                                 ),
                                                               
                                                               others => (others => False)
                                                              );
   
   type ZusatzgrundRohstoffeArray is array (KartenzusatzgrundDatentypen.Zusatzgrund_Enum'Range,
                                            KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum'Range) of Boolean;
   ZusatzgrundRohstoffe : constant ZusatzgrundRohstoffeArray := (
                                                                 KartenzusatzgrundDatentypen.Leer_Zusatzgrund_Enum =>
                                                                   (
                                                                    others => False
                                                                   ),

                                                                 KartenzusatzgrundDatentypen.Zusatzgrund_Wald_Enum'Range =>
                                                                   (
                                                                    others => True
                                                                   ),

                                                                 KartenzusatzgrundDatentypen.Zusatzgrund_Dschungel_Enum'Range =>
                                                                   (
                                                                    others => True
                                                                   ),

                                                                 KartenzusatzgrundDatentypen.Zusatzgrund_Sumpf_Enum'Range =>
                                                                   (
                                                                    others => True
                                                                   ),

                                                                 KartenzusatzgrundDatentypen.Riffe_Enum =>
                                                                   (
                                                                    others => True
                                                                   ),
                                                                     
                                                                 KartenzusatzgrundDatentypen.Zusatzgrund_Korallen_Enum'Range =>
                                                                   (
                                                                    others => True
                                                                   ),
                                                                 
                                                                 KartenzusatzgrundDatentypen.Zusatzgrund_Unterwald_Enum'Range =>
                                                                   (
                                                                    others => True
                                                                   )
                                                                );

   type FlussRohstoffeArray is array (KartenfluesseDatentypen.Fluss_Enum'Range, KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum'Range) of Boolean;
   FlussRohstoffe : constant FlussRohstoffeArray := (
                                                     KartenfluesseDatentypen.Leer_Fluss_Enum =>
                                                       (
                                                        others => False
                                                       ),

                                                     KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Range =>
                                                       (
                                                        KartenrohstoffeDatentypen.Fische_Enum => True,
                                                        others                                => False
                                                       ),
                                                     
                                                     KartenfluesseDatentypen.Fluss_Unterfläche_Enum'Range =>
                                                       (
                                                        KartenrohstoffeDatentypen.Fische_Enum => True,
                                                        others                                => False
                                                       ),
                                                       
                                                     KartenfluesseDatentypen.Fluss_Kernfläche_Enum'Range =>
                                                       (
                                                        others => False
                                                       )
                                                    );
   
end RohstoffKonstanten;
