private with KartenDatentypen;
private with KartenabmessungenRecord;

private with LeseWeltkarteneinstellungen;

package KartengeneratorKuesteLogik is
   pragma Elaborate_Body;

   procedure Küste;

private
   use type KartenDatentypen.SenkrechteBasis;
   use type KartenDatentypen.WaagerechteBasis;
   
   AktuelleEbene : KartenDatentypen.EbeneUnterflächeOberfläche;

   Ladezeitbasis : Float;
   
   KartenWert : KartenabmessungenRecord.KartenfeldNaturalRecord;
   
   Schleifenbereich : KartenabmessungenRecord.LandgrößenNaturalRecord;
   
   procedure GewässerFestlegen
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
     with
       Pre => (
                 KoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 KoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
              );
   
   procedure KüsteSchreiben
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
     with
       Pre => (
                 KoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 KoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
              );

end KartengeneratorKuesteLogik;
