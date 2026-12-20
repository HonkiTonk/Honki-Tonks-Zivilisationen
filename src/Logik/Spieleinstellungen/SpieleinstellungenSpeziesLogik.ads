private with SystemDatentypenHTSEB;

private with KartenDatentypen;
private with SpeziesDatentypen;
private with RueckgabeDatentypen;
private with KartenabmessungenRecord;

private with LeseWeltkarteneinstellungen;

package SpieleinstellungenSpeziesLogik is
   pragma Elaborate_Body;
   
   procedure StartwerteErmitteln;
   procedure SpeziesWählen;
   procedure SpeziesAutomatischBelegen;
   
   
   
   function EineSpeziesBelegt
     return Boolean;
   
private
   use type KartenDatentypen.SenkrechteBasis;
   use type KartenDatentypen.WaagerechteBasis;
      
   FreieFelder : KartenDatentypen.SenkrechteSichtweiteNatural;
   
   SpeziesAuswahl : RueckgabeDatentypen.Rückgabe_Werte_Enum;
   SpielerartAuswahl : RueckgabeDatentypen.Rückgabe_Werte_Enum;
   SpieleranzahlAuswahl : RueckgabeDatentypen.Rückgabe_Werte_Enum;
   
   SpeziesMenschSchnellstart : SpeziesDatentypen.Spezies_Vorhanden_Enum;
   SpeziesKISchnellstart : SpeziesDatentypen.Spezies_Vorhanden_Enum;
         
   LadezeitBasis : Float;
   
   GezogeneKoordinate : KartenabmessungenRecord.KartenfeldNaturalRecord;
   KartenWert : KartenabmessungenRecord.KartenfeldNaturalRecord;
   Zusatzkoordinate : KartenabmessungenRecord.KartenfeldNaturalRecord;
   Ebenen : KartenabmessungenRecord.KartenebenenVorhandenRecord;
      
   type KoordinatenArray is array (1 .. 2) of KartenabmessungenRecord.KartenfeldNaturalRecord;
   StartKoordinaten : KoordinatenArray;
   
   procedure BelegungÄndern
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum);

   procedure StartpunktFestlegen
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      StartkoordinateEinsExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      StartkoordinateZweiExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
     with
       Pre => (
                 StartkoordinateEinsExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 StartkoordinateEinsExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
               and
                 StartkoordinateZweiExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 StartkoordinateZweiExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
              );
   
   

   function StartpunktPrüfen
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      NotAusExtern : in SystemDatentypenHTSEB.Durchläufe100)
      return Boolean;
   
   function ZusatzfeldBestimmen
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      NotAusExtern : in SystemDatentypenHTSEB.Durchläufe100)
      return KartenabmessungenRecord.KartenfeldNaturalRecord
     with
       Pre => (
                 KoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 KoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
              ),
   
       Post => (
                  ZusatzfeldBestimmen'Result.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
                and
                  ZusatzfeldBestimmen'Result.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
               );

end SpieleinstellungenSpeziesLogik;
