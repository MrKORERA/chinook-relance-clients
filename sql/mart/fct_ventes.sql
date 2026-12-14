-- fct_ventes : une ligne = un titre acheté dans une facture (grain = InvoiceLine)
SELECT
    il.InvoiceLineId              AS id_ligne_vente,
    il.InvoiceId                  AS id_facture,
    CAST(i.InvoiceDate AS DATE)   AS date_vente,
    i.CustomerId                  AS id_client,
    il.TrackId                    AS id_titre,
    il.Quantity                   AS quantite,
    il.UnitPrice                  AS prix_unitaire,
    il.Quantity * il.UnitPrice    AS montant
FROM raw.InvoiceLine AS il
JOIN raw.Invoice     AS i ON i.InvoiceId = il.InvoiceId