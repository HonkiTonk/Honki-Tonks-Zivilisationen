private with SystemDatentypenHTSEB;

private with KartenDatentypen;
private with KartenKonstanten;
private with KartenabmessungenRecord;

package KartengeneratorFlussLogik is
   pragma Elaborate_Body;

   procedure Flüsse;

private
   
   SchleifenbereicheOberfläche : KartenabmessungenRecord.LandgrößenNaturalRecord;
   SchleifenbereicheUnterfläche : KartenabmessungenRecord.LandgrößenNaturalRecord;
   SchleifenbereicheKernfläche : KartenabmessungenRecord.LandgrößenNaturalRecord;
   
   -- Später vom Nutzer einstellbar machen. äöü
   type WahrscheinlichkeitFlussArray is array (KartenDatentypen.EbenePlanet'Range) of SystemDatentypenHTSEB.NullBisHundert;
   WahrscheinlichkeitFluss : constant WahrscheinlichkeitFlussArray := (
                                                                       KartenKonstanten.KernKonstante        => 30,
                                                                       KartenKonstanten.UnterflächeKonstante => 30,
                                                                       KartenKonstanten.OberflächeKonstante  => 30
                                                                      );
   
   procedure Oberfläche
     (LadezeitbasisExtern : in Float)
     with
       Pre => (
                 LadezeitbasisExtern > 0.00
               and
                 LadezeitbasisExtern <= 100.00
              );
   
   procedure Unterebene
     (LadezeitbasisExtern : in Float)
     with
       Pre => (
                 LadezeitbasisExtern > 0.00
               and
                 LadezeitbasisExtern <= 100.00
              );
   
   procedure Kernfläche
     (LadezeitbasisExtern : in Float)
     with
       Pre => (
                 LadezeitbasisExtern > 0.00
               and
                 LadezeitbasisExtern <= 100.00
              );

end KartengeneratorFlussLogik;
