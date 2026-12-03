with KartenKonstanten;

with KartenkoordinatenWerteLogik;

package body KartenkoordinateSenkrechteBerechnenLogik is

   function KartenkoordinateSenkrechteBerechnen
     (SenkrechteExtern : in KartenDatentypen.SenkrechtePositiv;
      ÄnderungSenkrechteExtern : in KartenDatentypen.SenkrechteBasis)
      return KartenDatentypen.SenkrechteNatural
   is begin
      
      if
        SenkrechteExtern + ÄnderungSenkrechteExtern < KartenKonstanten.AnfangSenkrechte
      then
         return ÜbergangNorden (SenkrechteExtern         => SenkrechteExtern,
                                 ÄnderungSenkrechteExtern => ÄnderungSenkrechteExtern);
        
      elsif
        SenkrechteExtern + ÄnderungSenkrechteExtern > LeseWeltkarteneinstellungen.Senkrechte
      then
         return ÜbergangSüden (SenkrechteExtern         => SenkrechteExtern,
                                 ÄnderungSenkrechteExtern => ÄnderungSenkrechteExtern);
         
      else
         return SenkrechteExtern + ÄnderungSenkrechteExtern;
      end if;
      
   end KartenkoordinateSenkrechteBerechnen;
   
   
   
   function ÜbergangNorden
     (SenkrechteExtern : in KartenDatentypen.SenkrechtePositiv;
      ÄnderungSenkrechteExtern : in KartenDatentypen.SenkrechteBasis)
      return KartenDatentypen.SenkrechteNatural
   is begin
      
      Kartenart := LeseWeltkarteneinstellungen.SenkrechteNorden;
      
      case
        Kartenart
      is
         when KartenartDatentypen.Senkrechte_Übergangslos_Enum =>
            return KartenKonstanten.LeerSenkrechte;
                        
         when KartenartDatentypen.Senkrechte_Übergang_Enum | KartenartDatentypen.Senkrechte_Verschobener_Übergang_Enum =>
            KartenkoordinatenWerteLogik.SenkrechteVerschiebungSchreiben (ÜbergangExtern => Kartenart);
            
            return ÜbergangNordenNormal (SenkrechteExtern         => SenkrechteExtern,
                                          ÄnderungSenkrechteExtern => ÄnderungSenkrechteExtern);
            
         when KartenartDatentypen.Senkrechte_Rückwärts_Verschobener_Übergang_Enum =>
            KartenkoordinatenWerteLogik.SenkrechteVerschiebungSchreiben (ÜbergangExtern => Kartenart);
            
            return ÜbergangNordenRückwärts (SenkrechteExtern         => SenkrechteExtern,
                                               ÄnderungSenkrechteExtern => ÄnderungSenkrechteExtern);
      end case;
      
   end ÜbergangNorden;
   
   
   
   function ÜbergangNordenNormal
     (SenkrechteExtern : in KartenDatentypen.SenkrechtePositiv;
      ÄnderungSenkrechteExtern : in KartenDatentypen.SenkrechteBasis)
      return KartenDatentypen.SenkrechtePositiv
   is begin
      
      ÜberhangSenkrechte := Integer (SenkrechteExtern + ÄnderungSenkrechteExtern + LeseWeltkarteneinstellungen.Senkrechte);
      
      SenkrechteKleinerSchleife:
      while ÜberhangSenkrechte < Positive (KartenKonstanten.AnfangSenkrechte) loop
            
         ÜberhangSenkrechte := ÜberhangSenkrechte + Positive (LeseWeltkarteneinstellungen.Senkrechte);

      end loop SenkrechteKleinerSchleife;
         
      return KartenDatentypen.SenkrechtePositiv (ÜberhangSenkrechte);
      
   end ÜbergangNordenNormal;
   
   
   
   function ÜbergangNordenRückwärts
     (SenkrechteExtern : in KartenDatentypen.SenkrechtePositiv;
      ÄnderungSenkrechteExtern : in KartenDatentypen.SenkrechteBasis)
      return KartenDatentypen.SenkrechteNatural
   is begin
      
      if
        SenkrechteExtern + ÄnderungSenkrechteExtern < KartenKonstanten.AnfangSenkrechte - 1
      then
         return KartenKonstanten.LeerSenkrechte;
         
      else
         return KartenKonstanten.AnfangSenkrechte + 1;
      end if;
      
   end ÜbergangNordenRückwärts;
   
   
   
   function ÜbergangSüden
     (SenkrechteExtern : in KartenDatentypen.SenkrechtePositiv;
      ÄnderungSenkrechteExtern : in KartenDatentypen.SenkrechteBasis)
      return KartenDatentypen.SenkrechteNatural
   is begin
      
      Kartenart := LeseWeltkarteneinstellungen.SenkrechteSüden;
      
      case
        Kartenart
      is
         when KartenartDatentypen.Senkrechte_Übergangslos_Enum =>
            return KartenKonstanten.LeerSenkrechte;
            
         when KartenartDatentypen.Senkrechte_Übergang_Enum | KartenartDatentypen.Senkrechte_Verschobener_Übergang_Enum =>
            KartenkoordinatenWerteLogik.SenkrechteVerschiebungSchreiben (ÜbergangExtern => Kartenart);
            
            return ÜbergangSüdenNormal (SenkrechteExtern         => SenkrechteExtern,
                                          ÄnderungSenkrechteExtern => ÄnderungSenkrechteExtern);
            
         when KartenartDatentypen.Senkrechte_Rückwärts_Verschobener_Übergang_Enum =>
            KartenkoordinatenWerteLogik.SenkrechteVerschiebungSchreiben (ÜbergangExtern => Kartenart);
            
            return ÜbergangSüdenRückwärts (SenkrechteExtern         => SenkrechteExtern,
                                               ÄnderungSenkrechteExtern => ÄnderungSenkrechteExtern);
      end case;
      
   end ÜbergangSüden;
   
   
   
   function ÜbergangSüdenNormal
     (SenkrechteExtern : in KartenDatentypen.SenkrechtePositiv;
      ÄnderungSenkrechteExtern : in KartenDatentypen.SenkrechteBasis)
      return KartenDatentypen.SenkrechtePositiv
   is begin
      
      ÜberhangSenkrechte := Positive (SenkrechteExtern + ÄnderungSenkrechteExtern - LeseWeltkarteneinstellungen.Senkrechte);
         
      SenkrechteGrößerSchleife:
      while ÜberhangSenkrechte > Positive (LeseWeltkarteneinstellungen.Senkrechte) loop
            
         ÜberhangSenkrechte := ÜberhangSenkrechte - Positive (LeseWeltkarteneinstellungen.Senkrechte);
            
      end loop SenkrechteGrößerSchleife;
         
      return KartenDatentypen.SenkrechtePositiv (ÜberhangSenkrechte);
      
   end ÜbergangSüdenNormal;
   
   
   
   function ÜbergangSüdenRückwärts
     (SenkrechteExtern : in KartenDatentypen.SenkrechtePositiv;
      ÄnderungSenkrechteExtern : in KartenDatentypen.SenkrechteBasis)
      return KartenDatentypen.SenkrechteNatural
   is begin
      
      if
        SenkrechteExtern + ÄnderungSenkrechteExtern > LeseWeltkarteneinstellungen.Senkrechte + 1
      then
         return KartenKonstanten.LeerSenkrechte;
         
      else
         return LeseWeltkarteneinstellungen.Senkrechte - 1;
      end if;
      
   end ÜbergangSüdenRückwärts;
   
   
   
   function SenkrechteVerschieben
     (SenkrechteExtern : in KartenDatentypen.SenkrechtePositiv)
      return KartenDatentypen.SenkrechtePositiv
   is begin
      
      if
        SenkrechteExtern + KartenDatentypen.SenkrechtePositiv (Float (KartenkoordinatenWerteLogik.VerschiebungswertSenkrechte) * Float (LeseWeltkarteneinstellungen.Senkrechte)) > LeseWeltkarteneinstellungen.Senkrechte
      then
         return SenkrechteExtern - KartenDatentypen.SenkrechtePositiv (Float (KartenkoordinatenWerteLogik.VerschiebungswertSenkrechte) * Float (LeseWeltkarteneinstellungen.Senkrechte));

      else
         return SenkrechteExtern + KartenDatentypen.SenkrechtePositiv (Float (KartenkoordinatenWerteLogik.VerschiebungswertSenkrechte) * Float (LeseWeltkarteneinstellungen.Senkrechte));
      end if;
      
   end SenkrechteVerschieben;

end KartenkoordinateSenkrechteBerechnenLogik;
