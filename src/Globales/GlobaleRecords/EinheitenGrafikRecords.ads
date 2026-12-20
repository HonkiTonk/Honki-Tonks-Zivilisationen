with Ada.Strings.Wide_Wide_Unbounded; use Ada.Strings.Wide_Wide_Unbounded;

with EinheitenRecords;
with EinheitenDatentypen;
with SpeziesDatentypen;
with KartenabmessungenRecord;

package EinheitenGrafikRecords is
   pragma Preelaborate;
   
   type EinheitGrafikRecord is record
      
      SpeziesNummer : EinheitenRecords.SpeziesEinheitnummerRecord;
      
      ID : EinheitenDatentypen.EinheitenIDBasis;
      Koordinaten : KartenabmessungenRecord.KartenfeldNaturalRecord;
      
   end record;
   
   
   
   type SpeziesStadtnameGrafikRecord is record
      
      Spezies : SpeziesDatentypen.Spezies_Enum;
      
      Stadtname : Unbounded_Wide_Wide_String;
      
   end record;

end EinheitenGrafikRecords;
