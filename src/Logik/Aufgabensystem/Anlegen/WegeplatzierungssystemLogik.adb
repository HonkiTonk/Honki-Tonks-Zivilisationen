with KartenKonstanten;
with KartenDatentypen;
with KartenRecordKonstanten;
with KartenArraysKonstanten;

with LeseWeltkarte;
with SchreibeWeltkarte;

with KartenkoordinatenberechnungssystemLogik;

package body WegeplatzierungssystemLogik is
   
   procedure Wegentfernung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
   is
      use type KartenerweiterungenDatentypen.Wegart_Enum;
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
                     EntfernungsanpassungWeg := LeseWeltkarte.Wegart (KoordinatenExtern => Entfernungskartenwert);
                     
                     if
                       EntfernungsanpassungWeg = KartenerweiterungenDatentypen.Leer_Wegart_Enum
                     then
                        null;
                        
                     else
                        Wegplatzierung (KoordinatenExtern => Entfernungskartenwert,
                                        WegartExtern      => WegAufgabe (EntfernungsanpassungWeg));
                     end if;
               end case;
            end if;
            
         end loop WaagerechteSchleife;
      end loop SenkrechteSchleife;
      
   end Wegentfernung;
   
   

   procedure Wegplatzierung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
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
              SenkrechteSchleifenwert = KartenKonstanten.SenkrechteNorden
              and
                WaagerechteSchleifenwert = KartenKonstanten.LeerWaagerechteÄnderung
            then
               Wegumgebung := Wegumgebung + BerechnungOben (KoordinatenExtern => KartenWert);
               
            elsif
              SenkrechteSchleifenwert = KartenKonstanten.LeerSenkrechteÄnderung
              and
                WaagerechteSchleifenwert = KartenKonstanten.WaagerechteOsten
            then
               Wegumgebung := Wegumgebung + BerechnungRechts (KoordinatenExtern => KartenWert);
               
            elsif
              SenkrechteSchleifenwert = KartenKonstanten.SenkrechteSüden
              and
                WaagerechteSchleifenwert = KartenKonstanten.LeerWaagerechteÄnderung
            then
               Wegumgebung := Wegumgebung + BerechnungUnten (KoordinatenExtern => KartenWert);
               
            elsif
              SenkrechteSchleifenwert = KartenKonstanten.LeerSenkrechteÄnderung
              and
                WaagerechteSchleifenwert = KartenKonstanten.WaagerechteWesten
            then
               Wegumgebung := Wegumgebung + BerechnungLinks (KoordinatenExtern => KartenWert);
               
            else
               null;
            end if;
            
         end loop WaagerechteSchleife;
      end loop SenkrechteSchleife;
      
      SchreibeWeltkarte.Gesamtweg (KoordinatenExtern => KoordinatenExtern,
                                   WegExtern         => (AufgabeWeg (WegartExtern), KartenArraysKonstanten.Ausrichtung (Wegumgebung)));
      
   end Wegplatzierung;
   
   
                                
   function BerechnungOben
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return Natural
   is begin
      
      WelcherWeg := LeseWeltkarte.Gesamtweg (KoordinatenExtern => KoordinatenExtern);
      
      case
        WelcherWeg.Wegart
      is
         when KartenerweiterungenDatentypen.Leer_Wegart_Enum =>
            return KeinGebiet;
            
         when others =>
            SchreibeWeltkarte.Wegausrichtung (KoordinatenExtern => KoordinatenExtern,
                                              AusrichtungExtern => KartenArraysKonstanten.Nordausrichtung (WelcherWeg.Ausrichtung));
            
            return GebietOben;
      end case;
      
   end BerechnungOben;
   
   
   
   function BerechnungRechts
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return Natural
   is begin
      
      WelcherWeg := LeseWeltkarte.Gesamtweg (KoordinatenExtern => KoordinatenExtern);
      
      case
        WelcherWeg.Wegart
      is
         when KartenerweiterungenDatentypen.Leer_Wegart_Enum =>
            return KeinGebiet;
            
         when others =>
            SchreibeWeltkarte.Wegausrichtung (KoordinatenExtern => KoordinatenExtern,
                                              AusrichtungExtern => KartenArraysKonstanten.Ostausrichtung (WelcherWeg.Ausrichtung));
            
            return GebietRechts;
      end case;
      
   end BerechnungRechts;
   
   
   
   function BerechnungUnten
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return Natural
   is begin
      
      WelcherWeg := LeseWeltkarte.Gesamtweg (KoordinatenExtern => KoordinatenExtern);
      
      case
        WelcherWeg.Wegart
      is
         when KartenerweiterungenDatentypen.Leer_Wegart_Enum =>
            return KeinGebiet;
            
         when others =>
            SchreibeWeltkarte.Wegausrichtung (KoordinatenExtern => KoordinatenExtern,
                                              AusrichtungExtern => KartenArraysKonstanten.Südausrichtung (WelcherWeg.Ausrichtung));
            
            return GebietUnten;
      end case;
      
   end BerechnungUnten;
   
   
   
   -- Brauche ich in den Unterpunkten die Wegeart überhaupt oder reicht auch die Ausrichtung? äöü
   function BerechnungLinks
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return Natural
   is begin
      
      WelcherWeg := LeseWeltkarte.Gesamtweg (KoordinatenExtern => KoordinatenExtern);
      
      case
        WelcherWeg.Wegart
      is
         when KartenerweiterungenDatentypen.Leer_Wegart_Enum =>
            return KeinGebiet;
            
         when others =>
            SchreibeWeltkarte.Wegausrichtung (KoordinatenExtern => KoordinatenExtern,
                                              AusrichtungExtern => KartenArraysKonstanten.Westausrichtung (WelcherWeg.Ausrichtung));
            
            return GebietLinks;
      end case;
      
   end BerechnungLinks;

end WegeplatzierungssystemLogik;
