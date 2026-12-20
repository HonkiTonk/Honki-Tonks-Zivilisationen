with KartenDatentypen;
with SpeziesDatentypen;
with EinheitenDatentypen;
with KartenabmessungenRecord;
with EinheitenRecords;
with SystemDatentypen;

with LeseWeltkarteneinstellungen;
with LeseGrenzen;
with LeseSpeziesbelegung;

package EinheitSuchenLogik is
   pragma Elaborate_Body;
   use type KartenDatentypen.SenkrechteBasis;
   use type KartenDatentypen.WaagerechteBasis;
   use type SpeziesDatentypen.Spieler_Enum;
   use type EinheitenDatentypen.EinheitenbereichBasis;

   function KoordinatenEinheitMitSpeziesSuchen
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      TaskExtern : in SystemDatentypen.Task_Enum)
      return EinheitenDatentypen.EinheitenbereichBasis
     with
       Pre => (
                 KoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 KoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
               and
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => SpeziesExtern) /= SpeziesDatentypen.Leer_Spieler_Enum
              ),
                      
       Post => (
                  KoordinatenEinheitMitSpeziesSuchen'Result <= LeseGrenzen.Einheitengrenze (SpeziesExtern => SpeziesExtern)
               );

   function KoordinatenEinheitOhneSpeziesSuchen
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      TaskExtern : in SystemDatentypen.Task_Enum)
      return EinheitenRecords.SpeziesEinheitnummerRecord
     with
       Pre => (
                 KoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 KoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
              );

   function KoordinatenEinheitOhneSpezielleSpeziesSuchen
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      TaskExtern : in SystemDatentypen.Task_Enum)
      return EinheitenRecords.SpeziesEinheitnummerRecord
     with
       Pre => (
                 KoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 KoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
               and
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => SpeziesExtern) /= SpeziesDatentypen.Leer_Spieler_Enum
              );
   
   function TransporterladungSuchen
     (TransporterExtern : in EinheitenRecords.SpeziesEinheitnummerRecord;
      LadungsnummerExtern : in EinheitenDatentypen.EinheitenbereichBasis)
      return Boolean;
   
private
   
   Transporterkapazität : EinheitenDatentypen.TransportplätzeBasis;
   
   type TransporternummerArray is array (SystemDatentypen.Task_Enum'Range) of EinheitenDatentypen.EinheitenbereichBasis;
   Transporternummer : TransporternummerArray;
   
   type EinheitArray is array (SystemDatentypen.Task_Enum'Range) of EinheitenRecords.SpeziesEinheitnummerRecord;
   Einheit : EinheitArray;
   
   
   
   function TransporterverschachtelungDurchgehen
     (EinheitSpeziesNummerExtern : in EinheitenRecords.SpeziesEinheitnummerRecord;
      TaskExtern : in SystemDatentypen.Task_Enum)
      return EinheitenRecords.SpeziesEinheitnummerRecord
     with
       Pre => (
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => EinheitSpeziesNummerExtern.Spezies) /= SpeziesDatentypen.Leer_Spieler_Enum
              );
   
end EinheitSuchenLogik;
