with BefehleDatentypen;
with AufgabenDatentypen;

with LeseWeltkarte;
with SchreibeEinheitenGebaut;

with AufgabenLogik;

-- Bei den Verbesserungen später noch einen eventuell vorhandenen Zusatzgrund berücksichtigen? äöü
-- Sollte sinnvoll sein, genau wie eventuelle Speziesunterschiede mit einbeziehen. äöü
-- Die Reihenfolge der Verbesserungsprüfungen auch Spezienspezifisch gestalten? äöü
package body KIVerbesserungAnlegbarLogik is

   function VerbesserungAnlegbar
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      EinheitSpeziesNummerExtern : in EinheitenRecords.SpeziesEinheitnummerRecord)
      return Boolean
   is
      use type KartenbasisgrundDatentypen.Basisgrund_Enum;
      -- use type KartenrohstoffeDatentypen.Rohstoffe_Enum;
   begin
      
      Rohstoffe := LeseWeltkarte.Rohstoff (KoordinatenExtern => KoordinatenExtern);
      
      case
        Rohstoffe
      is
        -- when KartenrohstoffeDatentypen.Hochwertiges_Holz_Enum =>
        --    return False;
            
         when others =>
            Basisgrund := LeseWeltkarte.Basisgrund (KoordinatenExtern => KoordinatenExtern);
      end case;
      
      case
        MineAnlegen (KoordinatenExtern          => KoordinatenExtern,
                     EinheitSpeziesNummerExtern => EinheitSpeziesNummerExtern,
                     BasisgrundExtern           => Basisgrund,
                     RohstoffeExtern            => Rohstoffe)
      is
         when True =>
            return True;
            
         when False =>
            null;
      end case;
      
      case
        FestungAnlegen (KoordinatenExtern          => KoordinatenExtern,
                        EinheitSpeziesNummerExtern => EinheitSpeziesNummerExtern,
                        BasisgrundExtern           => Basisgrund)
      is
         when True =>
            return True;
            
         when False =>
            null;
      end case;
         
      case
        FarmAnlegen (KoordinatenExtern          => KoordinatenExtern,
                     EinheitSpeziesNummerExtern => EinheitSpeziesNummerExtern)
      is
         when True =>
            return True;
            
         when False =>
            null;
      end case;
      
      return False;
      
   end VerbesserungAnlegbar;
   
   
   
   function MineAnlegen
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      EinheitSpeziesNummerExtern : in EinheitenRecords.SpeziesEinheitnummerRecord;
      BasisgrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum;
      RohstoffeExtern : in KartenrohstoffeDatentypen.Rohstoffe_Enum)
      return Boolean
   is
      use type KartenbasisgrundDatentypen.Basisgrund_Enum;
     -- use type KartenrohstoffeDatentypen.Rohstoffe_Enum;
   begin
      
      case
        AufgabenLogik.Aufgabe (EinheitSpeziesNummerExtern => EinheitSpeziesNummerExtern,
                               BefehlExtern               => BefehleDatentypen.Mine_Bauen_Enum,
                               AnlegenTestenExtern        => False,
                               KoordinatenExtern          => KoordinatenExtern)
      is
         when False =>
            return False;
            
         when True =>
            null;
      end case;
      
      case
        RohstoffeExtern
      is
         when others =>
            null;
      end case;
      
      if
        BasisgrundExtern = KartenbasisgrundDatentypen.Hügel_Enum
        or
          BasisgrundExtern = KartenbasisgrundDatentypen.Gebirge_Enum
         -- or
          --  RohstoffeExtern = KartenrohstoffeDatentypen.Kohle_Enum
          --  or
           --   RohstoffeExtern = KartenrohstoffeDatentypen.Eisen_Enum
           --   or
            --    RohstoffeExtern = KartenrohstoffeDatentypen.Gold_Enum
      then
         SchreibeEinheitenGebaut.KIVerbesserung (EinheitSpeziesNummerExtern => EinheitSpeziesNummerExtern,
                                                 BeschäftigungExtern        => AufgabenDatentypen.Mine_Bauen_Enum);
         return True;
               
      else
         return False;
      end if;
            
   end MineAnlegen;
   
   
   
   function FestungAnlegen
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      EinheitSpeziesNummerExtern : in EinheitenRecords.SpeziesEinheitnummerRecord;
      BasisgrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum)
      return Boolean
   is
      use type KartenbasisgrundDatentypen.Basisgrund_Enum;
   begin
      
      case
        AufgabenLogik.Aufgabe (EinheitSpeziesNummerExtern => EinheitSpeziesNummerExtern,
                               BefehlExtern               => BefehleDatentypen.Festung_Bauen_Enum,
                               AnlegenTestenExtern        => False,
                               KoordinatenExtern          => KoordinatenExtern)
      is
         when False =>
            return False;
            
         when True =>
            null;
      end case;
      
      if
        BasisgrundExtern = KartenbasisgrundDatentypen.Eis_Enum
      then
         SchreibeEinheitenGebaut.KIVerbesserung (EinheitSpeziesNummerExtern => EinheitSpeziesNummerExtern,
                                                 BeschäftigungExtern        => AufgabenDatentypen.Festung_Bauen_Enum);
         return True;
               
      else
         return False;
      end if;
      
   end FestungAnlegen;
   
   
   
   function FarmAnlegen
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      EinheitSpeziesNummerExtern : in EinheitenRecords.SpeziesEinheitnummerRecord)
      return Boolean
   is begin
      
      case
        AufgabenLogik.Aufgabe (EinheitSpeziesNummerExtern => EinheitSpeziesNummerExtern,
                               BefehlExtern               => BefehleDatentypen.Farm_Bauen_Enum,
                               AnlegenTestenExtern        => False,
                               KoordinatenExtern          => KoordinatenExtern)
      is
         when True =>
            SchreibeEinheitenGebaut.KIVerbesserung (EinheitSpeziesNummerExtern => EinheitSpeziesNummerExtern,
                                                    BeschäftigungExtern        => AufgabenDatentypen.Farm_Bauen_Enum);
            return True;
            
         when False =>
            return False;
      end case;
      
   end FarmAnlegen;

end KIVerbesserungAnlegbarLogik;
