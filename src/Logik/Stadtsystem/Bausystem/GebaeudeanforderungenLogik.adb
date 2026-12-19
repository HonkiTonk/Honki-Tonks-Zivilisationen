with KartenKonstanten;

with LeseWeltkarte;
with LeseStadtGebaut;
with LeseGebaeudeDatenbank;

with KartenkoordinatenberechnungssystemLogik;
with ForschungstestsLogik;

-- Um da UND und ODER ein die Anforderungen zu bekommen müsste man hier alles noch einmal deutlich überarbeiten. äöü
package body GebaeudeanforderungenLogik is
   
   function AnforderungenErfüllt
     (StadtSpeziesNummerExtern : in StadtRecords.SpeziesStadtnummerRecord;
      IDExtern : in StadtDatentypen.GebäudeIDVorhanden)
      return Boolean
   is begin
            
      if
        True = LeseStadtGebaut.GebäudeVorhanden (StadtSpeziesNummerExtern => StadtSpeziesNummerExtern,
                                                  WelchesGebäudeExtern     => IDExtern)
      then
         return False;
            
      elsif
        False = ForschungstestsLogik.TechnologieVorhanden (SpeziesExtern     => StadtSpeziesNummerExtern.Spezies,
                                                           TechnologieExtern => LeseGebaeudeDatenbank.Anforderungen (SpeziesExtern => StadtSpeziesNummerExtern.Spezies,
                                                                                                                     IDExtern      => IDExtern))
      then
         return False;
            
      elsif
        True = LeseGebaeudeDatenbank.FalscheEbene (SpeziesExtern => StadtSpeziesNummerExtern.Spezies,
                                                   IDExtern      => IDExtern,
                                                   EbeneExtern   => LeseStadtGebaut.Koordinaten (StadtSpeziesNummerExtern => StadtSpeziesNummerExtern).Ebene)
      then
         return False;
         
      elsif
        False = NotwendigeGebäudeVorhanden (StadtSpeziesNummerExtern => StadtSpeziesNummerExtern,
                                             GebäudeIDExtern          => IDExtern)
      then
         return False;
         
      else
         UmgebungDurchgehen (StadtSpeziesNummerExtern => StadtSpeziesNummerExtern);
         
         return NotwendigeUmgebung (SpeziesExtern   => StadtSpeziesNummerExtern.Spezies,
                                    GebäudeIDExtern => IDExtern);
      end if;
      
   end AnforderungenErfüllt;
   
   
   
   function NotwendigeGebäudeVorhanden
     (StadtSpeziesNummerExtern : in StadtRecords.SpeziesStadtnummerRecord;
      GebäudeIDExtern : in StadtDatentypen.GebäudeIDVorhanden)
      return Boolean
   is begin
      
      GebäudeSchleife:
      for GebäudeSchleifenwert in StadtDatentypen.GebäudeIDVorhanden'Range loop
         
         if
           False = LeseGebaeudeDatenbank.GebäudeBenötigt (SpeziesExtern        => StadtSpeziesNummerExtern.Spezies,
                                                            IDExtern             => GebäudeIDExtern,
                                                            WelchesGebäudeExtern => GebäudeSchleifenwert)
         then
            null;
            
         elsif
           True = LeseStadtGebaut.GebäudeVorhanden (StadtSpeziesNummerExtern => StadtSpeziesNummerExtern,
                                                     WelchesGebäudeExtern     => GebäudeSchleifenwert)
         then
            null;
            
         else
            return False;
         end if;
         
      end loop GebäudeSchleife;
   
      return True;
      
   end NotwendigeGebäudeVorhanden;
   
   
   
   procedure UmgebungDurchgehen
     (StadtSpeziesNummerExtern : in StadtRecords.SpeziesStadtnummerRecord)
   is
      use type KartenDatentypen.SenkrechteBasis;
      use type KartenDatentypen.WaagerechteBasis;
   begin
      
      Umgebung := (others => (others => LeerUmgebung));
      
      Stadtkoordinaten := LeseStadtGebaut.Koordinaten (StadtSpeziesNummerExtern => StadtSpeziesNummerExtern);
      Stadtumgebung := LeseStadtGebaut.Gesamtumgebung (StadtSpeziesNummerExtern => StadtSpeziesNummerExtern);
      
      SenkrechteSchleife:
      for SenkrechteSchleifenwert in -Stadtumgebung.Senkrechte .. Stadtumgebung.Senkrechte loop
         WaagerechteSchleife:
         for WaagerechteSchleifenwert in -Stadtumgebung.Waagerechte .. Stadtumgebung.Waagerechte loop
               
            KartenWert := KartenkoordinatenberechnungssystemLogik.Koordinatenberechnung (KoordinatenExtern => Stadtkoordinaten,
                                                                                         ÄnderungExtern    => (KartenKonstanten.LeerEbeneÄnderung, SenkrechteSchleifenwert, WaagerechteSchleifenwert));
            
            if
              KartenWert.Waagerechte = KartenKonstanten.LeerWaagerechte
            then
               null;
                        
            elsif
              False = LeseWeltkarte.BestimmteStadtBelegtGrund (StadtSpeziesNummerExtern => StadtSpeziesNummerExtern,
                                                               KoordinatenExtern        => KartenWert)
            then
               null;
               
            else
               Umgebung (SenkrechteSchleifenwert, WaagerechteSchleifenwert).Basisgrund := LeseWeltkarte.Basisgrund (KoordinatenExtern => KartenWert);
               Umgebung (SenkrechteSchleifenwert, WaagerechteSchleifenwert).Zusatzgrundart := LeseWeltkarte.Zusatzgrundart (KoordinatenExtern => KartenWert);
               Umgebung (SenkrechteSchleifenwert, WaagerechteSchleifenwert).Flussart := LeseWeltkarte.Flussart (KoordinatenExtern => KartenWert);
               Umgebung (SenkrechteSchleifenwert, WaagerechteSchleifenwert).Rohstoffe := LeseWeltkarte.Rohstoff (KoordinatenExtern => KartenWert);
               Umgebung (SenkrechteSchleifenwert, WaagerechteSchleifenwert).Verbesserung := LeseWeltkarte.Verbesserung (KoordinatenExtern => KartenWert);
               Umgebung (SenkrechteSchleifenwert, WaagerechteSchleifenwert).Wegart := LeseWeltkarte.Wegart (KoordinatenExtern => KartenWert);
            end if;
            
         end loop WaagerechteSchleife;
      end loop SenkrechteSchleife;
      
   end UmgebungDurchgehen;
   
   
   
   -- Man könnte die Grundschleifen auch noch auf Basis der notwendigen Ebenen einschränken. äöü
   function NotwendigeUmgebung
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      GebäudeIDExtern : in StadtDatentypen.GebäudeIDVorhanden)
      return Boolean
   is begin
      
      BasisgrundSchleife:
      for BasisgrundSchleifenwert in KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum'Range loop
         
         if
           False = LeseGebaeudeDatenbank.BasisgrundBenötigt (SpeziesExtern => SpeziesExtern,
                                                              IDExtern      => GebäudeIDExtern,
                                                              GrundExtern   => BasisgrundSchleifenwert)
         then
            null;
            
         elsif
           True = UmgebungVorhanden (BasisgrundExtern     => BasisgrundSchleifenwert,
                                     ZusatzgrundartExtern => KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum,
                                     FlussartExtern       => KartenerweiterungenDatentypen.Leer_Flussart_Enum,
                                     RohstoffeExtern      => KartenrohstoffeDatentypen.Leer_Rohstoffe_Enum,
                                     VerbesserungExtern   => KartenverbesserungDatentypen.Leer_Verbesserungen_Enum,
                                     WegartExtern         => KartenerweiterungenDatentypen.Leer_Wegart_Enum)
         then
            null;
            
         else
            return False;
         end if;
         
      end loop BasisgrundSchleife;
      
      ZusatzgrundSchleife:
      for ZusatzgrundSchleifenwert in KartenzusatzgrundDatentypen.Zusatzgrundart_Vorhanden_Enum'Range loop
         
         if
           False = LeseGebaeudeDatenbank.ZusatzgrundBenötigt (SpeziesExtern => SpeziesExtern,
                                                               IDExtern      => GebäudeIDExtern,
                                                               GrundExtern   => ZusatzgrundSchleifenwert)
         then
            null;
            
         elsif
           True = UmgebungVorhanden (BasisgrundExtern     => KartenbasisgrundDatentypen.Leer_Basisgrund_Enum,
                                     ZusatzgrundartExtern => ZusatzgrundSchleifenwert,
                                     FlussartExtern       => KartenerweiterungenDatentypen.Leer_Flussart_Enum,
                                     RohstoffeExtern      => KartenrohstoffeDatentypen.Leer_Rohstoffe_Enum,
                                     VerbesserungExtern   => KartenverbesserungDatentypen.Leer_Verbesserungen_Enum,
                                     WegartExtern         => KartenerweiterungenDatentypen.Leer_Wegart_Enum)
         then
            null;
            
         else
            return False;
         end if;
         
      end loop ZusatzgrundSchleife;
      
      FlussSchleife:
      for FlussSchleifenwert in KartenerweiterungenDatentypen.Flussart_Vorhanden_Enum'Range loop
         
         if
           False = LeseGebaeudeDatenbank.FlussBenötigt (SpeziesExtern  => SpeziesExtern,
                                                         IDExtern       => GebäudeIDExtern,
                                                         FlussartExtern => FlussSchleifenwert)
         then
            null;
            
         elsif
           True = UmgebungVorhanden (BasisgrundExtern     => KartenbasisgrundDatentypen.Leer_Basisgrund_Enum,
                                     ZusatzgrundartExtern => KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum,
                                     FlussartExtern       => FlussSchleifenwert,
                                     RohstoffeExtern      => KartenrohstoffeDatentypen.Leer_Rohstoffe_Enum,
                                     VerbesserungExtern   => KartenverbesserungDatentypen.Leer_Verbesserungen_Enum,
                                     WegartExtern         => KartenerweiterungenDatentypen.Leer_Wegart_Enum)
         then
            null;
            
         else
            return False;
         end if;
         
      end loop FlussSchleife;
      
      RohstoffeSchleife:
      for RohstoffeSchleifenwert in KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum'Range loop
         
         if
           False = LeseGebaeudeDatenbank.RohstoffBenötigt (SpeziesExtern   => SpeziesExtern,
                                                            IDExtern        => GebäudeIDExtern,
                                                            RohstoffeExtern => RohstoffeSchleifenwert)
         then
            null;
            
         elsif
           True = UmgebungVorhanden (BasisgrundExtern     => KartenbasisgrundDatentypen.Leer_Basisgrund_Enum,
                                     ZusatzgrundartExtern => KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum,
                                     FlussartExtern       => KartenerweiterungenDatentypen.Leer_Flussart_Enum,
                                     RohstoffeExtern      => RohstoffeSchleifenwert,
                                     VerbesserungExtern   => KartenverbesserungDatentypen.Leer_Verbesserungen_Enum,
                                     WegartExtern         => KartenerweiterungenDatentypen.Leer_Wegart_Enum)
         then
            null;
            
         else
            return False;
         end if;
         
      end loop RohstoffeSchleife;
      
      VerbesserungenSchleife:
      for VerbesserungenSchleifenwert in KartenverbesserungDatentypen.Verbesserungen_Vorhanden_Enum'Range loop
         
         if
           False = LeseGebaeudeDatenbank.VerbesserungBenötigt (SpeziesExtern      => SpeziesExtern,
                                                                IDExtern           => GebäudeIDExtern,
                                                                VerbesserungExtern => VerbesserungenSchleifenwert)
         then
            null;
            
         elsif
           True = UmgebungVorhanden (BasisgrundExtern     => KartenbasisgrundDatentypen.Leer_Basisgrund_Enum,
                                     ZusatzgrundartExtern => KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum,
                                     FlussartExtern       => KartenerweiterungenDatentypen.Leer_Flussart_Enum,
                                     RohstoffeExtern      => KartenrohstoffeDatentypen.Leer_Rohstoffe_Enum,
                                     VerbesserungExtern   => VerbesserungenSchleifenwert,
                                     WegartExtern         => KartenerweiterungenDatentypen.Leer_Wegart_Enum)
         then
            null;
            
         else
            return False;
         end if;
         
      end loop VerbesserungenSchleife;
      
      WegeSchleife:
      for WegeSchleifenwert in KartenerweiterungenDatentypen.Wegart_Vorhanden_Enum'Range loop
         
         if
           False = LeseGebaeudeDatenbank.WegBenötigt (SpeziesExtern => SpeziesExtern,
                                                       IDExtern      => GebäudeIDExtern,
                                                       WegartExtern  => WegeSchleifenwert)
         then
            null;
            
         elsif
           True = UmgebungVorhanden (BasisgrundExtern     => KartenbasisgrundDatentypen.Leer_Basisgrund_Enum,
                                     ZusatzgrundartExtern => KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum,
                                     FlussartExtern       => KartenerweiterungenDatentypen.Leer_Flussart_Enum,
                                     RohstoffeExtern      => KartenrohstoffeDatentypen.Leer_Rohstoffe_Enum,
                                     VerbesserungExtern   => KartenverbesserungDatentypen.Leer_Verbesserungen_Enum,
                                     WegartExtern         => WegeSchleifenwert)
         then
            null;
            
         else
            return False;
         end if;
         
      end loop WegeSchleife;
     
      return True;
   
   end NotwendigeUmgebung;
   


   function UmgebungVorhanden
     (BasisgrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Enum;
      ZusatzgrundartExtern : in KartenzusatzgrundDatentypen.Zusatzgrundart_Enum;
      FlussartExtern : in KartenerweiterungenDatentypen.Flussart_Enum;
      RohstoffeExtern : in KartenrohstoffeDatentypen.Rohstoffe_Enum;
      VerbesserungExtern : in KartenverbesserungDatentypen.Verbesserungen_Enum;
      WegartExtern : in KartenerweiterungenDatentypen.Wegart_Enum)
      return Boolean
   is begin
      
      SenkrechteSchleife:
      for SenkrechteSchleifenwert in UmgebungArray'Range (1) loop
         WaagerechteSchleife:
         for WaagerechteSchleifenwert in UmgebungArray'Range (2) loop
            
            if
              BasisgrundExtern /= KartenbasisgrundDatentypen.Leer_Basisgrund_Enum
              and then
                Umgebung (SenkrechteSchleifenwert, WaagerechteSchleifenwert).Basisgrund = BasisgrundExtern
            then
               return True;
               
            elsif
              ZusatzgrundartExtern /= KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum
              and then
                Umgebung (SenkrechteSchleifenwert, WaagerechteSchleifenwert).Zusatzgrundart = ZusatzgrundartExtern
            then
               return True;
               
            elsif
              FlussartExtern /= KartenerweiterungenDatentypen.Leer_Flussart_Enum
              and then
                Umgebung (SenkrechteSchleifenwert, WaagerechteSchleifenwert).Flussart = FlussartExtern
            then
               return True;
               
            elsif
              RohstoffeExtern /= KartenrohstoffeDatentypen.Leer_Rohstoffe_Enum
              and then
                Umgebung (SenkrechteSchleifenwert, WaagerechteSchleifenwert).Rohstoffe = RohstoffeExtern
            then
               return True;
               
            elsif
              VerbesserungExtern /= KartenverbesserungDatentypen.Leer_Verbesserungen_Enum
              and then
                Umgebung (SenkrechteSchleifenwert, WaagerechteSchleifenwert).Verbesserung = VerbesserungExtern
            then
               return True;
               
            elsif
              WegartExtern /= KartenerweiterungenDatentypen.Leer_Wegart_Enum
              and then
                Umgebung (SenkrechteSchleifenwert, WaagerechteSchleifenwert).Wegart = WegartExtern
            then
               return True;
               
            else
               null;
            end if;
            
         end loop WaagerechteSchleife;
      end loop SenkrechteSchleife;
      
      return False;
      
   end UmgebungVorhanden;
     
end GebaeudeanforderungenLogik;
