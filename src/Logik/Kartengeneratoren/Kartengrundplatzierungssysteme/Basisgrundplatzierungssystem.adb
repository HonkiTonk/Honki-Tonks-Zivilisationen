with KartenKonstanten;
with SystemDatentypen;
with KartenDatentypen;

with SchreibeWeltkarte;
with LeseWeltkarte;

with KartenkoordinatenberechnungssystemLogik;

package body Basisgrundplatzierungssystem is

   procedure Basisgrundplatzierung
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      BasisgrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum)
   is begin
      
      case
        BasisgrundExtern
      is
         when KartenbasisgrundDatentypen.Basisgrund_Berge_Enum'Range =>
            Platzierung.ErweitertePlatzierung (KoordinatenExtern => KoordinatenExtern,
                                               BasisgrundExtern  => BasisgrundExtern);
            
         when others =>
            SchreibeWeltkarte.Basisgrund (KoordinatenExtern => KoordinatenExtern,
                                          GrundExtern       => BasisgrundExtern);
      end case;
      
   end Basisgrundplatzierung;
      
   
   
   -- Hat aktuell noch keinen Nutzen, da nur Oberflächenberge das Durchlaufen und kein Grund einer anderen Ebene.
   protected body Platzierung is
      
      procedure ErweitertePlatzierung
        (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
         BasisgrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum)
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
                  Grundumgebung := Grundumgebung + BerechnungLinks (KoordinatenExtern => Kartenwert);
               
               elsif
                 SenkrechteSchleifenwert = KartenKonstanten.LeerSenkrechteÄnderung
                 and
                   WaagerechteSchleifenwert = KartenKonstanten.WaagerechteOsten
               then
                  Grundumgebung := Grundumgebung + BerechnungRechts (KoordinatenExtern => Kartenwert);
               
               elsif
                 SenkrechteSchleifenwert = KartenKonstanten.SenkrechteNorden
                 and
                   WaagerechteSchleifenwert = KartenKonstanten.LeerWaagerechteÄnderung
               then
                  Grundumgebung := Grundumgebung + BerechnungOben (KoordinatenExtern => Kartenwert);
               
               elsif
                 SenkrechteSchleifenwert = KartenKonstanten.SenkrechteSüden
                 and
                   WaagerechteSchleifenwert = KartenKonstanten.LeerWaagerechteÄnderung
               then
                  Grundumgebung := Grundumgebung + BerechnungUnten (KoordinatenExtern => Kartenwert);
               
               else
                  null;
               end if;
            
            end loop WaagerechteSchleife;
         end loop SenkrechteSchleife;
            
         case
           BasisgrundExtern
         is
            when KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Range =>
               GrundSchreiben := KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum'Val (Basisgrundwert (Grundumgebung) + Hügelzusatz);
            
            when KartenbasisgrundDatentypen.Basisgrund_Gebirge_Enum'Range =>
               GrundSchreiben := KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum'Val (Basisgrundwert (Grundumgebung) + Gebirgezusatz);
            
            when others =>
               return;
         end case;
         
         SchreibeWeltkarte.Basisgrund (KoordinatenExtern => KoordinatenExtern,
                                       GrundExtern       => GrundSchreiben);
      
      end ErweitertePlatzierung;
   
   
   
      function BerechnungLinks
        (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
         return Natural
      is begin
      
         WelcherGrund := LeseWeltkarte.Basisgrund (KoordinatenExtern => KoordinatenExtern);
      
         case
           WelcherGrund
         is
            when KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Range =>
               Umrechnungswert := Hügelzusatz;
            
            when KartenbasisgrundDatentypen.Basisgrund_Gebirge_Enum'Range =>
               Umrechnungswert := Gebirgezusatz;
            
            when others =>
               return KeinGebiet;
         end case;
           
         WelcherGrund := KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum'Val (KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum'Pos (WelcherGrund) - Umrechnungswert);
         SchreibeWeltkarte.Basisgrund (KoordinatenExtern => KoordinatenExtern,
                                       GrundExtern       => KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum'Val (BasisgrundLinks (WelcherGrund) + Umrechnungswert));
      
         return GebietLinks;
                  
      end BerechnungLinks;
   
   
   
      function BerechnungRechts
        (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
         return Natural
      is begin
      
         WelcherGrund := LeseWeltkarte.Basisgrund (KoordinatenExtern => KoordinatenExtern);
      
         case
           WelcherGrund
         is
            when KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Range =>
               Umrechnungswert := Hügelzusatz;
            
            when KartenbasisgrundDatentypen.Basisgrund_Gebirge_Enum'Range =>
               Umrechnungswert := Gebirgezusatz;
            
            when others =>
               return KeinGebiet;
         end case;
           
         WelcherGrund := KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum'Val (KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum'Pos (WelcherGrund) - Umrechnungswert);
         SchreibeWeltkarte.Basisgrund (KoordinatenExtern => KoordinatenExtern,
                                       GrundExtern       => KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum'Val (BasisgrundRechts (WelcherGrund) + Umrechnungswert));
      
         return GebietRechts;
      
      end BerechnungRechts;
   
   
   
      function BerechnungOben
        (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
         return Natural
      is begin
      
         WelcherGrund := LeseWeltkarte.Basisgrund (KoordinatenExtern => KoordinatenExtern);
      
         case
           WelcherGrund
         is
            when KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Range =>
               Umrechnungswert := Hügelzusatz;
            
            when KartenbasisgrundDatentypen.Basisgrund_Gebirge_Enum'Range =>
               Umrechnungswert := Gebirgezusatz;
            
            when others =>
               return KeinGebiet;
         end case;
           
         WelcherGrund := KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum'Val (KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum'Pos (WelcherGrund) - Umrechnungswert);
         SchreibeWeltkarte.Basisgrund (KoordinatenExtern => KoordinatenExtern,
                                       GrundExtern       => KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum'Val (BasisgrundOben (WelcherGrund) + Umrechnungswert));
   
         return GebietOben;
            
      end BerechnungOben;
   
   
   
      function BerechnungUnten
        (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
         return Natural
      is begin
      
         WelcherGrund := LeseWeltkarte.Basisgrund (KoordinatenExtern => KoordinatenExtern);
      
         case
           WelcherGrund
         is
            when KartenbasisgrundDatentypen.Basisgrund_Hügel_Enum'Range =>
               Umrechnungswert := Hügelzusatz;
            
            when KartenbasisgrundDatentypen.Basisgrund_Gebirge_Enum'Range =>
               Umrechnungswert := Gebirgezusatz;
            
            when others =>
               return KeinGebiet;
         end case;
           
         WelcherGrund := KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum'Val (KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum'Pos (WelcherGrund) - Umrechnungswert);
         SchreibeWeltkarte.Basisgrund (KoordinatenExtern => KoordinatenExtern,
                                       GrundExtern       => KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum'Val (BasisgrundUnten (WelcherGrund) + Umrechnungswert));
   
         return GebietUnten;
      
      end BerechnungUnten;
      
   end Platzierung;

end Basisgrundplatzierungssystem;
