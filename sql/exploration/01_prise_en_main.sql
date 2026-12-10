--- Mini exercice 
select
BillingCountry as pays, 
count(InvoiceId) as nombre_factures
from Invoice
group by BillingCountry
order by nombre_factures desc

--- GROUP BY : une ligne par client
SELECT CustomerId, MIN(InvoiceDate) AS date_premiere_facture
FROM Invoice
GROUP BY CustomerId
ORDER BY CustomerId
LIMIT 5;

--- Fonction de fenêtre : toutes les factures restent, avec la date de première facture de leur client
SELECT
    CustomerId,
    InvoiceId,
    InvoiceDate,
    MIN(InvoiceDate) OVER (PARTITION BY CustomerId) AS date_premiere_facture
FROM Invoice
ORDER BY CustomerId, InvoiceDate
LIMIT 15;