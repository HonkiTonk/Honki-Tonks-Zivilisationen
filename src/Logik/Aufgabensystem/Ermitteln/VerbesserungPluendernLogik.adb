with KartenverbesserungDatentypen;
with TextnummernKonstanten;
with KartenerweiterungenDatentypen;

with LeseWeltkarte;
with SchreibeWeltkarte;
with SchreibeWichtiges;

with JaNeinLogik;
with WegeplatzierungssystemLogik;

package body VerbesserungPluendernLogik is

   function VerbesserungPlündern
     (EinheitSpeziesNummerExtern : in EinheitenRecords.SpeziesEinheitnummerRecord;
      AnlegenTestenExtern : in Boolean;
      KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return Boolean
   is
      use type KartenverbesserungDatentypen.Verbesserungen_Enum;
      use type KartenerweiterungenDatentypen.Wegart_Enum;
   begin
            
      if
        LeseWeltkarte.Verbesserung (KoordinatenExtern => KoordinatenExtern) = KartenverbesserungDatentypen.Leer_Verbesserungen_Enum
        and
          LeseWeltkarte.Wegart (KoordinatenExtern => KoordinatenExtern) = KartenerweiterungenDatentypen.Leer_Wegart_Enum
      then
         return False;
         
      elsif
        AnlegenTestenExtern = False
      then
         return True;
         
      else
         null;
      end if;
      
      case
        LeseSpeziesbelegung.Belegung (SpeziesExtern => EinheitSpeziesNummerExtern.Spezies)
      is
         when SpeziesDatentypen.KI_Spieler_Enum =>
            null;
            
         when others =>
            if
              JaNeinLogik.JaNein (FrageZeileExtern => TextnummernKonstanten.FrageLandverbesserungPlündern) = True
            then
               null;
                     
            else
               return False;
            end if;
      end case;
      
      case
        LeseWeltkarte.Verbesserung (KoordinatenExtern => KoordinatenExtern)
      is
         when KartenverbesserungDatentypen.Leer_Verbesserungen_Enum =>
            null;
            
         when others =>
            SchreibeWeltkarte.Verbesserung (KoordinatenExtern  => KoordinatenExtern,
                                            VerbesserungExtern => KartenverbesserungDatentypen.Leer_Verbesserungen_Enum);
            SchreibeWichtiges.Geldmenge (SpeziesExtern       => EinheitSpeziesNummerExtern.Spezies,
                                         GeldZugewinnExtern  => 10,
                                         RechnenSetzenExtern => True);
      end case;
      
      case
        LeseWeltkarte.Wegart (KoordinatenExtern => KoordinatenExtern)
      is
         when KartenerweiterungenDatentypen.Leer_Wegart_Enum =>
            null;
            
         when others =>
            WegeplatzierungssystemLogik.Wegentfernung (KoordinatenExtern => KoordinatenExtern);
            SchreibeWichtiges.Geldmenge (SpeziesExtern       => EinheitSpeziesNummerExtern.Spezies,
                                         GeldZugewinnExtern  => 5,
                                         RechnenSetzenExtern => True);
      end case;
      
      return True;
      
   end VerbesserungPlündern;

end VerbesserungPluendernLogik;
