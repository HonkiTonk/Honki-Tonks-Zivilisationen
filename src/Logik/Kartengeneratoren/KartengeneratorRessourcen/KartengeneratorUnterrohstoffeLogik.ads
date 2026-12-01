with SystemDatentypenHTSEB;

private with KartenDatentypen;
private with KartenRecords;
private with KartenrohstoffeDatentypen;
private with KartenzusatzgrundDatentypen;
private with KartenfluesseDatentypen;

private with LeseWeltkarteneinstellungen;

package KartengeneratorUnterrohstoffeLogik is
   pragma Elaborate_Body;

   procedure Rohstoffe
      (LadezeitbasisExtern : in SystemDatentypenHTSEB.LadezeitBasis);

private
   use type KartenDatentypen.SenkrechteBasis;
   use type KartenDatentypen.WaagerechteBasis;

   RohstoffEinzigartig : Boolean;

   Rohstoff : KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum;

   VorhandenerFluss : KartenfluesseDatentypen.Fluss_Enum;

   VorhandenerGrund : KartenRecords.KartengrundRecord;

   -- Hier muss ein nicht vorhandener Zusatzgrund mitbeachtet werden.
   type ZusatzgrundRohstoffeArray is array (KartenzusatzgrundDatentypen.Zusatzgrund_Unterfläche_Enum'Range, KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum'Range) of Boolean;
   ZusatzgrundRohstoffe : constant ZusatzgrundRohstoffeArray := (
                                                                 KartenzusatzgrundDatentypen.Zusatzgrund_Korallen_Enum'Range =>
                                                                   (
                                                                    others => True
                                                                   ),

                                                                 KartenzusatzgrundDatentypen.Zusatzgrund_Unterwald_Enum'Range =>
                                                                   (
                                                                    others => True
                                                                   )
                                                                );

   type FlussRohstoffeArray is array (KartenfluesseDatentypen.Fluss_Unterfläche_Enum'Range, KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum'Range) of Boolean;
   FlussRohstoffe : constant FlussRohstoffeArray := (KartenfluesseDatentypen.Fluss_Unterfläche_Enum'Range =>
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

end KartengeneratorUnterrohstoffeLogik;
