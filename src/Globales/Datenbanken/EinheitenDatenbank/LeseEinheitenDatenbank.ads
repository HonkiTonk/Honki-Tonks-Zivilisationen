with SpeziesDatentypen;
with EinheitenDatentypen;
with ForschungenDatentypen;
with ProduktionDatentypen;
with KampfDatentypen;
with KartenabmessungenRecord;
with StadtDatentypen;
with KarteneffekteDatentypen;

with Contracts;

package LeseEinheitenDatenbank is
   pragma Elaborate_Body;

   function Einheitenart
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in EinheitenDatentypen.EinheitenIDBasis)
      return EinheitenDatentypen.Einheitart_Enum;
   -- with
   --   Pre => (
   --             Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
   --         );
   
   function PreisGeld
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in EinheitenDatentypen.EinheitenIDBasis)
      return ProduktionDatentypen.Produktion
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function Produktionskosten
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in EinheitenDatentypen.EinheitenIDBasis)
      return ProduktionDatentypen.Produktion
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function PermanenteKosten
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in EinheitenDatentypen.EinheitenIDBasis;
      WelcheKostenExtern : in ProduktionDatentypen.Permanente_Kosten_Vorhanden_Enum)
      return ProduktionDatentypen.Stadtproduktion
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function Anforderungen
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in EinheitenDatentypen.EinheitenIDBasis)
      return ForschungenDatentypen.ForschungIDUnmöglich
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function GebäudeBenötigt
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in EinheitenDatentypen.EinheitenIDBasis;
      GebäudeExtern : in StadtDatentypen.GebäudeIDVorhanden)
      return Boolean
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );

   function Passierbarkeit
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in EinheitenDatentypen.EinheitenIDBasis;
      WelcheUmgebungExtern : in EinheitenDatentypen.Passierbarkeit_Enum)
      return Boolean
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
      
   function MaximaleLebenspunkte
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in EinheitenDatentypen.EinheitenIDBasis)
      return KampfDatentypen.LebenspunkteVorhanden
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function MaximaleBewegungspunkte
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in EinheitenDatentypen.EinheitenIDBasis)
      return EinheitenDatentypen.BewegungspunkteVorhanden
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function VerbesserungZu
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in EinheitenDatentypen.EinheitenIDBasis)
      return EinheitenDatentypen.EinheitenIDBasis
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );

   function Beförderungsgrenze
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in EinheitenDatentypen.EinheitenIDBasis)
      return KampfDatentypen.ErfahrungspunkteBasis
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function MaximalerRang
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in EinheitenDatentypen.EinheitenIDBasis)
      return KampfDatentypen.Rang
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function Reichweite
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in EinheitenDatentypen.EinheitenIDBasis)
      return KampfDatentypen.ReichweiteBasis
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function Angriff
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in EinheitenDatentypen.EinheitenIDBasis)
      return KampfDatentypen.KampfwerteEinheiten
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function Verteidigung
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in EinheitenDatentypen.EinheitenIDBasis)
      return KampfDatentypen.KampfwerteEinheiten
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );

   function KannTransportieren
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in EinheitenDatentypen.EinheitenIDBasis)
      return EinheitenDatentypen.Transport_Enum;
   -- Kann wegen LadenEinheitenLogik nicht verwendet werden.
   -- with
   --   Pre => (
   --            Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
   --          );
   
   function KannTransportiertWerden
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in EinheitenDatentypen.EinheitenIDBasis)
      return EinheitenDatentypen.Transport_Enum;
   -- Kann wegen LadenEinheitenLogik nicht verwendet werden.
   -- with
   --   Pre => (
   --             Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
   --          );
   
   function Transportkapazität
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in EinheitenDatentypen.EinheitenIDBasis)
      return EinheitenDatentypen.TransportplätzeBasis
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function Zusatzeffekt
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in EinheitenDatentypen.EinheitenIDBasis;
      EffektExtern : in KarteneffekteDatentypen.Effekt_Vorhanden_Enum)
      return Boolean
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
     
   function Effektreichweite
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in EinheitenDatentypen.EinheitenIDBasis;
      EffektExtern : in KarteneffekteDatentypen.Effekt_Vorhanden_Enum)
      return KartenabmessungenRecord.EffektbereichRecord
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );

end LeseEinheitenDatenbank;
