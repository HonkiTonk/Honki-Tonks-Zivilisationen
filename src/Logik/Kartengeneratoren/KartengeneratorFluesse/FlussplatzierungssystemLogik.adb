with SystemDatentypen;

with LeseWeltkarte;
with SchreibeWeltkarte;

with KartenkoordinatenberechnungssystemLogik;

package body FlussplatzierungssystemLogik is

   procedure Flussplatzierung
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
   is begin
      
      Platzierung.ErweitertePlatzierung (KoordinatenExtern => KoordinatenExtern);
      
   end Flussplatzierung;
   
   
   
   protected body Platzierung is
   
      procedure ErweitertePlatzierung
        (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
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
                                                                                            ÄnderungExtern    => (KartenKonstanten.LeerEbeneÄnderung, SenkrechteSchleifenwert, WaagerechteSchleifenwert),
                                                                                            TaskExtern        => SystemDatentypen.Logik_Task_Enum);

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

         SchreibeWeltkarte.Fluss (KoordinatenExtern => KoordinatenExtern,
                                  FlussExtern       => KartenfluesseDatentypen.Fluss_Enum'Val (Flusswert (Flussseite) + Flusstyp (KoordinatenExtern.Ebene)));
      
      end ErweitertePlatzierung;
   
   
   
      function BerechnungLinks
        (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
         return Natural
      is begin
      
         WelcherFluss := LeseWeltkarte.Fluss (KoordinatenExtern => KoordinatenExtern);
      
         case
           WelcherFluss
         is
            when KartenfluesseDatentypen.Leer_Fluss_Enum =>
               return KeinGebiet;
            
            when others =>
               WelcherFluss := KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Val (KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (WelcherFluss) - Flusstyp (KoordinatenExtern.Ebene));
               SchreibeWeltkarte.Fluss (KoordinatenExtern => KoordinatenExtern,
                                        FlussExtern       => KartenfluesseDatentypen.Fluss_Enum'Val (FlüsseLinks (WelcherFluss) + Flusstyp (KoordinatenExtern.Ebene)));
               return GebietLinks;
         end case;
            
      end BerechnungLinks;
   
   
   
      function BerechnungRechts
        (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
         return Natural
      is begin
      
         WelcherFluss := LeseWeltkarte.Fluss (KoordinatenExtern => KoordinatenExtern);
      
         case
           WelcherFluss
         is
            when KartenfluesseDatentypen.Leer_Fluss_Enum =>
               return KeinGebiet;
            
            when others =>
               WelcherFluss := KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Val (KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (WelcherFluss) - Flusstyp (KoordinatenExtern.Ebene));
               SchreibeWeltkarte.Fluss (KoordinatenExtern => KoordinatenExtern,
                                        FlussExtern       => KartenfluesseDatentypen.Fluss_Enum'Val (FlüsseRechts (WelcherFluss) + Flusstyp (KoordinatenExtern.Ebene)));
               return GebietRechts;
         end case;
      
      end BerechnungRechts;
   
   
   
      function BerechnungOben
        (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
         return Natural
      is begin
      
         WelcherFluss := LeseWeltkarte.Fluss (KoordinatenExtern => KoordinatenExtern);
      
         case
           WelcherFluss
         is
            when KartenfluesseDatentypen.Leer_Fluss_Enum =>
               return KeinGebiet;
            
            when others =>
               WelcherFluss := KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Val (KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (WelcherFluss) - Flusstyp (KoordinatenExtern.Ebene));
               SchreibeWeltkarte.Fluss (KoordinatenExtern => KoordinatenExtern,
                                        FlussExtern       => KartenfluesseDatentypen.Fluss_Enum'Val (FlüsseOben (WelcherFluss) + Flusstyp (KoordinatenExtern.Ebene)));
               return GebietOben;
         end case;
            
      end BerechnungOben;
   
   
   
      function BerechnungUnten
        (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
         return Natural
      is begin
      
         WelcherFluss := LeseWeltkarte.Fluss (KoordinatenExtern => KoordinatenExtern);
      
         case
           WelcherFluss
         is
            when KartenfluesseDatentypen.Leer_Fluss_Enum =>
               return KeinGebiet;
            
            when others =>
               WelcherFluss:= KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Val (KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Pos (WelcherFluss) - Flusstyp (KoordinatenExtern.Ebene));
               SchreibeWeltkarte.Fluss (KoordinatenExtern => KoordinatenExtern,
                                        FlussExtern       => KartenfluesseDatentypen.Fluss_Enum'Val (FlüsseUnten (WelcherFluss) + Flusstyp (KoordinatenExtern.Ebene)));
               return GebietUnten;
         end case;
      
      end BerechnungUnten;
      
   end Platzierung;

end FlussplatzierungssystemLogik;
