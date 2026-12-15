package KartenzusatzgrundDatentypen is
   pragma Pure;
   
   -- Man könnte bei der Oberfläche Riffe mit einbauen, aber wie ist das dann Unterwasser? Sollte die da nicht auch vorhanden sein? äöü
   -- Einfach Riffe für beide Ebenen einbauen? Und dann sind die Riffe das Ende der Oberfläche und der Beginn der Unterfläche. äöü
   -- Übergänge Wald -> Dschungel, Dschungel -> Wald, Wald -> Sumpf, usw. einbauen? äöü
   type Zusatzgrundart_Enum is (
                                Leer_Zusatzgrundart_Enum,
                             
                                -- Orbit
                              
                                -- Himmel
                              
                                -- Oberfläche
                                Wald_Enum, Dschungel_Enum, Sumpf_Enum,
                             
                                -- Oder Riffe über dem Grund und dann sowas wie Unterwasserberge unter dem Grund? äöü
                                Riffe_Enum,
                             
                                -- Unterfläche
                                -- Dschungel dafür noch einbauen? äöü
                                Korallen_Enum, Unterwald_Enum
                              
                                -- Planetenkern
                             
                               );
   pragma Ordered (Zusatzgrundart_Enum);
   
   subtype Zusatzgrundart_Vorhanden_Enum is Zusatzgrundart_Enum range Zusatzgrundart_Enum'Succ (Zusatzgrundart_Enum'First) .. Zusatzgrundart_Enum'Last;
   
   subtype Zusatzgrundart_Oberfläche_Enum is Zusatzgrundart_Vorhanden_Enum range Wald_Enum .. Riffe_Enum;
   
   subtype Zusatzgrundart_Unterfläche_Enum is Zusatzgrundart_Vorhanden_Enum range Korallen_Enum .. Unterwald_Enum;

end KartenzusatzgrundDatentypen;
