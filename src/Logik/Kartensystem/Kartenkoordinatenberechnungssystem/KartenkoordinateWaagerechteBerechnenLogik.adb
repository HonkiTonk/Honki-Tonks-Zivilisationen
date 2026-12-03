with KartenKonstanten;

with KartenkoordinatenWerteLogik;

package body KartenkoordinateWaagerechteBerechnenLogik is

   function KartenkoordinateWaagerechteBerechnen
     (WaagerechteExtern : in KartenDatentypen.WaagerechtePositiv;
      ÄnderungWaagerechteExtern : in KartenDatentypen.WaagerechteBasis)
      return KartenDatentypen.WaagerechteNatural
   is begin
      
      if
        WaagerechteExtern + ÄnderungWaagerechteExtern < KartenKonstanten.AnfangWaagerechte
      then
         return ÜbergangWesten (WaagerechteExtern         => WaagerechteExtern,
                                 ÄnderungWaagerechteExtern => ÄnderungWaagerechteExtern);
        
      elsif
        WaagerechteExtern + ÄnderungWaagerechteExtern > LeseWeltkarteneinstellungen.Waagerechte
      then
         return ÜbergangOsten (WaagerechteExtern         => WaagerechteExtern,
                                ÄnderungWaagerechteExtern => ÄnderungWaagerechteExtern);
         
      else
         return WaagerechteExtern + ÄnderungWaagerechteExtern;
      end if;
      
   end KartenkoordinateWaagerechteBerechnen;
   
   
   
   function ÜbergangWesten
     (WaagerechteExtern : in KartenDatentypen.WaagerechtePositiv;
      ÄnderungWaagerechteExtern : in KartenDatentypen.WaagerechteBasis)
      return KartenDatentypen.WaagerechteNatural
   is begin
      
      Kartenart := LeseWeltkarteneinstellungen.WaagerechteWesten;
      
      case
        Kartenart
      is
         when KartenartDatentypen.Waagerechte_Übergangslos_Enum =>
            return KartenKonstanten.LeerWaagerechte;
            
         when KartenartDatentypen.Waagerechte_Übergang_Enum | KartenartDatentypen.Waagerechte_Verschobener_Übergang_Enum =>
            KartenkoordinatenWerteLogik.WaagerechteVerschiebungSchreiben (ÜbergangExtern => Kartenart);
            
            return ÜbergangWestenNormal (WaagerechteExtern         => WaagerechteExtern,
                                          ÄnderungWaagerechteExtern => ÄnderungWaagerechteExtern);
            
         when KartenartDatentypen.Waagerechte_Rückwärts_Verschobener_Übergang_Enum =>
            KartenkoordinatenWerteLogik.WaagerechteVerschiebungSchreiben (ÜbergangExtern => Kartenart);
      
            return ÜbergangWestenRückwärts (WaagerechteExtern         => WaagerechteExtern,
                                            ÄnderungWaagerechteExtern => ÄnderungWaagerechteExtern);
      end case;
      
   end ÜbergangWesten;
   
   
   
   function ÜbergangWestenNormal
     (WaagerechteExtern : in KartenDatentypen.WaagerechtePositiv;
      ÄnderungWaagerechteExtern : in KartenDatentypen.WaagerechteBasis)
      return KartenDatentypen.WaagerechtePositiv
   is begin
      
      ÜberhangWaagerechte := Integer (WaagerechteExtern + ÄnderungWaagerechteExtern + LeseWeltkarteneinstellungen.Waagerechte);
         
      WaagerechteKleinerSchleife:
      while ÜberhangWaagerechte < Positive (KartenKonstanten.AnfangWaagerechte) loop
            
         ÜberhangWaagerechte := ÜberhangWaagerechte + Positive (LeseWeltkarteneinstellungen.Waagerechte);

      end loop WaagerechteKleinerSchleife;
         
      return KartenDatentypen.WaagerechtePositiv (ÜberhangWaagerechte);
      
   end ÜbergangWestenNormal;
   
   
   
   function ÜbergangWestenRückwärts
     (WaagerechteExtern : in KartenDatentypen.WaagerechtePositiv;
      ÄnderungWaagerechteExtern : in KartenDatentypen.WaagerechteBasis)
      return KartenDatentypen.WaagerechteNatural
   is begin
      
      if
        WaagerechteExtern + ÄnderungWaagerechteExtern < KartenKonstanten.AnfangWaagerechte - 1
      then
         return KartenKonstanten.LeerWaagerechte;
         
      else
         return KartenKonstanten.AnfangWaagerechte + 1;
      end if;
            
   end ÜbergangWestenRückwärts;
   
   
   
   function ÜbergangOsten
     (WaagerechteExtern : in KartenDatentypen.WaagerechtePositiv;
      ÄnderungWaagerechteExtern : in KartenDatentypen.WaagerechteBasis)
      return KartenDatentypen.WaagerechteNatural
   is begin
      
      Kartenart := LeseWeltkarteneinstellungen.WaagerechteOsten;
      
      case
        Kartenart
      is
         when KartenartDatentypen.Waagerechte_Übergangslos_Enum =>
            return KartenKonstanten.LeerWaagerechte;
            
         when KartenartDatentypen.Waagerechte_Übergang_Enum | KartenartDatentypen.Waagerechte_Verschobener_Übergang_Enum =>
            KartenkoordinatenWerteLogik.WaagerechteVerschiebungSchreiben (ÜbergangExtern => Kartenart);
            
            return ÜbergangOstenNormal (WaagerechteExtern         => WaagerechteExtern,
                                         ÄnderungWaagerechteExtern => ÄnderungWaagerechteExtern);
            
         when KartenartDatentypen.Waagerechte_Rückwärts_Verschobener_Übergang_Enum =>
            KartenkoordinatenWerteLogik.WaagerechteVerschiebungSchreiben (ÜbergangExtern => Kartenart);
      
            return ÜbergangOstenRückwärts (WaagerechteExtern         => WaagerechteExtern,
                                              ÄnderungWaagerechteExtern => ÄnderungWaagerechteExtern);
      end case;
      
   end ÜbergangOsten;
   
   
   
   function ÜbergangOstenNormal
     (WaagerechteExtern : in KartenDatentypen.WaagerechtePositiv;
      ÄnderungWaagerechteExtern : in KartenDatentypen.WaagerechteBasis)
      return KartenDatentypen.WaagerechtePositiv
   is begin
      
      ÜberhangWaagerechte := Positive (WaagerechteExtern + ÄnderungWaagerechteExtern - LeseWeltkarteneinstellungen.Waagerechte);
         
      WaagerechteGrößerSchleife:
      while ÜberhangWaagerechte > Positive (LeseWeltkarteneinstellungen.Waagerechte) loop
            
         ÜberhangWaagerechte := ÜberhangWaagerechte - Positive (LeseWeltkarteneinstellungen.Waagerechte);
            
      end loop WaagerechteGrößerSchleife;
         
      return KartenDatentypen.WaagerechtePositiv (ÜberhangWaagerechte);
      
   end ÜbergangOstenNormal;
   
   
   
   function ÜbergangOstenRückwärts
     (WaagerechteExtern : in KartenDatentypen.WaagerechtePositiv;
      ÄnderungWaagerechteExtern : in KartenDatentypen.WaagerechteBasis)
      return KartenDatentypen.WaagerechteNatural
   is begin
      
      if
        WaagerechteExtern + ÄnderungWaagerechteExtern > LeseWeltkarteneinstellungen.Waagerechte + 1
      then
         return KartenKonstanten.LeerWaagerechte;
         
      else
         return LeseWeltkarteneinstellungen.Waagerechte - 1;
      end if;
      
   end ÜbergangOstenRückwärts;
   
      
   
   function WaagerechteVerschieben
     (WaagerechteExtern : in KartenDatentypen.WaagerechtePositiv)
      return KartenDatentypen.WaagerechtePositiv
   is begin
      
      if
        WaagerechteExtern + KartenDatentypen.WaagerechtePositiv (Float (KartenkoordinatenWerteLogik.VerschiebungswertWaagerechte) * Float (LeseWeltkarteneinstellungen.Waagerechte)) > LeseWeltkarteneinstellungen.Waagerechte
      then
         return WaagerechteExtern - KartenDatentypen.WaagerechtePositiv (Float (KartenkoordinatenWerteLogik.VerschiebungswertWaagerechte) * Float (LeseWeltkarteneinstellungen.Waagerechte));

      else
         return WaagerechteExtern + KartenDatentypen.WaagerechtePositiv (Float (KartenkoordinatenWerteLogik.VerschiebungswertWaagerechte) * Float (LeseWeltkarteneinstellungen.Waagerechte));
      end if;
      
   end WaagerechteVerschieben;

end KartenkoordinateWaagerechteBerechnenLogik;
