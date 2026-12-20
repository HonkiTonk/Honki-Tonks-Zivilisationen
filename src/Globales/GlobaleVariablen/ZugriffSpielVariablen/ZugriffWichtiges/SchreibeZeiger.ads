with SpeziesDatentypen;
with KartenabmessungenRecord;
with KartenDatentypen;

with Contracts;

package SchreibeZeiger is
   pragma Elaborate_Body;

   procedure KoordinatenAktuell
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   pragma Inline (KoordinatenAktuell);
   
   procedure EbeneAktuell
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      EbeneExtern : in KartenDatentypen.EbeneVorhanden);
   pragma Inline (EbeneAktuell);

   procedure KoordinatenAlt
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              );
   pragma Inline (KoordinatenAlt);
   
   procedure EbeneAlt
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      EbeneExtern : in KartenDatentypen.EbeneVorhanden);
   pragma Inline (EbeneAlt);
   
   procedure Standardeinstellungen;
   pragma Inline (Standardeinstellungen);
   
   procedure GanzerEintrag
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      EintragExtern : in KartenabmessungenRecord.ZeigerRecord)
     with
       Pre => (
                 Contracts.Koordinatenprüfung (KoordinatenExtern => EintragExtern.KoordinatenAktuell) = True
               and
                 Contracts.Koordinatenprüfung (KoordinatenExtern => EintragExtern.KoordinatenAlt) = True
              );
   pragma Inline (GanzerEintrag);

end SchreibeZeiger;
