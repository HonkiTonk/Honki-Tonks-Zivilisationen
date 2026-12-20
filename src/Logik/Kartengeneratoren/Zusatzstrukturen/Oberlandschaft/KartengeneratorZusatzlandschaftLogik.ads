private with SystemDatentypenHTSEB;
private with ZahlenRecordsHTSEB;

with KartenabmessungenRecord;
with KartenartDatentypen;

private with KartenzusatzgrundDatentypen;
private with KartenbasisgrundDatentypen;
private with KartenRecords;

with Contracts;

package KartengeneratorZusatzlandschaftLogik is
   pragma Elaborate_Body;

   procedure ZusatzgrundBestimmen
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldVorhandenRecord;
      TemperaturExtern : in KartenartDatentypen.Kartentemperatur_Enum)
     with
       Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => (KoordinatenExtern.Ebene, KoordinatenExtern.Senkrechte, KoordinatenExtern.Waagerechte)) = True);
     
private
      
   Basisgrund : KartenbasisgrundDatentypen.Basisgrund_Oberfläche_Enum;
   
   Zusatzgrund : KartenzusatzgrundDatentypen.Zusatzgrundart_Enum;
   
   GezogeneZahl : SystemDatentypenHTSEB.NullBisHundert;
   
   -- Brauche ich für denn Fall dass der Zusatzgrund für Wasserfelder erweitert werden soll.
   type Wasserumwandlung_Enum is (Leer_Enum, Riffe_Enum);
   Wasserzusatz : Wasserumwandlung_Enum;
   
   type WassergrundwahrscheinlichkeitenArray is array (Wasserumwandlung_Enum'Range) of ZahlenRecordsHTSEB.WahrscheinlichkeitsbereichRecord;
   Wassergrundwahrscheinlichkeiten : WassergrundwahrscheinlichkeitenArray := (
                                                                              Leer_Enum  => (SystemDatentypenHTSEB.NullBisHundert'First, 84),
                                                                              Riffe_Enum => (85, SystemDatentypenHTSEB.NullBisHundert'Last)
                                                                             );
   
   type WasserumwandlungArray is array (Riffe_Enum .. WassergrundwahrscheinlichkeitenArray'Last) of KartenzusatzgrundDatentypen.Zusatzgrundart_Oberfläche_Enum;
   Wasserumwandlung : constant WasserumwandlungArray := (
                                                         Riffe_Enum => KartenzusatzgrundDatentypen.Riffe_Enum
                                                        );
   
   type Landumwandlung_Enum is (Leer_Enum, Wald_Enum, Dschungel_Enum, Sumpf_Enum);
   Landzusatz : Landumwandlung_Enum;
   
   type LandgrundwahrscheinlichkeitenArray is array (KartenartDatentypen.Kartentemperatur_Enum, Landumwandlung_Enum'Range) of ZahlenRecordsHTSEB.WahrscheinlichkeitsbereichRecord;
   Landgrundwahrscheinlichkeiten : LandgrundwahrscheinlichkeitenArray := (
                                                                          KartenartDatentypen.Eiszeit_Enum =>
                                                                            (
                                                                             Leer_Enum      => (SystemDatentypenHTSEB.NullBisHundert'First, 24),
                                                                     
                                                                             Wald_Enum      => (25, 50),
                                                                             Dschungel_Enum => (51, 60),
                                                                             Sumpf_Enum     => (61, 76)
                                                                            ),
                                                                  
                                                                          KartenartDatentypen.Kalt_Enum =>
                                                                            (
                                                                             Leer_Enum      => (SystemDatentypenHTSEB.NullBisHundert'First, 24),
                                                                     
                                                                             Wald_Enum      => (25, 50),
                                                                             Dschungel_Enum => (51, 60),
                                                                             Sumpf_Enum     => (61, 76)
                                                                            ),
                                                                  
                                                                          KartenartDatentypen.Gemäßigt_Enum => 
                                                                            (
                                                                             Leer_Enum      => (SystemDatentypenHTSEB.NullBisHundert'First, 24),
                                                                     
                                                                             Wald_Enum      => (25, 50),
                                                                             Dschungel_Enum => (51, 60),
                                                                             Sumpf_Enum     => (61, 76)
                                                                            ),
                                                                  
                                                                          KartenartDatentypen.Heiß_Enum =>
                                                                            (
                                                                             Leer_Enum      => (SystemDatentypenHTSEB.NullBisHundert'First, 24),
                                                                     
                                                                             Wald_Enum      => (25, 50),
                                                                             Dschungel_Enum => (51, 60),
                                                                             Sumpf_Enum     => (61, 76)
                                                                            ),
                                                                  
                                                                          KartenartDatentypen.Warmzeit_Enum =>
                                                                            (
                                                                             Leer_Enum      => (SystemDatentypenHTSEB.NullBisHundert'First, 24),
                                                                     
                                                                             Wald_Enum      => (25, 50),
                                                                             Dschungel_Enum => (51, 60),
                                                                             Sumpf_Enum     => (61, 76)
                                                                            )
                                                                         );
   
   type LandumwandlungArray is array (Wald_Enum .. LandgrundwahrscheinlichkeitenArray'Last (2)) of KartenzusatzgrundDatentypen.Zusatzgrundart_Oberfläche_Enum;
   Landumwandlung : constant LandumwandlungArray := (
                                                     Wald_Enum      => KartenzusatzgrundDatentypen.Wald_Enum,
                                                     Dschungel_Enum => KartenzusatzgrundDatentypen.Dschungel_Enum,
                                                     Sumpf_Enum     => KartenzusatzgrundDatentypen.Sumpf_Enum
                                                    );
   
   
   
   function Wasserbestimmung
     return KartenzusatzgrundDatentypen.Zusatzgrundart_Enum;
   
   function Landbestimmung
     (TemperaturExtern : in KartenartDatentypen.Kartentemperatur_Enum;
      BasisgrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Oberfläche_Enum)
      return KartenzusatzgrundDatentypen.Zusatzgrundart_Enum;
   
   function Zusatzberechnungen
     (GesamtgrundExtern : in KartenRecords.KartengrundRecord)
      return KartenzusatzgrundDatentypen.Zusatzgrundart_Enum;
   
   function ZusatzberechnungWald
     (GesamtgrundExtern : in KartenRecords.KartengrundRecord)
      return KartenzusatzgrundDatentypen.Zusatzgrundart_Enum;
   
   function ZusatzberechnungDschungel
     (GesamtgrundExtern : in KartenRecords.KartengrundRecord)
      return KartenzusatzgrundDatentypen.Zusatzgrundart_Enum;
   
   function ZusatzberechnungSumpf
     (GesamtgrundExtern : in KartenRecords.KartengrundRecord)
      return KartenzusatzgrundDatentypen.Zusatzgrundart_Enum;

end KartengeneratorZusatzlandschaftLogik;
