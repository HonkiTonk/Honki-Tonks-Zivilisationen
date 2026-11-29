with KartenKonstanten;
with SystemDatentypen;
with KartenDatentypen;

with SchreibeWeltkarte;
with LeseWeltkarte;

with KartenkoordinatenberechnungssystemLogik;

package body Zusatzgrundplatzierungssystem is
   
   procedure Zusatzgrundentfernung
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
   is
      use type KartenzusatzgrundDatentypen.Zusatzgrund_Enum;
      use type KartenDatentypen.SenkrechteBasis;
      use type KartenDatentypen.WaagerechteBasis;
   begin
            
      AktuellerGrund := LeseWeltkarte.Zusatzgrund (KoordinatenExtern => KoordinatenExtern);
            
      case
        AktuellerGrund
      is
         when KartenzusatzgrundDatentypen.Leer_Zusatzgrund_Enum =>
            return;
            
         when others =>
            SchreibeWeltkarte.Zusatzgrund (KoordinatenExtern => KoordinatenExtern,
                                           GrundExtern       => KartenzusatzgrundDatentypen.Leer_Zusatzgrund_Enum);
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
                                                                                   ÄnderungExtern    => (KartenKonstanten.LeerEbeneÄnderung, SenkrechteSchleifenwert, WaagerechteSchleifenwert),
                                                                                   TaskExtern        => SystemDatentypen.Logik_Task_Enum);
               
               case
                 Entfernungskartenwert.Waagerechte
               is
                  when KartenKonstanten.LeerWaagerechte =>
                     null;
                     
                  when others =>
                     NebenfeldGrund := LeseWeltkarte.Zusatzgrund (KoordinatenExtern => Entfernungskartenwert);
                     
                     if
                       NebenfeldGrund = KartenzusatzgrundDatentypen.Leer_Zusatzgrund_Enum
                     then
                        null;
                        
                     elsif
                       GrundZuNummer (AktuellerGrund) /= GrundZuNummer (NebenfeldGrund)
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
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      ZusatzgrundExtern : in KartenzusatzgrundDatentypen.Zusatzgrund_Vorhanden_Enum)
   is begin
      
      case
        ZusatzgrundExtern
      is
         when KartenzusatzgrundDatentypen.Riffe_Enum =>
            SchreibeWeltkarte.Zusatzgrund (KoordinatenExtern => KoordinatenExtern,
                                           GrundExtern       => ZusatzgrundExtern);
            
         when others =>
            Platzierung.ErweitertePlatzierung (KoordinatenExtern => KoordinatenExtern,
                                               ZusatzgrundExtern => ZusatzgrundExtern);
      end case;
      
   end Zusatzgrundplatzierung;
   
   
   
   protected body Platzierung is
   
      procedure ErweitertePlatzierung
        (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
         ZusatzgrundExtern : in KartenzusatzgrundDatentypen.Zusatzgrund_Vorhanden_Enum)
      is
         use type KartenDatentypen.SenkrechteBasis;
         use type KartenDatentypen.WaagerechteBasis;
      begin
      
         Grundumgebung := 0;
         Grundnummer := GrundZuNummer (ZusatzgrundExtern);
      
         SenkrechteSchleife:
         for SenkrechteSchleifenwert in KartenDatentypen.SenkrechteUmgebungEins'Range loop
            WaagerechteSchleife:
            for WaagerechteSchleifenwert in KartenDatentypen.WaagerechteUmgebungEins'Range loop
            
               Kartenwert := KartenkoordinatenberechnungssystemLogik.Koordinatenberechnung (KoordinatenExtern => KoordinatenExtern,
                                                                                            ÄnderungExtern    => (KartenKonstanten.LeerEbeneÄnderung, SenkrechteSchleifenwert, WaagerechteSchleifenwert),
                                                                                            TaskExtern        => SystemDatentypen.Logik_Task_Enum);
            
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
                                                                    GrundnummerExtern => Grundnummer);
               
               elsif
                 SenkrechteSchleifenwert = KartenKonstanten.LeerSenkrechteÄnderung
                 and
                   WaagerechteSchleifenwert = KartenKonstanten.WaagerechteOsten
               then
                  Grundumgebung := Grundumgebung + BerechnungRechts (KoordinatenExtern => Kartenwert,
                                                                     GrundnummerExtern => Grundnummer);
               
               elsif
                 SenkrechteSchleifenwert = KartenKonstanten.SenkrechteNorden
                 and
                   WaagerechteSchleifenwert = KartenKonstanten.LeerWaagerechteÄnderung
               then
                  Grundumgebung := Grundumgebung + BerechnungOben (KoordinatenExtern => Kartenwert,
                                                                   GrundnummerExtern => Grundnummer);
               
               elsif
                 SenkrechteSchleifenwert = KartenKonstanten.SenkrechteSüden
                 and
                   WaagerechteSchleifenwert = KartenKonstanten.LeerWaagerechteÄnderung
               then
                  Grundumgebung := Grundumgebung + BerechnungUnten (KoordinatenExtern => Kartenwert,
                                                                    GrundnummerExtern => Grundnummer);
               
               else
                  null;
               end if;
            
            end loop WaagerechteSchleife;
         end loop SenkrechteSchleife;
      
         SchreibeWeltkarte.Zusatzgrund (KoordinatenExtern => KoordinatenExtern,
                                        GrundExtern       => KartenzusatzgrundDatentypen.Zusatzgrund_Vorhanden_Enum'Val (Zusatzgrundwert (Grundumgebung) + Zusatzgrundtyp (Grundnummer)));
            
      end ErweitertePlatzierung;
   
   
   
      function BerechnungLinks
        (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
         GrundnummerExtern : in Positive)
         return Natural
      is begin
      
         WelcherGrund := LeseWeltkarte.Zusatzgrund (KoordinatenExtern => KoordinatenExtern);
      
         case
           WelcherGrund
         is
            when KartenzusatzgrundDatentypen.Leer_Zusatzgrund_Enum | KartenzusatzgrundDatentypen.Riffe_Enum =>
               return KeinGebiet;
         
            when others =>
               AndersfeldigeGrundnummer := GrundZuNummer (WelcherGrund);
         end case;
      
         if
           AndersfeldigeGrundnummer /= GrundnummerExtern
         then
            return KeinGebiet;
            
         else
            WelcherGrund := KartenzusatzgrundDatentypen.Zusatzgrund_Vorhanden_Enum'Val (KartenzusatzgrundDatentypen.Zusatzgrund_Vorhanden_Enum'Pos (WelcherGrund) - Zusatzgrundtyp (AndersfeldigeGrundnummer));
            SchreibeWeltkarte.Zusatzgrund (KoordinatenExtern => KoordinatenExtern,
                                           GrundExtern       => KartenzusatzgrundDatentypen.Zusatzgrund_Vorhanden_Enum'Val (ZusatzgrundLinks (WelcherGrund) + Zusatzgrundtyp (AndersfeldigeGrundnummer)));
            return GebietLinks;
         end if;
            
      end BerechnungLinks;
   
   
   
      function BerechnungRechts
        (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
         GrundnummerExtern : in Positive)
         return Natural
      is begin
      
         WelcherGrund := LeseWeltkarte.Zusatzgrund (KoordinatenExtern => KoordinatenExtern);
      
         case
           WelcherGrund
         is
            when KartenzusatzgrundDatentypen.Leer_Zusatzgrund_Enum | KartenzusatzgrundDatentypen.Riffe_Enum =>
               return KeinGebiet;
         
            when others =>
               AndersfeldigeGrundnummer := GrundZuNummer (WelcherGrund);
         end case;
      
         if
           AndersfeldigeGrundnummer /= GrundnummerExtern
         then
            return KeinGebiet;
            
         else
            WelcherGrund := KartenzusatzgrundDatentypen.Zusatzgrund_Vorhanden_Enum'Val (KartenzusatzgrundDatentypen.Zusatzgrund_Vorhanden_Enum'Pos (WelcherGrund) - Zusatzgrundtyp (AndersfeldigeGrundnummer));
            SchreibeWeltkarte.Zusatzgrund (KoordinatenExtern => KoordinatenExtern,
                                           GrundExtern       => KartenzusatzgrundDatentypen.Zusatzgrund_Vorhanden_Enum'Val (ZusatzgrundRechts (WelcherGrund) + Zusatzgrundtyp (AndersfeldigeGrundnummer)));
            return GebietRechts;
         end if;
      
      end BerechnungRechts;
   
   
   
      function BerechnungOben
        (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
         GrundnummerExtern : in Positive)
         return Natural
      is begin
      
         WelcherGrund := LeseWeltkarte.Zusatzgrund (KoordinatenExtern => KoordinatenExtern);
      
         case
           WelcherGrund
         is
            when KartenzusatzgrundDatentypen.Leer_Zusatzgrund_Enum | KartenzusatzgrundDatentypen.Riffe_Enum =>
               return KeinGebiet;
         
            when others =>
               AndersfeldigeGrundnummer := GrundZuNummer (WelcherGrund);
         end case;
      
         if
           AndersfeldigeGrundnummer /= GrundnummerExtern
         then
            return KeinGebiet;
            
         else
            WelcherGrund := KartenzusatzgrundDatentypen.Zusatzgrund_Vorhanden_Enum'Val (KartenzusatzgrundDatentypen.Zusatzgrund_Vorhanden_Enum'Pos (WelcherGrund) - Zusatzgrundtyp (AndersfeldigeGrundnummer));
            SchreibeWeltkarte.Zusatzgrund (KoordinatenExtern => KoordinatenExtern,
                                           GrundExtern       => KartenzusatzgrundDatentypen.Zusatzgrund_Vorhanden_Enum'Val (ZusatzgrundOben (WelcherGrund) + Zusatzgrundtyp (AndersfeldigeGrundnummer)));
            return GebietOben;
         end if;
            
      end BerechnungOben;
   
   
   
      function BerechnungUnten
        (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
         GrundnummerExtern : in Positive)
         return Natural
      is begin
      
         WelcherGrund := LeseWeltkarte.Zusatzgrund (KoordinatenExtern => KoordinatenExtern);
      
         case
           WelcherGrund
         is
            when KartenzusatzgrundDatentypen.Leer_Zusatzgrund_Enum | KartenzusatzgrundDatentypen.Riffe_Enum =>
               return KeinGebiet;
         
            when others =>
               AndersfeldigeGrundnummer := GrundZuNummer (WelcherGrund);
         end case;
      
         if
           AndersfeldigeGrundnummer /= GrundnummerExtern
         then
            return KeinGebiet;
            
         else
            WelcherGrund := KartenzusatzgrundDatentypen.Zusatzgrund_Vorhanden_Enum'Val (KartenzusatzgrundDatentypen.Zusatzgrund_Vorhanden_Enum'Pos (WelcherGrund) - Zusatzgrundtyp (AndersfeldigeGrundnummer));
            SchreibeWeltkarte.Zusatzgrund (KoordinatenExtern => KoordinatenExtern,
                                           GrundExtern       => KartenzusatzgrundDatentypen.Zusatzgrund_Vorhanden_Enum'Val (ZusatzgrundUnten (WelcherGrund) + Zusatzgrundtyp (AndersfeldigeGrundnummer)));
            return GebietUnten;
         end if;
      
      end BerechnungUnten;
      
   end Platzierung;

end Zusatzgrundplatzierungssystem;
