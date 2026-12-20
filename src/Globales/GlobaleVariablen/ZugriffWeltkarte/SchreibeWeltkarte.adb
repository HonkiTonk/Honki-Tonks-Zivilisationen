with EinheitenDatentypen;
with EinheitenKonstanten;
with KartenKonstanten;
with Weltkarte;
with SpeziesKonstanten;
with KartenDatentypen;

with LeseWeltkarte;

with MeldungssystemHTSEB;
with FehlermeldungssystemZusatzinformationen;

package body SchreibeWeltkarte is
   
   procedure Basisgrund
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      GrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum)
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "SchreibeWeltkarte.Basisgrund: " & FehlermeldungssystemZusatzinformationen.Koordinaten (KoordinatenExtern => KoordinatenExtern));
            
         when others =>
            Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Basisgrund := GrundExtern;
      end case;
      
   end Basisgrund;
   
   
   
   procedure Zusatzgrundausrichtung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      AusrichtungExtern : in KartenerweiterungenDatentypen.Ausrichtung_Enum)
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "SchreibeWeltkarte.Zusatzgrundausrichtung: " & FehlermeldungssystemZusatzinformationen.Koordinaten (KoordinatenExtern => KoordinatenExtern));
            
         when others =>
            Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Zusatzgrund.Ausrichtung := AusrichtungExtern;
      end case;
      
   end Zusatzgrundausrichtung;
   
   

   procedure Gesamtzusatzgrund
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      GrundExtern : in KartenRecords.ZusatzgrundRecord)
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "SchreibeWeltkarte.Gesamtzusatzgrund: " & FehlermeldungssystemZusatzinformationen.Koordinaten (KoordinatenExtern => KoordinatenExtern));
            
         when others =>
            Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Zusatzgrund := GrundExtern;
      end case;
      
   end Gesamtzusatzgrund;
   
   
   
   procedure Gesamtgrund
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      GrundExtern : in KartenRecords.KartengrundRecord)
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "SchreibeWeltkarte.Gesamtgrund: " & FehlermeldungssystemZusatzinformationen.Koordinaten (KoordinatenExtern => KoordinatenExtern));
            
         when others =>
            Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Basisgrund := GrundExtern.Basisgrund;
           -- Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Zusatzgrund := GrundExtern.Zusatzgrund;
      end case;
      
   end Gesamtgrund;
   
   
   
   procedure Feldeffekt
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      FeldeffektExtern : in KarteneffekteDatentypen.Effekt_Kartenfeld_Vorhanden_Enum)
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "SchreibeWeltkarte.Feldeffekt: " & FehlermeldungssystemZusatzinformationen.Koordinaten (KoordinatenExtern => KoordinatenExtern));
            
         when others =>
            Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Effekte (FeldeffektExtern) := True;
      end case;
      
   end Feldeffekt;
   
   
   
   procedure AlleFeldeffekte
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      FeldeffekteExtern : in KartenArrays.FeldeffektArray)
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "SchreibeWeltkarte.AlleFeldeffekte: " & FehlermeldungssystemZusatzinformationen.Koordinaten (KoordinatenExtern => KoordinatenExtern));
            
         when others =>
            Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Effekte := FeldeffekteExtern;
      end case;
      
   end AlleFeldeffekte;
   
   
   
   procedure Sichtbar
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      SichtbarExtern : in Boolean)
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "SchreibeWeltkarte.Sichtbar: " & FehlermeldungssystemZusatzinformationen.Koordinaten (KoordinatenExtern => KoordinatenExtern));
            
         when others =>
            Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Sichtbar (SpeziesExtern) := SichtbarExtern;
      end case;
        
   end Sichtbar;
   
   
   
   procedure GesamteSichtbarkeit
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      SichtbarkeitExtern : in KartenArrays.SichtbarkeitArray)
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "SchreibeWeltkarte.GesamteSichtbarkeit: " & FehlermeldungssystemZusatzinformationen.Koordinaten (KoordinatenExtern => KoordinatenExtern));
            
         when others =>
            Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Sichtbar := SichtbarkeitExtern;
      end case;
      
   end GesamteSichtbarkeit;
   
   
   
   procedure Flussausrichtung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      AusrichtungExtern : in KartenerweiterungenDatentypen.Ausrichtung_Enum)
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "SchreibeWeltkarte.Flussausrichtung: " & FehlermeldungssystemZusatzinformationen.Koordinaten (KoordinatenExtern => KoordinatenExtern));
         
         when others =>
            Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Fluss.Ausrichtung := AusrichtungExtern;
      end case;
      
   end Flussausrichtung;



   procedure Gesamtfluss
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      FlussExtern : in KartenRecords.FlussRecord)
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "SchreibeWeltkarte.Gesamtfluss: " & FehlermeldungssystemZusatzinformationen.Koordinaten (KoordinatenExtern => KoordinatenExtern));
         
         when others =>
            Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Fluss := FlussExtern;
      end case;
      
   end Gesamtfluss;
   
   
   
   procedure Rohstoff
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      RohstoffeExtern : in KartenrohstoffeDatentypen.Rohstoffe_Enum)
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "SchreibeWeltkarte.Rohstoff: " & FehlermeldungssystemZusatzinformationen.Koordinaten (KoordinatenExtern => KoordinatenExtern));
            
         when others =>
            Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Rohstoffe (KartenrohstoffeDatentypen.Rohstoff_Eins_Enum) := RohstoffeExtern;
      end case;
      
   end Rohstoff;
   
   
   
   procedure Rohstoffe
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      RohstoffnummerExtern : in KartenrohstoffeDatentypen.Rohstoffanzahl_Enum;
      RohstoffExtern : in KartenrohstoffeDatentypen.Rohstoffe_Enum)
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "SchreibeWeltkarte.Rohstoffe: " & FehlermeldungssystemZusatzinformationen.Koordinaten (KoordinatenExtern => KoordinatenExtern));
            
         when others =>
            Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Rohstoffe (RohstoffnummerExtern) := RohstoffExtern;
      end case;
      
   end Rohstoffe;
   
   
   
   procedure AlleRohstoffe
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      RohstoffeExtern : in KartenArrays.RohstoffeArray)
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "SchreibeWeltkarte.AlleRohstoffe: " & FehlermeldungssystemZusatzinformationen.Koordinaten (KoordinatenExtern => KoordinatenExtern));
            
         when others =>
            Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Rohstoffe := RohstoffeExtern;
      end case;
      
   end AlleRohstoffe;
   
   
   
   procedure Wegausrichtung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      AusrichtungExtern : in KartenerweiterungenDatentypen.Ausrichtung_Enum)
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "SchreibeWeltkarte.Wegausrichtung: " & FehlermeldungssystemZusatzinformationen.Koordinaten (KoordinatenExtern => KoordinatenExtern));
         
         when others =>
            Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Weg.Ausrichtung := AusrichtungExtern;
      end case;
      
   end Wegausrichtung;



   procedure Gesamtweg
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      WegExtern : in KartenRecords.WegRecord)
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "SchreibeWeltkarte.Gesamtweg: " & FehlermeldungssystemZusatzinformationen.Koordinaten (KoordinatenExtern => KoordinatenExtern));
         
         when others =>
            Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Weg := WegExtern;
      end case;
      
   end Gesamtweg;
   
   
   
   procedure Verbesserung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      VerbesserungExtern : in KartenverbesserungDatentypen.Verbesserungen_Enum)
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "SchreibeWeltkarte.Verbesserung: " & FehlermeldungssystemZusatzinformationen.Koordinaten (KoordinatenExtern => KoordinatenExtern));
            
         when others =>
            Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Verbesserungen (KartenverbesserungDatentypen.Verbesserung_Eins_Enum) := VerbesserungExtern;
      end case;
      
   end Verbesserung;
   
   
   
   procedure Verbesserungen
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      VerbesserungsnummerExtern : in KartenverbesserungDatentypen.Verbesserungenanzahl_Enum;
      VerbesserungExtern : in KartenverbesserungDatentypen.Verbesserungen_Enum)
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "SchreibeWeltkarte.Verbesserungen: " & FehlermeldungssystemZusatzinformationen.Koordinaten (KoordinatenExtern => KoordinatenExtern));
            
         when others =>
            Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Verbesserungen (VerbesserungsnummerExtern) := VerbesserungExtern;
      end case;
      
   end Verbesserungen;
   
   
   
   procedure AlleVerbesserungen
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      VerbesserungenExtern : in KartenArrays.VerbesserungenArray)
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "SchreibeWeltkarte.AlleVerbesserungen: " & FehlermeldungssystemZusatzinformationen.Koordinaten (KoordinatenExtern => KoordinatenExtern));
            
         when others =>
            Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Verbesserungen := VerbesserungenExtern;
      end case;
      
   end AlleVerbesserungen;
   
   
   
   procedure BelegterGrund
     (KoordinatenExtern : KartenabmessungenRecord.KartenfeldNaturalRecord;
      BelegterGrundExtern : in StadtRecords.SpeziesStadtnummerRecord)
   is begin
      
      case
        KoordinatenExtern.Ebene
      is
         when KartenKonstanten.LeerEbene =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "SchreibeWeltkarte.BelegterGrund: " & FehlermeldungssystemZusatzinformationen.Koordinaten (KoordinatenExtern => KoordinatenExtern));
            
         when others =>
            Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Stadtbelegung := BelegterGrundExtern;
      end case;
      
   end BelegterGrund;
   
   
   
   procedure EinheitSchreiben
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      EinheitSpeziesNummerExtern : in EinheitenRecords.SpeziesEinheitnummerRecord;
      EinheitentauschExtern : in Boolean)
   is
      use type KartenDatentypen.EbeneBasis;
      use type EinheitenRecords.SpeziesEinheitnummerRecord;
   begin
            
      if
        KoordinatenExtern.Ebene = KartenKonstanten.LeerEbene
      then
         null;
         
      elsif
        LeseWeltkarte.EinheitenbelegungGrund (KoordinatenExtern => KoordinatenExtern) /= EinheitenKonstanten.LeerEinheit
        and
          EinheitentauschExtern = False
      then
         null;
         
      else
         Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Einheit := EinheitSpeziesNummerExtern;
      end if;
      
   end EinheitSchreiben;
   
   
   
   procedure EinheitEntfernen
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      EinheitSpeziesNummerExtern : in EinheitenRecords.SpeziesEinheitnummerRecord)
   is
      use type SpeziesDatentypen.Spezies_Enum;
      use type KartenDatentypen.EbeneBasis;
      use type EinheitenDatentypen.EinheitenbereichBasis;
      use type EinheitenRecords.SpeziesEinheitnummerRecord;
   begin
      
      if
        EinheitSpeziesNummerExtern.Spezies = SpeziesKonstanten.LeerSpezies
        or
          EinheitSpeziesNummerExtern.Nummer = EinheitenKonstanten.LeerNummer
          or
            KoordinatenExtern.Ebene = KartenKonstanten.LeerEbene
      then
         null;
         
      elsif
        LeseWeltkarte.EinheitenbelegungGrund (KoordinatenExtern => KoordinatenExtern) /= EinheitSpeziesNummerExtern
      then
         null;
         
      else
         Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte).Einheit := EinheitenKonstanten.LeerEinheit;
      end if;
      
   end EinheitEntfernen;
   
   
   
   procedure Standardeinstellungen
   is begin
      
      Weltkarte.Karte := (KartenDatentypen.EbeneLuft'Last  => (others => (others => WeltkarteRecords.LeerOrbitkarte)),
                          KartenDatentypen.EbeneLuft'First => (others => (others => WeltkarteRecords.LeerHimmelkarte)),
                          others                           => (others => (others => WeltkarteRecords.LeerWeltkarte)));
      
   end Standardeinstellungen;
   
   
   
   procedure GanzerEintrag
     (EintragExtern : in WeltkarteRecords.WeltkarteRecord;
      KoordinatenExtern : in KartenabmessungenRecord.KartenfeldVorhandenRecord)
   is begin
      
      Weltkarte.Karte (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte) := EintragExtern;
      
   end GanzerEintrag;
   
end SchreibeWeltkarte;
