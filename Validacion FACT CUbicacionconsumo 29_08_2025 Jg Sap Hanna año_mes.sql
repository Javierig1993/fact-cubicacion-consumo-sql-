WITH Movimientos AS (
    -- 🟢 Entregas con proyectos distintos a '930001648'
    SELECT 
        CASE WHEN IFNULL(T0."U_TipoDoc", '') = 'PM' THEN 'PM' 
             ELSE CASE WHEN IFNULL(T0."FolioPref", '') = '' THEN 'ND' ELSE T0."FolioPref" END 
        END AS Tipo,
        CASE WHEN IFNULL(T0."U_TipoDoc", '') = 'PM' THEN T0."DocNum" 
             ELSE CASE WHEN T0."FolioPref" = 'GE' AND IFNULL(T0."U_TipoDoc", '') <> 'PM' THEN T0."U_FE_FolioGuiaSII" 
                  ELSE CASE WHEN IFNULL(T0."FolioNum", '') = '' THEN T0."DocNum" ELSE T0."FolioNum" END 
             END 
        END AS Folio,
        T0."CardCode", 
        T0."CardName",
        NULL AS DocNum,                        
        T1."ItemCode", 
        T2."ItemName",
        SUM(T1."Quantity") AS Quantity,
        SUM(T1."LineTotal") AS LineTotal,
        T1."Project",
        T0."DocDate",
        T2."AvgPrice" AS Costo,
        SUM(T1."Quantity") * T2."AvgPrice" AS TCosto,
        T1."OcrCode2" AS WIP,
        T1."Price" AS PUnitario
    FROM "TECNOFAST"."ODLN" T0
    INNER JOIN "TECNOFAST"."DLN1" T1 ON T0."DocEntry" = T1."DocEntry"
    INNER JOIN "TECNOFAST"."OITM" T2 ON T1."ItemCode" = T2."ItemCode"
    INNER JOIN "TECNOFAST"."OWOR" T3 ON T1."Project" = T3."Project" AND T3."Status" <> 'C'
    WHERE T0."CANCELED" = 'N' AND T1."Project" <> '930001648'
    GROUP BY T0."U_TipoDoc", T0."FolioPref", T0."DocNum", T0."U_FE_FolioGuiaSII", T0."FolioNum",
             T0."CardCode", T0."CardName", T1."ItemCode", T2."ItemName", T1."Project", 
             T0."DocDate", T2."AvgPrice", T1."OcrCode2", T1."Price"

    UNION ALL

    -- 🟡 Entregas con proyecto '930001648'
    SELECT 
        CASE WHEN IFNULL(T0."U_TipoDoc", '') = 'PM' THEN 'PM' 
             ELSE CASE WHEN IFNULL(T0."FolioPref", '') = '' THEN 'ND' ELSE T0."FolioPref" END 
        END AS Tipo,
        CASE WHEN IFNULL(T0."U_TipoDoc", '') = 'PM' THEN T0."DocNum" 
             ELSE CASE WHEN T0."FolioPref" = 'GE' AND IFNULL(T0."U_TipoDoc", '') <> 'PM' THEN T0."U_FE_FolioGuiaSII" 
                  ELSE CASE WHEN IFNULL(T0."FolioNum", '') = '' THEN T0."DocNum" ELSE T0."FolioNum" END 
             END 
        END AS Folio,
        T0."CardCode", 
        T0."CardName",
        NULL AS DocNum,
        T1."ItemCode", 
        T2."ItemName",
        SUM(T1."Quantity") AS Quantity,
        SUM(T1."LineTotal") AS LineTotal,
        '930001695' AS Project,
        T0."DocDate",
        T2."AvgPrice" AS Costo,
        SUM(T1."Quantity") * T2."AvgPrice" AS TCosto,
        T1."OcrCode2" AS WIP,
        T1."Price" AS PUnitario
    FROM "TECNOFAST"."ODLN" T0
    INNER JOIN "TECNOFAST"."DLN1" T1 ON T0."DocEntry" = T1."DocEntry"
    INNER JOIN "TECNOFAST"."OITM" T2 ON T1."ItemCode" = T2."ItemCode"
    WHERE T0."CANCELED" = 'N' AND T1."Project" = '930001648'
    GROUP BY T0."U_TipoDoc", T0."FolioPref", T0."DocNum", T0."U_FE_FolioGuiaSII", T0."FolioNum",
             T0."CardCode", T0."CardName", T1."ItemCode", T2."ItemName",
             T0."DocDate", T2."AvgPrice", T1."OcrCode2", T1."Price"

    UNION ALL

    -- 🔴 Devoluciones con proyectos distintos a '930001648'
    SELECT 
        'DV' AS Tipo,
        T0."DocNum" AS Folio,
        T0."CardCode", 
        T0."CardName",
        NULL AS DocNum,
        T1."ItemCode", 
        T2."ItemName",
        SUM(T1."Quantity") * -1 AS Quantity,
        SUM(T1."LineTotal") * -1 AS LineTotal,
        T1."Project",
        T0."DocDate",
        T2."AvgPrice" * -1 AS Costo,
        SUM(T1."Quantity") * T2."AvgPrice" * -1 AS TCosto,
        T1."OcrCode2" AS WIP,
        T1."Price" * -1 AS PUnitario
    FROM "TECNOFAST"."ORDN" T0
    INNER JOIN "TECNOFAST"."RDN1" T1 ON T0."DocEntry" = T1."DocEntry"
    INNER JOIN "TECNOFAST"."OITM" T2 ON T1."ItemCode" = T2."ItemCode"
    INNER JOIN "TECNOFAST"."OWOR" T3 ON T1."Project" = T3."Project" AND T3."Status" <> 'C'
    WHERE T0."CANCELED" = 'N' AND T1."Project" <> '930001648'
    GROUP BY T0."DocNum", T0."CardCode", T0."CardName", T1."ItemCode", T2."ItemName",
             T1."Project", T0."DocDate", T2."AvgPrice", T1."OcrCode2", T1."Price"

    UNION ALL

    -- 🔵 Devoluciones con proyecto '930001648'
    SELECT 
        'DV' AS Tipo,
        T0."DocNum" AS Folio,
        T0."CardCode", 
        T0."CardName",
        NULL AS DocNum,
        T1."ItemCode", 
        T2."ItemName",
        SUM(T1."Quantity") * -1 AS Quantity,
        SUM(T1."LineTotal") * -1 AS LineTotal,
        '930001695' AS Project,
        T0."DocDate",
        T2."AvgPrice" * -1 AS Costo,
        SUM(T1."Quantity") * T2."AvgPrice" * -1 AS TCosto,
        T1."OcrCode2" AS WIP,
        T1."Price" * -1 AS PUnitario
    FROM "TECNOFAST"."ORDN" T0
    INNER JOIN "TECNOFAST"."RDN1" T1 ON T0."DocEntry" = T1."DocEntry"
    INNER JOIN "TECNOFAST"."OITM" T2 ON T1."ItemCode" = T2."ItemCode"
    WHERE T0."CANCELED" = 'N' AND T1."Project" = '930001648'
    GROUP BY T0."DocNum", T0."CardCode", T0."CardName", T1."ItemCode", T2."ItemName",
             T0."DocDate", T2."AvgPrice", T1."OcrCode2", T1."Price"
),

ConsumoServicio AS (
    -- 🟢 Servicios (positivos y negativos), incluyendo ajustes de proyecto
    SELECT 
        CASE WHEN IFNULL(T0."U_TipoDoc", '') = 'PM' THEN 'PM'
             ELSE CASE WHEN IFNULL(T0."FolioPref",'') = '' THEN 'ND' ELSE T0."FolioPref" END
        END AS Tipo,
        CASE WHEN IFNULL(T0."U_TipoDoc", '') = 'PM' THEN T0."DocNum"
             ELSE CASE WHEN T0."FolioPref" = 'GE' AND IFNULL(T0."U_TipoDoc", '') <> 'PM' THEN T0."U_FE_FolioGuiaSII"
                  ELSE CASE WHEN IFNULL(T0."FolioNum",'') = '' THEN T0."DocNum" ELSE T0."FolioNum" END
             END
        END AS Folio,
        T0."CardCode", 
        T0."CardName",
       	TO_NVARCHAR(T0."DocNum") || '-' || TO_NVARCHAR(T1."LineNum") AS "DocNum",
        IFNULL(T1."U_SerieTrans",'SERVICIO') AS ItemCode,
        T1."Dscription" AS ItemName,
        CASE WHEN T0."ObjType" = '15' THEN T1."U_CantServ" ELSE -T1."U_CantServ" END AS Quantity,
        CASE WHEN T0."ObjType" = '15' THEN T1."LineTotal" ELSE -T1."LineTotal" END AS LineTotal,
        CASE WHEN T1."Project" = '930001648' THEN '930001695' ELSE T1."Project" END AS Project,
        T0."DocDate",
        CASE WHEN T0."ObjType" = '15' THEN T1."U_PrecUnitServ" ELSE -T1."U_PrecUnitServ" END AS Costo,
        CASE WHEN T0."ObjType" = '15' THEN T1."U_CantServ" * T1."U_PrecUnitServ" ELSE -T1."U_CantServ" * T1."U_PrecUnitServ" END AS TCosto,
        T1."OcrCode2" AS WIP,
        NULL AS PUnitario
    FROM (
        SELECT "DocEntry", "U_TipoDoc", "FolioPref", "DocNum", "U_FE_FolioGuiaSII", "FolioNum", 
               "CardCode", "CardName", "DocDate", '15' AS "ObjType", "CANCELED"
        FROM "TECNOFAST"."ODLN"
        WHERE "DocType" = 'S'
        UNION ALL
        SELECT "DocEntry", "U_TipoDoc", "FolioPref", "DocNum", "U_FE_FolioGuiaSII", "FolioNum", 
               "CardCode", "CardName", "DocDate", '16' AS "ObjType", "CANCELED"
        FROM "TECNOFAST"."ORDN"
        WHERE "DocType" = 'S'
    ) T0
    INNER JOIN (
        SELECT "DocEntry", "LineNum", "Dscription", "U_CantServ", "LineTotal", "Project", 
               "U_PrecUnitServ", "OcrCode2", "U_SerieTrans"
        FROM "TECNOFAST"."DLN1"
        UNION ALL
        SELECT "DocEntry", "LineNum", "Dscription", "U_CantServ", "LineTotal", "Project", 
               "U_PrecUnitServ", "OcrCode2", "U_SerieTrans"
        FROM "TECNOFAST"."RDN1"
    ) T1 ON T0."DocEntry" = T1."DocEntry"
    WHERE T0."CANCELED" = 'N' AND IFNULL(T1."U_SerieTrans", '') = ''
)

-- 🔍 Consulta final de cuadraturas por monto/mes/año
SELECT 
    YEAR("DocDate") AS Anio,
    MONTH("DocDate") AS Mes,
    "Project",
    COUNT(DISTINCT "ItemCode") AS CantidadItems,
    SUM(Quantity) AS TotalCantidad,
    SUM(LineTotal) AS TotalMonto,
    SUM(TCosto) AS TotalCosto
FROM (
    SELECT * FROM Movimientos
    UNION ALL
    SELECT * FROM ConsumoServicio
) AS AllData
WHERE YEAR("DocDate") IN (2024)
  AND "Project" = '930023477'
GROUP BY YEAR("DocDate"), MONTH("DocDate"), "Project"
ORDER BY Anio, Mes, "Project";