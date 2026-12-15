with SpeziesDatentypen;
with KartenRecords;
with KartenzusatzgrundDatentypen;
with KartenverbesserungDatentypen;
with StadtRecords;
with EinheitenRecords;
with WeltkarteRecords;
with StadtKonstanten;
with StadtDatentypen;
with KartenArrays;
with KartenrohstoffeDatentypen;
with KarteneffekteDatentypen;
with KartenbasisgrundDatentypen;
with KartenerweiterungenDatentypen;

with LeseGrenzen;
with LeseSpeziesbelegung;

with Contracts;

package LeseWeltkarte is
   pragma Elaborate_Body;
   use type SpeziesDatentypen.Spieler_Enum;
   use type SpeziesDatentypen.Spezies_Enum;
   use type StadtDatentypen.StädtebereichBasis;
   
   function Basisgrund
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return KartenbasisgrundDatentypen.Basisgrund_Enum
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );

   function Zusatzgrundart
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return KartenzusatzgrundDatentypen.Zusatzgrundart_Enum
     with
       Pre => (
                Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );

   function Gesamtzusatzgrund
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return KartenRecords.ZusatzgrundRecord
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   function Gesamtgrund
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return KartenRecords.KartengrundRecord
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   function Effekt
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      WelcherEffektExtern : in KarteneffekteDatentypen.Effekt_Kartenfeld_Vorhanden_Enum)
      return Boolean
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   function Feldeffekte
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return KartenArrays.FeldeffektArray
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   function Sichtbar
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return Boolean
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   function GesamteSichtbarkeit
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return KartenRecords.SichtbarkeitArray
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );

   function Flussart
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return KartenerweiterungenDatentypen.Flussart_Enum
     with
       Pre => (
                Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   function Gesamtfluss
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return KartenRecords.FlussRecord
     with
       Pre => (
                Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );

   function Wegart
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return KartenerweiterungenDatentypen.Wegart_Enum
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   function Gesamtweg
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return KartenRecords.WegRecord
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );

   function Verbesserung
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return KartenverbesserungDatentypen.Verbesserungen_Enum
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   function Verbesserungen
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      VerbesserungExtern : in KartenverbesserungDatentypen.Verbesserungenanzahl_Enum)
      return KartenverbesserungDatentypen.Verbesserungen_Enum
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   function AlleVerbesserungen
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return KartenArrays.VerbesserungenArray
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );

   function Rohstoff
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return KartenrohstoffeDatentypen.Rohstoffe_Enum
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   function Rohstoffe
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord;
      RohstoffnummerExtern : in KartenrohstoffeDatentypen.Rohstoffanzahl_Enum)
      return KartenrohstoffeDatentypen.Rohstoffe_Enum
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   function AlleRohstoffe
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return KartenArrays.RohstoffeArray
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );

   function BelegterGrund
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return Boolean
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
               and
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   function UnbelegterGrund
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return Boolean
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   function StadtbelegungGrund
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return StadtRecords.SpeziesStadtnummerRecord
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              ),
         
       Post => (
                  if StadtbelegungGrund'Result.Spezies /= SpeziesDatentypen.Leer_Spezies_Enum then
                    (StadtbelegungGrund'Result.Nummer <= LeseGrenzen.Städtegrenzen (StadtbelegungGrund'Result.Spezies)
                     and
                       LeseSpeziesbelegung.Belegung (SpeziesExtern => StadtbelegungGrund'Result.Spezies) /= SpeziesDatentypen.Leer_Spieler_Enum)
               );
   
   function BestimmteStadtBelegtGrund
     (StadtSpeziesNummerExtern : in StadtRecords.SpeziesStadtnummerRecord;
      KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return Boolean
     with
       Pre => (
                 StadtSpeziesNummerExtern.Nummer in StadtKonstanten.AnfangNummer .. LeseGrenzen.Städtegrenzen (SpeziesExtern => StadtSpeziesNummerExtern.Spezies)
               and
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => StadtSpeziesNummerExtern.Spezies) /= SpeziesDatentypen.Leer_Spieler_Enum
               and
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   function SpeziesBelegtGrund
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return SpeziesDatentypen.Spezies_Enum
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   function EinheitenbelegungGrund
     (KoordinatenExtern : in KartenRecords.KartenfeldNaturalRecord)
      return EinheitenRecords.SpeziesEinheitnummerRecord
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
      
   function GanzerEintrag
     (KoordinatenExtern : in KartenRecords.KartenfeldVorhandenRecord)
      return WeltkarteRecords.WeltkarteRecord
     with
       Pre => (
                 Contracts.VorhandeneKoordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   pragma Inline (GanzerEintrag);

end LeseWeltkarte;
