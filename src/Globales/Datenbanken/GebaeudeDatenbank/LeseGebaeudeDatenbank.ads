with SpeziesDatentypen;
with KartenDatentypen;
with StadtDatentypen;
with KartenzusatzgrundDatentypen;
with ForschungenDatentypen;
with ProduktionDatentypen;
with KampfDatentypen;
with KartenverbesserungDatentypen;
with KartenerweiterungenDatentypen;
with KartenrohstoffeDatentypen;
with KartenbasisgrundDatentypen;

with Contracts;

package LeseGebaeudeDatenbank is
   pragma Elaborate_Body;

   function PreisGeld
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in StadtDatentypen.GebäudeIDBasis)
      return ProduktionDatentypen.Produktion
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function Produktionskosten
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in StadtDatentypen.GebäudeIDBasis)
      return ProduktionDatentypen.Produktion
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function PermanenteKosten
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in StadtDatentypen.GebäudeIDBasis;
      WelcheKostenExtern : in ProduktionDatentypen.Permanente_Kosten_Vorhanden_Enum)
      return ProduktionDatentypen.Stadtproduktion
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
      
   function Anforderungen
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in StadtDatentypen.GebäudeIDBasis)
      return ForschungenDatentypen.ForschungIDUnmöglich
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function Produktionsbonus
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in StadtDatentypen.GebäudeIDBasis;
      ProduktionsbonusExtern : in ProduktionDatentypen.Produktion_Enum)
      return ProduktionDatentypen.Feldproduktion
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
         
   function KampfBonus
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in StadtDatentypen.GebäudeIDBasis;
      KampfBonusExtern : in KampfDatentypen.Kampf_Enum)
      return KampfDatentypen.Kampfbonus
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
      
   function BasisgrundBenötigt
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in StadtDatentypen.GebäudeIDBasis;
      GrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum)
      return Boolean
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
      
   function ZusatzgrundBenötigt
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in StadtDatentypen.GebäudeIDBasis;
      GrundExtern : in KartenzusatzgrundDatentypen.Zusatzgrundart_Vorhanden_Enum)
      return Boolean
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
      
   function FlussBenötigt
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in StadtDatentypen.GebäudeIDBasis;
      FlussartExtern : in KartenerweiterungenDatentypen.Flussart_Vorhanden_Enum)
      return Boolean
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
      
   function RohstoffBenötigt
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in StadtDatentypen.GebäudeIDBasis;
      RohstoffeExtern : in KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum)
      return Boolean
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function VerbesserungBenötigt
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in StadtDatentypen.GebäudeIDBasis;
      VerbesserungExtern : in KartenverbesserungDatentypen.Verbesserungen_Vorhanden_Enum)
      return Boolean
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function WegBenötigt
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in StadtDatentypen.GebäudeIDBasis;
      WegartExtern : in KartenerweiterungenDatentypen.Wegart_Vorhanden_Enum)
      return Boolean
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function GebäudeBenötigt
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in StadtDatentypen.GebäudeIDBasis;
      WelchesGebäudeExtern : in StadtDatentypen.GebäudeIDVorhanden)
      return Boolean
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function FalscheEbene
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in StadtDatentypen.GebäudeIDBasis;
      EbeneExtern : in KartenDatentypen.EbeneVorhanden)
      return Boolean
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function GebäudeSpezielleEigenschaft
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in StadtDatentypen.GebäudeIDBasis)
      return StadtDatentypen.Gebäude_Spezielle_Eigenschaften_Enum
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );

end LeseGebaeudeDatenbank;
