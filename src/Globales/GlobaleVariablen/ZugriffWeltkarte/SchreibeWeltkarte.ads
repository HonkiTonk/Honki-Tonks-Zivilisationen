with SpeziesDatentypen;
with KartenverbesserungDatentypen;
with KartenRecords;
with EinheitenRecords;
with StadtRecords;
with WeltkarteRecords;
with KartenArrays;
with KartenrohstoffeDatentypen;
with KarteneffekteDatentypen;
with KartenbasisgrundDatentypen;
with KartenerweiterungenDatentypen;

with Contracts;

package SchreibeWeltkarte is
   pragma Elaborate_Body;
   
   procedure Basisgrund
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      GrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure Zusatzgrundausrichtung
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      AusrichtungExtern : in KartenerweiterungenDatentypen.Ausrichtung_Enum)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );

   procedure Gesamtzusatzgrund
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      GrundExtern : in KartenRecords.ZusatzgrundRecord)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure Gesamtgrund
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      GrundExtern : in KartenRecords.KartengrundRecord)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure Feldeffekt
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      FeldeffektExtern : in KarteneffekteDatentypen.Effekt_Kartenfeld_Vorhanden_Enum)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure AlleFeldeffekte
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      FeldeffekteExtern : in KartenArrays.FeldeffektArray)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure Sichtbar
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      SichtbarExtern : in Boolean)
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
               and
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure GesamteSichtbarkeit
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      SichtbarkeitExtern : in KartenRecords.SichtbarkeitArray)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure Flussausrichtung
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      AusrichtungExtern : in KartenerweiterungenDatentypen.Ausrichtung_Enum)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure Gesamtfluss
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      FlussExtern : in KartenRecords.FlussRecord)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );

   procedure Rohstoff
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      RohstoffeExtern : in KartenrohstoffeDatentypen.Rohstoffe_Enum)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure Rohstoffe
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      RohstoffnummerExtern : in KartenrohstoffeDatentypen.Rohstoffanzahl_Enum;
      RohstoffExtern : in KartenrohstoffeDatentypen.Rohstoffe_Enum)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure AlleRohstoffe
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      RohstoffeExtern : in KartenArrays.RohstoffeArray)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );

   procedure Wegausrichtung
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      AusrichtungExtern : in KartenerweiterungenDatentypen.Ausrichtung_Enum)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );

   procedure Gesamtweg
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      WegExtern : in KartenRecords.WegRecord)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );

   procedure Verbesserung
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      VerbesserungExtern : in KartenverbesserungDatentypen.Verbesserungen_Enum)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure Verbesserungen
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      VerbesserungsnummerExtern : in KartenverbesserungDatentypen.Verbesserungenanzahl_Enum;
      VerbesserungExtern : in KartenverbesserungDatentypen.Verbesserungen_Enum)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure AlleVerbesserungen
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      VerbesserungenExtern : in KartenArrays.VerbesserungenArray)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );

   procedure BelegterGrund
     (KoordinatenExtern : KartenRecords.KartenfeldNaturalRecord;
      BelegterGrundExtern : in StadtRecords.SpeziesStadtnummerRecord)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure EinheitSchreiben
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      EinheitSpeziesNummerExtern : in EinheitenRecords.SpeziesEinheitnummerRecord;
      EinheitentauschExtern : in Boolean)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure EinheitEntfernen
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      EinheitSpeziesNummerExtern : in EinheitenRecords.SpeziesEinheitnummerRecord)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure GanzerEintrag
     (EintragExtern : in WeltkarteRecords.WeltkarteRecord;
      KoordinatenExtern : in KartenRecords.KartenfeldVorhandenRecord)
     with
       Pre => (
                 Contracts.VorhandeneKoordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   pragma Inline (GanzerEintrag);
   
   procedure Standardeinstellungen;
   pragma Inline (Standardeinstellungen);
   
end SchreibeWeltkarte;
