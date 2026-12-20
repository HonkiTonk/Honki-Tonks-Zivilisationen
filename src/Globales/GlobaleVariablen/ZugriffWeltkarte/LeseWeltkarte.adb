with KartenKonstanten;
with EinheitenKonstanten;
with Weltkarte;
with SpeziesKonstanten;
with KartenRecordKonstanten;

with MeldungssystemHTSEB;
with FehlermeldungssystemZusatzinformationen;

package body LeseWeltkarte is
   
   function Basisgrund
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return KartenbasisgrundDatentypen.Basisgrund_Enum
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            return KartenbasisgrundDatentypen.Leer_Basisgrund_Enum;
            
         when others =>
            return Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Basisgrund;
      end case;
      
   end Basisgrund;
   
   
   
   function Zusatzgrundart
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return KartenzusatzgrundDatentypen.Zusatzgrundart_Enum
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            return KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum;
            
         when others =>
            return Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Zusatzgrund.Zusatzgrundart;
      end case;
      
   end Zusatzgrundart;
   
   
   
   function Gesamtzusatzgrund
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return KartenRecords.ZusatzgrundRecord
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            return KartenRecordKonstanten.LeerZusatzgrund;
            
         when others =>
            return Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Zusatzgrund;
      end case;
      
   end Gesamtzusatzgrund;
   
   
   
   function Gesamtgrund
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return KartenRecords.KartengrundRecord
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            return (KartenbasisgrundDatentypen.Leer_Basisgrund_Enum, KartenRecordKonstanten.LeerZusatzgrund);
            
         when others =>
            return (Basisgrund (KoordinatenExtern => KoordinatenExtern), Gesamtzusatzgrund (KoordinatenExtern => KoordinatenExtern));
      end case;
      
   end Gesamtgrund;
   
   
   
   function Effekt
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      WelcherEffektExtern : in KarteneffekteDatentypen.Effekt_Kartenfeld_Vorhanden_Enum)
      return Boolean
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            return False;
            
         when others =>
            return Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Effekte (WelcherEffektExtern);
      end case;
      
   end Effekt;
   
   
   
   function Feldeffekte
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return KartenArrays.FeldeffektArray
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            return KartenRecordKonstanten.LeerEffekte;
            
         when others =>
            return Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Effekte;
      end case;
      
   end Feldeffekte;
     
   
      
   function Sichtbar
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return Boolean
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            return False;
            
         when others =>
            return Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Sichtbar (SpeziesExtern);
      end case;
        
   end Sichtbar;
   
   
   
   function GesamteSichtbarkeit
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return KartenArrays.SichtbarkeitArray
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            return KartenRecordKonstanten.LeerSichtbarkeit;
            
         when others =>
            return Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Sichtbar;
      end case;
      
   end GesamteSichtbarkeit;
   
   
   
   function Flussart
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return KartenerweiterungenDatentypen.Flussart_Enum
   is begin
            
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            return KartenerweiterungenDatentypen.Leer_Flussart_Enum;
            
         when others =>
            return Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Fluss.Flussart;
      end case;
      
   end Flussart;
   
   
   
   function Gesamtfluss
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return KartenRecords.FlussRecord
   is begin
            
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            return KartenRecordKonstanten.LeerFluss;
            
         when others =>
            return Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Fluss;
      end case;
      
   end Gesamtfluss;
   
   
   
   function Wegart
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return KartenerweiterungenDatentypen.Wegart_Enum
   is begin
            
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            return KartenerweiterungenDatentypen.Leer_Wegart_Enum;
            
         when others =>
            return Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Weg.Wegart;
      end case;
      
   end Wegart;
   
   
   
   function Gesamtweg
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return KartenRecords.WegRecord
   is begin
            
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            return KartenRecordKonstanten.LeerWeg;
            
         when others =>
            return Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Weg;
      end case;
      
   end Gesamtweg;
   
   
   
   -- Ds mal drinnen lassen damit ich einfach prüfen kann ob Minimum eine Verbesserung existiert?
   -- Ne, das ist Unsinn da ja unter Umständen nur eine Verbesserung für 2+ vorhanden sein kann.
   -- Das hier kann also später weg. äöü
   function Verbesserung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return KartenverbesserungDatentypen.Verbesserungen_Enum
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            return KartenverbesserungDatentypen.Leer_Verbesserungen_Enum;
            
         when others =>
            return Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Verbesserungen (KartenverbesserungDatentypen.Verbesserung_Eins_Enum);
      end case;
      
   end Verbesserung;
   
   
   
   function Verbesserungen
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      VerbesserungExtern : in KartenverbesserungDatentypen.Verbesserungenanzahl_Enum)
      return KartenverbesserungDatentypen.Verbesserungen_Enum
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            return KartenverbesserungDatentypen.Leer_Verbesserungen_Enum;
            
         when others =>
            return Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Verbesserungen (VerbesserungExtern);
      end case;
      
   end Verbesserungen;
   
   
   
   function AlleVerbesserungen
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return KartenArrays.VerbesserungenArray
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            return KartenRecordKonstanten.LeerVerbesserungen;
            
         when others =>
            return Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Verbesserungen;
      end case;
      
   end AlleVerbesserungen;
   
      
   
   function Rohstoff
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return KartenrohstoffeDatentypen.Rohstoffe_Enum
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            return KartenrohstoffeDatentypen.Leer_Rohstoffe_Enum;
            
         when others =>
            return Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Rohstoffe (KartenrohstoffeDatentypen.Rohstoff_Eins_Enum);
      end case;
      
   end Rohstoff;
   
   
   
   function Rohstoffe
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      RohstoffnummerExtern : in KartenrohstoffeDatentypen.Rohstoffanzahl_Enum)
      return KartenrohstoffeDatentypen.Rohstoffe_Enum
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            return KartenrohstoffeDatentypen.Leer_Rohstoffe_Enum;
            
         when others =>
            return Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Rohstoffe (RohstoffnummerExtern);
      end case;
      
   end Rohstoffe;
   
   
   
   function AlleRohstoffe
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return KartenArrays.RohstoffeArray
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            return KartenRecordKonstanten.LeerRohstoffe;
            
         when others =>
            return Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Rohstoffe;
      end case;
      
   end AlleRohstoffe;
   
   
   
   function BelegterGrund
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return Boolean
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "LeseWeltkarte.BelegterGrund: " & FehlermeldungssystemZusatzinformationen.Koordinaten (KoordinatenExtern => KoordinatenExtern)
                                       & "Spezies: " & SpeziesExtern'Wide_Wide_Image);
            return False;
            
         when others =>
            null;
      end case;
            
      if
        Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Stadtbelegung.Spezies = SpeziesExtern
        and
          Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Stadtbelegung.Nummer > StadtKonstanten.LeerNummer
      then
         return True;
         
      else
         return False;
      end if;
      
   end BelegterGrund;
   
      
   
   function UnbelegterGrund
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return Boolean
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "LeseWeltkarte.UnbelegterGrund: " & FehlermeldungssystemZusatzinformationen.Koordinaten (KoordinatenExtern => KoordinatenExtern));
            return True;
            
         when others =>
            null;
      end case;
      
      if
        Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Stadtbelegung.Spezies = SpeziesKonstanten.LeerSpezies
        and
          Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Stadtbelegung.Nummer = StadtKonstanten.LeerNummer
      then
         return True;
         
      elsif
        Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Stadtbelegung.Spezies = SpeziesKonstanten.LeerSpezies
        or
          Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Stadtbelegung.Nummer = StadtKonstanten.LeerNummer
      then
         MeldungssystemHTSEB.Logik (MeldungExtern => "LeseWeltkarte.UnbelegterGrund: Werte ungültig: Spezies: "
                                    & Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Stadtbelegung.Spezies'Wide_Wide_Image & " Nummer: "
                                    & Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Stadtbelegung.Nummer'Wide_Wide_Image);
         return True;
         
      else
         return False;
      end if;
      
   end UnbelegterGrund;
   
   
   
   function StadtbelegungGrund
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return StadtRecords.SpeziesStadtnummerRecord
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "LeseWeltkarte.StadtbelegungGrund: " & FehlermeldungssystemZusatzinformationen.Koordinaten (KoordinatenExtern => KoordinatenExtern));
            return StadtKonstanten.LeerStadt;
            
         when others =>
            null;
      end case;
      
      return Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Stadtbelegung;
      
   end StadtbelegungGrund;
     
   
      
   function BestimmteStadtBelegtGrund
     (StadtSpeziesNummerExtern : in StadtRecords.SpeziesStadtnummerRecord;
      KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return Boolean
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "LeseWeltkarte.BestimmteStadtBelegtGrund: " & FehlermeldungssystemZusatzinformationen.Koordinaten (KoordinatenExtern => KoordinatenExtern));
            return False;
            
         when others =>
            null;
      end case;
     
      if
        Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Stadtbelegung.Spezies = StadtSpeziesNummerExtern.Spezies
        and
          Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Stadtbelegung.Nummer = StadtSpeziesNummerExtern.Nummer
      then
         return True;
         
      else
         return False;
      end if;
      
   end BestimmteStadtBelegtGrund;
   
   
   
   function SpeziesBelegtGrund
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return SpeziesDatentypen.Spezies_Enum
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "LeseWeltkarte.SpeziesBelegtGrund: " & FehlermeldungssystemZusatzinformationen.Koordinaten (KoordinatenExtern => KoordinatenExtern));
            return SpeziesDatentypen.Leer_Spezies_Enum;
            
         when others =>
            null;
      end case;
      
      return Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Stadtbelegung.Spezies;
      
   end SpeziesBelegtGrund;
   
   
   
   function EinheitenbelegungGrund
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return EinheitenRecords.SpeziesEinheitnummerRecord
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "LeseWeltkarte.EinheitenbelegungGrund: " & FehlermeldungssystemZusatzinformationen.Koordinaten (KoordinatenExtern => KoordinatenExtern));
            return EinheitenKonstanten.LeerEinheit;
            
         when others =>
            return Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Einheit;
      end case;
      
   end EinheitenbelegungGrund;
   
   
   
   function GanzerEintrag
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldVorhandenRecord)
      return WeltkarteRecords.WeltkarteRecord
   is begin
      
      return Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte);
      
   end GanzerEintrag;

end LeseWeltkarte;
