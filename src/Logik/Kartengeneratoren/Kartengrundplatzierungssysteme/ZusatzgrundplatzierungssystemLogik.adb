with MeldungssystemHTSEB;

with KartenKonstanten;
with KartenDatentypen;
with KartenRecordKonstanten;
with KartenArraysKonstanten;

with SchreibeWeltkarte;
with LeseWeltkarte;

with KartenkoordinatenberechnungssystemLogik;

package body ZusatzgrundplatzierungssystemLogik is
   
   procedure Zusatzgrundentfernung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
   is
      use type KartenzusatzgrundDatentypen.Zusatzgrundart_Enum;
      use type KartenDatentypen.SenkrechteBasis;
      use type KartenDatentypen.WaagerechteBasis;
   begin
            
      AktuellerGrund := LeseWeltkarte.Zusatzgrundart (KoordinatenExtern => KoordinatenExtern);
            
      case
        AktuellerGrund
      is
         when KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "Zusatzgrundplatzierungssystem.Zusatzgrundentfernung: Nicht vorhandener Grund soll entfernt werden");
            
            return;
            
         when others =>
            SchreibeWeltkarte.Gesamtzusatzgrund (KoordinatenExtern => KoordinatenExtern,
                                                 GrundExtern       => KartenRecordKonstanten.LeerZusatzgrund);
      end case;
      
      SenkrechteSchleife:
      for SenkrechteSchleifenwert in KartenDatentypen.SenkrechteUmgebungEins'Range loop
         WaagerechteSchleife:
         for WaagerechteSchleifenwert in KartenDatentypen.WaagerechteUmgebungEins'Range loop
            
            if
            abs (SenkrechteSchleifenwert) = KartenDatentypen.SenkrechteBasis (abs (WaagerechteSchleifenwert))
            then
               null;
               
            else
               Entfernungskartenwert
                 := KartenkoordinatenberechnungssystemLogik.Koordinatenberechnung (KoordinatenExtern => KoordinatenExtern,
                                                                                   ÄnderungExtern    => (KartenKonstanten.LeerEbeneÄnderung, SenkrechteSchleifenwert, WaagerechteSchleifenwert));
               
               case
                 Entfernungskartenwert.Waagerechte
               is
                  when KartenKonstanten.LeerWaagerechte =>
                     null;
                     
                  when others =>
                     AnliegenderGrund := LeseWeltkarte.Zusatzgrundart (KoordinatenExtern => Entfernungskartenwert);
                     
                     if
                       AnliegenderGrund = KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum
                     then
                        null;
                        
                     elsif
                       ErlaubteÜbergänge (AktuellerGrund, AnliegenderGrund) = False
                     then
                        null;
                  
                     else
                        Zusatzgrundplatzierung (KoordinatenExtern => Entfernungskartenwert,
                                                ZusatzgrundExtern => AktuellerGrund);
                     end if;
               end case;
            end if;
            
         end loop WaagerechteSchleife;
      end loop SenkrechteSchleife;
      
   end Zusatzgrundentfernung;
   
   

   procedure Zusatzgrundplatzierung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      ZusatzgrundExtern : in KartenzusatzgrundDatentypen.Zusatzgrundart_Vorhanden_Enum)
   is begin
      
      Platzierung.ErweitertePlatzierung (KoordinatenExtern => KoordinatenExtern,
                                         ZusatzgrundExtern => ZusatzgrundExtern);
      
   end Zusatzgrundplatzierung;
   
   
   
   protected body Platzierung is
   
      procedure ErweitertePlatzierung
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
         ZusatzgrundExtern : in KartenzusatzgrundDatentypen.Zusatzgrundart_Vorhanden_Enum)
      is
         use type KartenDatentypen.SenkrechteBasis;
         use type KartenDatentypen.WaagerechteBasis;
      begin
      
         Grundumgebung := 0;
      
         SenkrechteSchleife:
         for SenkrechteSchleifenwert in KartenDatentypen.SenkrechteUmgebungEins'Range loop
            WaagerechteSchleife:
            for WaagerechteSchleifenwert in KartenDatentypen.WaagerechteUmgebungEins'Range loop
            
               Kartenwert := KartenkoordinatenberechnungssystemLogik.Koordinatenberechnung (KoordinatenExtern => KoordinatenExtern,
                                                                                            ÄnderungExtern    => (KartenKonstanten.LeerEbeneÄnderung, SenkrechteSchleifenwert, WaagerechteSchleifenwert));
            
               if
                 Kartenwert.Waagerechte = KartenKonstanten.LeerWaagerechte
               then
                  null;
                  
               elsif
                 SenkrechteSchleifenwert = KartenKonstanten.LeerSenkrechteÄnderung
                 and
                   WaagerechteSchleifenwert = KartenKonstanten.WaagerechteWesten
               then
                  Grundumgebung := Grundumgebung + BerechnungLinks (KoordinatenExtern => Kartenwert,
                                                                    ZusatzgrundExtern => ZusatzgrundExtern);
               
               elsif
                 SenkrechteSchleifenwert = KartenKonstanten.LeerSenkrechteÄnderung
                 and
                   WaagerechteSchleifenwert = KartenKonstanten.WaagerechteOsten
               then
                  Grundumgebung := Grundumgebung + BerechnungRechts (KoordinatenExtern => Kartenwert,
                                                                     ZusatzgrundExtern => ZusatzgrundExtern);
               
               elsif
                 SenkrechteSchleifenwert = KartenKonstanten.SenkrechteNorden
                 and
                   WaagerechteSchleifenwert = KartenKonstanten.LeerWaagerechteÄnderung
               then
                  Grundumgebung := Grundumgebung + BerechnungOben (KoordinatenExtern => Kartenwert,
                                                                   ZusatzgrundExtern => ZusatzgrundExtern);
               
               elsif
                 SenkrechteSchleifenwert = KartenKonstanten.SenkrechteSüden
                 and
                   WaagerechteSchleifenwert = KartenKonstanten.LeerWaagerechteÄnderung
               then
                  Grundumgebung := Grundumgebung + BerechnungUnten (KoordinatenExtern => Kartenwert,
                                                                    ZusatzgrundExtern => ZusatzgrundExtern);
               
               else
                  null;
               end if;
            
            end loop WaagerechteSchleife;
         end loop SenkrechteSchleife;
      
         SchreibeWeltkarte.Gesamtzusatzgrund (KoordinatenExtern => KoordinatenExtern,
                                              GrundExtern       => (ZusatzgrundExtern, KartenArraysKonstanten.Ausrichtung (Grundumgebung)));
            
      end ErweitertePlatzierung;
   
   
      
      function BerechnungOben
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
         ZusatzgrundExtern : in KartenzusatzgrundDatentypen.Zusatzgrundart_Vorhanden_Enum)
         return Natural
      is begin
      
         WelcherGrund := LeseWeltkarte.Gesamtzusatzgrund (KoordinatenExtern => KoordinatenExtern);
      
         case
           WelcherGrund.Zusatzgrundart
         is
            when KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum =>
               return KeinGebiet;
         
            when others =>
               null;
         end case;
      
         if
           ErlaubteÜbergänge (ZusatzgrundExtern, WelcherGrund.Zusatzgrundart) = False
         then
            return KeinGebiet;
            
         else
            SchreibeWeltkarte.Zusatzgrundausrichtung (KoordinatenExtern => KoordinatenExtern,
                                                      AusrichtungExtern => KartenArraysKonstanten.Nordausrichtung (WelcherGrund.Ausrichtung));
            
            return GebietOben;
         end if;
            
      end BerechnungOben;
   
   
   
      function BerechnungRechts
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
         ZusatzgrundExtern : in KartenzusatzgrundDatentypen.Zusatzgrundart_Vorhanden_Enum)
         return Natural
      is begin
      
         WelcherGrund := LeseWeltkarte.Gesamtzusatzgrund (KoordinatenExtern => KoordinatenExtern);
      
         case
           WelcherGrund.Zusatzgrundart
         is
            when KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum =>
               return KeinGebiet;
         
            when others =>
               null;
         end case;
      
         if
           ErlaubteÜbergänge (ZusatzgrundExtern, WelcherGrund.Zusatzgrundart) = False
         then
            return KeinGebiet;
            
         else
            SchreibeWeltkarte.Zusatzgrundausrichtung (KoordinatenExtern => KoordinatenExtern,
                                                      AusrichtungExtern => KartenArraysKonstanten.Ostausrichtung (WelcherGrund.Ausrichtung));
            
            return GebietRechts;
         end if;
      
      end BerechnungRechts;
   
   
   
      function BerechnungUnten
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
         ZusatzgrundExtern : in KartenzusatzgrundDatentypen.Zusatzgrundart_Vorhanden_Enum)
         return Natural
      is begin
      
         WelcherGrund := LeseWeltkarte.Gesamtzusatzgrund (KoordinatenExtern => KoordinatenExtern);
      
         case
           WelcherGrund.Zusatzgrundart
         is
            when KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum =>
               return KeinGebiet;
         
            when others =>
               null;
         end case;
      
         if
           ErlaubteÜbergänge (ZusatzgrundExtern, WelcherGrund.Zusatzgrundart) = False
         then
            return KeinGebiet;
            
         else
            SchreibeWeltkarte.Zusatzgrundausrichtung (KoordinatenExtern => KoordinatenExtern,
                                                      AusrichtungExtern => KartenArraysKonstanten.Südausrichtung (WelcherGrund.Ausrichtung));
            
            return GebietUnten;
         end if;
      
      end BerechnungUnten;
   
   
   
      function BerechnungLinks
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
         ZusatzgrundExtern : in KartenzusatzgrundDatentypen.Zusatzgrundart_Vorhanden_Enum)
         return Natural
      is begin
      
         WelcherGrund := LeseWeltkarte.Gesamtzusatzgrund (KoordinatenExtern => KoordinatenExtern);
      
         case
           WelcherGrund.Zusatzgrundart
         is
            when KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum =>
               return KeinGebiet;
         
            when others =>
               null;
         end case;
      
         if
           ErlaubteÜbergänge (ZusatzgrundExtern, WelcherGrund.Zusatzgrundart) = False
         then
            return KeinGebiet;
            
         else
            SchreibeWeltkarte.Zusatzgrundausrichtung (KoordinatenExtern => KoordinatenExtern,
                                                      AusrichtungExtern => KartenArraysKonstanten.Westausrichtung (WelcherGrund.Ausrichtung));
            
            return GebietLinks;
         end if;
            
      end BerechnungLinks;
      
   end Platzierung;

end ZusatzgrundplatzierungssystemLogik;
