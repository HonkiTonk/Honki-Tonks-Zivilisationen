with KartenRecords;
with AufgabenDatentypen;
with KartenabmessungenRecord;

private with KartenerweiterungenDatentypen;

with Contracts;

package WegeplatzierungssystemLogik is
   pragma Elaborate_Body;
   
   procedure Wegentfernung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
     with
       Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);

   procedure Wegplatzierung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      WegartExtern : in AufgabenDatentypen.Einheitenbefehle_Wege_Enum)
     with
       Pre => (Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True);
   
private
   
   EntfernungsanpassungWeg : KartenerweiterungenDatentypen.Wegart_Enum;
   
   KeinGebiet : constant Natural := 0;
   GebietOben : constant Positive := 1;
   GebietRechts : constant Positive := 2;
   GebietUnten : constant Positive := 4;
   GebietLinks : constant Positive := 8;
   
   Wegumgebung : Natural;
   
   WelcherWeg : KartenRecords.WegRecord;
   
   Entfernungskartenwert : KartenabmessungenRecord.KartenfeldNaturalRecord;
   KartenWert : KartenabmessungenRecord.KartenfeldNaturalRecord;
   
   type WegAufgabeArray is array (KartenerweiterungenDatentypen.Wegart_Vorhanden_Enum'Range) of AufgabenDatentypen.Einheitenbefehle_Wege_Enum;
   WegAufgabe : constant WegAufgabeArray := (
                                             KartenerweiterungenDatentypen.Straße_Enum  => AufgabenDatentypen.Straße_Bauen_Enum,
                                             KartenerweiterungenDatentypen.Schiene_Enum => AufgabenDatentypen.Schiene_Bauen_Enum,
                                             KartenerweiterungenDatentypen.Tunnel_Enum  => AufgabenDatentypen.Tunnel_Bauen_Enum
                                            );
   
   type AufgabeWegArray is array (AufgabenDatentypen.Einheitenbefehle_Wege_Enum'Range) of KartenerweiterungenDatentypen.Wegart_Vorhanden_Enum;
   AufgabeWeg : constant AufgabeWegArray := (
                                             AufgabenDatentypen.Straße_Bauen_Enum  => KartenerweiterungenDatentypen.Straße_Enum,
                                             AufgabenDatentypen.Schiene_Bauen_Enum => KartenerweiterungenDatentypen.Schiene_Enum,
                                             AufgabenDatentypen.Tunnel_Bauen_Enum  => KartenerweiterungenDatentypen.Tunnel_Enum
                                            );
   
   
      
   function BerechnungOben
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return Natural
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   function BerechnungRechts
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return Natural
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   function BerechnungUnten
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return Natural
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
   function BerechnungLinks
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return Natural
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   
end WegeplatzierungssystemLogik;
