with SystemDatentypenHTSEB;

private with KartenDatentypen;
private with KartenRecords;
private with KartenrohstoffeDatentypen;
private with KartenzusatzgrundDatentypen;
private with KartenfluesseDatentypen;

private with LeseWeltkarteneinstellungen;

with Contracts;

package KartengeneratorOberrohstoffeLogik is
   pragma Elaborate_Body;

   procedure Rohstoffe
      (LadezeitbasisExtern : in SystemDatentypenHTSEB.LadezeitBasis)
     with
       Pre => (Contracts.Ladezeiten (LadezeitbasisExtern => LadezeitbasisExtern));

private
   use type KartenDatentypen.SenkrechteBasis;
   use type KartenDatentypen.WaagerechteBasis;

   RohstoffEinzigartig : Boolean;

   Rohstoff : KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum;

   VorhandenerFluss : KartenfluesseDatentypen.Fluss_Enum;

   VorhandenerGrund : KartenRecords.KartengrundRecord;

   -- Hier muss ein nicht vorhandener Zusatzgrund mitbeachtet werden.
   type ZusatzgrundRohstoffeArray is array (KartenzusatzgrundDatentypen.Zusatzgrund_Enum'First .. KartenzusatzgrundDatentypen.Zusatzgrund_Oberfläche_Enum'Last,
                                            KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum'Range) of Boolean;
   ZusatzgrundRohstoffe : constant ZusatzgrundRohstoffeArray := (
                                                                 KartenzusatzgrundDatentypen.Leer_Zusatzgrund_Enum =>
                                                                   (
                                                                    others => False
                                                                   ),

                                                                 KartenzusatzgrundDatentypen.Zusatzgrund_Wald_Enum'Range =>
                                                                   (
                                                                    others => True
                                                                   ),

                                                                 KartenzusatzgrundDatentypen.Zusatzgrund_Dschungel_Enum'Range =>
                                                                   (
                                                                    others => True
                                                                   ),

                                                                 KartenzusatzgrundDatentypen.Zusatzgrund_Sumpf_Enum'Range =>
                                                                   (
                                                                    others => True
                                                                   ),

                                                                 KartenzusatzgrundDatentypen.Riffe_Enum =>
                                                                   (
                                                                    others => True
                                                                   )
                                                                );

   type FlussRohstoffeArray is array (KartenfluesseDatentypen.Leer_Fluss_Enum .. KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Last, KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum'Range) of Boolean;
   FlussRohstoffe : constant FlussRohstoffeArray := (
                                                     KartenfluesseDatentypen.Leer_Fluss_Enum =>
                                                       (
                                                        others => False
                                                       ),

                                                     KartenfluesseDatentypen.Fluss_Oberfläche_Enum'Range =>
                                                       (
                                                        KartenrohstoffeDatentypen.Fische_Enum => True,
                                                        others                                => False
                                                       )
                                                    );

   procedure RohstoffMehrfach
     (KoordinatenExtern : in KartenRecords.KartenfeldVorhandenRecord)
     with
       Pre => (
                 KoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 KoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
              );

   procedure RohstoffEinmal
     (KoordinatenExtern : in KartenRecords.KartenfeldVorhandenRecord)
     with
       Pre => (
                 KoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 KoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
              );



   function RohstoffeVergleichen
     (KoordinatenExtern : in KartenRecords.KartenfeldVorhandenRecord;
      RohstoffExtern : in KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum)
      return Boolean
     with
       Pre => (
                 KoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 KoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
              );

end KartengeneratorOberrohstoffeLogik;
