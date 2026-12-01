with ZufallsgeneratorenHTSEB;

with KartenbasisgrundDatentypen;
with LadezeitenDatentypen;

with LeseWeltkarte;

with KartengeneratorVariablenLogik;
with FlussplatzierungssystemLogik;
with LadezeitenLogik;
with KartentestsLogik;

package body KartengeneratorFlussLogik is
   
   procedure Flüsse
   is
      use type KartenDatentypen.SenkrechtePositiv;
   
      task Planetenkern;
      task Unterfläche;
      
      task body Planetenkern
      is begin
         
         case
           KartengeneratorVariablenLogik.KartenebenenLesen.EbeneAnfang
         is
            when KartenKonstanten.KernKonstante =>
               Kernfläche (LadezeitbasisExtern => 100.00 / Float (KartentestsLogik.PlanetenEbenen (EbenenExtern => KartengeneratorVariablenLogik.KartenebenenLesen)
                            * KartengeneratorVariablenLogik.KartengrößeLesen.Senkrechte));
            
            when others =>
               null;
         end case;
         
      end Planetenkern;
      
      
      
      task body Unterfläche
      is begin
         
         case
           KartengeneratorVariablenLogik.KartenebenenLesen.EbeneAnfang
         is
            when KartenDatentypen.EbeneUntergrund'Range =>
               Unterebene (LadezeitbasisExtern => 100.00 / Float (KartentestsLogik.PlanetenEbenen (EbenenExtern => KartengeneratorVariablenLogik.KartenebenenLesen)
                           * KartengeneratorVariablenLogik.PolfreierBereichLesen.MaximaleSenkrechte));
            
            when others =>
               null;
         end case;
         
      end Unterfläche;
      
   begin
         
      case
        KartengeneratorVariablenLogik.KartenebenenLesen.EbeneEnde
      is
         when KartenDatentypen.EbeneOberfläche'Range =>
            Oberfläche (LadezeitbasisExtern => 100.00 / Float (KartentestsLogik.PlanetenEbenen (EbenenExtern => KartengeneratorVariablenLogik.KartenebenenLesen)
                         * KartengeneratorVariablenLogik.PolfreierBereichLesen.MaximaleSenkrechte));
            
         when others =>
            null;
      end case;
      
   end Flüsse;
   
   
   
   procedure Oberfläche
     (LadezeitbasisExtern : in Float)
   is begin
      
      SchleifenbereicheOberfläche := KartengeneratorVariablenLogik.PolfreierBereichLesen;
      
      SenkrechteSchleife:
      for SenkrechteSchleifenwert in SchleifenbereicheOberfläche.MinimaleSenkrechte .. SchleifenbereicheOberfläche.MaximaleSenkrechte loop
         WaagerechteSchleife:
         for WaagerechteSchleifenwert in SchleifenbereicheOberfläche.MinimaleWaagerechte .. SchleifenbereicheOberfläche.MaximaleWaagerechte loop
            
            case
              LeseWeltkarte.Basisgrund (KoordinatenExtern => (KartenKonstanten.OberflächeKonstante, SenkrechteSchleifenwert, WaagerechteSchleifenwert))
            is
               when KartenbasisgrundDatentypen.Basisgrund_Oberfläche_Eiswasser_Enum'Range =>
                  null;
                  
               when others =>
                  if
                    ZufallsgeneratorenHTSEB.Hunderterbereich <= WahrscheinlichkeitFluss (KartenKonstanten.OberflächeKonstante)
                  then
                     FlussplatzierungssystemLogik.Flussplatzierung (KoordinatenExtern => (KartenKonstanten.OberflächeKonstante, SenkrechteSchleifenwert, WaagerechteSchleifenwert));
                     
                  else
                     null;
                  end if;
            end case;
         
         end loop WaagerechteSchleife;
         
         LadezeitenLogik.KartengeneratorSchreiben (BerechnungszeitExtern => LadezeitenDatentypen.Generiere_Flüsse_Enum,
                                                   ZeitExtern            => LadezeitbasisExtern);
         
      end loop SenkrechteSchleife;
      
   end Oberfläche;
   
   
   
   procedure Unterebene
     (LadezeitbasisExtern : in Float)
   is begin
      
      SchleifenbereicheUnterfläche := KartengeneratorVariablenLogik.PolfreierBereichLesen;
      
      SenkrechteSchleife:
      for SenkrechteSchleifenwert in SchleifenbereicheUnterfläche.MinimaleSenkrechte .. SchleifenbereicheUnterfläche.MaximaleSenkrechte loop
         WaagerechteSchleife:
         for WaagerechteSchleifenwert in SchleifenbereicheUnterfläche.MinimaleWaagerechte .. SchleifenbereicheUnterfläche.MaximaleWaagerechte loop
            
            case
              LeseWeltkarte.Basisgrund (KoordinatenExtern => (KartenKonstanten.UnterflächeKonstante, SenkrechteSchleifenwert, WaagerechteSchleifenwert))
            is
               when KartenbasisgrundDatentypen.Basisgrund_Unterfläche_Eiswasser_Enum'Range =>
                  null;
                  
               when others =>
                  if
                    ZufallsgeneratorenHTSEB.Hunderterbereich <= WahrscheinlichkeitFluss (KartenKonstanten.UnterflächeKonstante)
                  then
                     FlussplatzierungssystemLogik.Flussplatzierung (KoordinatenExtern => (KartenKonstanten.UnterflächeKonstante, SenkrechteSchleifenwert, WaagerechteSchleifenwert));
                     
                  else
                     null;
                  end if;
            end case;
         
         end loop WaagerechteSchleife;
         
         LadezeitenLogik.KartengeneratorSchreiben (BerechnungszeitExtern => LadezeitenDatentypen.Generiere_Flüsse_Enum,
                                                   ZeitExtern            => LadezeitbasisExtern);
         
      end loop SenkrechteSchleife;
      
   end Unterebene;
   
   
   
   procedure Kernfläche
     (LadezeitbasisExtern : in Float)
   is begin
      
      SchleifenbereicheKernfläche := KartengeneratorVariablenLogik.PolfreierBereichLesen;
      
      SenkrechteSchleife:
      for SenkrechteSchleifenwert in SchleifenbereicheKernfläche.MinimaleSenkrechte .. SchleifenbereicheKernfläche.MaximaleSenkrechte loop
         WaagerechteSchleife:
         for WaagerechteSchleifenwert in SchleifenbereicheKernfläche.MinimaleWaagerechte .. SchleifenbereicheKernfläche.MaximaleWaagerechte loop
            
            case
              LeseWeltkarte.Basisgrund (KoordinatenExtern => (KartenKonstanten.KernKonstante, SenkrechteSchleifenwert, WaagerechteSchleifenwert))
            is
               when KartenbasisgrundDatentypen.Basisgrund_Kernfläche_Flüssig_Enum'Range =>
                  null;
                  
               when others =>
                  if
                    ZufallsgeneratorenHTSEB.Hunderterbereich <= WahrscheinlichkeitFluss (KartenKonstanten.KernKonstante)
                  then
                     FlussplatzierungssystemLogik.Flussplatzierung (KoordinatenExtern => (KartenKonstanten.KernKonstante, SenkrechteSchleifenwert, WaagerechteSchleifenwert));
                     
                  else
                     null;
                  end if;
            end case;
         
         end loop WaagerechteSchleife;
         
         LadezeitenLogik.KartengeneratorSchreiben (BerechnungszeitExtern => LadezeitenDatentypen.Generiere_Flüsse_Enum,
                                                   ZeitExtern            => LadezeitbasisExtern);
         
      end loop SenkrechteSchleife;
      
   end Kernfläche;

end KartengeneratorFlussLogik;
