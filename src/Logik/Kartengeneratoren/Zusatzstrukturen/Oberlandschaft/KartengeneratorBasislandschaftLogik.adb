with ZufallsgeneratorenHTSEB;

with BasisgrundplatzierungssystemLogik;
with KartengeneratorArktisberechnungenLogik;
with KartengeneratorTundraberechnungenLogik;
with KartengeneratorGraslandberechnungenLogik;
with KartengeneratorSteppenberechnungenLogik;
with KartengeneratorSavannenberechnungenLogik;
with KartengeneratorWuestenberechnungenLogik;

package body KartengeneratorBasislandschaftLogik is

   procedure BasisgrundBestimmen
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldVorhandenRecord;
      TemperaturExtern : in KartenartDatentypen.Kartentemperatur_Enum)
   is begin
      
      GezogeneZahl := ZufallsgeneratorenHTSEB.Hunderterbereich;
      
      BasisgrundSchleife:
      for BasisgrundSchleifenwert in Grundwahrscheinlichkeiten'Range (2) loop
         
         if
           GezogeneZahl in Grundwahrscheinlichkeiten (TemperaturExtern, BasisgrundSchleifenwert).Anfangswahrscheinlichkeit .. Grundwahrscheinlichkeiten (TemperaturExtern, BasisgrundSchleifenwert).Endwahrscheinlichkeit
         then
            WelcherGrund := BasisgrundSchleifenwert;
            exit BasisgrundSchleife;
            
         else
            null;
         end if;
         
      end loop BasisgrundSchleife;
         
      Basisgrund := Zusatzberechnungen (KoordinatenExtern => KoordinatenExtern,
                                        GrundExtern       => Basisgrundumwandlung (WelcherGrund));
      
      BasisgrundplatzierungssystemLogik.Basisgrundplatzierung (KoordinatenExtern => (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte),
                                                               BasisgrundExtern  => Basisgrund);
      
   end BasisgrundBestimmen;
   
   
   
   function Zusatzberechnungen
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldVorhandenRecord;
      GrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Oberfläche_Land_Enum)
      return KartenbasisgrundDatentypen.Basisgrund_Oberfläche_Land_Enum
   is begin
     
      case
        GrundExtern
      is
         when KartenbasisgrundDatentypen.Arktis_Enum =>
            return KartengeneratorArktisberechnungenLogik.Arktis (KoordinatenExtern => KoordinatenExtern,
                                                                  GrundExtern       => GrundExtern);
            
         when KartenbasisgrundDatentypen.Tundra_Enum =>
            return KartengeneratorTundraberechnungenLogik.Tundra (KoordinatenExtern => KoordinatenExtern,
                                                                  GrundExtern       => GrundExtern);
            
         when KartenbasisgrundDatentypen.Grasland_Enum =>
            return KartengeneratorGraslandberechnungenLogik.Grasland (KoordinatenExtern => KoordinatenExtern,
                                                                      GrundExtern       => GrundExtern);
            
         when KartenbasisgrundDatentypen.Steppe_Enum =>
            return KartengeneratorSteppenberechnungenLogik.Steppe (KoordinatenExtern => KoordinatenExtern,
                                                                   GrundExtern       => GrundExtern);
            
         when KartenbasisgrundDatentypen.Savanne_Enum =>
            return KartengeneratorSavannenberechnungenLogik.Savanne (KoordinatenExtern => KoordinatenExtern,
                                                                     GrundExtern       => GrundExtern);
            
         when KartenbasisgrundDatentypen.Wüste_Enum =>
            return KartengeneratorWuestenberechnungenLogik.Wüste (KoordinatenExtern => KoordinatenExtern,
                                                                   GrundExtern       => GrundExtern);
                        
         when KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Range | KartenbasisgrundDatentypen.Basisgrund_Gebirge_Enum'Range =>
            return GrundExtern;
      end case;
   
   end Zusatzberechnungen;

end KartengeneratorBasislandschaftLogik;
