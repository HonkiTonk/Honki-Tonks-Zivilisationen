with KartenKonstanten;
with KartenDatentypen;
with KartenRecordKonstanten;

with LeseWeltkarte;
with SchreibeWeltkarte;

with KartenkoordinatenberechnungssystemLogik;

package body WegeplatzierungssystemLogik is
   
   procedure Wegentfernung
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
   is
      use type KartenwegeDatentypenNeu.Wegart_Enum;
      use type KartenDatentypen.SenkrechteBasis;
      use type KartenDatentypen.WaagerechteBasis;
   begin
      
      SchreibeWeltkarte.Gesamtweg (KoordinatenExtern => KoordinatenExtern,
                                   WegExtern         => KartenRecordKonstanten.LeerWeg);
      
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
                     EntfernungWeg := LeseWeltkarte.Wegart (KoordinatenExtern => Entfernungskartenwert);
                     
                     if
                       EntfernungWeg = KartenwegeDatentypenNeu.Leer_Wegart_Enum
                     then
                        null;
                        
                     else
                        Wegplatzierung (KoordinatenExtern => Entfernungskartenwert,
                                        WegartExtern      => StandardWeg (EntfernungWeg));
                     end if;
               end case;
            end if;
            
         end loop WaagerechteSchleife;
      end loop SenkrechteSchleife;
      
   end Wegentfernung;
   
   

   procedure Wegplatzierung
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      WegartExtern : in AufgabenDatentypen.Einheitenbefehle_Wege_Enum)
   is
      use type KartenDatentypen.SenkrechteBasis;
      use type KartenDatentypen.WaagerechteBasis;
   begin
      
      Wegumgebung := 0;
      
      SenkrechteSchleife:
      for SenkrechteSchleifenwert in KartenDatentypen.SenkrechteUmgebungEins'Range loop
         WaagerechteSchleife:
         for WaagerechteSchleifenwert in KartenDatentypen.WaagerechteUmgebungEins'Range loop
            
            KartenWert := KartenkoordinatenberechnungssystemLogik.Koordinatenberechnung (KoordinatenExtern => KoordinatenExtern,
                                                                                         ÄnderungExtern    => (KartenKonstanten.LeerEbeneÄnderung, SenkrechteSchleifenwert, WaagerechteSchleifenwert));
            
            if
              KartenWert.Waagerechte = KartenKonstanten.LeerWaagerechte
            then
               null;
               
            elsif
              SenkrechteSchleifenwert = KartenKonstanten.LeerSenkrechteÄnderung
              and
                WaagerechteSchleifenwert = KartenKonstanten.WaagerechteWesten
            then
               Wegumgebung := Wegumgebung + BerechnungLinks (KoordinatenExtern => KartenWert);
               
            elsif
              SenkrechteSchleifenwert = KartenKonstanten.LeerSenkrechteÄnderung
              and
                WaagerechteSchleifenwert = KartenKonstanten.WaagerechteOsten
            then
               Wegumgebung := Wegumgebung + BerechnungRechts (KoordinatenExtern => KartenWert);
               
            elsif
              SenkrechteSchleifenwert = KartenKonstanten.SenkrechteNorden
              and
                WaagerechteSchleifenwert = KartenKonstanten.LeerWaagerechteÄnderung
            then
               Wegumgebung := Wegumgebung + BerechnungOben (KoordinatenExtern => KartenWert);
               
            elsif
              SenkrechteSchleifenwert = KartenKonstanten.SenkrechteSüden
              and
                WaagerechteSchleifenwert = KartenKonstanten.LeerWaagerechteÄnderung
            then
               Wegumgebung := Wegumgebung + BerechnungUnten (KoordinatenExtern => KartenWert);
               
            else
               null;
            end if;
            
         end loop WaagerechteSchleife;
      end loop SenkrechteSchleife;
      
      SchreibeWeltkarte.Gesamtweg (KoordinatenExtern => KoordinatenExtern,
                                   WegExtern         => (Test (WegartExtern), KartenwegeDatentypenNeu.Ausrichtung_Vorhanden_Enum'Val (Ausrichtung (Wegumgebung))));
      
   end Wegplatzierung;
   
   
   
   -- Brauche ich in den Unterpunkten die Wegeart überhaupt oder reicht auch die Ausrichtung? äöü
   function BerechnungLinks
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return Natural
   is begin
      
      WelcherWeg := LeseWeltkarte.Gesamtweg (KoordinatenExtern => KoordinatenExtern);
      
      case
        WelcherWeg.Wegart
      is
         when KartenwegeDatentypenNeu.Leer_Wegart_Enum =>
            return KeinGebiet;
            
         when others =>
            ZwischenWeg := KartenwegeDatentypenNeu.Wegart_Vorhanden_Enum'Val (KartenwegeDatentypenNeu.Wegart_Vorhanden_Enum'Pos (WelcherWeg) - (Wegtyp (StandardWeg (WelcherWeg))));
            SchreibeWeltkarte.Weg (KoordinatenExtern => KoordinatenExtern,
                                   WegExtern         => KartenwegeDatentypenNeu.Wegart_Vorhanden_Enum'Val (WegeLinks (ZwischenWeg) + Wegtyp (StandardWeg (WelcherWeg))));
            return GebietLinks;
      end case;
      
   end BerechnungLinks;
   
   
   
   function BerechnungRechts
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return Natural
   is begin
      
      WelcherWeg := LeseWeltkarte.Gesamtweg (KoordinatenExtern => KoordinatenExtern);
      
      case
        WelcherWeg.Wegart
      is
         when KartenwegeDatentypenNeu.Leer_Wegart_Enum =>
            return KeinGebiet;
            
         when others =>
            ZwischenWeg := KartenwegeDatentypenNeu.Wegart_Vorhanden_Enum'Val (KartenwegeDatentypenNeu.Wegart_Vorhanden_Enum'Pos (WelcherWeg) - (Wegtyp (StandardWeg (WelcherWeg))));
            SchreibeWeltkarte.Weg (KoordinatenExtern => KoordinatenExtern,
                                   WegExtern         => KartenwegeDatentypenNeu.Wegart_Vorhanden_Enum'Val (WegeRechts (ZwischenWeg) + Wegtyp (StandardWeg (WelcherWeg))));
            return GebietRechts;
      end case;
      
   end BerechnungRechts;
   
   
                                
   function BerechnungOben
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return Natural
   is begin
      
      WelcherWeg := LeseWeltkarte.Gesamtweg (KoordinatenExtern => KoordinatenExtern);
      
      case
        WelcherWeg.Wegart
      is
         when KartenwegeDatentypenNeu.Leer_Wegart_Enum =>
            return KeinGebiet;
            
         when others =>
            ZwischenWeg := KartenwegeDatentypenNeu.Wegart_Vorhanden_Enum'Val (KartenwegeDatentypenNeu.Wegart_Vorhanden_Enum'Pos (WelcherWeg) - (Wegtyp (StandardWeg (WelcherWeg))));
            SchreibeWeltkarte.Weg (KoordinatenExtern => KoordinatenExtern,
                                   WegExtern         => KartenwegeDatentypenNeu.Wegart_Vorhanden_Enum'Val (WegeOben (ZwischenWeg) + Wegtyp (StandardWeg (WelcherWeg))));
            return GebietOben;
      end case;
      
   end BerechnungOben;
   
   
   
   function BerechnungUnten
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return Natural
   is begin
      
      WelcherWeg := LeseWeltkarte.Gesamtweg (KoordinatenExtern => KoordinatenExtern);
      
      case
        WelcherWeg.Wegart
      is
         when KartenwegeDatentypenNeu.Leer_Wegart_Enum =>
            return KeinGebiet;
            
         when others =>
            ZwischenWeg := KartenwegeDatentypenNeu.Wegart_Vorhanden_Enum'Val (KartenwegeDatentypenNeu.Wegart_Vorhanden_Enum'Pos (WelcherWeg) - (Wegtyp (StandardWeg (WelcherWeg))));
            SchreibeWeltkarte.Weg (KoordinatenExtern => KoordinatenExtern,
                                   WegExtern         => KartenwegeDatentypenNeu.Wegart_Vorhanden_Enum'Val (WegeUnten (ZwischenWeg) + Wegtyp (StandardWeg (WelcherWeg))));
            return GebietUnten;
      end case;
      
   end BerechnungUnten;

end WegeplatzierungssystemLogik;
