with KartenKonstanten;
with KartenartDatentypen;

with LeseWeltkarteneinstellungen;

package body KartenkoordinateEbeneBerechnenLogik is

   function KartenkoordinateEbeneBerechnen
     (EbeneExtern : in KartenDatentypen.EbeneVorhanden;
      ÄnderungEbeneExtern : in KartenDatentypen.EbeneBasis)
      return KartenDatentypen.EbeneBasis
   is
      use type KartenDatentypen.EbeneBasis;
   begin
      
      if
        EbeneExtern + ÄnderungEbeneExtern < LeseWeltkarteneinstellungen.EbeneAnfang
      then
         return KartenkoordinateEbeneÜbergangUnten (EbeneExtern         => EbeneExtern,
                                                     ÄnderungEbeneExtern => ÄnderungEbeneExtern);
         
      elsif
        EbeneExtern + ÄnderungEbeneExtern > LeseWeltkarteneinstellungen.EbeneEnde
      then
         return KartenkoordinateEbeneÜbergangOben (EbeneExtern         => EbeneExtern,
                                                    ÄnderungEbeneExtern => ÄnderungEbeneExtern);
         
      else
         return EbeneExtern + ÄnderungEbeneExtern;
      end if;
      
   end KartenkoordinateEbeneBerechnen;
   
   
   
   function KartenkoordinateEbeneÜbergangUnten
     (EbeneExtern : in KartenDatentypen.EbeneVorhanden;
      ÄnderungEbeneExtern : in KartenDatentypen.EbeneBasis)
      return KartenDatentypen.EbeneBasis
   is begin
      
      case
        LeseWeltkarteneinstellungen.EbeneUnten
      is
         when KartenartDatentypen.Ebene_Übergangslos_Enum =>
            return KartenKonstanten.LeerEbene;
            
         when others =>
            ZwischenwertEbene := abs (Integer (ÄnderungEbeneExtern));
            ÜberhangEbene := Integer (EbeneExtern);
      end case;
      
      EbeneKleinerSchleife:
      while ZwischenwertEbene > 0 loop
            
         if
           ÜberhangEbene - 1 < Integer (LeseWeltkarteneinstellungen.EbeneAnfang)
         then
            ÜberhangEbene := Positive (LeseWeltkarteneinstellungen.EbeneEnde);
               
         else
            ÜberhangEbene := ÜberhangEbene - 1;
         end if;
            
         ZwischenwertEbene := ZwischenwertEbene - 1;
            
      end loop EbeneKleinerSchleife;
         
      return KartenDatentypen.EbeneVorhanden (ÜberhangEbene);
      
   end KartenkoordinateEbeneÜbergangUnten;
   
   
   
   function KartenkoordinateEbeneÜbergangOben
     (EbeneExtern : in KartenDatentypen.EbeneVorhanden;
      ÄnderungEbeneExtern : in KartenDatentypen.EbeneBasis)
      return KartenDatentypen.EbeneBasis
   is begin
      
      case
        LeseWeltkarteneinstellungen.EbeneOben
      is
         when KartenartDatentypen.Ebene_Übergangslos_Enum =>
            return KartenKonstanten.LeerEbene;
            
         when others =>
            ZwischenwertEbene := (Positive (ÄnderungEbeneExtern));
            ÜberhangEbene := Integer (EbeneExtern);
      end case;
               
      EbeneGrößerSchleife:
      while ZwischenwertEbene > 0 loop
            
         if
           ÜberhangEbene + 1 > Positive (LeseWeltkarteneinstellungen.EbeneEnde)
         then
            ÜberhangEbene := Integer (LeseWeltkarteneinstellungen.EbeneAnfang);
               
         else
            ÜberhangEbene := ÜberhangEbene + 1;
         end if;
            
         ZwischenwertEbene := ZwischenwertEbene - 1;
            
      end loop EbeneGrößerSchleife;
         
      return KartenDatentypen.EbeneVorhanden (ÜberhangEbene);
      
   end KartenkoordinateEbeneÜbergangOben;

end KartenkoordinateEbeneBerechnenLogik;
