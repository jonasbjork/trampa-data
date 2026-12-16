flowchart LR
    Kassa[Kassasystem i butikerna] --> Ekonomi[Ekonomisystem]
    Webb[Webbshop] --> Ekonomi
    Verkstad[Verkstadens Excelark] -.->|manuellt, ibland| Kassa
    Nyhet[Nyhetsbrevstjänst] -.->|ingen koppling| Webb
    Kassa -.->|export varje månad| Marknad[Marknadsavdelningens rapporter]
    Webb -.->|export varje månad| Marknad
