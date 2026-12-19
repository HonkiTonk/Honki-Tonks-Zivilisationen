with ZufallsgeneratorenHTSEB;

with KartenerweiterungenDatentypen;

with LeseWeltkarte;

with ZusatzgrundplatzierungssystemLogik;

package body KartengeneratorZusatzlandschaftLogik is
   
   procedure ZusatzgrundBestimmen
     (KoordinatenExtern : in KartenRecords.KartenfeldVorhandenRecord;
      TemperaturExtern : in KartenartDatentypen.Kartentemperatur_Enum)
   is begin
            
      Basisgrund := LeseWeltkarte.Basisgrund (KoordinatenExtern => (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte));
      
      case
        Basisgrund
      is
         when KartenbasisgrundDatentypen.Basisgrund_Eis_Enum'Range =>
            return;
            
         when KartenbasisgrundDatentypen.Basisgrund_Oberfläche_Wasser_Enum'Range =>
            Zusatzgrund := Wasserbestimmung;
            
         when KartenbasisgrundDatentypen.Basisgrund_Oberfläche_Land_Enum'Range =>
            Zusatzgrund := Landbestimmung (TemperaturExtern => TemperaturExtern,
                                           BasisgrundExtern => Basisgrund);
      end case;
      
      case
        Zusatzgrund
      is
         when KartenzusatzgrundDatentypen.Zusatzgrundart_Oberfläche_Enum'Range =>
            ZusatzgrundplatzierungssystemLogik.Zusatzgrundplatzierung (KoordinatenExtern => (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte),
                                                                       ZusatzgrundExtern => Zusatzgrund);
            
         when others =>
            null;
      end case;
            
   end ZusatzgrundBestimmen;
   
   
   
   function Wasserbestimmung
     return KartenzusatzgrundDatentypen.Zusatzgrundart_Enum
   is begin
      
      GezogeneZahl := ZufallsgeneratorenHTSEB.Hunderterbereich;
      
      ZusatzgrundSchleife:
      for ZusatzgrundSchleifenwert in WassergrundwahrscheinlichkeitenArray'Range loop
         
         if
           GezogeneZahl in Wassergrundwahrscheinlichkeiten (ZusatzgrundSchleifenwert).Anfangswahrscheinlichkeit .. Wassergrundwahrscheinlichkeiten (ZusatzgrundSchleifenwert).Endwahrscheinlichkeit
         then
            Wasserzusatz := ZusatzgrundSchleifenwert;
            exit ZusatzgrundSchleife;
            
         else
            null;
         end if;
         
      end loop ZusatzgrundSchleife;
      
      case
        Wasserzusatz
      is
         when Leer_Enum =>
            return KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum;
            
         when others =>
            return Wasserumwandlung (Wasserzusatz);
      end case;
      
   end Wasserbestimmung;
   
   
   
   function Landbestimmung
     (TemperaturExtern : in KartenartDatentypen.Kartentemperatur_Enum;
      BasisgrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Oberfläche_Enum)
      return KartenzusatzgrundDatentypen.Zusatzgrundart_Enum
   is begin
      
      GezogeneZahl := ZufallsgeneratorenHTSEB.Hunderterbereich;
   
      ZusatzgrundSchleife:
      for ZusatzgrundSchleifenwert in LandgrundwahrscheinlichkeitenArray'Range (2) loop
         
         if
           GezogeneZahl in Landgrundwahrscheinlichkeiten (TemperaturExtern, ZusatzgrundSchleifenwert).Anfangswahrscheinlichkeit
           .. Landgrundwahrscheinlichkeiten (TemperaturExtern, ZusatzgrundSchleifenwert).Endwahrscheinlichkeit
         then
            Landzusatz := ZusatzgrundSchleifenwert;
            exit ZusatzgrundSchleife;
            
         else
            null;
         end if;
                  
      end loop ZusatzgrundSchleife;
            
      case
        Landzusatz
      is
         when Leer_Enum =>
            return KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum;
            
         when others =>
            return Zusatzberechnungen (GesamtgrundExtern => (BasisgrundExtern, (Landumwandlung (Landzusatz), KartenerweiterungenDatentypen.Leer_Ausrichtung_Enum)));
      end case;
      
   end Landbestimmung;
   
   
   
   function Zusatzberechnungen
     (GesamtgrundExtern : in KartenRecords.KartengrundRecord)
      return KartenzusatzgrundDatentypen.Zusatzgrundart_Enum
   is begin
      
      case
        GesamtgrundExtern.Zusatzgrund.Zusatzgrundart
      is
         when KartenzusatzgrundDatentypen.Wald_Enum =>
            return ZusatzberechnungWald (GesamtgrundExtern => GesamtgrundExtern);
            
         when KartenzusatzgrundDatentypen.Dschungel_Enum =>
            return ZusatzberechnungDschungel (GesamtgrundExtern => GesamtgrundExtern);
            
         when KartenzusatzgrundDatentypen.Sumpf_Enum =>
            return ZusatzberechnungSumpf (GesamtgrundExtern => GesamtgrundExtern);
            
         when others =>
            return KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum;
      end case;
   
   end Zusatzberechnungen;
   
   
   
   -- Arktis_Enum, Tundra_Enum, Grasland_Enum, Steppe_Enum, Savanne_Enum, Wüste_Enum
   function ZusatzberechnungWald
     (GesamtgrundExtern : in KartenRecords.KartengrundRecord)
      return KartenzusatzgrundDatentypen.Zusatzgrundart_Enum
   is begin
      
      case
        GesamtgrundExtern.Basisgrund
      is
         when KartenbasisgrundDatentypen.Basisgrund_Wüste_Enum'Range | KartenbasisgrundDatentypen.Basisgrund_Arktis_Enum'Range =>
            return KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum;
         
         when others =>
            return GesamtgrundExtern.Zusatzgrund.Zusatzgrundart;
      end case;
      
   end ZusatzberechnungWald;
   
   
   
   -- Arktis_Enum, Tundra_Enum, Grasland_Enum, Steppe_Enum, Savanne_Enum, Wüste_Enum
   function ZusatzberechnungDschungel
     (GesamtgrundExtern : in KartenRecords.KartengrundRecord)
      return KartenzusatzgrundDatentypen.Zusatzgrundart_Enum
   is begin
      
      case
        GesamtgrundExtern.Basisgrund
      is
         when KartenbasisgrundDatentypen.Basisgrund_Wüste_Enum'Range | KartenbasisgrundDatentypen.Basisgrund_Arktis_Enum'Range =>
            return KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum;
         
         when others =>
            return GesamtgrundExtern.Zusatzgrund.Zusatzgrundart;
      end case;
            
   end ZusatzberechnungDschungel;
   
   
   
   -- Arktis_Enum, Tundra_Enum, Grasland_Enum, Steppe_Enum, Savanne_Enum, Wüste_Enum
   function ZusatzberechnungSumpf
     (GesamtgrundExtern : in KartenRecords.KartengrundRecord)
      return KartenzusatzgrundDatentypen.Zusatzgrundart_Enum
   is begin
      
      case
        GesamtgrundExtern.Basisgrund
      is
         when KartenbasisgrundDatentypen.Basisgrund_Wüste_Enum'Range | KartenbasisgrundDatentypen.Basisgrund_Arktis_Enum'Range =>
            return KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum;
         
         when others =>
            return GesamtgrundExtern.Zusatzgrund.Zusatzgrundart;
      end case;
      
   end ZusatzberechnungSumpf;

end KartengeneratorZusatzlandschaftLogik;
