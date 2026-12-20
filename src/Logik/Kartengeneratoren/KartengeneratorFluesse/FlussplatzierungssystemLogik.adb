with KartenArraysKonstanten;

with LeseWeltkarte;
with SchreibeWeltkarte;

with KartenkoordinatenberechnungssystemLogik;

package body FlussplatzierungssystemLogik is

   procedure Flussplatzierung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
   is begin
      
      Platzierung.ErweitertePlatzierung (KoordinatenExtern => KoordinatenExtern);
      
   end Flussplatzierung;
   
   
   
   protected body Platzierung is
   
      procedure ErweitertePlatzierung
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      is
         use type KartenDatentypen.SenkrechteBasis;
         use type KartenDatentypen.WaagerechteBasis;
      begin
      
         Flussseite := 0;
      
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
                  Flussseite := Flussseite + BerechnungLinks (KoordinatenExtern => KartenWert);
               
               elsif
                 SenkrechteSchleifenwert = KartenKonstanten.LeerSenkrechteÄnderung
                 and
                   WaagerechteSchleifenwert = KartenKonstanten.WaagerechteOsten
               then
                  Flussseite := Flussseite + BerechnungRechts (KoordinatenExtern => KartenWert);
               
               elsif
                 SenkrechteSchleifenwert = KartenKonstanten.SenkrechteNorden
                 and
                   WaagerechteSchleifenwert = KartenKonstanten.LeerWaagerechteÄnderung
               then
                  Flussseite := Flussseite + BerechnungOben (KoordinatenExtern => KartenWert);
               
               elsif
                 SenkrechteSchleifenwert = KartenKonstanten.SenkrechteSüden
                 and
                   WaagerechteSchleifenwert = KartenKonstanten.LeerWaagerechteÄnderung
               then
                  Flussseite := Flussseite + BerechnungUnten (KoordinatenExtern => KartenWert);
               
               else
                  null;
               end if;
            
            end loop WaagerechteSchleife;
         end loop SenkrechteSchleife;

         SchreibeWeltkarte.Gesamtfluss (KoordinatenExtern => KoordinatenExtern,
                                        FlussExtern       => (StandardFluss (KoordinatenExtern.Ebene), KartenArraysKonstanten.Ausrichtung (Flussseite)));
      
      end ErweitertePlatzierung;
   
   
   
      function BerechnungOben
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
         return Natural
      is begin
      
         WelcherFluss := LeseWeltkarte.Gesamtfluss (KoordinatenExtern => KoordinatenExtern);
      
         case
           WelcherFluss.Flussart
         is
            when KartenerweiterungenDatentypen.Leer_Flussart_Enum =>
               return KeinGebiet;
            
            when others =>
               SchreibeWeltkarte.Flussausrichtung (KoordinatenExtern => KoordinatenExtern,
                                                   AusrichtungExtern => KartenArraysKonstanten.Nordausrichtung (WelcherFluss.Ausrichtung));
               
               return GebietOben;
         end case;
            
      end BerechnungOben;
   
   
   
      function BerechnungRechts
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
         return Natural
      is begin
      
         WelcherFluss := LeseWeltkarte.Gesamtfluss (KoordinatenExtern => KoordinatenExtern);
      
         case
           WelcherFluss.Flussart
         is
            when KartenerweiterungenDatentypen.Leer_Flussart_Enum =>
               return KeinGebiet;
            
            when others =>
               SchreibeWeltkarte.Flussausrichtung (KoordinatenExtern => KoordinatenExtern,
                                                   AusrichtungExtern => KartenArraysKonstanten.Ostausrichtung (WelcherFluss.Ausrichtung));
               
               return GebietRechts;
         end case;
      
      end BerechnungRechts;
   
   
   
      function BerechnungUnten
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
         return Natural
      is begin
      
         WelcherFluss := LeseWeltkarte.Gesamtfluss (KoordinatenExtern => KoordinatenExtern);
      
         case
           WelcherFluss.Flussart
         is
            when KartenerweiterungenDatentypen.Leer_Flussart_Enum =>
               return KeinGebiet;
            
            when others =>
               SchreibeWeltkarte.Flussausrichtung (KoordinatenExtern => KoordinatenExtern,
                                                   AusrichtungExtern => KartenArraysKonstanten.Südausrichtung (WelcherFluss.Ausrichtung));
               
               return GebietUnten;
         end case;
      
      end BerechnungUnten;
      
   
   
      function BerechnungLinks
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
         return Natural
      is begin
      
         WelcherFluss := LeseWeltkarte.Gesamtfluss (KoordinatenExtern => KoordinatenExtern);
      
         case
           WelcherFluss.Flussart
         is
            when KartenerweiterungenDatentypen.Leer_Flussart_Enum =>
               return KeinGebiet;
            
            when others =>
               SchreibeWeltkarte.Flussausrichtung (KoordinatenExtern => KoordinatenExtern,
                                                   AusrichtungExtern => KartenArraysKonstanten.Westausrichtung (WelcherFluss.Ausrichtung));
               
               return GebietLinks;
         end case;
            
      end BerechnungLinks;
      
   end Platzierung;

end FlussplatzierungssystemLogik;
