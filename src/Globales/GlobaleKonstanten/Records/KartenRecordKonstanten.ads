with KartenDatentypen;
with KartenRecords;
with KartenKonstanten;
with StadtDatentypen;
with StadtRecords;
with KartenartDatentypen;
with SpeziesKonstanten;
with KartenArrays;
with KartenrohstoffeDatentypen;
with KartenverbesserungDatentypen;
with KartenerweiterungenDatentypen;
with KartenzusatzgrundDatentypen;

package KartenRecordKonstanten is
   pragma Elaborate_Body;

   LeerKoordinate : constant KartenRecords.KartenfeldNaturalRecord := (
                                                                       Ebene       => KartenKonstanten.LeerEbene,
                                                                       Senkrechte  => KartenKonstanten.LeerSenkrechte,
                                                                       Waagerechte => KartenKonstanten.LeerWaagerechte
                                                                      );
   
   LeerKoordinatenänderung : constant KartenRecords.KartenfeldRecord := (KartenKonstanten.LeerEbeneÄnderung, KartenKonstanten.LeerSenkrechteÄnderung, KartenKonstanten.LeerWaagerechteÄnderung);
   
   EbeneHoch : constant KartenRecords.KartenfeldRecord := (KartenKonstanten.EbeneHoch, KartenKonstanten.LeerSenkrechteÄnderung, KartenKonstanten.LeerWaagerechteÄnderung);
   EbeneRunter : constant KartenRecords.KartenfeldRecord := (KartenKonstanten.EbeneRunter, KartenKonstanten.LeerSenkrechteÄnderung, KartenKonstanten.LeerWaagerechteÄnderung);
   
   Nordbewegung : constant KartenRecords.KartenfeldRecord := (KartenKonstanten.LeerEbeneÄnderung, KartenKonstanten.SenkrechteNorden, KartenKonstanten.LeerWaagerechteÄnderung);
   Südbewegung : constant KartenRecords.KartenfeldRecord := (KartenKonstanten.LeerEbeneÄnderung, KartenKonstanten.SenkrechteSüden, KartenKonstanten.LeerWaagerechteÄnderung);
   Westbewegung : constant KartenRecords.KartenfeldRecord := (KartenKonstanten.LeerEbeneÄnderung, KartenKonstanten.LeerSenkrechteÄnderung, KartenKonstanten.WaagerechteWesten);
   OstBewegung : constant KartenRecords.KartenfeldRecord := (KartenKonstanten.LeerEbeneÄnderung, KartenKonstanten.LeerSenkrechteÄnderung, KartenKonstanten.WaagerechteOsten);
   Nordwestbewegung : constant KartenRecords.KartenfeldRecord := (KartenKonstanten.LeerEbeneÄnderung, KartenKonstanten.SenkrechteNorden, KartenKonstanten.WaagerechteWesten);
   Nordostbewegung : constant KartenRecords.KartenfeldRecord := (KartenKonstanten.LeerEbeneÄnderung, KartenKonstanten.SenkrechteNorden, KartenKonstanten.WaagerechteOsten);
   Südwestbewegung : constant KartenRecords.KartenfeldRecord := (KartenKonstanten.LeerEbeneÄnderung, KartenKonstanten.SenkrechteSüden, KartenKonstanten.WaagerechteWesten);
   Südostbewegung : constant KartenRecords.KartenfeldRecord := (KartenKonstanten.LeerEbeneÄnderung, KartenKonstanten.SenkrechteSüden, KartenKonstanten.WaagerechteOsten);
   
   LeerEffektbereich : constant KartenRecords.EffektbereichRecord := (
                                                                      SenkrechteAnfang  => KartenKonstanten.LeerSenkrechte,
                                                                      SenkrechteEnde    => KartenKonstanten.LeerSenkrechte,
                                                                      WaagerechteAnfang => KartenKonstanten.LeerWaagerechte,
                                                                      WaagerechteEnde   => KartenKonstanten.LeerWaagerechte
                                                                     );
   
   LeerEffekte : constant KartenArrays.FeldeffektArray := (others => False);
   
   LeerSichtbarkeit : constant KartenRecords.SichtbarkeitArray := (others => False);
   
   -- Das nach StadtRecordKonstanten verschieben? äöü
   LeerDurchStadtBelegterGrund : constant StadtRecords.SpeziesStadtnummerRecord := (
                                                                                    Spezies => SpeziesKonstanten.LeerSpezies,
                                                                                    Nummer  => StadtDatentypen.StädtebereichBasis'First
                                                                                   );

   KartenformStandard : constant KartenRecords.KartenformRecord := (
                                                                    EbeneOben         => KartenartDatentypen.Ebene_Übergangslos_Enum,
                                                                    EbeneUnten        => KartenartDatentypen.Ebene_Übergangslos_Enum,
                                                                    SenkrechteNorden  => KartenartDatentypen.Senkrechte_Übergangslos_Enum,
                                                                    SenkrechteSüden   => KartenartDatentypen.Senkrechte_Übergangslos_Enum,
                                                                    WaagerechteWesten => KartenartDatentypen.Waagerechte_Übergang_Enum,
                                                                    WaagerechteOsten  => KartenartDatentypen.Waagerechte_Übergang_Enum
                                                                   );
   
   KartenpoleStandard : constant KartenRecords.KartenpoleRecord := (
                                                                    Nordpol => KartenartDatentypen.Kartenpol_Vorhanden_Enum,
                                                                    Südpol  => KartenartDatentypen.Kartenpol_Vorhanden_Enum,
                                                                    Westpol => KartenartDatentypen.Kartenpol_Nicht_Vorhanden_Enum,
                                                                    Ostpol  => KartenartDatentypen.Kartenpol_Nicht_Vorhanden_Enum
                                                                   );
   
   StandardKartenebenen : constant KartenRecords.KartenebenenVorhandenRecord := (KartenDatentypen.EbeneVorhanden'First, KartenDatentypen.EbeneVorhanden'Last);
   
   Standardkartenparameter : constant KartenRecords.PermanenteKartenparameterRecord := (
                                                                                        Kartengröße => (40, 40),
                                                                                        
                                                                                        Kartenebene => StandardKartenebenen,

                                                                                        -- Ebeneübergang, Senkrechteübergang, Waagerechteübergang
                                                                                        Kartenform  => KartenformStandard
                                                                                       );
   
   Standardkartengeneratorparameter : constant KartenRecords.TemporäreKartenparameterRecord := (
                                                                                                 Kartengröße      => Standardkartenparameter.Kartengröße,
                                                                                        
                                                                                                 Kartenebene      => (KartenDatentypen.EbeneVorhanden'First, KartenDatentypen.EbeneVorhanden'Last),

                                                                                                 -- Ebeneübergang, Senkrechteübergang, Waagerechteübergang
                                                                                                 Kartenform       => Standardkartenparameter.Kartenform,

                                                                                                 -- Inseln, Kontinente, Pangäa
                                                                                                 Kartenart        => KartenartDatentypen.Kontinente_Enum,

                                                                                                 -- Kalt, Gemäßigt, Heiß, Eiszeit, Wüste
                                                                                                 Kartentemperatur => KartenartDatentypen.Gemäßigt_Enum,

                                                                                                 -- Arm, Wenig, Mittel, Viel, Überfluss
                                                                                                 Kartenrohstoffe  => KartenrohstoffeDatentypen.Rohstoff_Eins_Enum,
                                                                              
                                                                                                 Kartenpole       => KartenpoleStandard
                                                                                                );
   
   LeerRohstoffe : constant KartenArrays.RohstoffeArray := (others => KartenrohstoffeDatentypen.Leer_Rohstoffe_Enum);
   
   LeerVerbesserungen : constant KartenArrays.VerbesserungenArray := (others => KartenverbesserungDatentypen.Leer_Verbesserungen_Enum);

   LeerWeg : constant KartenRecords.WegRecord := (
                                                  Wegart      => KartenerweiterungenDatentypen.Leer_Wegart_Enum,
                                                  
                                                  Ausrichtung => KartenerweiterungenDatentypen.Leer_Ausrichtung_Enum
                                                 );
   
   LeerFluss : constant KartenRecords.FlussRecord := (
                                                      Flussart    => KartenerweiterungenDatentypen.Leer_Flussart_Enum,
                                                  
                                                      Ausrichtung => KartenerweiterungenDatentypen.Leer_Ausrichtung_Enum
                                                     );
   
   LeerZusatzgrund : constant KartenRecords.ZusatzgrundRecord := (
                                                                  Zusatzgrundart => KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum,
                                                  
                                                                  Ausrichtung    => KartenerweiterungenDatentypen.Leer_Ausrichtung_Enum
                                                                 );
   
end KartenRecordKonstanten;
