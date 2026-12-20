with KartenabmessungenRecord;
with KartenzusatzgrundDatentypen;

private with KartenRecords;

with Contracts;

package ZusatzgrundplatzierungssystemLogik is
   pragma Elaborate_Body;

   procedure Zusatzgrundentfernung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
     with
       Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);

   procedure Zusatzgrundplatzierung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      ZusatzgrundExtern : in KartenzusatzgrundDatentypen.Zusatzgrundart_Vorhanden_Enum)
     with
       Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);

private

   AktuellerGrund : KartenzusatzgrundDatentypen.Zusatzgrundart_Enum;
   AnliegenderGrund : KartenzusatzgrundDatentypen.Zusatzgrundart_Enum;

   KeinGebiet : constant Natural := 0;
   GebietOben : constant Positive := 1;
   GebietRechts : constant Positive := 2;
   GebietUnten : constant Positive := 4;
   GebietLinks : constant Positive := 8;

   Grundumgebung : Natural;

   WelcherGrund : KartenRecords.ZusatzgrundRecord;

   Kartenwert : KartenabmessungenRecord.KartenfeldNaturalRecord;
   Entfernungskartenwert : KartenabmessungenRecord.KartenfeldNaturalRecord;

   type ErlaubteÜbergängeArray is array (KartenzusatzgrundDatentypen.Zusatzgrundart_Vorhanden_Enum'Range, KartenzusatzgrundDatentypen.Zusatzgrundart_Vorhanden_Enum) of Boolean;
   ErlaubteÜbergänge : constant ErlaubteÜbergängeArray := (
                                                               KartenzusatzgrundDatentypen.Wald_Enum =>
                                                                 (
                                                                  KartenzusatzgrundDatentypen.Wald_Enum      => True,
                                                                  KartenzusatzgrundDatentypen.Dschungel_Enum => True,
                                                                  KartenzusatzgrundDatentypen.Sumpf_Enum     => True,
                                                                  others                                     => False
                                                                 ),

                                                               KartenzusatzgrundDatentypen.Dschungel_Enum =>
                                                                 (
                                                                  KartenzusatzgrundDatentypen.Wald_Enum      => True,
                                                                  KartenzusatzgrundDatentypen.Dschungel_Enum => True,
                                                                  KartenzusatzgrundDatentypen.Sumpf_Enum     => True,
                                                                  others                                     => False
                                                                 ),

                                                               KartenzusatzgrundDatentypen.Sumpf_Enum =>
                                                                 (
                                                                  KartenzusatzgrundDatentypen.Wald_Enum      => True,
                                                                  KartenzusatzgrundDatentypen.Dschungel_Enum => True,
                                                                  KartenzusatzgrundDatentypen.Sumpf_Enum     => True,
                                                                  others                                     => False
                                                                 ),

                                                               KartenzusatzgrundDatentypen.Riffe_Enum =>
                                                                 (
                                                                  KartenzusatzgrundDatentypen.Riffe_Enum => True,
                                                                  others                                 => False
                                                                 ),

                                                               KartenzusatzgrundDatentypen.Korallen_Enum =>
                                                                 (
                                                                  KartenzusatzgrundDatentypen.Korallen_Enum  => True,
                                                                  KartenzusatzgrundDatentypen.Unterwald_Enum => True,
                                                                  others                                     => False
                                                                 ),

                                                               KartenzusatzgrundDatentypen.Unterwald_Enum =>
                                                                 (
                                                                  KartenzusatzgrundDatentypen.Korallen_Enum  => True,
                                                                  KartenzusatzgrundDatentypen.Unterwald_Enum => True,
                                                                  others                                     => False
                                                                 )
                                                              );



   protected Platzierung is

      procedure ErweitertePlatzierung
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
         ZusatzgrundExtern : in KartenzusatzgrundDatentypen.Zusatzgrundart_Vorhanden_Enum)
        with
          Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);

   private

      function BerechnungOben
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
         ZusatzgrundExtern : in KartenzusatzgrundDatentypen.Zusatzgrundart_Vorhanden_Enum)
         return Natural
        with
          Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);

      function BerechnungRechts
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
         ZusatzgrundExtern : in KartenzusatzgrundDatentypen.Zusatzgrundart_Vorhanden_Enum)
         return Natural
        with
          Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);

      function BerechnungUnten
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
         ZusatzgrundExtern : in KartenzusatzgrundDatentypen.Zusatzgrundart_Vorhanden_Enum)
         return Natural
        with
          Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);

      function BerechnungLinks
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
         ZusatzgrundExtern : in KartenzusatzgrundDatentypen.Zusatzgrundart_Vorhanden_Enum)
         return Natural
        with
          Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);

   end Platzierung;

end ZusatzgrundplatzierungssystemLogik;
