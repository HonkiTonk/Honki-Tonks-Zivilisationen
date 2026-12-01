with KartenbasisgrundDatentypen;
with KartenrohstoffeDatentypen;

package RohstoffKonstanten is
   pragma Pure;

   type BasisgrundRohstoffeArray is array (KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum'Range, KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum'Range) of Boolean;
   BasisgrundRohstoffe : constant BasisgrundRohstoffeArray := (
                                                               KartenbasisgrundDatentypen.Meer_Enum =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassertiere_Enum'Range => True,
                                                                  KartenrohstoffeDatentypen.Vögel_Enum                       => True,
                                                                  KartenrohstoffeDatentypen.Meersalz_Enum                    => True,
                                                                  others                                                     => False
                                                                 ),

                                                               KartenbasisgrundDatentypen.Küstengewässer_Enum =>
                                                                 (
                                                                  KartenrohstoffeDatentypen.Rohstoffe_Wassertiere_Enum'Range => True,
                                                                  KartenrohstoffeDatentypen.Vögel_Enum                       => True,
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
                                                                  others => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Basisgrund_Tundra_Enum'Range =>
                                                                 (
                                                                  others => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Basisgrund_Grasland_Enum'Range =>
                                                                 (
                                                                  others => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Basisgrund_Steppe_Enum'Range =>
                                                                 (
                                                                  others => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Basisgrund_Savanne_Enum'Range =>
                                                                 (
                                                                  others => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Basisgrund_Wüste_Enum'Range =>
                                                                 (
                                                                  others => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Range =>
                                                                 (
                                                                  others => True
                                                                 ),

                                                               KartenbasisgrundDatentypen.Basisgrund_Gebirge_Enum'Range =>
                                                                 (
                                                                  others => True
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

end RohstoffKonstanten;
