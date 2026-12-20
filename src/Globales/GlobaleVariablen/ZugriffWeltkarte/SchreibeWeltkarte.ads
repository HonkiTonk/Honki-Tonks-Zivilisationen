with SpeziesDatentypen;
with KartenverbesserungDatentypen;
with KartenabmessungenRecord;
with EinheitenRecords;
with StadtRecords;
with WeltkarteRecords;
with KartenArrays;
with KartenrohstoffeDatentypen;
with KarteneffekteDatentypen;
with KartenbasisgrundDatentypen;
with KartenerweiterungenDatentypen;
with KartenRecords;

with Contracts;

package SchreibeWeltkarte is
   pragma Elaborate_Body;
   
   procedure Basisgrund
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      GrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure Zusatzgrundausrichtung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      AusrichtungExtern : in KartenerweiterungenDatentypen.Ausrichtung_Enum)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );

   procedure Gesamtzusatzgrund
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      GrundExtern : in KartenRecords.ZusatzgrundRecord)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure Gesamtgrund
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      GrundExtern : in KartenRecords.KartengrundRecord)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure Feldeffekt
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      FeldeffektExtern : in KarteneffekteDatentypen.Effekt_Kartenfeld_Vorhanden_Enum)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure AlleFeldeffekte
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      FeldeffekteExtern : in KartenArrays.FeldeffektArray)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure Sichtbar
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      SichtbarExtern : in Boolean)
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
               and
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure GesamteSichtbarkeit
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      SichtbarkeitExtern : in KartenArrays.SichtbarkeitArray)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure Flussausrichtung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      AusrichtungExtern : in KartenerweiterungenDatentypen.Ausrichtung_Enum)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure Gesamtfluss
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      FlussExtern : in KartenRecords.FlussRecord)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );

   procedure Rohstoff
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      RohstoffeExtern : in KartenrohstoffeDatentypen.Rohstoffe_Enum)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure Rohstoffe
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      RohstoffnummerExtern : in KartenrohstoffeDatentypen.Rohstoffanzahl_Enum;
      RohstoffExtern : in KartenrohstoffeDatentypen.Rohstoffe_Enum)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure AlleRohstoffe
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      RohstoffeExtern : in KartenArrays.RohstoffeArray)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );

   procedure Wegausrichtung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      AusrichtungExtern : in KartenerweiterungenDatentypen.Ausrichtung_Enum)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );

   procedure Gesamtweg
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      WegExtern : in KartenRecords.WegRecord)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );

   procedure Verbesserung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      VerbesserungExtern : in KartenverbesserungDatentypen.Verbesserungen_Enum)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure Verbesserungen
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      VerbesserungsnummerExtern : in KartenverbesserungDatentypen.Verbesserungenanzahl_Enum;
      VerbesserungExtern : in KartenverbesserungDatentypen.Verbesserungen_Enum)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure AlleVerbesserungen
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      VerbesserungenExtern : in KartenArrays.VerbesserungenArray)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );

   procedure BelegterGrund
     (KoordinatenExtern : KartenabmessungenRecord.KartenfeldNaturalRecord;
      BelegterGrundExtern : in StadtRecords.SpeziesStadtnummerRecord)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure EinheitSchreiben
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      EinheitSpeziesNummerExtern : in EinheitenRecords.SpeziesEinheitnummerRecord;
      EinheitentauschExtern : in Boolean)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure EinheitEntfernen
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      EinheitSpeziesNummerExtern : in EinheitenRecords.SpeziesEinheitnummerRecord)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   procedure GanzerEintrag
     (EintragExtern : in WeltkarteRecords.WeltkarteRecord;
      KoordinatenExtern : in KartenabmessungenRecord.KartenfeldVorhandenRecord)
     with
       Pre => (
                 Contracts.VorhandeneKoordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   pragma Inline (GanzerEintrag);
   
   procedure Standardeinstellungen;
   pragma Inline (Standardeinstellungen);
   
end SchreibeWeltkarte;
