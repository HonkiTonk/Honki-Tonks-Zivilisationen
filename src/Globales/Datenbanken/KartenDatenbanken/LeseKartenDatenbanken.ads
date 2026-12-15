with SpeziesDatentypen;
with EinheitenDatentypen;
with KartenzusatzgrundDatentypen;
with ProduktionDatentypen;
with KampfDatentypen;
with ZufallsgeneratorenDatentypenHTSEB;
with KartenerweiterungenDatentypen;
with KartenrohstoffeDatentypen;
with KartenbasisgrundDatentypen;

with Contracts;

package LeseKartenDatenbanken is
   pragma Elaborate_Body;

   function PassierbarkeitBasisgrund
     (GrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Enum;
      WelcheUmgebungExtern : in EinheitenDatentypen.Passierbarkeit_Enum)
      return Boolean;
   
   function BewertungBasisgrund
     (GrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return ZufallsgeneratorenDatentypenHTSEB.Bewertung_Enum
     with
       Pre => (
                 Contracts.SpeziesKI (SpeziesExtern => SpeziesExtern) = True
              );
   
   function BewertungZusatzgrund
     (GrundExtern : in KartenzusatzgrundDatentypen.Zusatzgrundart_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return ZufallsgeneratorenDatentypenHTSEB.Bewertung_Enum
     with
       Pre => (
                 Contracts.SpeziesKI (SpeziesExtern => SpeziesExtern) = True
              );
   
   function BewegungBasisgrund
     (GrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return EinheitenDatentypen.BewegungspunkteVorhanden
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
     
   function BewegungZusatzgrund
     (GrundExtern : in KartenzusatzgrundDatentypen.Zusatzgrundart_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return EinheitenDatentypen.BewegungspunkteVorhanden
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function BewertungFluss
     (FlussartExtern : in KartenerweiterungenDatentypen.Flussart_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return Boolean
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function BewertungRohstoff
     (RohstoffeExtern : in KartenrohstoffeDatentypen.Rohstoffe_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return Boolean
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function ProduktionBasisgrund
     (GrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      ProduktionsartExtern : in ProduktionDatentypen.Produktion_Enum)
      return ProduktionDatentypen.Einzelproduktion
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function ProduktionZusatzgrund
     (GrundExtern : in KartenzusatzgrundDatentypen.Zusatzgrundart_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      ProduktionsartExtern : in ProduktionDatentypen.Produktion_Enum)
      return ProduktionDatentypen.Einzelproduktion
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function ProduktionFluss
     (FlussartExtern : in KartenerweiterungenDatentypen.Flussart_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      ProduktionsartExtern : in ProduktionDatentypen.Produktion_Enum)
      return ProduktionDatentypen.Produktionsbonus
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function ProduktionRohstoffe
     (RohstoffeExtern : in KartenrohstoffeDatentypen.Rohstoffe_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      ProduktionsartExtern : in ProduktionDatentypen.Produktion_Enum)
      return ProduktionDatentypen.Produktionsbonus
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function KampfBasisgrund
     (GrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      KampfartExtern : in KampfDatentypen.Kampf_Enum)
      return KampfDatentypen.Kampfbonus
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function KampfZusatzgrund
     (GrundExtern : in KartenzusatzgrundDatentypen.Zusatzgrundart_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      KampfartExtern : in KampfDatentypen.Kampf_Enum)
      return KampfDatentypen.Kampfbonus
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function KampfFluss
     (FlussartExtern : in KartenerweiterungenDatentypen.Flussart_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      KampfartExtern : in KampfDatentypen.Kampf_Enum)
      return KampfDatentypen.Kampfbonus
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   
   function KampfRohstoff
     (RohstoffeExtern : in KartenrohstoffeDatentypen.Rohstoffe_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      KampfartExtern : in KampfDatentypen.Kampf_Enum)
      return KampfDatentypen.Kampfbonus
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );

end LeseKartenDatenbanken;
