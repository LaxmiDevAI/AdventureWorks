ALTER TABLE adventureworks2022_person.person ADD CONSTRAINT pk_person_businessentityid PRIMARY KEY (businessentityid);

ALTER TABLE adventureworks2022_person.personphone ADD CONSTRAINT pk_personphone_businessentityid_phonenumber_phonenumbertypeid PRIMARY KEY (businessentityid, phonenumber, phonenumbertypeid);

ALTER TABLE adventureworks2022_person.phonenumbertype ADD CONSTRAINT pk_phonenumbertype_phonenumbertypeid PRIMARY KEY (phonenumbertypeid);

ALTER TABLE adventureworks2022_person.address ADD CONSTRAINT pk_address_addressid PRIMARY KEY (addressid);

ALTER TABLE adventureworks2022_person.stateprovince ADD CONSTRAINT pk_stateprovince_stateprovinceid PRIMARY KEY (stateprovinceid);

ALTER TABLE adventureworks2022_person.businessentityaddress ADD CONSTRAINT pk_businessentityaddress_businessentityid_addressid_addres_9acb PRIMARY KEY (businessentityid, addressid, addresstypeid);

ALTER TABLE adventureworks2022_person.countryregion ADD CONSTRAINT pk_countryregion_countryregioncode PRIMARY KEY (countryregioncode);

ALTER TABLE adventureworks2022_person.emailaddress ADD CONSTRAINT pk_emailaddress_businessentityid_emailaddressid PRIMARY KEY (businessentityid, emailaddressid);

ALTER TABLE adventureworks2022_humanresources.employee ADD CONSTRAINT pk_employee_businessentityid PRIMARY KEY (businessentityid);

ALTER TABLE adventureworks2022_humanresources.department ADD CONSTRAINT pk_department_departmentid PRIMARY KEY (departmentid);

ALTER TABLE adventureworks2022_humanresources.employeedepartmenthistory ADD CONSTRAINT pk_employeedepartmenthistory_businessentityid_startdate_de_667b PRIMARY KEY (businessentityid, startdate, departmentid, shiftid);

ALTER TABLE adventureworks2022_humanresources.shift ADD CONSTRAINT pk_shift_shiftid PRIMARY KEY (shiftid);

ALTER TABLE adventureworks2022_person.addresstype ADD CONSTRAINT pk_addresstype_addresstypeid PRIMARY KEY (addresstypeid);

ALTER TABLE adventureworks2022_sales.customer ADD CONSTRAINT pk_customer_customerid PRIMARY KEY (customerid);

ALTER TABLE adventureworks2022_humanresources.jobcandidate ADD CONSTRAINT pk_jobcandidate_jobcandidateid PRIMARY KEY (jobcandidateid);

ALTER TABLE adventureworks2022_production.product ADD CONSTRAINT pk_product_productid PRIMARY KEY (productid);

ALTER TABLE adventureworks2022_production.productdescription ADD CONSTRAINT pk_productdescription_productdescriptionid PRIMARY KEY (productdescriptionid);

ALTER TABLE adventureworks2022_production.productmodel ADD CONSTRAINT pk_productmodel_productmodelid PRIMARY KEY (productmodelid);

ALTER TABLE adventureworks2022_production.productmodelproductdescriptionculture ADD CONSTRAINT pk_productmodelproductdescriptionculture_productmodelid_pr_e3ee PRIMARY KEY (productmodelid, productdescriptionid, cultureid);

ALTER TABLE adventureworks2022_sales.salesterritory ADD CONSTRAINT pk_salesterritory_territoryid PRIMARY KEY (territoryid);

ALTER TABLE adventureworks2022_sales.salesperson ADD CONSTRAINT pk_salesperson_businessentityid PRIMARY KEY (businessentityid);

ALTER TABLE adventureworks2022_sales.salesorderheader ADD CONSTRAINT pk_salesorderheader_salesorderid PRIMARY KEY (salesorderid);

ALTER TABLE adventureworks2022_sales.store ADD CONSTRAINT pk_store_businessentityid PRIMARY KEY (businessentityid);

ALTER TABLE adventureworks2022_person.businessentitycontact ADD CONSTRAINT pk_businessentitycontact_businessentityid_personid_contact_cd21 PRIMARY KEY (businessentityid, personid, contacttypeid);

ALTER TABLE adventureworks2022_person.contacttype ADD CONSTRAINT pk_contacttype_contacttypeid PRIMARY KEY (contacttypeid);

ALTER TABLE adventureworks2022_purchasing.vendor ADD CONSTRAINT pk_vendor_businessentityid PRIMARY KEY (businessentityid);

ALTER TABLE adventureworks2022_dbo.awbuildversion ADD CONSTRAINT pk_awbuildversion_systeminformationid PRIMARY KEY (systeminformationid);

ALTER TABLE adventureworks2022_dbo.databaselog ADD CONSTRAINT pk_databaselog_databaselogid PRIMARY KEY (databaselogid);

ALTER TABLE adventureworks2022_dbo.errorlog ADD CONSTRAINT pk_errorlog_errorlogid PRIMARY KEY (errorlogid);

ALTER TABLE adventureworks2022_humanresources.employeepayhistory ADD CONSTRAINT pk_employeepayhistory_businessentityid_ratechangedate PRIMARY KEY (businessentityid, ratechangedate);

ALTER TABLE adventureworks2022_person.businessentity ADD CONSTRAINT pk_businessentity_businessentityid PRIMARY KEY (businessentityid);

ALTER TABLE adventureworks2022_person.password ADD CONSTRAINT pk_password_businessentityid PRIMARY KEY (businessentityid);

ALTER TABLE adventureworks2022_production.billofmaterials ADD CONSTRAINT pk_billofmaterials_billofmaterialsid PRIMARY KEY (billofmaterialsid);

ALTER TABLE adventureworks2022_production.culture ADD CONSTRAINT pk_culture_cultureid PRIMARY KEY (cultureid);

ALTER TABLE adventureworks2022_production.document ADD CONSTRAINT pk_document_documentnode PRIMARY KEY (documentnode);

ALTER TABLE adventureworks2022_production.document ADD UNIQUE (
    rowguid
  );

ALTER TABLE adventureworks2022_production.illustration ADD CONSTRAINT pk_illustration_illustrationid PRIMARY KEY (illustrationid);

ALTER TABLE adventureworks2022_production.location ADD CONSTRAINT pk_location_locationid PRIMARY KEY (locationid);

ALTER TABLE adventureworks2022_production.productcategory ADD CONSTRAINT pk_productcategory_productcategoryid PRIMARY KEY (productcategoryid);

ALTER TABLE adventureworks2022_production.productcosthistory ADD CONSTRAINT pk_productcosthistory_productid_startdate PRIMARY KEY (productid, startdate);

ALTER TABLE adventureworks2022_production.productdocument ADD CONSTRAINT pk_productdocument_productid_documentnode PRIMARY KEY (productid, documentnode);

ALTER TABLE adventureworks2022_production.productinventory ADD CONSTRAINT pk_productinventory_productid_locationid PRIMARY KEY (productid, locationid);

ALTER TABLE adventureworks2022_production.productlistpricehistory ADD CONSTRAINT pk_productlistpricehistory_productid_startdate PRIMARY KEY (productid, startdate);

ALTER TABLE adventureworks2022_production.productmodelillustration ADD CONSTRAINT pk_productmodelillustration_productmodelid_illustrationid PRIMARY KEY (productmodelid, illustrationid);

ALTER TABLE adventureworks2022_production.productphoto ADD CONSTRAINT pk_productphoto_productphotoid PRIMARY KEY (productphotoid);

ALTER TABLE adventureworks2022_production.productproductphoto ADD CONSTRAINT pk_productproductphoto_productid_productphotoid PRIMARY KEY (productid, productphotoid);

ALTER TABLE adventureworks2022_production.productreview ADD CONSTRAINT pk_productreview_productreviewid PRIMARY KEY (productreviewid);

ALTER TABLE adventureworks2022_production.productsubcategory ADD CONSTRAINT pk_productsubcategory_productsubcategoryid PRIMARY KEY (productsubcategoryid);

ALTER TABLE adventureworks2022_production.scrapreason ADD CONSTRAINT pk_scrapreason_scrapreasonid PRIMARY KEY (scrapreasonid);

ALTER TABLE adventureworks2022_production.transactionhistory ADD CONSTRAINT pk_transactionhistory_transactionid PRIMARY KEY (transactionid);

ALTER TABLE adventureworks2022_production.transactionhistoryarchive ADD CONSTRAINT pk_transactionhistoryarchive_transactionid PRIMARY KEY (transactionid);

ALTER TABLE adventureworks2022_production.unitmeasure ADD CONSTRAINT pk_unitmeasure_unitmeasurecode PRIMARY KEY (unitmeasurecode);

ALTER TABLE adventureworks2022_production.workorder ADD CONSTRAINT pk_workorder_workorderid PRIMARY KEY (workorderid);

ALTER TABLE adventureworks2022_production.workorderrouting ADD CONSTRAINT pk_workorderrouting_workorderid_productid_operationsequence PRIMARY KEY (workorderid, productid, operationsequence);

ALTER TABLE adventureworks2022_purchasing.productvendor ADD CONSTRAINT pk_productvendor_productid_businessentityid PRIMARY KEY (productid, businessentityid);

ALTER TABLE adventureworks2022_purchasing.purchaseorderdetail ADD CONSTRAINT pk_purchaseorderdetail_purchaseorderid_purchaseorderdetailid PRIMARY KEY (purchaseorderid, purchaseorderdetailid);

ALTER TABLE adventureworks2022_purchasing.purchaseorderheader ADD CONSTRAINT pk_purchaseorderheader_purchaseorderid PRIMARY KEY (purchaseorderid);

ALTER TABLE adventureworks2022_purchasing.shipmethod ADD CONSTRAINT pk_shipmethod_shipmethodid PRIMARY KEY (shipmethodid);

ALTER TABLE adventureworks2022_sales.countryregioncurrency ADD CONSTRAINT pk_countryregioncurrency_countryregioncode_currencycode PRIMARY KEY (countryregioncode, currencycode);

ALTER TABLE adventureworks2022_sales.creditcard ADD CONSTRAINT pk_creditcard_creditcardid PRIMARY KEY (creditcardid);

ALTER TABLE adventureworks2022_sales.currency ADD CONSTRAINT pk_currency_currencycode PRIMARY KEY (currencycode);

ALTER TABLE adventureworks2022_sales.currencyrate ADD CONSTRAINT pk_currencyrate_currencyrateid PRIMARY KEY (currencyrateid);

ALTER TABLE adventureworks2022_sales.personcreditcard ADD CONSTRAINT pk_personcreditcard_businessentityid_creditcardid PRIMARY KEY (businessentityid, creditcardid);

ALTER TABLE adventureworks2022_sales.salesorderdetail ADD CONSTRAINT pk_salesorderdetail_salesorderid_salesorderdetailid PRIMARY KEY (salesorderid, salesorderdetailid);

ALTER TABLE adventureworks2022_sales.salesorderheadersalesreason ADD CONSTRAINT pk_salesorderheadersalesreason_salesorderid_salesreasonid PRIMARY KEY (salesorderid, salesreasonid);

ALTER TABLE adventureworks2022_sales.salespersonquotahistory ADD CONSTRAINT pk_salespersonquotahistory_businessentityid_quotadate PRIMARY KEY (businessentityid, quotadate);

ALTER TABLE adventureworks2022_sales.salesreason ADD CONSTRAINT pk_salesreason_salesreasonid PRIMARY KEY (salesreasonid);

ALTER TABLE adventureworks2022_sales.salestaxrate ADD CONSTRAINT pk_salestaxrate_salestaxrateid PRIMARY KEY (salestaxrateid);

ALTER TABLE adventureworks2022_sales.salesterritoryhistory ADD CONSTRAINT pk_salesterritoryhistory_businessentityid_startdate_territoryid PRIMARY KEY (businessentityid, startdate, territoryid);

ALTER TABLE adventureworks2022_sales.shoppingcartitem ADD CONSTRAINT pk_shoppingcartitem_shoppingcartitemid PRIMARY KEY (shoppingcartitemid);

ALTER TABLE adventureworks2022_sales.specialoffer ADD CONSTRAINT pk_specialoffer_specialofferid PRIMARY KEY (specialofferid);

ALTER TABLE adventureworks2022_sales.specialofferproduct ADD CONSTRAINT pk_specialofferproduct_specialofferid_productid PRIMARY KEY (specialofferid, productid);

ALTER TABLE adventureworks2022_dbo.AWBuildVersion ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_dbo.ErrorLog ALTER COLUMN ErrorTime SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_humanresources.Department ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_humanresources.Employee ALTER COLUMN SalariedFlag SET DEFAULT 1;

ALTER TABLE adventureworks2022_humanresources.Employee ALTER COLUMN VacationHours SET DEFAULT 0;

ALTER TABLE adventureworks2022_humanresources.Employee ALTER COLUMN SickLeaveHours SET DEFAULT 0;

ALTER TABLE adventureworks2022_humanresources.Employee ALTER COLUMN CurrentFlag SET DEFAULT 1;

ALTER TABLE adventureworks2022_humanresources.Employee ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_humanresources.Employee ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_humanresources.EmployeeDepartmentHistory ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_humanresources.EmployeePayHistory ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_humanresources.JobCandidate ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_humanresources.Shift ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_person.Address ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_person.Address ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_person.AddressType ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_person.AddressType ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_person.BusinessEntity ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_person.BusinessEntity ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_person.BusinessEntityAddress ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_person.BusinessEntityAddress ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_person.BusinessEntityContact ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_person.BusinessEntityContact ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_person.ContactType ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_person.CountryRegion ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_person.EmailAddress ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_person.EmailAddress ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_person.Password ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_person.Password ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_person.Person ALTER COLUMN NameStyle SET DEFAULT 0;

ALTER TABLE adventureworks2022_person.Person ALTER COLUMN EmailPromotion SET DEFAULT 0;

ALTER TABLE adventureworks2022_person.Person ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_person.Person ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_person.PersonPhone ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_person.PhoneNumberType ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_person.StateProvince ALTER COLUMN IsOnlyStateProvinceFlag SET DEFAULT 1;

ALTER TABLE adventureworks2022_person.StateProvince ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_person.StateProvince ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.BillOfMaterials ALTER COLUMN StartDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.BillOfMaterials ALTER COLUMN PerAssemblyQty SET DEFAULT 1.00;

ALTER TABLE adventureworks2022_production.BillOfMaterials ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.Culture ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.Document ALTER COLUMN FolderFlag SET DEFAULT 0;

ALTER TABLE adventureworks2022_production.Document ALTER COLUMN ChangeNumber SET DEFAULT 0;

ALTER TABLE adventureworks2022_production.Document ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_production.Document ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.Illustration ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.Location ALTER COLUMN CostRate SET DEFAULT 0.00;

ALTER TABLE adventureworks2022_production.Location ALTER COLUMN Availability SET DEFAULT 0.00;

ALTER TABLE adventureworks2022_production.Location ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.Product ALTER COLUMN MakeFlag SET DEFAULT 1;

ALTER TABLE adventureworks2022_production.Product ALTER COLUMN FinishedGoodsFlag SET DEFAULT 1;

ALTER TABLE adventureworks2022_production.Product ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_production.Product ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.ProductCategory ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_production.ProductCategory ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.ProductCostHistory ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.ProductDescription ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_production.ProductDescription ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.ProductDocument ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.ProductInventory ALTER COLUMN Quantity SET DEFAULT 0;

ALTER TABLE adventureworks2022_production.ProductInventory ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_production.ProductInventory ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.ProductListPriceHistory ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.ProductModel ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_production.ProductModel ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.ProductModelIllustration ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.ProductModelProductDescriptionCulture ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.ProductPhoto ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.productproductphoto ALTER COLUMN "primary" SET DEFAULT 0;

ALTER TABLE adventureworks2022_production.ProductProductPhoto ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.ProductReview ALTER COLUMN ReviewDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.ProductReview ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.ProductSubcategory ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_production.ProductSubcategory ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.ScrapReason ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.TransactionHistory ALTER COLUMN ReferenceOrderLineID SET DEFAULT 0;

ALTER TABLE adventureworks2022_production.TransactionHistory ALTER COLUMN TransactionDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.TransactionHistory ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.TransactionHistoryArchive ALTER COLUMN ReferenceOrderLineID SET DEFAULT 0;

ALTER TABLE adventureworks2022_production.TransactionHistoryArchive ALTER COLUMN TransactionDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.TransactionHistoryArchive ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.UnitMeasure ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.WorkOrder ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_production.WorkOrderRouting ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_purchasing.ProductVendor ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_purchasing.PurchaseOrderDetail ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_purchasing.PurchaseOrderHeader ALTER COLUMN RevisionNumber SET DEFAULT 0;

ALTER TABLE adventureworks2022_purchasing.PurchaseOrderHeader ALTER COLUMN Status SET DEFAULT 1;

ALTER TABLE adventureworks2022_purchasing.PurchaseOrderHeader ALTER COLUMN OrderDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_purchasing.PurchaseOrderHeader ALTER COLUMN SubTotal SET DEFAULT 0.00;

ALTER TABLE adventureworks2022_purchasing.PurchaseOrderHeader ALTER COLUMN TaxAmt SET DEFAULT 0.00;

ALTER TABLE adventureworks2022_purchasing.PurchaseOrderHeader ALTER COLUMN Freight SET DEFAULT 0.00;

ALTER TABLE adventureworks2022_purchasing.PurchaseOrderHeader ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_purchasing.ShipMethod ALTER COLUMN ShipBase SET DEFAULT 0.00;

ALTER TABLE adventureworks2022_purchasing.ShipMethod ALTER COLUMN ShipRate SET DEFAULT 0.00;

ALTER TABLE adventureworks2022_purchasing.ShipMethod ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_purchasing.ShipMethod ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_purchasing.Vendor ALTER COLUMN PreferredVendorStatus SET DEFAULT 1;

ALTER TABLE adventureworks2022_purchasing.Vendor ALTER COLUMN ActiveFlag SET DEFAULT 1;

ALTER TABLE adventureworks2022_purchasing.Vendor ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_sales.CountryRegionCurrency ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_sales.CreditCard ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_sales.Currency ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_sales.CurrencyRate ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_sales.Customer ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_sales.Customer ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_sales.PersonCreditCard ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_sales.SalesOrderDetail ALTER COLUMN UnitPriceDiscount SET DEFAULT 0.0;

ALTER TABLE adventureworks2022_sales.SalesOrderDetail ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_sales.SalesOrderDetail ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_sales.SalesOrderHeader ALTER COLUMN RevisionNumber SET DEFAULT 0;

ALTER TABLE adventureworks2022_sales.SalesOrderHeader ALTER COLUMN OrderDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_sales.SalesOrderHeader ALTER COLUMN Status SET DEFAULT 1;

ALTER TABLE adventureworks2022_sales.SalesOrderHeader ALTER COLUMN OnlineOrderFlag SET DEFAULT 1;

ALTER TABLE adventureworks2022_sales.SalesOrderHeader ALTER COLUMN SubTotal SET DEFAULT 0.00;

ALTER TABLE adventureworks2022_sales.SalesOrderHeader ALTER COLUMN TaxAmt SET DEFAULT 0.00;

ALTER TABLE adventureworks2022_sales.SalesOrderHeader ALTER COLUMN Freight SET DEFAULT 0.00;

ALTER TABLE adventureworks2022_sales.SalesOrderHeader ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_sales.SalesOrderHeader ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_sales.SalesOrderHeaderSalesReason ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_sales.SalesPerson ALTER COLUMN Bonus SET DEFAULT 0.00;

ALTER TABLE adventureworks2022_sales.SalesPerson ALTER COLUMN CommissionPct SET DEFAULT 0.00;

ALTER TABLE adventureworks2022_sales.SalesPerson ALTER COLUMN SalesYTD SET DEFAULT 0.00;

ALTER TABLE adventureworks2022_sales.SalesPerson ALTER COLUMN SalesLastYear SET DEFAULT 0.00;

ALTER TABLE adventureworks2022_sales.SalesPerson ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_sales.SalesPerson ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_sales.SalesPersonQuotaHistory ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_sales.SalesPersonQuotaHistory ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_sales.SalesReason ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_sales.SalesTaxRate ALTER COLUMN TaxRate SET DEFAULT 0.00;

ALTER TABLE adventureworks2022_sales.SalesTaxRate ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_sales.SalesTaxRate ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_sales.SalesTerritory ALTER COLUMN SalesYTD SET DEFAULT 0.00;

ALTER TABLE adventureworks2022_sales.SalesTerritory ALTER COLUMN SalesLastYear SET DEFAULT 0.00;

ALTER TABLE adventureworks2022_sales.SalesTerritory ALTER COLUMN CostYTD SET DEFAULT 0.00;

ALTER TABLE adventureworks2022_sales.SalesTerritory ALTER COLUMN CostLastYear SET DEFAULT 0.00;

ALTER TABLE adventureworks2022_sales.SalesTerritory ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_sales.SalesTerritory ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_sales.SalesTerritoryHistory ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_sales.SalesTerritoryHistory ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_sales.ShoppingCartItem ALTER COLUMN Quantity SET DEFAULT 1;

ALTER TABLE adventureworks2022_sales.ShoppingCartItem ALTER COLUMN DateCreated SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_sales.ShoppingCartItem ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_sales.SpecialOffer ALTER COLUMN DiscountPct SET DEFAULT 0.00;

ALTER TABLE adventureworks2022_sales.SpecialOffer ALTER COLUMN MinQty SET DEFAULT 0;

ALTER TABLE adventureworks2022_sales.SpecialOffer ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_sales.SpecialOffer ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_sales.SpecialOfferProduct ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_sales.SpecialOfferProduct ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE adventureworks2022_sales.Store ALTER COLUMN rowguid SET DEFAULT gen_random_uuid();

ALTER TABLE adventureworks2022_sales.Store ALTER COLUMN ModifiedDate SET DEFAULT CURRENT_TIMESTAMP;

-- ============================================
-- DDL (tables, indexes, constraints)
-- ============================================
ALTER TABLE adventureworks2022_humanresources.employee ADD CONSTRAINT ck_employee_birthdate CHECK ((
    birthdate >= '1930-01-01'
    AND birthdate <= CURRENT_TIMESTAMP + INTERVAL '-18 YEAR'
  ));

ALTER TABLE adventureworks2022_humanresources.employee ADD CONSTRAINT ck_employee_gender CHECK ((
    UPPER(gender) = 'F' OR UPPER(gender) = 'M'
  ));

ALTER TABLE adventureworks2022_humanresources.employee ADD CONSTRAINT ck_employee_hiredate CHECK ((
    hiredate >= '1996-07-01' AND hiredate <= CURRENT_TIMESTAMP + INTERVAL '1 DAY'
  ));

ALTER TABLE adventureworks2022_humanresources.employee ADD CONSTRAINT ck_employee_maritalstatus CHECK ((
    UPPER(maritalstatus) = 'S' OR UPPER(maritalstatus) = 'M'
  ));

ALTER TABLE adventureworks2022_humanresources.employee ADD CONSTRAINT ck_employee_sickleavehours CHECK ((
    sickleavehours >= (
      0
    ) AND sickleavehours <= (
      120
    )
  ));

ALTER TABLE adventureworks2022_humanresources.employee ADD CONSTRAINT ck_employee_vacationhours CHECK ((
    vacationhours >= (
      -40
    ) AND vacationhours <= (
      240
    )
  ));

ALTER TABLE adventureworks2022_humanresources.employeedepartmenthistory ADD CONSTRAINT ck_employeedepartmenthistory_enddate CHECK ((
    enddate >= startdate OR enddate IS NULL
  ));

ALTER TABLE adventureworks2022_humanresources.employeepayhistory ADD CONSTRAINT ck_employeepayhistory_payfrequency CHECK ((
    payfrequency = (
      2
    ) OR payfrequency = (
      1
    )
  ));

ALTER TABLE adventureworks2022_humanresources.employeepayhistory ADD CONSTRAINT ck_employeepayhistory_rate CHECK ((
    rate >= (
      6.50
    ) AND rate <= (
      200.00
    )
  ));

ALTER TABLE adventureworks2022_person.person ADD CONSTRAINT ck_person_emailpromotion CHECK ((
    emailpromotion >= (
      0
    ) AND emailpromotion <= (
      2
    )
  ));

ALTER TABLE adventureworks2022_person.person ADD CONSTRAINT ck_person_persontype CHECK ((
    persontype IS NULL
    OR (
      UPPER(persontype) = 'GC'
      OR UPPER(persontype) = 'SP'
      OR UPPER(persontype) = 'EM'
      OR UPPER(persontype) = 'IN'
      OR UPPER(persontype) = 'VC'
      OR UPPER(persontype) = 'SC'
    )
  ));

ALTER TABLE adventureworks2022_production.billofmaterials ADD CONSTRAINT ck_billofmaterials_bomlevel CHECK ((
    productassemblyid IS NULL
    AND bomlevel = (
      0
    )
    AND perassemblyqty = (
      1.00
    )
    OR NOT productassemblyid IS NULL
    AND bomlevel >= (
      1
    )
  ));

ALTER TABLE adventureworks2022_production.billofmaterials ADD CONSTRAINT ck_billofmaterials_enddate CHECK ((
    enddate > startdate OR enddate IS NULL
  ));

ALTER TABLE adventureworks2022_production.billofmaterials ADD CONSTRAINT ck_billofmaterials_perassemblyqty CHECK ((
    perassemblyqty >= (
      1.00
    )
  ));

ALTER TABLE adventureworks2022_production.billofmaterials ADD CONSTRAINT ck_billofmaterials_productassemblyid CHECK ((
    productassemblyid <> componentid
  ));

ALTER TABLE adventureworks2022_production.document ADD CONSTRAINT ck_document_status CHECK ((
    status >= (
      1
    ) AND status <= (
      3
    )
  ));

ALTER TABLE adventureworks2022_production.location ADD CONSTRAINT ck_location_availability CHECK ((
    availability >= (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_production.location ADD CONSTRAINT ck_location_costrate CHECK ((
  costrate >= (
    0.00
  )
));

ALTER TABLE adventureworks2022_production.product ADD CONSTRAINT ck_product_class CHECK ((
    UPPER(class) = 'H'
    OR UPPER(class) = 'M'
    OR UPPER(class) = 'L'
    OR class IS NULL
  ));

ALTER TABLE adventureworks2022_production.product ADD CONSTRAINT ck_product_daystomanufacture CHECK ((
    daystomanufacture >= (
      0
    )
  ));

ALTER TABLE adventureworks2022_production.product ADD CONSTRAINT ck_product_listprice CHECK ((
    listprice >= (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_production.product ADD CONSTRAINT ck_product_productline CHECK ((
    UPPER(productline) = 'R'
    OR UPPER(productline) = 'M'
    OR UPPER(productline) = 'T'
    OR UPPER(productline) = 'S'
    OR productline IS NULL
  ));

ALTER TABLE adventureworks2022_production.product ADD CONSTRAINT ck_product_reorderpoint CHECK ((
    reorderpoint > (
      0
    )
  ));

ALTER TABLE adventureworks2022_production.product ADD CONSTRAINT ck_product_safetystocklevel CHECK ((
    safetystocklevel > (
      0
    )
  ));

ALTER TABLE adventureworks2022_production.product ADD CONSTRAINT ck_product_sellenddate CHECK ((
    sellenddate >= sellstartdate OR sellenddate IS NULL
  ));

ALTER TABLE adventureworks2022_production.product ADD CONSTRAINT ck_product_standardcost CHECK ((
    standardcost >= (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_production.product ADD CONSTRAINT ck_product_style CHECK ((
    UPPER(style) = 'U'
    OR UPPER(style) = 'M'
    OR UPPER(style) = 'W'
    OR style IS NULL
  ));

ALTER TABLE adventureworks2022_production.product ADD CONSTRAINT ck_product_weight CHECK ((
  weight > (
    0.00
  )
));

ALTER TABLE adventureworks2022_production.productcosthistory ADD CONSTRAINT ck_productcosthistory_enddate CHECK ((
    enddate >= startdate OR enddate IS NULL
  ));

ALTER TABLE adventureworks2022_production.productcosthistory ADD CONSTRAINT ck_productcosthistory_standardcost CHECK ((
    standardcost >= (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_production.productinventory ADD CONSTRAINT ck_productinventory_bin CHECK ((
    bin >= (
      0
    ) AND bin <= (
      100
    )
  ));

ALTER TABLE adventureworks2022_production.productinventory ADD CONSTRAINT ck_productinventory_shelf CHECK ((
    shelf SIMILAR TO '[A-Za-z]' OR shelf = 'N/A'
  ));

ALTER TABLE adventureworks2022_production.productlistpricehistory ADD CONSTRAINT ck_productlistpricehistory_enddate CHECK ((
    enddate >= startdate OR enddate IS NULL
  ));

ALTER TABLE adventureworks2022_production.productlistpricehistory ADD CONSTRAINT ck_productlistpricehistory_listprice CHECK ((
    listprice > (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_production.productreview ADD CONSTRAINT ck_productreview_rating CHECK ((
    rating >= (
      1
    ) AND rating <= (
      5
    )
  ));

ALTER TABLE adventureworks2022_production.transactionhistory ADD CONSTRAINT ck_transactionhistory_transactiontype CHECK ((
    UPPER(transactiontype) = 'P'
    OR UPPER(transactiontype) = 'S'
    OR UPPER(transactiontype) = 'W'
  ));

ALTER TABLE adventureworks2022_production.transactionhistoryarchive ADD CONSTRAINT ck_transactionhistoryarchive_transactiontype CHECK ((
    UPPER(transactiontype) = 'P'
    OR UPPER(transactiontype) = 'S'
    OR UPPER(transactiontype) = 'W'
  ));

ALTER TABLE adventureworks2022_production.workorder ADD CONSTRAINT ck_workorder_enddate CHECK ((
    enddate >= startdate OR enddate IS NULL
  ));

ALTER TABLE adventureworks2022_production.workorder ADD CONSTRAINT ck_workorder_orderqty CHECK ((
  orderqty > (
    0
  )
));

ALTER TABLE adventureworks2022_production.workorder ADD CONSTRAINT ck_workorder_scrappedqty CHECK ((
    scrappedqty >= (
      0
    )
  ));

ALTER TABLE adventureworks2022_production.workorderrouting ADD CONSTRAINT ck_workorderrouting_actualcost CHECK ((
    actualcost > (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_production.workorderrouting ADD CONSTRAINT ck_workorderrouting_actualenddate CHECK ((
    actualenddate >= actualstartdate
    OR actualenddate IS NULL
    OR actualstartdate IS NULL
  ));

ALTER TABLE adventureworks2022_production.workorderrouting ADD CONSTRAINT ck_workorderrouting_actualresourcehrs CHECK ((
    actualresourcehrs >= (
      0.0000
    )
  ));

ALTER TABLE adventureworks2022_production.workorderrouting ADD CONSTRAINT ck_workorderrouting_plannedcost CHECK ((
    plannedcost > (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_production.workorderrouting ADD CONSTRAINT ck_workorderrouting_scheduledenddate CHECK ((
    scheduledenddate >= scheduledstartdate
  ));

ALTER TABLE adventureworks2022_purchasing.productvendor ADD CONSTRAINT ck_productvendor_averageleadtime CHECK ((
    averageleadtime >= (
      1
    )
  ));

ALTER TABLE adventureworks2022_purchasing.productvendor ADD CONSTRAINT ck_productvendor_lastreceiptcost CHECK ((
    lastreceiptcost > (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_purchasing.productvendor ADD CONSTRAINT ck_productvendor_maxorderqty CHECK ((
    maxorderqty >= (
      1
    )
  ));

ALTER TABLE adventureworks2022_purchasing.productvendor ADD CONSTRAINT ck_productvendor_minorderqty CHECK ((
    minorderqty >= (
      1
    )
  ));

ALTER TABLE adventureworks2022_purchasing.productvendor ADD CONSTRAINT ck_productvendor_onorderqty CHECK ((
    onorderqty >= (
      0
    )
  ));

ALTER TABLE adventureworks2022_purchasing.productvendor ADD CONSTRAINT ck_productvendor_standardprice CHECK ((
    standardprice > (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_purchasing.purchaseorderdetail ADD CONSTRAINT ck_purchaseorderdetail_orderqty CHECK ((
    orderqty > (
      0
    )
  ));

ALTER TABLE adventureworks2022_purchasing.purchaseorderdetail ADD CONSTRAINT ck_purchaseorderdetail_receivedqty CHECK ((
    receivedqty >= (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_purchasing.purchaseorderdetail ADD CONSTRAINT ck_purchaseorderdetail_rejectedqty CHECK ((
    rejectedqty >= (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_purchasing.purchaseorderdetail ADD CONSTRAINT ck_purchaseorderdetail_unitprice CHECK ((
    unitprice >= (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_purchasing.purchaseorderheader ADD CONSTRAINT ck_purchaseorderheader_freight CHECK ((
    freight >= (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_purchasing.purchaseorderheader ADD CONSTRAINT ck_purchaseorderheader_shipdate CHECK ((
    shipdate >= orderdate OR shipdate IS NULL
  ));

ALTER TABLE adventureworks2022_purchasing.purchaseorderheader ADD CONSTRAINT ck_purchaseorderheader_status CHECK ((
    status >= (
      1
    ) AND status <= (
      4
    )
  ));

ALTER TABLE adventureworks2022_purchasing.purchaseorderheader ADD CONSTRAINT ck_purchaseorderheader_subtotal CHECK ((
    subtotal >= (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_purchasing.purchaseorderheader ADD CONSTRAINT ck_purchaseorderheader_taxamt CHECK ((
    taxamt >= (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_purchasing.shipmethod ADD CONSTRAINT ck_shipmethod_shipbase CHECK ((
    shipbase > (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_purchasing.shipmethod ADD CONSTRAINT ck_shipmethod_shiprate CHECK ((
    shiprate > (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_purchasing.vendor ADD CONSTRAINT ck_vendor_creditrating CHECK ((
    creditrating >= (
      1
    ) AND creditrating <= (
      5
    )
  ));

ALTER TABLE adventureworks2022_sales.salesorderdetail ADD CONSTRAINT ck_salesorderdetail_orderqty CHECK ((
    orderqty > (
      0
    )
  ));

ALTER TABLE adventureworks2022_sales.salesorderdetail ADD CONSTRAINT ck_salesorderdetail_unitprice CHECK ((
    unitprice >= (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_sales.salesorderdetail ADD CONSTRAINT ck_salesorderdetail_unitpricediscount CHECK ((
    unitpricediscount >= (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_sales.salesorderheader ADD CONSTRAINT ck_salesorderheader_duedate CHECK ((
    duedate >= orderdate
  ));

ALTER TABLE adventureworks2022_sales.salesorderheader ADD CONSTRAINT ck_salesorderheader_freight CHECK ((
    freight >= (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_sales.salesorderheader ADD CONSTRAINT ck_salesorderheader_shipdate CHECK ((
    shipdate >= orderdate OR shipdate IS NULL
  ));

ALTER TABLE adventureworks2022_sales.salesorderheader ADD CONSTRAINT ck_salesorderheader_status CHECK ((
    status >= (
      0
    ) AND status <= (
      8
    )
  ));

ALTER TABLE adventureworks2022_sales.salesorderheader ADD CONSTRAINT ck_salesorderheader_subtotal CHECK ((
    subtotal >= (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_sales.salesorderheader ADD CONSTRAINT ck_salesorderheader_taxamt CHECK ((
    taxamt >= (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_sales.salesperson ADD CONSTRAINT ck_salesperson_bonus CHECK ((
  bonus >= (
    0.00
  )
));

ALTER TABLE adventureworks2022_sales.salesperson ADD CONSTRAINT ck_salesperson_commissionpct CHECK ((
    commissionpct >= (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_sales.salesperson ADD CONSTRAINT ck_salesperson_saleslastyear CHECK ((
    saleslastyear >= (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_sales.salesperson ADD CONSTRAINT ck_salesperson_salesquota CHECK ((
    salesquota > (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_sales.salesperson ADD CONSTRAINT ck_salesperson_salesytd CHECK ((
    salesytd >= (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_sales.salespersonquotahistory ADD CONSTRAINT ck_salespersonquotahistory_salesquota CHECK ((
    salesquota > (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_sales.salestaxrate ADD CONSTRAINT ck_salestaxrate_taxtype CHECK ((
    taxtype >= (
      1
    ) AND taxtype <= (
      3
    )
  ));

ALTER TABLE adventureworks2022_sales.salesterritory ADD CONSTRAINT ck_salesterritory_costlastyear CHECK ((
    costlastyear >= (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_sales.salesterritory ADD CONSTRAINT ck_salesterritory_costytd CHECK ((
    costytd >= (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_sales.salesterritory ADD CONSTRAINT ck_salesterritory_saleslastyear CHECK ((
    saleslastyear >= (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_sales.salesterritory ADD CONSTRAINT ck_salesterritory_salesytd CHECK ((
    salesytd >= (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_sales.salesterritoryhistory ADD CONSTRAINT ck_salesterritoryhistory_enddate CHECK ((
    enddate >= startdate OR enddate IS NULL
  ));

ALTER TABLE adventureworks2022_sales.shoppingcartitem ADD CONSTRAINT ck_shoppingcartitem_quantity CHECK ((
    quantity >= (
      1
    )
  ));

ALTER TABLE adventureworks2022_sales.specialoffer ADD CONSTRAINT ck_specialoffer_discountpct CHECK ((
    discountpct >= (
      0.00
    )
  ));

ALTER TABLE adventureworks2022_sales.specialoffer ADD CONSTRAINT ck_specialoffer_enddate CHECK ((
  enddate >= startdate
));

ALTER TABLE adventureworks2022_sales.specialoffer ADD CONSTRAINT ck_specialoffer_maxqty CHECK ((
  maxqty >= (
    0
  )
));

ALTER TABLE adventureworks2022_sales.specialoffer ADD CONSTRAINT ck_specialoffer_minqty CHECK ((
  minqty >= (
    0
  )
));

CREATE UNIQUE INDEX billofmaterials_ak_billofmaterials_productassemblyid_compo_8296 ON adventureworks2022_production.billofmaterials(productassemblyid, componentid, startdate);

CREATE UNIQUE INDEX department_ak_department_name ON adventureworks2022_humanresources.department(name);

CREATE UNIQUE INDEX employee_ak_employee_loginid ON adventureworks2022_humanresources.employee(loginid);

CREATE UNIQUE INDEX employee_ak_employee_nationalidnumber ON adventureworks2022_humanresources.employee(nationalidnumber);

CREATE UNIQUE INDEX employee_ak_employee_rowguid ON adventureworks2022_humanresources.employee(rowguid);

CREATE INDEX employee_ix_employee_organizationlevel_organizationnode ON adventureworks2022_humanresources.employee(organizationlevel, organizationnode);

CREATE INDEX employee_ix_employee_organizationnode ON adventureworks2022_humanresources.employee(organizationnode);

CREATE INDEX employeedepartmenthistory_ix_employeedepartmenthistory_dep_ed08 ON adventureworks2022_humanresources.employeedepartmenthistory(departmentid);

CREATE INDEX employeedepartmenthistory_ix_employeedepartmenthistory_shiftid ON adventureworks2022_humanresources.employeedepartmenthistory(shiftid);

CREATE INDEX jobcandidate_ix_jobcandidate_businessentityid ON adventureworks2022_humanresources.jobcandidate(businessentityid);

CREATE UNIQUE INDEX shift_ak_shift_name ON adventureworks2022_humanresources.shift(name);

CREATE UNIQUE INDEX shift_ak_shift_starttime_endtime ON adventureworks2022_humanresources.shift(starttime, endtime);

CREATE UNIQUE INDEX address_ak_address_rowguid ON adventureworks2022_person.address(rowguid);

CREATE UNIQUE INDEX address_ix_address_addressline1_addressline2_city_statepro_e136 ON adventureworks2022_person.address(addressline1, addressline2, city, stateprovinceid, postalcode);

CREATE INDEX address_ix_address_stateprovinceid ON adventureworks2022_person.address(stateprovinceid);

CREATE UNIQUE INDEX addresstype_ak_addresstype_name ON adventureworks2022_person.addresstype(name);

CREATE UNIQUE INDEX addresstype_ak_addresstype_rowguid ON adventureworks2022_person.addresstype(rowguid);

CREATE UNIQUE INDEX businessentity_ak_businessentity_rowguid ON adventureworks2022_person.businessentity(rowguid);

CREATE UNIQUE INDEX businessentityaddress_ak_businessentityaddress_rowguid ON adventureworks2022_person.businessentityaddress(rowguid);

CREATE INDEX businessentityaddress_ix_businessentityaddress_addressid ON adventureworks2022_person.businessentityaddress(addressid);

CREATE INDEX businessentityaddress_ix_businessentityaddress_addresstypeid ON adventureworks2022_person.businessentityaddress(addresstypeid);

CREATE UNIQUE INDEX businessentitycontact_ak_businessentitycontact_rowguid ON adventureworks2022_person.businessentitycontact(rowguid);

CREATE INDEX businessentitycontact_ix_businessentitycontact_contacttypeid ON adventureworks2022_person.businessentitycontact(contacttypeid);

CREATE INDEX businessentitycontact_ix_businessentitycontact_personid ON adventureworks2022_person.businessentitycontact(personid);

CREATE UNIQUE INDEX contacttype_ak_contacttype_name ON adventureworks2022_person.contacttype(name);

CREATE UNIQUE INDEX countryregion_ak_countryregion_name ON adventureworks2022_person.countryregion(name);

CREATE INDEX emailaddress_ix_emailaddress_emailaddress ON adventureworks2022_person.emailaddress(emailaddress);

CREATE UNIQUE INDEX person_ak_person_rowguid ON adventureworks2022_person.person(rowguid);

CREATE INDEX person_ix_person_lastname_firstname_middlename ON adventureworks2022_person.person(lastname, firstname, middlename);

CREATE INDEX personphone_ix_personphone_phonenumber ON adventureworks2022_person.personphone(phonenumber);

CREATE UNIQUE INDEX stateprovince_ak_stateprovince_name ON adventureworks2022_person.stateprovince(name);

CREATE UNIQUE INDEX stateprovince_ak_stateprovince_rowguid ON adventureworks2022_person.stateprovince(rowguid);

CREATE UNIQUE INDEX stateprovince_ak_stateprovince_stateprovincecode_countryre_9589 ON adventureworks2022_person.stateprovince(stateprovincecode, countryregioncode);

CREATE INDEX billofmaterials_ix_billofmaterials_unitmeasurecode ON adventureworks2022_production.billofmaterials(unitmeasurecode);

CREATE UNIQUE INDEX culture_ak_culture_name ON adventureworks2022_production.culture(name);

CREATE UNIQUE INDEX document_ak_document_documentlevel_documentnode ON adventureworks2022_production.document(documentlevel, documentnode);

CREATE UNIQUE INDEX document_ak_document_rowguid ON adventureworks2022_production.document(rowguid);

CREATE INDEX document_ix_document_filename_revision ON adventureworks2022_production.document(filename, revision);

CREATE UNIQUE INDEX location_ak_location_name ON adventureworks2022_production.location(name);

CREATE UNIQUE INDEX product_ak_product_name ON adventureworks2022_production.product(name);

CREATE UNIQUE INDEX product_ak_product_productnumber ON adventureworks2022_production.product(productnumber);

CREATE UNIQUE INDEX product_ak_product_rowguid ON adventureworks2022_production.product(rowguid);

CREATE UNIQUE INDEX productcategory_ak_productcategory_name ON adventureworks2022_production.productcategory(name);

CREATE UNIQUE INDEX productcategory_ak_productcategory_rowguid ON adventureworks2022_production.productcategory(rowguid);

CREATE UNIQUE INDEX productdescription_ak_productdescription_rowguid ON adventureworks2022_production.productdescription(rowguid);

CREATE UNIQUE INDEX productmodel_ak_productmodel_name ON adventureworks2022_production.productmodel(name);

CREATE UNIQUE INDEX productmodel_ak_productmodel_rowguid ON adventureworks2022_production.productmodel(rowguid);

CREATE INDEX productreview_ix_productreview_productid_name ON adventureworks2022_production.productreview(productid, reviewername) INCLUDE (comments);

CREATE UNIQUE INDEX productsubcategory_ak_productsubcategory_name ON adventureworks2022_production.productsubcategory(name);

CREATE UNIQUE INDEX productsubcategory_ak_productsubcategory_rowguid ON adventureworks2022_production.productsubcategory(rowguid);

CREATE UNIQUE INDEX scrapreason_ak_scrapreason_name ON adventureworks2022_production.scrapreason(name);

CREATE INDEX transactionhistory_ix_transactionhistory_productid ON adventureworks2022_production.transactionhistory(productid);

CREATE INDEX transactionhistory_ix_transactionhistory_referenceorderid__4676 ON adventureworks2022_production.transactionhistory(referenceorderid, referenceorderlineid);

CREATE INDEX transactionhistoryarchive_ix_transactionhistoryarchive_pro_dc55 ON adventureworks2022_production.transactionhistoryarchive(productid);

CREATE INDEX transactionhistoryarchive_ix_transactionhistoryarchive_ref_5d52 ON adventureworks2022_production.transactionhistoryarchive(referenceorderid, referenceorderlineid);

CREATE UNIQUE INDEX unitmeasure_ak_unitmeasure_name ON adventureworks2022_production.unitmeasure(name);

CREATE INDEX workorder_ix_workorder_productid ON adventureworks2022_production.workorder(productid);

CREATE INDEX workorder_ix_workorder_scrapreasonid ON adventureworks2022_production.workorder(scrapreasonid);

CREATE INDEX workorderrouting_ix_workorderrouting_productid ON adventureworks2022_production.workorderrouting(productid);

CREATE INDEX productvendor_ix_productvendor_businessentityid ON adventureworks2022_purchasing.productvendor(businessentityid);

CREATE INDEX productvendor_ix_productvendor_unitmeasurecode ON adventureworks2022_purchasing.productvendor(unitmeasurecode);

CREATE INDEX purchaseorderdetail_ix_purchaseorderdetail_productid ON adventureworks2022_purchasing.purchaseorderdetail(productid);

CREATE INDEX purchaseorderheader_ix_purchaseorderheader_employeeid ON adventureworks2022_purchasing.purchaseorderheader(employeeid);

CREATE INDEX purchaseorderheader_ix_purchaseorderheader_vendorid ON adventureworks2022_purchasing.purchaseorderheader(vendorid);

CREATE UNIQUE INDEX shipmethod_ak_shipmethod_name ON adventureworks2022_purchasing.shipmethod(name);

CREATE UNIQUE INDEX shipmethod_ak_shipmethod_rowguid ON adventureworks2022_purchasing.shipmethod(rowguid);

CREATE UNIQUE INDEX vendor_ak_vendor_accountnumber ON adventureworks2022_purchasing.vendor(accountnumber);

CREATE INDEX countryregioncurrency_ix_countryregioncurrency_currencycode ON adventureworks2022_sales.countryregioncurrency(currencycode);

CREATE UNIQUE INDEX creditcard_ak_creditcard_cardnumber ON adventureworks2022_sales.creditcard(cardnumber);

CREATE UNIQUE INDEX currency_ak_currency_name ON adventureworks2022_sales.currency(name);

CREATE UNIQUE INDEX currencyrate_ak_currencyrate_currencyratedate_fromcurrency_9447 ON adventureworks2022_sales.currencyrate(currencyratedate, fromcurrencycode, tocurrencycode);

CREATE UNIQUE INDEX customer_ak_customer_accountnumber ON adventureworks2022_sales.customer(accountnumber);

CREATE UNIQUE INDEX customer_ak_customer_rowguid ON adventureworks2022_sales.customer(rowguid);

CREATE INDEX customer_ix_customer_territoryid ON adventureworks2022_sales.customer(territoryid);

CREATE UNIQUE INDEX salesorderdetail_ak_salesorderdetail_rowguid ON adventureworks2022_sales.salesorderdetail(rowguid);

CREATE INDEX salesorderdetail_ix_salesorderdetail_productid ON adventureworks2022_sales.salesorderdetail(productid);

CREATE UNIQUE INDEX salesorderheader_ak_salesorderheader_rowguid ON adventureworks2022_sales.salesorderheader(rowguid);

CREATE UNIQUE INDEX salesorderheader_ak_salesorderheader_salesordernumber ON adventureworks2022_sales.salesorderheader(salesordernumber);

CREATE INDEX salesorderheader_ix_salesorderheader_customerid ON adventureworks2022_sales.salesorderheader(customerid);

CREATE INDEX salesorderheader_ix_salesorderheader_salespersonid ON adventureworks2022_sales.salesorderheader(salespersonid);

CREATE UNIQUE INDEX salesperson_ak_salesperson_rowguid ON adventureworks2022_sales.salesperson(rowguid);

CREATE UNIQUE INDEX salespersonquotahistory_ak_salespersonquotahistory_rowguid ON adventureworks2022_sales.salespersonquotahistory(rowguid);

CREATE UNIQUE INDEX salestaxrate_ak_salestaxrate_rowguid ON adventureworks2022_sales.salestaxrate(rowguid);

CREATE UNIQUE INDEX salestaxrate_ak_salestaxrate_stateprovinceid_taxtype ON adventureworks2022_sales.salestaxrate(stateprovinceid, taxtype);

CREATE UNIQUE INDEX salesterritory_ak_salesterritory_name ON adventureworks2022_sales.salesterritory(name);

CREATE UNIQUE INDEX salesterritory_ak_salesterritory_rowguid ON adventureworks2022_sales.salesterritory(rowguid);

CREATE UNIQUE INDEX salesterritoryhistory_ak_salesterritoryhistory_rowguid ON adventureworks2022_sales.salesterritoryhistory(rowguid);

CREATE INDEX shoppingcartitem_ix_shoppingcartitem_shoppingcartid_productid ON adventureworks2022_sales.shoppingcartitem(shoppingcartid, productid);

CREATE UNIQUE INDEX specialoffer_ak_specialoffer_rowguid ON adventureworks2022_sales.specialoffer(rowguid);

CREATE UNIQUE INDEX specialofferproduct_ak_specialofferproduct_rowguid ON adventureworks2022_sales.specialofferproduct(rowguid);

CREATE INDEX specialofferproduct_ix_specialofferproduct_productid ON adventureworks2022_sales.specialofferproduct(productid);

CREATE UNIQUE INDEX store_ak_store_rowguid ON adventureworks2022_sales.store(rowguid);

CREATE INDEX store_ix_store_salespersonid ON adventureworks2022_sales.store(salespersonid);

-- === pass3_batch0_converted.sql ===
-- [ddl:transpiled]
CREATE VIEW adventureworks2022_humanresources.vemployee AS
SELECT
  e.businessentityid,
  p.title,
  p.firstname,
  p.middlename,
  p.lastname,
  p.suffix,
  e.jobtitle,
  pp.phonenumber,
  pnt.name AS phonenumbertype,
  ea.emailaddress,
  p.emailpromotion,
  a.addressline1,
  a.addressline2,
  a.city,
  sp.name AS stateprovincename,
  a.postalcode,
  cr.name AS countryregionname,
  p.additionalcontactinfo
FROM adventureworks2022_humanresources.employee AS e
INNER JOIN adventureworks2022_person.person AS p
  ON p.businessentityid = e.businessentityid
INNER JOIN adventureworks2022_person.businessentityaddress AS bea
  ON bea.businessentityid = e.businessentityid
INNER JOIN adventureworks2022_person.address AS a
  ON a.addressid = bea.addressid
INNER JOIN adventureworks2022_person.stateprovince AS sp
  ON sp.stateprovinceid = a.stateprovinceid
INNER JOIN adventureworks2022_person.countryregion AS cr
  ON cr.countryregioncode = sp.countryregioncode
LEFT OUTER JOIN adventureworks2022_person.personphone AS pp
  ON pp.BusinessEntityID = p.businessentityid
LEFT OUTER JOIN adventureworks2022_person.phonenumbertype AS pnt
  ON pp.phonenumbertypeid = pnt.phonenumbertypeid
LEFT OUTER JOIN adventureworks2022_person.emailaddress AS ea
  ON p.businessentityid = ea.businessentityid;

-- [ddl:transpiled]
CREATE VIEW adventureworks2022_humanresources.vemployeedepartment AS
SELECT
  e.businessentityid,
  p.title,
  p.firstname,
  p.middlename,
  p.lastname,
  p.suffix,
  e.jobtitle,
  d.name AS department,
  d.groupname,
  edh.startdate
FROM adventureworks2022_humanresources.employee AS e
INNER JOIN adventureworks2022_person.person AS p
  ON p.businessentityid = e.businessentityid
INNER JOIN adventureworks2022_humanresources.employeedepartmenthistory AS edh
  ON e.businessentityid = edh.businessentityid
INNER JOIN adventureworks2022_humanresources.department AS d
  ON edh.departmentid = d.departmentid
WHERE
  edh.EndDate IS NULL;

-- [ddl:transpiled]
CREATE VIEW adventureworks2022_humanresources.vemployeedepartmenthistory AS
SELECT
  e.businessentityid,
  p.title,
  p.firstname,
  p.middlename,
  p.lastname,
  p.suffix,
  s.name AS shift,
  d.name AS department,
  d.groupname,
  edh.startdate,
  edh.enddate
FROM adventureworks2022_humanresources.employee AS e
INNER JOIN adventureworks2022_person.person AS p
  ON p.businessentityid = e.businessentityid
INNER JOIN adventureworks2022_humanresources.employeedepartmenthistory AS edh
  ON e.businessentityid = edh.businessentityid
INNER JOIN adventureworks2022_humanresources.department AS d
  ON edh.departmentid = d.departmentid
INNER JOIN adventureworks2022_humanresources.shift AS s
  ON s.shiftid = edh.shiftid;

-- [ddl:transpiled]
CREATE VIEW adventureworks2022_sales.vindividualcustomer AS
SELECT
  p.businessentityid,
  p.title,
  p.firstname,
  p.middlename,
  p.lastname,
  p.suffix,
  pp.phonenumber,
  pnt.name AS phonenumbertype,
  ea.emailaddress,
  p.emailpromotion,
  at.name AS addresstype,
  a.addressline1,
  a.addressline2,
  a.city,
  sp.name AS stateprovincename,
  a.postalcode,
  cr.name AS countryregionname,
  p.demographics
FROM adventureworks2022_person.person AS p
INNER JOIN adventureworks2022_person.businessentityaddress AS bea
  ON bea.businessentityid = p.businessentityid
INNER JOIN adventureworks2022_person.address AS a
  ON a.addressid = bea.addressid
INNER JOIN adventureworks2022_person.stateprovince AS sp
  ON sp.stateprovinceid = a.stateprovinceid
INNER JOIN adventureworks2022_person.countryregion AS cr
  ON cr.countryregioncode = sp.countryregioncode
INNER JOIN adventureworks2022_person.addresstype AS at
  ON at.addresstypeid = bea.addresstypeid
INNER JOIN adventureworks2022_sales.customer AS c
  ON c.personid = p.businessentityid
LEFT OUTER JOIN adventureworks2022_person.emailaddress AS ea
  ON ea.businessentityid = p.businessentityid
LEFT OUTER JOIN adventureworks2022_person.personphone AS pp
  ON pp.businessentityid = p.businessentityid
LEFT OUTER JOIN adventureworks2022_person.phonenumbertype AS pnt
  ON pnt.phonenumbertypeid = pp.phonenumbertypeid
WHERE
  c.StoreID IS NULL;

-- [ddl:transpiled]
CREATE VIEW adventureworks2022_humanresources.vjobcandidateemployment AS
SELECT
  jc.jobcandidateid,
  CAST(REPLACE(CAST(x.emp_startdate AS VARCHAR(20)), 'Z', '') AS TIMESTAMP(3)) AS "emp.startdate",
  CAST(REPLACE(CAST(x.emp_enddate AS VARCHAR(20)), 'Z', '') AS TIMESTAMP(3)) AS "emp.enddate",
  CAST(x.emp_orgname AS VARCHAR(100)) AS "emp.orgname",
  CAST(x.emp_jobtitle AS VARCHAR(100)) AS "emp.jobtitle",
  CAST(x.emp_responsibility AS VARCHAR) AS "emp.responsibility",
  CAST(x.emp_functioncategory AS VARCHAR) AS "emp.functioncategory",
  CAST(x.emp_industrycategory AS VARCHAR) AS "emp.industrycategory",
  CAST(x.emp_loc_countryregion AS VARCHAR) AS "emp.loc.countryregion",
  CAST(x.emp_loc_state AS VARCHAR) AS "emp.loc.state",
  CAST(x.emp_loc_city AS VARCHAR) AS "emp.loc.city"
FROM adventureworks2022_humanresources.jobcandidate AS jc
CROSS JOIN LATERAL XMLTABLE(
  XMLNAMESPACES('http://schemas.microsoft.com/sqlserver/2004/07/adventure-works/Resume' AS ns),
  '/ns:Resume/ns:Employment'
  PASSING jc.resume
  COLUMNS
    emp_startdate TEXT PATH '(ns:Emp.StartDate)[1]',
    emp_enddate TEXT PATH '(ns:Emp.EndDate)[1]',
    emp_orgname TEXT PATH '(ns:Emp.OrgName)[1]',
    emp_jobtitle TEXT PATH '(ns:Emp.JobTitle)[1]',
    emp_responsibility TEXT PATH '(ns:Emp.Responsibility)[1]',
    emp_functioncategory TEXT PATH '(ns:Emp.FunctionCategory)[1]',
    emp_industrycategory TEXT PATH '(ns:Emp.IndustryCategory)[1]',
    emp_loc_countryregion TEXT PATH '(ns:Emp.Location/ns:Location/ns:Loc.CountryRegion)[1]',
    emp_loc_state TEXT PATH '(ns:Emp.Location/ns:Location/ns:Loc.State)[1]',
    emp_loc_city TEXT PATH '(ns:Emp.Location/ns:Location/ns:Loc.City)[1]'
) AS x;

-- [ddl:transpiled]
CREATE VIEW adventureworks2022_humanresources.vjobcandidateeducation AS
SELECT
  jc.jobcandidateid,
  CAST(x.edu_level AS VARCHAR) AS "edu.level",
  CAST(REPLACE(CAST(x.edu_startdate AS VARCHAR(20)), 'Z', '') AS TIMESTAMP(3)) AS "edu.startdate",
  CAST(REPLACE(CAST(x.edu_enddate AS VARCHAR(20)), 'Z', '') AS TIMESTAMP(3)) AS "edu.enddate",
  CAST(x.edu_degree AS VARCHAR(50)) AS "edu.degree",
  CAST(x.edu_major AS VARCHAR(50)) AS "edu.major",
  CAST(x.edu_minor AS VARCHAR(50)) AS "edu.minor",
  CAST(x.edu_gpa AS VARCHAR(5)) AS "edu.gpa",
  CAST(x.edu_gpascale AS VARCHAR(5)) AS "edu.gpascale",
  CAST(x.edu_school AS VARCHAR(100)) AS "edu.school",
  CAST(x.edu_loc_countryregion AS VARCHAR(100)) AS "edu.loc.countryregion",
  CAST(x.edu_loc_state AS VARCHAR(100)) AS "edu.loc.state",
  CAST(x.edu_loc_city AS VARCHAR(100)) AS "edu.loc.city"
FROM adventureworks2022_humanresources.jobcandidate AS jc
CROSS JOIN LATERAL XMLTABLE(
  XMLNAMESPACES('http://schemas.microsoft.com/sqlserver/2004/07/adventure-works/Resume' AS ns),
  '/ns:Resume/ns:Education'
  PASSING jc.resume
  COLUMNS
    edu_level TEXT PATH '(ns:Edu.Level)[1]',
    edu_startdate TEXT PATH '(ns:Edu.StartDate)[1]',
    edu_enddate TEXT PATH '(ns:Edu.EndDate)[1]',
    edu_degree TEXT PATH '(ns:Edu.Degree)[1]',
    edu_major TEXT PATH '(ns:Edu.Major)[1]',
    edu_minor TEXT PATH '(ns:Edu.Minor)[1]',
    edu_gpa TEXT PATH '(ns:Edu.GPA)[1]',
    edu_gpascale TEXT PATH '(ns:Edu.GPAScale)[1]',
    edu_school TEXT PATH '(ns:Edu.School)[1]',
    edu_loc_countryregion TEXT PATH '(ns:Edu.Location/ns:Location/ns:Loc.CountryRegion)[1]',
    edu_loc_state TEXT PATH '(ns:Edu.Location/ns:Location/ns:Loc.State)[1]',
    edu_loc_city TEXT PATH '(ns:Edu.Location/ns:Location/ns:Loc.City)[1]'
) AS x;

-- [ddl:transpiled]
CREATE VIEW adventureworks2022_production.vproductanddescription AS
/* View (indexed or standard) to display products and product descriptions by language. */
SELECT
  p.productid,
  p.name,
  pm.name AS productmodel,
  pmx.cultureid,
  pd.description
FROM adventureworks2022_production.product AS p
INNER JOIN adventureworks2022_production.productmodel AS pm
  ON p.productmodelid = pm.productmodelid
INNER JOIN adventureworks2022_production.productmodelproductdescriptionculture AS pmx
  ON pm.productmodelid = pmx.productmodelid
INNER JOIN adventureworks2022_production.productdescription AS pd
  ON pmx.productdescriptionid = pd.productdescriptionid;

-- [ddl:transpiled]
CREATE VIEW adventureworks2022_production.vproductmodelinstructions AS
SELECT
  pm.productmodelid,
  pm.name,
  CAST(x.x_instructions AS VARCHAR) AS instructions,
  x.x_locationid AS locationid,
  x.x_setuphours AS setuphours,
  x.x_machinehours AS machinehours,
  x.x_laborhours AS laborhours,
  x.x_lotsize AS lotsize,
  CAST(x.x_step AS VARCHAR(1024)) AS step,
  pm.rowguid,
  pm.modifieddate
FROM adventureworks2022_production.productmodel AS pm
CROSS JOIN LATERAL XMLTABLE(
  XMLNAMESPACES('http://schemas.microsoft.com/sqlserver/2004/07/adventure-works/ProductModelManuInstructions' AS ns),
  '/ns:root/ns:Location/ns:step'
  PASSING pm.instructions
  COLUMNS
    x_instructions TEXT PATH '(/ns:root/text())[1]',
    x_locationid INTEGER PATH '../@LocationID',
    x_setuphours NUMERIC(9,4) PATH '../@SetupHours',
    x_machinehours NUMERIC(9,4) PATH '../@MachineHours',
    x_laborhours NUMERIC(9,4) PATH '../@LaborHours',
    x_lotsize INTEGER PATH '../@LotSize',
    x_step TEXT PATH '.'
) AS x;

-- [ddl:transpiled]
CREATE VIEW adventureworks2022_sales.vsalesperson AS
SELECT
  s.businessentityid,
  p.title,
  p.firstname,
  p.middlename,
  p.lastname,
  p.suffix,
  e.jobtitle,
  pp.phonenumber,
  pnt.name AS phonenumbertype,
  ea.emailaddress,
  p.emailpromotion,
  a.addressline1,
  a.addressline2,
  a.city,
  sp.name AS stateprovincename,
  a.postalcode,
  cr.name AS countryregionname,
  st.name AS territoryname,
  st."group" AS territorygroup,
  s.salesquota,
  s.salesytd,
  s.saleslastyear
FROM adventureworks2022_sales.salesperson AS s
INNER JOIN adventureworks2022_humanresources.employee AS e
  ON e.businessentityid = s.businessentityid
INNER JOIN adventureworks2022_person.person AS p
  ON p.businessentityid = s.businessentityid
INNER JOIN adventureworks2022_person.businessentityaddress AS bea
  ON bea.businessentityid = s.businessentityid
INNER JOIN adventureworks2022_person.address AS a
  ON a.addressid = bea.addressid
INNER JOIN adventureworks2022_person.stateprovince AS sp
  ON sp.stateprovinceid = a.stateprovinceid
INNER JOIN adventureworks2022_person.countryregion AS cr
  ON cr.countryregioncode = sp.countryregioncode
LEFT OUTER JOIN adventureworks2022_sales.salesterritory AS st
  ON st.territoryid = s.territoryid
LEFT OUTER JOIN adventureworks2022_person.emailaddress AS ea
  ON ea.businessentityid = p.businessentityid
LEFT OUTER JOIN adventureworks2022_person.personphone AS pp
  ON pp.businessentityid = p.businessentityid
LEFT OUTER JOIN adventureworks2022_person.phonenumbertype AS pnt
  ON pnt.phonenumbertypeid = pp.phonenumbertypeid;

-- [ddl:transpiled]
CREATE VIEW adventureworks2022_sales.vsalespersonsalesbyfiscalyears AS
SELECT
  pvt.salespersonid,
  pvt.fullname,
  pvt.jobtitle,
  pvt.salesterritory,
  pvt."2002",
  pvt."2003",
  pvt."2004"
FROM (
  SELECT
    salespersonid,
    fullname,
    jobtitle,
    salesterritory,
    SUM(CASE WHEN fiscalyear = '2002' THEN subtotal END) AS "2002",
    SUM(CASE WHEN fiscalyear = '2003' THEN subtotal END) AS "2003",
    SUM(CASE WHEN fiscalyear = '2004' THEN subtotal END) AS "2004"
  FROM (
    SELECT
      soh.salespersonid,
      p.firstname || ' ' || COALESCE(p.middlename, '') || ' ' || p.lastname AS fullname,
      e.jobtitle,
      st.name AS salesterritory,
      soh.subtotal,
      EXTRACT(YEAR FROM soh.orderdate + INTERVAL '6 MONTH')::integer AS fiscalyear
    FROM adventureworks2022_sales.salesperson AS sp
    INNER JOIN adventureworks2022_sales.salesorderheader AS soh
      ON sp.businessentityid = soh.salespersonid
    INNER JOIN adventureworks2022_sales.salesterritory AS st
      ON sp.territoryid = st.territoryid
    INNER JOIN adventureworks2022_humanresources.employee AS e
      ON soh.salespersonid = e.businessentityid
    INNER JOIN adventureworks2022_person.person AS p
      ON p.businessentityid = sp.businessentityid
  ) AS soh
  GROUP BY
    salespersonid,
    fullname,
    jobtitle,
    salesterritory
) AS pvt;

-- [ddl:transpiled]
CREATE VIEW adventureworks2022_person.vstateprovincecountryregion AS
SELECT
  sp.stateprovinceid,
  sp.stateprovincecode,
  sp.isonlystateprovinceflag,
  sp.name AS stateprovincename,
  sp.territoryid,
  cr.countryregioncode,
  cr.name AS countryregionname
FROM adventureworks2022_person.stateprovince AS sp
INNER JOIN adventureworks2022_person.countryregion AS cr
  ON sp.countryregioncode = cr.countryregioncode;

-- [ddl:transpiled]
CREATE VIEW adventureworks2022_sales.vstorewithdemographics AS
SELECT
  s.businessentityid,
  s.name,
  x.annualsales,
  x.annualrevenue,
  CAST(x.bankname AS VARCHAR(50)) AS bankname,
  CAST(x.businesstype AS VARCHAR(5)) AS businesstype,
  x.yearopened,
  CAST(x.specialty AS VARCHAR(50)) AS specialty,
  x.squarefeet,
  CAST(x.brands AS VARCHAR(30)) AS brands,
  CAST(x.internet AS VARCHAR(30)) AS internet,
  x.numberemployees
FROM adventureworks2022_sales.store AS s
LEFT JOIN LATERAL XMLTABLE(
  XMLNAMESPACES('http://schemas.microsoft.com/sqlserver/2004/07/adventure-works/StoreSurvey' AS ns),
  '/ns:StoreSurvey'
  PASSING s.demographics
  COLUMNS
    annualsales NUMERIC(19,4) PATH '(ns:AnnualSales)[1]',
    annualrevenue NUMERIC(19,4) PATH '(ns:AnnualRevenue)[1]',
    bankname TEXT PATH '(ns:BankName)[1]',
    businesstype TEXT PATH '(ns:BusinessType)[1]',
    yearopened INTEGER PATH '(ns:YearOpened)[1]',
    specialty TEXT PATH '(ns:Specialty)[1]',
    squarefeet INTEGER PATH '(ns:SquareFeet)[1]',
    brands TEXT PATH '(ns:Brands)[1]',
    internet TEXT PATH '(ns:Internet)[1]',
    numberemployees INTEGER PATH '(ns:NumberEmployees)[1]'
) AS x ON TRUE;

-- [ddl:transpiled]
CREATE VIEW adventureworks2022_sales.vstorewithcontacts AS
SELECT
  s.businessentityid,
  s.name,
  ct.name AS contacttype,
  p.title,
  p.firstname,
  p.middlename,
  p.lastname,
  p.suffix,
  pp.phonenumber,
  pnt.name AS phonenumbertype,
  ea.emailaddress,
  p.emailpromotion
FROM adventureworks2022_sales.store AS s
INNER JOIN adventureworks2022_person.businessentitycontact AS bec
  ON bec.businessentityid = s.businessentityid
INNER JOIN adventureworks2022_person.contacttype AS ct
  ON ct.contacttypeid = bec.contacttypeid
INNER JOIN adventureworks2022_person.person AS p
  ON p.businessentityid = bec.personid
LEFT OUTER JOIN adventureworks2022_person.emailaddress AS ea
  ON ea.businessentityid = p.businessentityid
LEFT OUTER JOIN adventureworks2022_person.personphone AS pp
  ON pp.businessentityid = p.businessentityid
LEFT OUTER JOIN adventureworks2022_person.phonenumbertype AS pnt
  ON pnt.phonenumbertypeid = pp.phonenumbertypeid;

-- [ddl:transpiled]
CREATE VIEW adventureworks2022_sales.vstorewithaddresses AS
SELECT
  s.businessentityid,
  s.name,
  at.name AS addresstype,
  a.addressline1,
  a.addressline2,
  a.city,
  sp.name AS stateprovincename,
  a.postalcode,
  cr.name AS countryregionname
FROM adventureworks2022_sales.store AS s
INNER JOIN adventureworks2022_person.businessentityaddress AS bea
  ON bea.businessentityid = s.businessentityid
INNER JOIN adventureworks2022_person.address AS a
  ON a.addressid = bea.addressid
INNER JOIN adventureworks2022_person.stateprovince AS sp
  ON sp.stateprovinceid = a.stateprovinceid
INNER JOIN adventureworks2022_person.countryregion AS cr
  ON cr.countryregioncode = sp.countryregioncode
INNER JOIN adventureworks2022_person.addresstype AS at
  ON at.addresstypeid = bea.addresstypeid;

-- [ddl:transpiled]
CREATE VIEW adventureworks2022_purchasing.vvendorwithcontacts AS
SELECT
  v.businessentityid,
  v.name,
  ct.name AS contacttype,
  p.title,
  p.firstname,
  p.middlename,
  p.lastname,
  p.suffix,
  pp.phonenumber,
  pnt.name AS phonenumbertype,
  ea.emailaddress,
  p.emailpromotion
FROM adventureworks2022_purchasing.vendor AS v
INNER JOIN adventureworks2022_person.businessentitycontact AS bec
  ON bec.businessentityid = v.businessentityid
INNER JOIN adventureworks2022_person.ContactType AS ct
  ON ct.contacttypeid = bec.contacttypeid
INNER JOIN adventureworks2022_person.person AS p
  ON p.businessentityid = bec.personid
LEFT OUTER JOIN adventureworks2022_person.emailaddress AS ea
  ON ea.businessentityid = p.businessentityid
LEFT OUTER JOIN adventureworks2022_person.personphone AS pp
  ON pp.businessentityid = p.businessentityid
LEFT OUTER JOIN adventureworks2022_person.phonenumbertype AS pnt
  ON pnt.phonenumbertypeid = pp.phonenumbertypeid;

-- [ddl:transpiled]
CREATE VIEW adventureworks2022_purchasing.vvendorwithaddresses AS
SELECT
  v.businessentityid,
  v.name,
  at.name AS addresstype,
  a.addressline1,
  a.addressline2,
  a.city,
  sp.name AS stateprovincename,
  a.postalcode,
  cr.name AS countryregionname
FROM adventureworks2022_purchasing.vendor AS v
INNER JOIN adventureworks2022_person.businessentityaddress AS bea
  ON bea.businessentityid = v.businessentityid
INNER JOIN adventureworks2022_person.address AS a
  ON a.addressid = bea.addressid
INNER JOIN adventureworks2022_person.stateprovince AS sp
  ON sp.stateprovinceid = a.stateprovinceid
INNER JOIN adventureworks2022_person.countryregion AS cr
  ON cr.countryregioncode = sp.countryregioncode
INNER JOIN adventureworks2022_person.addresstype AS at
  ON at.addresstypeid = bea.addresstypeid;

-- [ddl:transpiled]
-- [COMMENTED_OUT: UNCONVERTIBLE index-on-view] index ix_vproductanddescription targets view adventureworks2022_production.vproductanddescription; PostgreSQL cannot index a view, so the view loads without it
-- CREATE UNIQUE INDEX "IX_vProductAndDescription" ON adventureworks2022_production."vProductAndDescription"("CultureID", "ProductID");

-- [ddl:transpiled]
-- [COMMENTED_OUT: UNCONVERTIBLE index-on-view] index ix_vstateprovincecountryregion targets view adventureworks2022_person.vstateprovincecountryregion; PostgreSQL cannot index a view, so the view loads without it
-- CREATE UNIQUE INDEX "IX_vStateProvinceCountryRegion" ON adventureworks2022_person."vStateProvinceCountryRegion"("StateProvinceID", "CountryRegionCode");

CREATE OR REPLACE FUNCTION adventureworks2022_dbo.ufngetdocumentstatustext(
    p_status SMALLINT
)
RETURNS VARCHAR
LANGUAGE plpgsql
SET search_path = adventureworks2022_dbo, public
AS $$
DECLARE
    v_ret VARCHAR(16);
BEGIN
    v_ret := CASE p_status WHEN 1 THEN 'Pending approval' WHEN 2 THEN 'Approved' WHEN 3 THEN 'Obsolete' ELSE '** Invalid **' END;
    RETURN v_ret;
END;
$$;

CREATE OR REPLACE FUNCTION adventureworks2022_dbo.ufngetproductdealerprice(
    p_productid INTEGER,
    p_orderdate TIMESTAMP(3)
)
RETURNS NUMERIC(19,4)
LANGUAGE plpgsql
SET search_path = adventureworks2022_dbo, public
AS $$
DECLARE
    v_rowcount INTEGER;
    v_dealerprice NUMERIC(19,4);
    v_dealerdiscount NUMERIC(19,4);
BEGIN
    v_dealerdiscount := 0.60;
    SELECT plph.listprice * v_dealerdiscount INTO v_dealerprice FROM adventureworks2022_production.product AS p INNER JOIN adventureworks2022_production.productlistpricehistory AS plph ON p.productid = plph.productid AND p.productid = p_productid AND p_orderdate BETWEEN plph.startdate AND COALESCE(plph.enddate, CAST(COALESCE(adventureworks2022_dbo.atx_try_to_timestamp(CAST('99991231' AS VARCHAR(4000)), NULL), adventureworks2022_dbo.atx_try_to_timestamp(CAST('99991231' AS VARCHAR(4000)), 'YYYYMMDD HH24:MI:SS.MS'), CAST(TO_TIMESTAMP(CAST('99991231' AS VARCHAR(4000)), 'YYYYMMDD HH24:MI:SS.MS') AS TIMESTAMP)) AS TIMESTAMP));
    GET DIAGNOSTICS v_rowcount = ROW_COUNT;
    RETURN v_dealerprice;
END;
$$;

CREATE OR REPLACE FUNCTION adventureworks2022_dbo.ufngetproductlistprice(
    p_productid INTEGER,
    p_orderdate TIMESTAMP(3)
)
RETURNS NUMERIC(19,4)
LANGUAGE plpgsql
SET search_path = adventureworks2022_dbo, public
AS $$
DECLARE
    v_rowcount INTEGER;
    v_listprice NUMERIC(19,4);
BEGIN
    SELECT plph.listprice INTO v_listprice FROM adventureworks2022_production.product AS p INNER JOIN adventureworks2022_production.productlistpricehistory AS plph ON p.productid = plph.productid AND p.productid = p_productid AND p_orderdate BETWEEN plph.startdate AND COALESCE(plph.enddate, CAST(COALESCE(adventureworks2022_dbo.atx_try_to_timestamp(CAST('99991231' AS VARCHAR(4000)), NULL), adventureworks2022_dbo.atx_try_to_timestamp(CAST('99991231' AS VARCHAR(4000)), 'YYYYMMDD HH24:MI:SS.MS'), CAST(TO_TIMESTAMP(CAST('99991231' AS VARCHAR(4000)), 'YYYYMMDD HH24:MI:SS.MS') AS TIMESTAMP)) AS TIMESTAMP));
    GET DIAGNOSTICS v_rowcount = ROW_COUNT;
    RETURN v_listprice;
END;
$$;

CREATE OR REPLACE FUNCTION adventureworks2022_dbo.ufngetproductstandardcost(
    p_productid INTEGER,
    p_orderdate TIMESTAMP(3)
)
RETURNS NUMERIC(19,4)
LANGUAGE plpgsql
SET search_path = adventureworks2022_dbo, public
AS $$
DECLARE
    v_rowcount INTEGER;
    v_standardcost NUMERIC(19,4);
BEGIN
    SELECT pch.standardcost INTO v_standardcost FROM adventureworks2022_production.product AS p INNER JOIN adventureworks2022_production.productcosthistory AS pch ON p.productid = pch.productid AND p.productid = p_productid AND p_orderdate BETWEEN pch.startdate AND COALESCE(pch.enddate, CAST(COALESCE(adventureworks2022_dbo.atx_try_to_timestamp(CAST('99991231' AS VARCHAR(4000)), NULL), adventureworks2022_dbo.atx_try_to_timestamp(CAST('99991231' AS VARCHAR(4000)), 'YYYYMMDD HH24:MI:SS.MS'), CAST(TO_TIMESTAMP(CAST('99991231' AS VARCHAR(4000)), 'YYYYMMDD HH24:MI:SS.MS') AS TIMESTAMP)) AS TIMESTAMP));
    GET DIAGNOSTICS v_rowcount = ROW_COUNT;
    RETURN v_standardcost;
END;
$$;

CREATE OR REPLACE FUNCTION adventureworks2022_dbo.ufngetpurchaseorderstatustext(
    p_status SMALLINT
)
RETURNS VARCHAR
LANGUAGE plpgsql
SET search_path = adventureworks2022_dbo, public
AS $$
DECLARE
    v_ret VARCHAR(15);
BEGIN
    v_ret := CASE p_status WHEN 1 THEN 'Pending' WHEN 2 THEN 'Approved' WHEN 3 THEN 'Rejected' WHEN 4 THEN 'Complete' ELSE '** Invalid **' END;
    RETURN v_ret;
END;
$$;

CREATE OR REPLACE FUNCTION adventureworks2022_dbo.ufngetsalesorderstatustext(
    p_status SMALLINT
)
RETURNS VARCHAR
LANGUAGE plpgsql
SET search_path = adventureworks2022_dbo, public
AS $$
DECLARE
    v_ret VARCHAR(15);
BEGIN
    v_ret := CASE p_status WHEN 1 THEN 'In process' WHEN 2 THEN 'Approved' WHEN 3 THEN 'Backordered' WHEN 4 THEN 'Rejected' WHEN 5 THEN 'Shipped' WHEN 6 THEN 'Cancelled' ELSE '** Invalid **' END;
    RETURN v_ret;
END;
$$;

CREATE OR REPLACE FUNCTION adventureworks2022_dbo.ufngetstock(
    p_productid INTEGER
)
RETURNS INTEGER
LANGUAGE plpgsql
SET search_path = adventureworks2022_dbo, public
AS $$
DECLARE
    v_rowcount INTEGER;
    v_ret INTEGER;
BEGIN
    SELECT SUM(p.quantity) INTO v_ret FROM adventureworks2022_production.productinventory AS p WHERE p.productid = p_productid AND p.locationid = '6';
    GET DIAGNOSTICS v_rowcount = ROW_COUNT;
    IF (v_ret IS NULL) THEN
        v_ret := 0;
    END IF;
    RETURN v_ret;
END;
$$;

DROP PROCEDURE IF EXISTS adventureworks2022_dbo.uspgetbillofmaterials;

CREATE OR REPLACE PROCEDURE adventureworks2022_dbo.uspgetbillofmaterials(
    p_startproductid INTEGER,
    p_checkdate TIMESTAMP(3),
    INOUT p_result_cursor REFCURSOR DEFAULT 'result_cursor'
)
LANGUAGE plpgsql
SET search_path = adventureworks2022_dbo, public
AS $$
BEGIN

    OPEN p_result_cursor FOR WITH RECURSIVE bom_cte(productassemblyid, componentid, componentdesc, perassemblyqty, standardcost, listprice, bomlevel, recursionlevel) /* CTE name and columns */ AS (SELECT b.productassemblyid, b.componentid, p.name, b.perassemblyqty, p.standardcost, p.listprice, b.bomlevel, 0 /* Get the initial list of components for the bike assembly */ FROM adventureworks2022_production.billofmaterials AS b INNER JOIN adventureworks2022_production.product AS p ON b.componentid = p.productid WHERE b.productassemblyid = p_startproductid AND p_checkdate >= b.startdate AND p_checkdate <= COALESCE(b.enddate, p_checkdate) UNION ALL SELECT b.productassemblyid, b.componentid, p.name, b.perassemblyqty, p.standardcost, p.listprice, b.bomlevel, recursionlevel + 1 /* Join recursive member to anchor */ FROM bom_cte AS cte INNER JOIN adventureworks2022_production.billofmaterials AS b ON b.productassemblyid = cte.componentid INNER JOIN adventureworks2022_production.product AS p ON b.componentid = p.productid WHERE p_checkdate >= b.startdate AND p_checkdate <= COALESCE(b.enddate, p_checkdate)) /* Outer select from the CTE */ SELECT b.productassemblyid, b.componentid, b.componentdesc, SUM(b.perassemblyqty) AS totalquantity, b.standardcost, b.listprice, b.bomlevel, b.recursionlevel FROM bom_cte AS b GROUP BY b.componentid, b.componentdesc, b.productassemblyid, b.bomlevel, b.recursionlevel, b.standardcost, b.listprice ORDER BY b.bomlevel NULLS FIRST, b.productassemblyid NULLS FIRST, b.componentid NULLS FIRST /* OPTION (MAXRECURSION 25) dropped: PostgreSQL has no recursion limit; the bill of materials is acyclic so the recursion ends */;
END;
$$;

DROP PROCEDURE IF EXISTS adventureworks2022_dbo.uspgetemployeemanagers;

CREATE OR REPLACE PROCEDURE adventureworks2022_dbo.uspgetemployeemanagers(
    p_businessentityid INTEGER,
    INOUT p_result_cursor REFCURSOR DEFAULT 'result_cursor'
)
LANGUAGE plpgsql
SET search_path = adventureworks2022_dbo, public
AS $$
BEGIN
    -- hierarchyid is stored as its TEXT path ('/1/2/'): GetAncestor(1) is the path without its last step
    -- (NULL for the root '/'), ToString() is the text itself.
    -- OPTION (MAXRECURSION 25) has no PostgreSQL equivalent; the organization tree is acyclic so the recursion ends.
    OPEN p_result_cursor FOR
    WITH RECURSIVE emp_cte(businessentityid, organizationnode, firstname, lastname, jobtitle, recursionlevel) AS (
        SELECT e.businessentityid, e.organizationnode, p.firstname, p.lastname, e.jobtitle, 0
        FROM adventureworks2022_humanresources.employee AS e
        INNER JOIN adventureworks2022_person.person AS p ON p.businessentityid = e.businessentityid
        WHERE e.businessentityid = p_businessentityid
        UNION ALL
        SELECT e.businessentityid, e.organizationnode, p.firstname, p.lastname, e.jobtitle, emp_cte.recursionlevel + 1
        FROM adventureworks2022_humanresources.employee AS e
        INNER JOIN emp_cte
            ON e.organizationnode = CASE WHEN emp_cte.organizationnode = '/' THEN NULL
                                         ELSE regexp_replace(emp_cte.organizationnode, '[^/]+/$', '') END
        INNER JOIN adventureworks2022_person.person AS p ON p.businessentityid = e.businessentityid
    )
    SELECT emp_cte.recursionlevel, emp_cte.businessentityid, emp_cte.firstname, emp_cte.lastname,
           emp_cte.organizationnode AS organizationnode,
           p.firstname AS managerfirstname, p.lastname AS managerlastname
    FROM emp_cte
    INNER JOIN adventureworks2022_humanresources.employee AS e
        ON CASE WHEN emp_cte.organizationnode = '/' THEN NULL
                ELSE regexp_replace(emp_cte.organizationnode, '[^/]+/$', '') END = e.organizationnode
    INNER JOIN adventureworks2022_person.person AS p ON p.businessentityid = e.businessentityid
    ORDER BY emp_cte.recursionlevel NULLS FIRST, emp_cte.organizationnode NULLS FIRST;
END;
$$;

DROP PROCEDURE IF EXISTS adventureworks2022_dbo.uspgetmanageremployees;

CREATE OR REPLACE PROCEDURE adventureworks2022_dbo.uspgetmanageremployees(
    p_businessentityid INTEGER,
    INOUT p_result_cursor REFCURSOR DEFAULT 'result_cursor'
)
LANGUAGE plpgsql
SET search_path = adventureworks2022_dbo, public
AS $$
BEGIN
    -- hierarchyid is stored as its TEXT path ('/1/2/'): GetAncestor(1) is the path without its last step
    -- (NULL for the root '/'), ToString() is the text itself.
    -- OPTION (MAXRECURSION 25) has no PostgreSQL equivalent; the organization tree is acyclic so the recursion ends.
    OPEN p_result_cursor FOR
    WITH RECURSIVE emp_cte(businessentityid, organizationnode, firstname, lastname, recursionlevel) AS (
        SELECT e.businessentityid, e.organizationnode, p.firstname, p.lastname, 0
        FROM adventureworks2022_humanresources.employee AS e
        INNER JOIN adventureworks2022_person.person AS p ON p.businessentityid = e.businessentityid
        WHERE e.businessentityid = p_businessentityid
        UNION ALL
        SELECT e.businessentityid, e.organizationnode, p.firstname, p.lastname, emp_cte.recursionlevel + 1
        FROM adventureworks2022_humanresources.employee AS e
        INNER JOIN emp_cte
            ON CASE WHEN e.organizationnode = '/' THEN NULL
                    ELSE regexp_replace(e.organizationnode, '[^/]+/$', '') END = emp_cte.organizationnode
        INNER JOIN adventureworks2022_person.person AS p ON p.businessentityid = e.businessentityid
    )
    SELECT emp_cte.recursionlevel, emp_cte.organizationnode AS organizationnode,
           p.firstname AS managerfirstname, p.lastname AS managerlastname,
           emp_cte.businessentityid, emp_cte.firstname, emp_cte.lastname
    FROM emp_cte
    INNER JOIN adventureworks2022_humanresources.employee AS e
        ON CASE WHEN emp_cte.organizationnode = '/' THEN NULL
                ELSE regexp_replace(emp_cte.organizationnode, '[^/]+/$', '') END = e.organizationnode
    INNER JOIN adventureworks2022_person.person AS p ON p.businessentityid = e.businessentityid
    ORDER BY emp_cte.recursionlevel NULLS FIRST, emp_cte.organizationnode NULLS FIRST;
END;
$$;

DROP PROCEDURE IF EXISTS adventureworks2022_dbo.uspgetwhereusedproductid;

CREATE OR REPLACE PROCEDURE adventureworks2022_dbo.uspgetwhereusedproductid(
    p_startproductid INTEGER,
    p_checkdate TIMESTAMP(3),
    INOUT p_result_cursor REFCURSOR DEFAULT 'result_cursor'
)
LANGUAGE plpgsql
SET search_path = adventureworks2022_dbo, public
AS $$
BEGIN

    OPEN p_result_cursor FOR WITH RECURSIVE bom_cte(productassemblyid, componentid, componentdesc, perassemblyqty, standardcost, listprice, bomlevel, recursionlevel) /* CTE name and columns */ AS (SELECT b.productassemblyid, b.componentid, p.name, b.perassemblyqty, p.standardcost, p.listprice, b.bomlevel, 0 /* Get the initial list of components for the bike assembly */ FROM adventureworks2022_production.billofmaterials AS b INNER JOIN adventureworks2022_production.product AS p ON b.productassemblyid = p.productid WHERE b.componentid = p_startproductid AND p_checkdate >= b.startdate AND p_checkdate <= COALESCE(b.enddate, p_checkdate) UNION ALL SELECT b.productassemblyid, b.componentid, p.name, b.perassemblyqty, p.standardcost, p.listprice, b.bomlevel, recursionlevel + 1 /* Join recursive member to anchor */ FROM bom_cte AS cte INNER JOIN adventureworks2022_production.billofmaterials AS b ON cte.productassemblyid = b.componentid INNER JOIN adventureworks2022_production.product AS p ON b.productassemblyid = p.productid WHERE p_checkdate >= b.startdate AND p_checkdate <= COALESCE(b.enddate, p_checkdate)) /* Outer select from the CTE */ SELECT b.productassemblyid, b.componentid, b.componentdesc, SUM(b.perassemblyqty) AS totalquantity, b.standardcost, b.listprice, b.bomlevel, b.recursionlevel FROM bom_cte AS b GROUP BY b.componentid, b.componentdesc, b.productassemblyid, b.bomlevel, b.recursionlevel, b.standardcost, b.listprice ORDER BY b.bomlevel NULLS FIRST, b.productassemblyid NULLS FIRST, b.componentid NULLS FIRST /* OPTION (MAXRECURSION 25) dropped: PostgreSQL has no recursion limit; the bill of materials is acyclic so the recursion ends */;
END;
$$;

--A stored procedure which demonstrates integrated full text search
DROP PROCEDURE IF EXISTS adventureworks2022_dbo.uspsearchcandidateresumes;

CREATE OR REPLACE PROCEDURE adventureworks2022_dbo.uspsearchcandidateresumes(
    p_searchstring VARCHAR(1000),
    p_useinflectional NUMERIC(1,0) DEFAULT 0,
    p_usethesaurus NUMERIC(1,0) DEFAULT 0,
    p_language INTEGER DEFAULT 0,
    INOUT p_result_cursor REFCURSOR DEFAULT 'result_cursor'
)
LANGUAGE plpgsql
SET search_path = adventureworks2022_dbo, public
AS $$
DECLARE
    v_config REGCONFIG;
    v_query TSQUERY;
BEGIN
    -- setting the lcid to the default instance LCID if needed
    -- (SERVERPROPERTY('lcid') has no PostgreSQL equivalent: 1033, US English, is taken as the instance default)
    IF p_language = NULL OR p_language = 0 THEN
        p_language := 1033;
    END IF;

    -- LCID -> PostgreSQL text search configuration (word breaker / stemmer)
    v_config := CASE p_language
                    WHEN 1031 THEN 'german'
                    WHEN 1036 THEN 'french'
                    WHEN 1034 THEN 'spanish'
                    WHEN 3082 THEN 'spanish'
                    WHEN 1040 THEN 'italian'
                    WHEN 1043 THEN 'dutch'
                    WHEN 2070 THEN 'portuguese'
                    WHEN 1046 THEN 'portuguese'
                    WHEN 1049 THEN 'russian'
                    WHEN 1053 THEN 'swedish'
                    ELSE 'english'
                END::REGCONFIG;

    IF p_usethesaurus = 1 AND p_useinflectional = 1 THEN
        -- FREETEXTTABLE: any of the words, in their inflectional forms
        v_query := NULLIF(replace(plainto_tsquery(v_config, p_searchstring)::TEXT, ' & ', ' | '), '')::TSQUERY;
    ELSIF p_usethesaurus = 1 THEN
        -- CONTAINSTABLE FORMSOF(THESAURUS, "..."): no thesaurus dictionary is configured, so the phrase itself is matched
        v_config := 'simple'::REGCONFIG;
        v_query := phraseto_tsquery(v_config, p_searchstring);
    ELSIF p_useinflectional = 1 THEN
        -- CONTAINSTABLE FORMSOF(INFLECTIONAL, "..."): the phrase, its words stemmed
        v_query := phraseto_tsquery(v_config, p_searchstring);
    ELSE
        -- base case, plain CONTAINSTABLE with the quoted phrase
        v_config := 'simple'::REGCONFIG;
        v_query := phraseto_tsquery(v_config, p_searchstring);
    END IF;

    OPEN p_result_cursor FOR
        SELECT ft_tbl.jobcandidateid,
               ts_rank(to_tsvector(v_config, d.doc), v_query) AS rank
        FROM adventureworks2022_humanresources.jobcandidate AS ft_tbl
        CROSS JOIN LATERAL (
            SELECT regexp_replace(COALESCE(ft_tbl.resume::TEXT, ''), '<[^>]+>', ' ', 'g') AS doc
        ) AS d
        WHERE to_tsvector(v_config, d.doc) @@ v_query;
END;
$$;

-- RESOLVED (fix stage): INSTEAD OF trigger adventureworks2022_humanresources.demployee on adventureworks2022_humanresources.Employee (Delete): PostgreSQL INSTEAD OF triggers are view-only, FOR EACH ROW, and cannot use REFERENCING transition tables. Rendered live below so it is visible; convert manually — on a view use CREATE TRIGGER ... INSTEAD OF ... FOR EACH ROW referencing NEW/OLD; on a table rewrite as a BEFORE trigger or move the logic to the application.
CREATE OR REPLACE FUNCTION adventureworks2022_humanresources.demployee_fn()
RETURNS TRIGGER
LANGUAGE plpgsql
SET search_path = adventureworks2022_humanresources, public
AS $$
DECLARE
    v_trancount INTEGER := 0;
    v_rowcount INTEGER;
    v_count INTEGER;
BEGIN

    v_count := v_rowcount;
    IF v_count = 0 THEN
        RETURN NULL;
    END IF;

    BEGIN
        RAISE NOTICE 'Employees cannot be deleted. They can only be marked as not current.';
        -- Pattern 1135: IF @@TRANCOUNT > 0 removed — a trigger always runs inside the DML statement's
        -- transaction, so SQL Server's ROLLBACK always runs and aborts the batch; the DELETE never happens.
        RAISE EXCEPTION USING MESSAGE = 'ROLLBACK TRANSACTION: the transaction rolls back', ERRCODE = '40000';
    END;
    RETURN NULL;
END;
$$;

DROP TRIGGER IF EXISTS demployee ON adventureworks2022_humanresources.Employee;

CREATE TRIGGER demployee
BEFORE DELETE ON adventureworks2022_humanresources.employee
FOR EACH ROW
EXECUTE FUNCTION adventureworks2022_humanresources.demployee_fn();

-- RESOLVED (fix stage): XML .exist() — convert to xpath() IS NOT NULL
-- RESOLVED (fix stage): XML .modify() — no PG equivalent; rewrite as read-modify-write using xmlelement/regexp_replace
-- RESOLVED (fix stage): UPDATE(BusinessEntityID) compares the old and the new values; SQL Server tests whether the statement sets the column, also with the same value
-- RESOLVED (fix stage): UPDATE(Demographics) compares the old and the new values; SQL Server tests whether the statement sets the column, also with the same value
-- RESOLVED (fix stage): trigger iuperson writes its own table: a firing that its own write causes returns at once, as SQL Server's RECURSIVE_TRIGGERS OFF skips it
CREATE OR REPLACE FUNCTION adventureworks2022_person.iuperson_fn()
RETURNS TRIGGER
LANGUAGE plpgsql
SET search_path = adventureworks2022_person, public
AS $$
DECLARE
    v_rowcount INTEGER;
    v_count INTEGER;
    v_do_work BOOLEAN;
BEGIN
    IF position(',' || (pg_trigger_depth() - 1) || ',' IN current_setting('atx_self_firing.t_iuperson_fn_4952c5c4', true)) > 0 THEN
        RETURN NULL;
    END IF;
    PERFORM set_config('atx_self_firing.t_iuperson_fn_4952c5c4', coalesce(nullif(current_setting('atx_self_firing.t_iuperson_fn_4952c5c4', true), ''), ',') || pg_trigger_depth() || ',', true);

    v_rowcount := (SELECT count(*) FROM new_table);
    v_count := v_rowcount;
    IF v_count = 0 THEN
        PERFORM set_config('atx_self_firing.t_iuperson_fn_4952c5c4', replace(current_setting('atx_self_firing.t_iuperson_fn_4952c5c4', true), ',' || pg_trigger_depth() || ',', ','), true);
        RETURN NULL;
    END IF;

    IF TG_OP = 'INSERT' THEN
        -- UPDATE(col) is TRUE in an INSERT trigger
        v_do_work := TRUE;
    ELSE
        -- UPDATE(BusinessEntityID) OR UPDATE(Demographics): old/new value comparison (pattern 1034)
        v_do_work := EXISTS (SELECT 1 FROM new_table AS n JOIN old_table AS o ON n.businessentityid = o.businessentityid
                             WHERE n.businessentityid IS DISTINCT FROM o.businessentityid)
                  OR EXISTS (SELECT 1 FROM new_table AS n JOIN old_table AS o ON n.businessentityid = o.businessentityid
                             WHERE n.demographics::text IS DISTINCT FROM o.demographics::text);
    END IF;

    IF v_do_work THEN
        UPDATE adventureworks2022_person.person
        SET demographics = '<IndividualSurvey xmlns="http://schemas.microsoft.com/sqlserver/2004/07/adventure-works/IndividualSurvey"> 
            <TotalPurchaseYTD>0.00</TotalPurchaseYTD> 
            </IndividualSurvey>'
        FROM new_table
        WHERE person.businessentityid = new_table.businessentityid
          AND new_table.demographics IS NULL;

        -- Demographics.modify('insert <TotalPurchaseYTD>0.00</TotalPurchaseYTD> as first into (/IndividualSurvey)[1]')
        -- where .exist('/IndividualSurvey/TotalPurchaseYTD') <> 1: PostgreSQL has no XML DML, so the element is
        -- written as the first child of the IndividualSurvey root element (read-modify-write of the document text).
        UPDATE adventureworks2022_person.person
        SET demographics = CAST(
                CASE
                    WHEN person.demographics::text ~ '<IndividualSurvey(\s[^>]*)?/>'
                        THEN regexp_replace(person.demographics::text, '/>',
                                            '><TotalPurchaseYTD>0.00</TotalPurchaseYTD></IndividualSurvey>')
                    ELSE regexp_replace(person.demographics::text, '(<IndividualSurvey(\s[^>]*)?>)',
                                        '\1<TotalPurchaseYTD>0.00</TotalPurchaseYTD>')
                END AS XML)
        FROM new_table
        WHERE person.businessentityid = new_table.businessentityid
          AND new_table.demographics IS NOT NULL
          AND xpath_exists('/ns:IndividualSurvey', new_table.demographics,
                           '{{ns,http://schemas.microsoft.com/sqlserver/2004/07/adventure-works/IndividualSurvey}}'::text[])
          AND NOT xpath_exists('/ns:IndividualSurvey/ns:TotalPurchaseYTD', new_table.demographics,
                               '{{ns,http://schemas.microsoft.com/sqlserver/2004/07/adventure-works/IndividualSurvey}}'::text[]);
    END IF;

    PERFORM set_config('atx_self_firing.t_iuperson_fn_4952c5c4', replace(current_setting('atx_self_firing.t_iuperson_fn_4952c5c4', true), ',' || pg_trigger_depth() || ',', ','), true);
    RETURN NULL;
END;
$$;

DROP TRIGGER IF EXISTS iuperson ON adventureworks2022_person.Person;

CREATE TRIGGER iuperson
AFTER INSERT ON adventureworks2022_person.Person
REFERENCING NEW TABLE AS new_table
FOR EACH STATEMENT
EXECUTE FUNCTION adventureworks2022_person.iuperson_fn();

DROP TRIGGER IF EXISTS iuperson_update ON adventureworks2022_person.Person;

CREATE TRIGGER iuperson_update
AFTER UPDATE ON adventureworks2022_person.Person
REFERENCING NEW TABLE AS new_table OLD TABLE AS old_table
FOR EACH STATEMENT
EXECUTE FUNCTION adventureworks2022_person.iuperson_fn();

-- === pass3_batch1_converted.sql ===
-- [ddl:transpiled]
-- [ddl:transpiled]
-- Pattern 1028: CatalogDescription.value(...) rewritten as one XMLTABLE over the document; namespace URIs keep the source's case.
CREATE VIEW adventureworks2022_production.vproductmodelcatalogdescription AS
SELECT
  pm.productmodelid,
  pm.name,
  CAST(cd.summary AS VARCHAR) AS summary,
  CAST(cd.manufacturer AS VARCHAR) AS manufacturer,
  CAST(cd.copyright AS VARCHAR(30)) AS copyright,
  CAST(cd.producturl AS VARCHAR(256)) AS producturl,
  CAST(cd.warrantyperiod AS VARCHAR(256)) AS warrantyperiod,
  CAST(cd.warrantydescription AS VARCHAR(256)) AS warrantydescription,
  CAST(cd.noofyears AS VARCHAR(256)) AS noofyears,
  CAST(cd.maintenancedescription AS VARCHAR(256)) AS maintenancedescription,
  CAST(cd.wheel AS VARCHAR(256)) AS wheel,
  CAST(cd.saddle AS VARCHAR(256)) AS saddle,
  CAST(cd.pedal AS VARCHAR(256)) AS pedal,
  CAST(cd.bikeframe AS VARCHAR) AS bikeframe,
  CAST(cd.crankset AS VARCHAR(256)) AS crankset,
  CAST(cd.pictureangle AS VARCHAR(256)) AS pictureangle,
  CAST(cd.picturesize AS VARCHAR(256)) AS picturesize,
  CAST(cd.productphotoid AS VARCHAR(256)) AS productphotoid,
  CAST(cd.material AS VARCHAR(256)) AS material,
  CAST(cd.color AS VARCHAR(256)) AS color,
  CAST(cd.productline AS VARCHAR(256)) AS productline,
  CAST(cd.style AS VARCHAR(256)) AS style,
  CAST(cd.riderexperience AS VARCHAR(1024)) AS riderexperience,
  pm.rowguid,
  pm.modifieddate
FROM adventureworks2022_production.productmodel AS pm
LEFT JOIN LATERAL XMLTABLE(
  XMLNAMESPACES(
    'http://schemas.microsoft.com/sqlserver/2004/07/adventure-works/ProductModelDescription' AS p1,
    'http://www.w3.org/1999/xhtml' AS html,
    'http://schemas.microsoft.com/sqlserver/2004/07/adventure-works/ProductModelWarrAndMain' AS wm,
    'http://www.adventure-works.com/schemas/OtherFeatures' AS wf
  ),
  '/p1:ProductDescription' PASSING pm.catalogdescription
  COLUMNS
    summary TEXT PATH '(/p1:ProductDescription/p1:Summary/html:p)[1]',
    manufacturer TEXT PATH '(/p1:ProductDescription/p1:Manufacturer/p1:Name)[1]',
    copyright TEXT PATH '(/p1:ProductDescription/p1:Manufacturer/p1:Copyright)[1]',
    producturl TEXT PATH '(/p1:ProductDescription/p1:Manufacturer/p1:ProductURL)[1]',
    warrantyperiod TEXT PATH '(/p1:ProductDescription/p1:Features/wm:Warranty/wm:WarrantyPeriod)[1]',
    warrantydescription TEXT PATH '(/p1:ProductDescription/p1:Features/wm:Warranty/wm:Description)[1]',
    noofyears TEXT PATH '(/p1:ProductDescription/p1:Features/wm:Maintenance/wm:NoOfYears)[1]',
    maintenancedescription TEXT PATH '(/p1:ProductDescription/p1:Features/wm:Maintenance/wm:Description)[1]',
    wheel TEXT PATH '(/p1:ProductDescription/p1:Features/wf:wheel)[1]',
    saddle TEXT PATH '(/p1:ProductDescription/p1:Features/wf:saddle)[1]',
    pedal TEXT PATH '(/p1:ProductDescription/p1:Features/wf:pedal)[1]',
    bikeframe TEXT PATH '(/p1:ProductDescription/p1:Features/wf:BikeFrame)[1]',
    crankset TEXT PATH '(/p1:ProductDescription/p1:Features/wf:crankset)[1]',
    pictureangle TEXT PATH '(/p1:ProductDescription/p1:Picture/p1:Angle)[1]',
    picturesize TEXT PATH '(/p1:ProductDescription/p1:Picture/p1:Size)[1]',
    productphotoid TEXT PATH '(/p1:ProductDescription/p1:Picture/p1:ProductPhotoID)[1]',
    material TEXT PATH '(/p1:ProductDescription/p1:Specifications/Material)[1]',
    color TEXT PATH '(/p1:ProductDescription/p1:Specifications/Color)[1]',
    productline TEXT PATH '(/p1:ProductDescription/p1:Specifications/ProductLine)[1]',
    style TEXT PATH '(/p1:ProductDescription/p1:Specifications/Style)[1]',
    riderexperience TEXT PATH '(/p1:ProductDescription/p1:Specifications/RiderExperience)[1]'
) AS cd ON TRUE
WHERE
  pm.catalogdescription IS NOT NULL;

-- [ddl:transpiled]
-- Pattern 1028/1073: OUTER APPLY AdditionalContactInfo.nodes() is LEFT JOIN LATERAL XMLTABLE; each ref.value() is a column path.
CREATE VIEW adventureworks2022_person.vadditionalcontactinfo AS
SELECT
  p.businessentityid,
  p.firstname,
  p.middlename,
  p.lastname,
  CAST(contactinfo.telephonenumber AS VARCHAR(50)) AS telephonenumber,
  LTRIM(RTRIM(CAST(contactinfo.telephonespecialinstructions AS VARCHAR))) AS telephonespecialinstructions,
  CAST(contactinfo.street AS VARCHAR(50)) AS street,
  CAST(contactinfo.city AS VARCHAR(50)) AS city,
  CAST(contactinfo.stateprovince AS VARCHAR(50)) AS stateprovince,
  CAST(contactinfo.postalcode AS VARCHAR(50)) AS postalcode,
  CAST(contactinfo.countryregion AS VARCHAR(50)) AS countryregion,
  CAST(contactinfo.homeaddressspecialinstructions AS VARCHAR) AS homeaddressspecialinstructions,
  CAST(contactinfo.emailaddress AS VARCHAR(128)) AS emailaddress,
  LTRIM(RTRIM(CAST(contactinfo.emailspecialinstructions AS VARCHAR))) AS emailspecialinstructions,
  CAST(contactinfo.emailtelephonenumber AS VARCHAR(50)) AS emailtelephonenumber,
  p.rowguid,
  p.modifieddate
FROM adventureworks2022_person.person AS p
LEFT JOIN LATERAL XMLTABLE(
  XMLNAMESPACES(
    'http://schemas.microsoft.com/sqlserver/2004/07/adventure-works/ContactInfo' AS ci,
    'http://schemas.microsoft.com/sqlserver/2004/07/adventure-works/ContactTypes' AS act
  ),
  '/ci:AdditionalContactInfo' PASSING p.additionalcontactinfo
  COLUMNS
    telephonenumber TEXT PATH '((act:telephoneNumber)[1]/act:number)[1]',
    telephonespecialinstructions TEXT PATH '(act:telephoneNumber/act:SpecialInstructions/text())[1]',
    street TEXT PATH '(act:homePostalAddress/act:Street)[1]',
    city TEXT PATH '(act:homePostalAddress/act:City)[1]',
    stateprovince TEXT PATH '(act:homePostalAddress/act:StateProvince)[1]',
    postalcode TEXT PATH '(act:homePostalAddress/act:PostalCode)[1]',
    countryregion TEXT PATH '(act:homePostalAddress/act:CountryRegion)[1]',
    homeaddressspecialinstructions TEXT PATH '(act:homePostalAddress/act:SpecialInstructions/text())[1]',
    emailaddress TEXT PATH '(act:eMail/act:eMailAddress)[1]',
    emailspecialinstructions TEXT PATH '(act:eMail/act:SpecialInstructions/text())[1]',
    emailtelephonenumber TEXT PATH '(act:eMail/act:SpecialInstructions/act:telephoneNumber/act:number)[1]'
) AS contactinfo ON TRUE
WHERE
  p.additionalcontactinfo IS NOT NULL;

-- [ddl:transpiled]
-- Pattern 1028/1073: CROSS APPLY jc.Resume.nodes() is CROSS JOIN LATERAL XMLTABLE. PostgreSQL has no DEFAULT namespace
-- in XMLTABLE, so the source's default element namespace is the prefix r on every element step.
CREATE VIEW adventureworks2022_humanresources.vjobcandidate AS
SELECT
  jc.jobcandidateid,
  jc.businessentityid,
  CAST(resume.name_prefix AS VARCHAR(30)) AS "name.prefix",
  CAST(resume.name_first AS VARCHAR(30)) AS "name.first",
  CAST(resume.name_middle AS VARCHAR(30)) AS "name.middle",
  CAST(resume.name_last AS VARCHAR(30)) AS "name.last",
  CAST(resume.name_suffix AS VARCHAR(30)) AS "name.suffix",
  CAST(resume.skills AS VARCHAR) AS skills,
  CAST(resume.addr_type AS VARCHAR(30)) AS "addr.type",
  CAST(resume.addr_loc_countryregion AS VARCHAR(100)) AS "addr.loc.countryregion",
  CAST(resume.addr_loc_state AS VARCHAR(100)) AS "addr.loc.state",
  CAST(resume.addr_loc_city AS VARCHAR(100)) AS "addr.loc.city",
  CAST(resume.addr_postalcode AS VARCHAR(20)) AS "addr.postalcode",
  CAST(resume.email AS VARCHAR) AS email,
  CAST(resume.website AS VARCHAR) AS website,
  jc.modifieddate
FROM adventureworks2022_humanresources.jobcandidate AS jc
CROSS JOIN LATERAL XMLTABLE(
  XMLNAMESPACES('http://schemas.microsoft.com/sqlserver/2004/07/adventure-works/Resume' AS r),
  '/r:Resume' PASSING jc.resume
  COLUMNS
    name_prefix TEXT PATH '(/r:Resume/r:Name/r:Name.Prefix)[1]',
    name_first TEXT PATH '(/r:Resume/r:Name/r:Name.First)[1]',
    name_middle TEXT PATH '(/r:Resume/r:Name/r:Name.Middle)[1]',
    name_last TEXT PATH '(/r:Resume/r:Name/r:Name.Last)[1]',
    name_suffix TEXT PATH '(/r:Resume/r:Name/r:Name.Suffix)[1]',
    skills TEXT PATH '(/r:Resume/r:Skills)[1]',
    addr_type TEXT PATH '(r:Address/r:Addr.Type)[1]',
    addr_loc_countryregion TEXT PATH '(r:Address/r:Addr.Location/r:Location/r:Loc.CountryRegion)[1]',
    addr_loc_state TEXT PATH '(r:Address/r:Addr.Location/r:Location/r:Loc.State)[1]',
    addr_loc_city TEXT PATH '(r:Address/r:Addr.Location/r:Location/r:Loc.City)[1]',
    addr_postalcode TEXT PATH '(r:Address/r:Addr.PostalCode)[1]',
    email TEXT PATH '(/r:Resume/r:EMail)[1]',
    website TEXT PATH '(/r:Resume/r:WebSite)[1]'
) AS resume;

-- [ddl:transpiled]
-- Pattern 1028/1073: CROSS APPLY p.Demographics.nodes() is CROSS JOIN LATERAL XMLTABLE. PostgreSQL has no DEFAULT namespace
-- in XMLTABLE, so the source's default element namespace is the prefix s on every element step.
-- CONVERT(datetime, REPLACE(<xs:date>, 'Z', ''), 101): the values are ISO dates (yyyy-mm-dd), which SQL Server reads with any
-- style; CAST to TIMESTAMP(3) reads them the same way (TO_TIMESTAMP with 'MM/DD/YYYY' would not).
CREATE VIEW adventureworks2022_sales.vpersondemographics AS
SELECT
  p.businessentityid,
  CAST(individualsurvey.totalpurchaseytd AS NUMERIC(19,4)) AS totalpurchaseytd,
  CAST(NULLIF(REPLACE(CAST(individualsurvey.datefirstpurchase AS VARCHAR(20)), 'Z', ''), '') AS TIMESTAMP(3)) AS datefirstpurchase,
  CAST(NULLIF(REPLACE(CAST(individualsurvey.birthdate AS VARCHAR(20)), 'Z', ''), '') AS TIMESTAMP(3)) AS birthdate,
  CAST(individualsurvey.maritalstatus AS VARCHAR(1)) AS maritalstatus,
  CAST(individualsurvey.yearlyincome AS VARCHAR(30)) AS yearlyincome,
  CAST(individualsurvey.gender AS VARCHAR(1)) AS gender,
  CAST(individualsurvey.totalchildren AS INTEGER) AS totalchildren,
  CAST(individualsurvey.numberchildrenathome AS INTEGER) AS numberchildrenathome,
  CAST(individualsurvey.education AS VARCHAR(30)) AS education,
  CAST(individualsurvey.occupation AS VARCHAR(30)) AS occupation,
  CAST(CASE lower(btrim(individualsurvey.homeownerflag))
         WHEN 'true' THEN '1'
         WHEN 'false' THEN '0'
         ELSE individualsurvey.homeownerflag
       END AS NUMERIC(1,0)) AS homeownerflag,
  CAST(individualsurvey.numbercarsowned AS INTEGER) AS numbercarsowned
FROM adventureworks2022_person.person AS p
CROSS JOIN LATERAL XMLTABLE(
  XMLNAMESPACES('http://schemas.microsoft.com/sqlserver/2004/07/adventure-works/IndividualSurvey' AS s),
  '/s:IndividualSurvey' PASSING p.demographics
  COLUMNS
    totalpurchaseytd TEXT PATH 's:TotalPurchaseYTD[1]',
    datefirstpurchase TEXT PATH 's:DateFirstPurchase[1]',
    birthdate TEXT PATH 's:BirthDate[1]',
    maritalstatus TEXT PATH 's:MaritalStatus[1]',
    yearlyincome TEXT PATH 's:YearlyIncome[1]',
    gender TEXT PATH 's:Gender[1]',
    totalchildren TEXT PATH 's:TotalChildren[1]',
    numberchildrenathome TEXT PATH 's:NumberChildrenAtHome[1]',
    education TEXT PATH 's:Education[1]',
    occupation TEXT PATH 's:Occupation[1]',
    homeownerflag TEXT PATH 's:HomeOwnerFlag[1]',
    numbercarsowned TEXT PATH 's:NumberCarsOwned[1]'
) AS individualsurvey
WHERE
  p.demographics IS NOT NULL;

CREATE OR REPLACE FUNCTION adventureworks2022_dbo.ufngetaccountingenddate(

)
RETURNS TIMESTAMP(3)
LANGUAGE plpgsql
SET search_path = adventureworks2022_dbo, public
AS $$
BEGIN
    RETURN CAST(COALESCE(adventureworks2022_dbo.atx_try_to_timestamp(CAST('20040701' AS VARCHAR(4000)), NULL), adventureworks2022_dbo.atx_try_to_timestamp(CAST('20040701' AS VARCHAR(4000)), 'YYYYMMDD HH24:MI:SS.MS'), CAST(TO_TIMESTAMP(CAST('20040701' AS VARCHAR(4000)), 'YYYYMMDD HH24:MI:SS.MS') AS TIMESTAMP)) AS TIMESTAMP) + INTERVAL '-2 MILLISECOND';
END;
$$;

CREATE OR REPLACE FUNCTION adventureworks2022_dbo.ufngetaccountingstartdate(

)
RETURNS TIMESTAMP(3)
LANGUAGE plpgsql
SET search_path = adventureworks2022_dbo, public
AS $$
BEGIN
    RETURN CAST(COALESCE(adventureworks2022_dbo.atx_try_to_timestamp(CAST('20030701' AS VARCHAR(4000)), NULL), adventureworks2022_dbo.atx_try_to_timestamp(CAST('20030701' AS VARCHAR(4000)), 'YYYYMMDD HH24:MI:SS.MS'), CAST(TO_TIMESTAMP(CAST('20030701' AS VARCHAR(4000)), 'YYYYMMDD HH24:MI:SS.MS') AS TIMESTAMP)) AS TIMESTAMP);
END;
$$;

-- uspPrintError prints error information about the error that caused
-- execution to jump to the CATCH block of a TRY...CATCH construct.
-- Should be executed from within the scope of a CATCH block otherwise
-- it will return without printing any error information.
DROP PROCEDURE IF EXISTS adventureworks2022_dbo.uspprinterror;

CREATE OR REPLACE PROCEDURE adventureworks2022_dbo.uspprinterror(

)
LANGUAGE plpgsql
SET search_path = adventureworks2022_dbo, public
AS $$
BEGIN

    RAISE NOTICE '%', 'Error ' || CAST(CAST(adventureworks2022_dbo.atx_caller_error('number') AS INT) AS VARCHAR(50)) || ', Severity ' || CAST(CAST(adventureworks2022_dbo.atx_caller_error('severity') AS INT) AS VARCHAR(5)) || ', State ' || CAST(CAST(adventureworks2022_dbo.atx_caller_error('state') AS INT) AS VARCHAR(5)) || ', Procedure ' || COALESCE(adventureworks2022_dbo.atx_caller_error('procedure'), '-') || ', Line ' || CAST(CAST(adventureworks2022_dbo.atx_caller_error('line') AS INT) AS VARCHAR(5));
    RAISE NOTICE '%', adventureworks2022_dbo.atx_caller_error('message');
END;
$$;

-- uspLogError logs error information in the ErrorLog table about the
-- error that caused execution to jump to the CATCH block of a
-- TRY...CATCH construct. This should be executed from within the scope
-- of a CATCH block otherwise it will return without inserting error
-- information.
DROP PROCEDURE IF EXISTS adventureworks2022_dbo.usplogerror;

CREATE OR REPLACE PROCEDURE adventureworks2022_dbo.usplogerror(
    INOUT p_errorlogid INTEGER DEFAULT 0,
    INOUT p_return INTEGER DEFAULT 0
)
LANGUAGE plpgsql
SET search_path = adventureworks2022_dbo, public
AS $$
DECLARE
    v_rowcount INTEGER;
BEGIN

    p_errorlogid := 0;
    BEGIN
        IF CAST(adventureworks2022_dbo.atx_caller_error('number') AS INT) IS NULL THEN
            RETURN;
        END IF;
        -- Pattern 1136: IF XACT_STATE() = -1 (uncommittable transaction) is removed. PostgreSQL has no uncommittable
        -- state a routine can run in: after an error the caller's EXCEPTION block has already rolled its work back.
        INSERT INTO adventureworks2022_dbo.errorlog (username, errornumber, errorseverity, errorstate, errorprocedure, errorline, errormessage) VALUES (CAST(CURRENT_USER AS VARCHAR(128)), CAST(adventureworks2022_dbo.atx_caller_error('number') AS INT), CAST(adventureworks2022_dbo.atx_caller_error('severity') AS INT), CAST(adventureworks2022_dbo.atx_caller_error('state') AS INT), adventureworks2022_dbo.atx_caller_error('procedure'), CAST(adventureworks2022_dbo.atx_caller_error('line') AS INT), adventureworks2022_dbo.atx_caller_error('message'));
        GET DIAGNOSTICS v_rowcount = ROW_COUNT;
        p_errorlogid := pg_catalog.lastval();
    EXCEPTION WHEN OTHERS THEN
        DECLARE
            v_atx_error_detail TEXT;
            v_atx_error_context TEXT;
        BEGIN
            GET STACKED DIAGNOSTICS v_atx_error_detail = PG_EXCEPTION_DETAIL, v_atx_error_context = PG_EXCEPTION_CONTEXT;
            RAISE NOTICE '%', 'An error occurred in stored procedure uspLogError: ';
            DECLARE
                v_atx_caller_error TEXT := adventureworks2022_dbo.atx_publish_caller_error((CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 1), '=', 2), '')::INTEGER, 35100) ELSE (CASE SQLSTATE WHEN '23505' THEN 2627 WHEN '23503' THEN 547 WHEN '23514' THEN 547 WHEN '23502' THEN 515 WHEN '22012' THEN 8134 WHEN '22001' THEN 8152 WHEN '22003' THEN 8115 WHEN '22P02' THEN 245 WHEN '22007' THEN 241 WHEN '22008' THEN 242 WHEN '40P01' THEN 1205 WHEN '42P01' THEN 208 WHEN '42703' THEN 207 WHEN 'P0001' THEN 50000 ELSE 50000 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%;state=%;severity=%' THEN NULLIF(split_part(split_part(v_atx_error_detail, ';', 3), '=', 2), '')::INTEGER ELSE (CASE SQLSTATE WHEN '23505' THEN 14 WHEN '40P01' THEN 13 ELSE 16 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN (CASE WHEN split_part(split_part(v_atx_error_detail, ';', 1), '=', 2) = '' THEN 10 ELSE COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 2), '=', 2), '')::INTEGER, 0) END) ELSE 1 END), 'uspLogError' /* FLAG:LLM ERROR_PROCEDURE: the name of this routine; SQL Server gives the name of the module that raised the error, which can be a routine that the TRY block runs */, COALESCE(substring(v_atx_error_context from 'line ([0-9]+)')::INTEGER, 0), SQLERRM);
            BEGIN
                CALL adventureworks2022_dbo.uspprinterror();
                v_atx_caller_error := adventureworks2022_dbo.atx_restore_caller_error(v_atx_caller_error);
            END;
            BEGIN
                p_return := -1;
                RETURN;
            END;
        END;
    END;
END;
$$;

DROP PROCEDURE IF EXISTS adventureworks2022_humanresources.uspupdateemployeehireinfo;

CREATE OR REPLACE PROCEDURE adventureworks2022_humanresources.uspupdateemployeehireinfo(
    p_businessentityid INTEGER,
    p_jobtitle VARCHAR(50),
    p_hiredate TIMESTAMP(3),
    p_ratechangedate TIMESTAMP(3),
    p_rate NUMERIC(19,4),
    p_payfrequency SMALLINT,
    p_currentflag adventureworks2022_dbo.Flag
)
LANGUAGE plpgsql
SET search_path = adventureworks2022_humanresources, public
AS $$
DECLARE
    v_trancount INTEGER := 0;
    v_rowcount INTEGER;
BEGIN

    BEGIN
        v_trancount := v_trancount + 1; -- BEGIN TRANSACTION
        UPDATE adventureworks2022_humanresources.employee SET jobtitle = p_jobtitle, hiredate = p_hiredate, currentflag = p_currentflag WHERE businessentityid = p_businessentityid;
        GET DIAGNOSTICS v_rowcount = ROW_COUNT;
        INSERT INTO adventureworks2022_humanresources.employeepayhistory (businessentityid, ratechangedate, rate, payfrequency) VALUES (p_businessentityid, p_ratechangedate, p_rate, p_payfrequency);
        GET DIAGNOSTICS v_rowcount = ROW_COUNT;
        v_trancount := GREATEST(v_trancount - 1, 0);
        -- COMMIT TRANSACTION (managed by caller)
    EXCEPTION WHEN OTHERS THEN
        DECLARE
            v_atx_error_detail TEXT;
            v_atx_error_context TEXT;
        BEGIN
            GET STACKED DIAGNOSTICS v_atx_error_detail = PG_EXCEPTION_DETAIL, v_atx_error_context = PG_EXCEPTION_CONTEXT;
            IF v_trancount > 0 THEN
                BEGIN
                    v_trancount := 0;
                    -- ROLLBACK TRANSACTION: the handler's block rolled back the transaction
                END;
            END IF;
            DECLARE
                v_atx_caller_error TEXT := adventureworks2022_dbo.atx_publish_caller_error((CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 1), '=', 2), '')::INTEGER, 35100) ELSE (CASE SQLSTATE WHEN '23505' THEN 2627 WHEN '23503' THEN 547 WHEN '23514' THEN 547 WHEN '23502' THEN 515 WHEN '22012' THEN 8134 WHEN '22001' THEN 8152 WHEN '22003' THEN 8115 WHEN '22P02' THEN 245 WHEN '22007' THEN 241 WHEN '22008' THEN 242 WHEN '40P01' THEN 1205 WHEN '42P01' THEN 208 WHEN '42703' THEN 207 WHEN 'P0001' THEN 50000 ELSE 50000 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%;state=%;severity=%' THEN NULLIF(split_part(split_part(v_atx_error_detail, ';', 3), '=', 2), '')::INTEGER ELSE (CASE SQLSTATE WHEN '23505' THEN 14 WHEN '40P01' THEN 13 ELSE 16 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN (CASE WHEN split_part(split_part(v_atx_error_detail, ';', 1), '=', 2) = '' THEN 10 ELSE COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 2), '=', 2), '')::INTEGER, 0) END) ELSE 1 END), 'uspUpdateEmployeeHireInfo' /* FLAG:LLM ERROR_PROCEDURE: the name of this routine; SQL Server gives the name of the module that raised the error, which can be a routine that the TRY block runs */, COALESCE(substring(v_atx_error_context from 'line ([0-9]+)')::INTEGER, 0), SQLERRM);
            BEGIN
                DECLARE
                    v_call_arg_1 INTEGER := 0;
                    v_call_arg_2 INTEGER := 0;
                BEGIN
                    CALL adventureworks2022_dbo.usplogerror(p_errorlogid => v_call_arg_1, p_return => v_call_arg_2);
                END;
                v_atx_caller_error := adventureworks2022_dbo.atx_restore_caller_error(v_atx_caller_error);
            END;
        END;
    END;
END;
$$;

DROP PROCEDURE IF EXISTS adventureworks2022_humanresources.uspupdateemployeelogin;

CREATE OR REPLACE PROCEDURE adventureworks2022_humanresources.uspupdateemployeelogin(
    p_businessentityid INTEGER,
    p_organizationnode TEXT,
    p_loginid VARCHAR(256),
    p_jobtitle VARCHAR(50),
    p_hiredate TIMESTAMP(3),
    p_currentflag adventureworks2022_dbo.Flag
)
LANGUAGE plpgsql
SET search_path = adventureworks2022_humanresources, public
AS $$
DECLARE
    v_rowcount INTEGER;
BEGIN

    BEGIN
        UPDATE adventureworks2022_humanresources.employee SET organizationnode = p_organizationnode, loginid = p_loginid, jobtitle = p_jobtitle, hiredate = p_hiredate, currentflag = p_currentflag WHERE businessentityid = p_businessentityid;
        GET DIAGNOSTICS v_rowcount = ROW_COUNT;
    EXCEPTION WHEN OTHERS THEN
        DECLARE
            v_atx_error_detail TEXT;
            v_atx_error_context TEXT;
        BEGIN
            GET STACKED DIAGNOSTICS v_atx_error_detail = PG_EXCEPTION_DETAIL, v_atx_error_context = PG_EXCEPTION_CONTEXT;
            DECLARE
                v_atx_caller_error TEXT := adventureworks2022_dbo.atx_publish_caller_error((CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 1), '=', 2), '')::INTEGER, 35100) ELSE (CASE SQLSTATE WHEN '23505' THEN 2627 WHEN '23503' THEN 547 WHEN '23514' THEN 547 WHEN '23502' THEN 515 WHEN '22012' THEN 8134 WHEN '22001' THEN 8152 WHEN '22003' THEN 8115 WHEN '22P02' THEN 245 WHEN '22007' THEN 241 WHEN '22008' THEN 242 WHEN '40P01' THEN 1205 WHEN '42P01' THEN 208 WHEN '42703' THEN 207 WHEN 'P0001' THEN 50000 ELSE 50000 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%;state=%;severity=%' THEN NULLIF(split_part(split_part(v_atx_error_detail, ';', 3), '=', 2), '')::INTEGER ELSE (CASE SQLSTATE WHEN '23505' THEN 14 WHEN '40P01' THEN 13 ELSE 16 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN (CASE WHEN split_part(split_part(v_atx_error_detail, ';', 1), '=', 2) = '' THEN 10 ELSE COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 2), '=', 2), '')::INTEGER, 0) END) ELSE 1 END), 'uspUpdateEmployeeLogin', COALESCE(substring(v_atx_error_context from 'line ([0-9]+)')::INTEGER, 0), SQLERRM);
            BEGIN
                DECLARE
                    v_call_arg_1 INTEGER := 0;
                    v_call_arg_2 INTEGER := 0;
                BEGIN
                    CALL adventureworks2022_dbo.usplogerror(p_errorlogid => v_call_arg_1, p_return => v_call_arg_2);
                END;
                v_atx_caller_error := adventureworks2022_dbo.atx_restore_caller_error(v_atx_caller_error);
            END;
        END;
    END;
END;
$$;

DROP PROCEDURE IF EXISTS adventureworks2022_humanresources.uspupdateemployeepersonalinfo;

CREATE OR REPLACE PROCEDURE adventureworks2022_humanresources.uspupdateemployeepersonalinfo(
    p_businessentityid INTEGER,
    p_nationalidnumber VARCHAR(15),
    p_birthdate TIMESTAMP(3),
    p_maritalstatus CHAR(1),
    p_gender CHAR(1)
)
LANGUAGE plpgsql
SET search_path = adventureworks2022_humanresources, public
AS $$
DECLARE
    v_rowcount INTEGER;
BEGIN

    BEGIN
        UPDATE adventureworks2022_humanresources.employee SET nationalidnumber = p_nationalidnumber, birthdate = p_birthdate, maritalstatus = p_maritalstatus, gender = p_gender WHERE businessentityid = p_businessentityid;
        GET DIAGNOSTICS v_rowcount = ROW_COUNT;
    EXCEPTION WHEN OTHERS THEN
        DECLARE
            v_atx_error_detail TEXT;
            v_atx_error_context TEXT;
        BEGIN
            GET STACKED DIAGNOSTICS v_atx_error_detail = PG_EXCEPTION_DETAIL, v_atx_error_context = PG_EXCEPTION_CONTEXT;
            DECLARE
                v_atx_caller_error TEXT := adventureworks2022_dbo.atx_publish_caller_error((CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 1), '=', 2), '')::INTEGER, 35100) ELSE (CASE SQLSTATE WHEN '23505' THEN 2627 WHEN '23503' THEN 547 WHEN '23514' THEN 547 WHEN '23502' THEN 515 WHEN '22012' THEN 8134 WHEN '22001' THEN 8152 WHEN '22003' THEN 8115 WHEN '22P02' THEN 245 WHEN '22007' THEN 241 WHEN '22008' THEN 242 WHEN '40P01' THEN 1205 WHEN '42P01' THEN 208 WHEN '42703' THEN 207 WHEN 'P0001' THEN 50000 ELSE 50000 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%;state=%;severity=%' THEN NULLIF(split_part(split_part(v_atx_error_detail, ';', 3), '=', 2), '')::INTEGER ELSE (CASE SQLSTATE WHEN '23505' THEN 14 WHEN '40P01' THEN 13 ELSE 16 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN (CASE WHEN split_part(split_part(v_atx_error_detail, ';', 1), '=', 2) = '' THEN 10 ELSE COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 2), '=', 2), '')::INTEGER, 0) END) ELSE 1 END), 'uspUpdateEmployeePersonalInfo', COALESCE(substring(v_atx_error_context from 'line ([0-9]+)')::INTEGER, 0), SQLERRM);
            BEGIN
                DECLARE
                    v_call_arg_1 INTEGER := 0;
                    v_call_arg_2 INTEGER := 0;
                BEGIN
                    CALL adventureworks2022_dbo.usplogerror(p_errorlogid => v_call_arg_1, p_return => v_call_arg_2);
                END;
                v_atx_caller_error := adventureworks2022_dbo.atx_restore_caller_error(v_atx_caller_error);
            END;
        END;
    END;
END;
$$;

CREATE OR REPLACE FUNCTION adventureworks2022_production.iworkorder_fn()
RETURNS TRIGGER
LANGUAGE plpgsql
SET search_path = adventureworks2022_production, public
AS $$
DECLARE
    v_trancount INTEGER := 0;
    v_rowcount INTEGER;
    v_count INTEGER;
BEGIN
    v_rowcount := (SELECT count(*) FROM new_table);

    v_count := v_rowcount;
    IF v_count = 0 THEN
        RETURN NULL;
    END IF;

    BEGIN
        INSERT INTO adventureworks2022_production.transactionhistory (productid, referenceorderid, transactiontype, transactiondate, quantity, actualcost) SELECT new_table.productid, new_table.workorderid, 'W', CURRENT_TIMESTAMP, new_table.orderqty, 0 FROM new_table;
        GET DIAGNOSTICS v_rowcount = ROW_COUNT;
    EXCEPTION WHEN OTHERS THEN
        DECLARE
            v_atx_error_detail TEXT;
            v_atx_error_context TEXT;
        BEGIN
            GET STACKED DIAGNOSTICS v_atx_error_detail = PG_EXCEPTION_DETAIL, v_atx_error_context = PG_EXCEPTION_CONTEXT;
            DECLARE
                v_atx_caller_error TEXT := adventureworks2022_dbo.atx_publish_caller_error((CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 1), '=', 2), '')::INTEGER, 35100) ELSE (CASE SQLSTATE WHEN '23505' THEN 2627 WHEN '23503' THEN 547 WHEN '23514' THEN 547 WHEN '23502' THEN 515 WHEN '22012' THEN 8134 WHEN '22001' THEN 8152 WHEN '22003' THEN 8115 WHEN '22P02' THEN 245 WHEN '22007' THEN 241 WHEN '22008' THEN 242 WHEN '40P01' THEN 1205 WHEN '42P01' THEN 208 WHEN '42703' THEN 207 WHEN 'P0001' THEN 50000 ELSE 50000 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%;state=%;severity=%' THEN NULLIF(split_part(split_part(v_atx_error_detail, ';', 3), '=', 2), '')::INTEGER ELSE (CASE SQLSTATE WHEN '23505' THEN 14 WHEN '40P01' THEN 13 ELSE 16 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN (CASE WHEN split_part(split_part(v_atx_error_detail, ';', 1), '=', 2) = '' THEN 10 ELSE COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 2), '=', 2), '')::INTEGER, 0) END) ELSE 1 END), 'iWorkOrder' /* FLAG:LLM ERROR_PROCEDURE: the name of this routine; SQL Server gives the name of the module that raised the error, which can be a routine that the TRY block runs */, COALESCE(substring(v_atx_error_context from 'line ([0-9]+)')::INTEGER, 0), SQLERRM);
            BEGIN
                CALL adventureworks2022_dbo.uspprinterror();
                v_atx_caller_error := adventureworks2022_dbo.atx_restore_caller_error(v_atx_caller_error);
            END;
            -- Pattern 1135: a trigger always runs inside a transaction (@@TRANCOUNT > 0), so the source's ROLLBACK always runs:
                RAISE; -- ROLLBACK TRANSACTION: the statement and its transaction roll back
            DECLARE
                v_atx_caller_error TEXT := adventureworks2022_dbo.atx_publish_caller_error((CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 1), '=', 2), '')::INTEGER, 35100) ELSE (CASE SQLSTATE WHEN '23505' THEN 2627 WHEN '23503' THEN 547 WHEN '23514' THEN 547 WHEN '23502' THEN 515 WHEN '22012' THEN 8134 WHEN '22001' THEN 8152 WHEN '22003' THEN 8115 WHEN '22P02' THEN 245 WHEN '22007' THEN 241 WHEN '22008' THEN 242 WHEN '40P01' THEN 1205 WHEN '42P01' THEN 208 WHEN '42703' THEN 207 WHEN 'P0001' THEN 50000 ELSE 50000 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%;state=%;severity=%' THEN NULLIF(split_part(split_part(v_atx_error_detail, ';', 3), '=', 2), '')::INTEGER ELSE (CASE SQLSTATE WHEN '23505' THEN 14 WHEN '40P01' THEN 13 ELSE 16 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN (CASE WHEN split_part(split_part(v_atx_error_detail, ';', 1), '=', 2) = '' THEN 10 ELSE COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 2), '=', 2), '')::INTEGER, 0) END) ELSE 1 END), 'iWorkOrder' /* FLAG:LLM ERROR_PROCEDURE: the name of this routine; SQL Server gives the name of the module that raised the error, which can be a routine that the TRY block runs */, COALESCE(substring(v_atx_error_context from 'line ([0-9]+)')::INTEGER, 0), SQLERRM);
            BEGIN
                DECLARE
                    v_call_arg_1 INTEGER := 0;
                    v_call_arg_2 INTEGER := 0;
                BEGIN
                    CALL adventureworks2022_dbo.usplogerror(p_errorlogid => v_call_arg_1, p_return => v_call_arg_2);
                END;
                v_atx_caller_error := adventureworks2022_dbo.atx_restore_caller_error(v_atx_caller_error);
            END;
        END;
    END;
    RETURN NULL;
END;
$$;

DROP TRIGGER IF EXISTS iworkorder ON adventureworks2022_production.WorkOrder;

CREATE TRIGGER iworkorder
AFTER INSERT ON adventureworks2022_production.WorkOrder
REFERENCING NEW TABLE AS new_table
FOR EACH STATEMENT
EXECUTE FUNCTION adventureworks2022_production.iworkorder_fn();

-- Converted (pattern 1034): UPDATE(ProductID) OR UPDATE(OrderQty) is the trigger's column list (AFTER UPDATE OF productid, orderqty, FOR EACH ROW)
CREATE OR REPLACE FUNCTION adventureworks2022_production.uworkorder_fn()
RETURNS TRIGGER
LANGUAGE plpgsql
SET search_path = adventureworks2022_production, public
AS $$
DECLARE
    v_trancount INTEGER := 0;
    v_rowcount INTEGER;
    v_count INTEGER;
BEGIN
    -- Pattern 1034: the whole body is IF UPDATE(ProductID) OR UPDATE(OrderQty), so the trigger is
    -- AFTER UPDATE OF productid, orderqty ... FOR EACH ROW: it fires when the statement sets one of the columns, also to
    -- the same value, as UPDATE() tests, and never for a statement that touches no row (SQL Server: @@ROWCOUNT = 0 → RETURN).
    v_rowcount := 1;

    v_count := v_rowcount;
    IF v_count = 0 THEN
        RETURN NULL;
    END IF;

    BEGIN
        IF TRUE THEN
            BEGIN
                INSERT INTO adventureworks2022_production.transactionhistory (productid, referenceorderid, transactiontype, transactiondate, quantity) VALUES (NEW.productid, NEW.workorderid, 'W', CURRENT_TIMESTAMP, NEW.orderqty);
                GET DIAGNOSTICS v_rowcount = ROW_COUNT;
            END;
        END IF;
    EXCEPTION WHEN OTHERS THEN
        DECLARE
            v_atx_error_detail TEXT;
            v_atx_error_context TEXT;
        BEGIN
            GET STACKED DIAGNOSTICS v_atx_error_detail = PG_EXCEPTION_DETAIL, v_atx_error_context = PG_EXCEPTION_CONTEXT;
            DECLARE
                v_atx_caller_error TEXT := adventureworks2022_dbo.atx_publish_caller_error((CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 1), '=', 2), '')::INTEGER, 35100) ELSE (CASE SQLSTATE WHEN '23505' THEN 2627 WHEN '23503' THEN 547 WHEN '23514' THEN 547 WHEN '23502' THEN 515 WHEN '22012' THEN 8134 WHEN '22001' THEN 8152 WHEN '22003' THEN 8115 WHEN '22P02' THEN 245 WHEN '22007' THEN 241 WHEN '22008' THEN 242 WHEN '40P01' THEN 1205 WHEN '42P01' THEN 208 WHEN '42703' THEN 207 WHEN 'P0001' THEN 50000 ELSE 50000 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%;state=%;severity=%' THEN NULLIF(split_part(split_part(v_atx_error_detail, ';', 3), '=', 2), '')::INTEGER ELSE (CASE SQLSTATE WHEN '23505' THEN 14 WHEN '40P01' THEN 13 ELSE 16 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN (CASE WHEN split_part(split_part(v_atx_error_detail, ';', 1), '=', 2) = '' THEN 10 ELSE COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 2), '=', 2), '')::INTEGER, 0) END) ELSE 1 END), 'uWorkOrder' /* FLAG:LLM ERROR_PROCEDURE: the name of this routine; SQL Server gives the name of the module that raised the error, which can be a routine that the TRY block runs */, COALESCE(substring(v_atx_error_context from 'line ([0-9]+)')::INTEGER, 0), SQLERRM);
            BEGIN
                CALL adventureworks2022_dbo.uspprinterror();
                v_atx_caller_error := adventureworks2022_dbo.atx_restore_caller_error(v_atx_caller_error);
            END;
            -- Pattern 1135: a trigger always runs inside a transaction (@@TRANCOUNT > 0), so the source's ROLLBACK always runs:
                RAISE; -- ROLLBACK TRANSACTION: the statement and its transaction roll back
            DECLARE
                v_atx_caller_error TEXT := adventureworks2022_dbo.atx_publish_caller_error((CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 1), '=', 2), '')::INTEGER, 35100) ELSE (CASE SQLSTATE WHEN '23505' THEN 2627 WHEN '23503' THEN 547 WHEN '23514' THEN 547 WHEN '23502' THEN 515 WHEN '22012' THEN 8134 WHEN '22001' THEN 8152 WHEN '22003' THEN 8115 WHEN '22P02' THEN 245 WHEN '22007' THEN 241 WHEN '22008' THEN 242 WHEN '40P01' THEN 1205 WHEN '42P01' THEN 208 WHEN '42703' THEN 207 WHEN 'P0001' THEN 50000 ELSE 50000 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%;state=%;severity=%' THEN NULLIF(split_part(split_part(v_atx_error_detail, ';', 3), '=', 2), '')::INTEGER ELSE (CASE SQLSTATE WHEN '23505' THEN 14 WHEN '40P01' THEN 13 ELSE 16 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN (CASE WHEN split_part(split_part(v_atx_error_detail, ';', 1), '=', 2) = '' THEN 10 ELSE COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 2), '=', 2), '')::INTEGER, 0) END) ELSE 1 END), 'uWorkOrder' /* FLAG:LLM ERROR_PROCEDURE: the name of this routine; SQL Server gives the name of the module that raised the error, which can be a routine that the TRY block runs */, COALESCE(substring(v_atx_error_context from 'line ([0-9]+)')::INTEGER, 0), SQLERRM);
            BEGIN
                DECLARE
                    v_call_arg_1 INTEGER := 0;
                    v_call_arg_2 INTEGER := 0;
                BEGIN
                    CALL adventureworks2022_dbo.usplogerror(p_errorlogid => v_call_arg_1, p_return => v_call_arg_2);
                END;
                v_atx_caller_error := adventureworks2022_dbo.atx_restore_caller_error(v_atx_caller_error);
            END;
        END;
    END;
    RETURN NULL;
END;
$$;

DROP TRIGGER IF EXISTS uworkorder ON adventureworks2022_production.WorkOrder;

CREATE TRIGGER uworkorder
AFTER UPDATE OF productid, orderqty ON adventureworks2022_production.WorkOrder
FOR EACH ROW
EXECUTE FUNCTION adventureworks2022_production.uworkorder_fn();

CREATE OR REPLACE FUNCTION adventureworks2022_purchasing.ipurchaseorderdetail_fn()
RETURNS TRIGGER
LANGUAGE plpgsql
SET search_path = adventureworks2022_purchasing, public
AS $$
DECLARE
    v_trancount INTEGER := 0;
    v_rowcount INTEGER;
    v_count INTEGER;
BEGIN
    v_rowcount := (SELECT count(*) FROM new_table);

    v_count := v_rowcount;
    IF v_count = 0 THEN
        RETURN NULL;
    END IF;

    BEGIN
        INSERT INTO adventureworks2022_production.transactionhistory (productid, referenceorderid, referenceorderlineid, transactiontype, transactiondate, quantity, actualcost) SELECT new_table.productid, new_table.purchaseorderid, new_table.purchaseorderdetailid, 'P', CURRENT_TIMESTAMP, new_table.orderqty, new_table.unitprice FROM new_table INNER JOIN adventureworks2022_purchasing.purchaseorderheader ON new_table.purchaseorderid = adventureworks2022_purchasing.purchaseorderheader.purchaseorderid;
        GET DIAGNOSTICS v_rowcount = ROW_COUNT;
        UPDATE adventureworks2022_purchasing.purchaseorderheader SET subtotal = (SELECT SUM(adventureworks2022_purchasing.purchaseorderdetail.linetotal) FROM adventureworks2022_purchasing.purchaseorderdetail WHERE adventureworks2022_purchasing.purchaseorderheader.purchaseorderid = adventureworks2022_purchasing.purchaseorderdetail.purchaseorderid) WHERE adventureworks2022_purchasing.purchaseorderheader.purchaseorderid IN (SELECT new_table.purchaseorderid FROM new_table);
        GET DIAGNOSTICS v_rowcount = ROW_COUNT;
    EXCEPTION WHEN OTHERS THEN
        DECLARE
            v_atx_error_detail TEXT;
            v_atx_error_context TEXT;
        BEGIN
            GET STACKED DIAGNOSTICS v_atx_error_detail = PG_EXCEPTION_DETAIL, v_atx_error_context = PG_EXCEPTION_CONTEXT;
            DECLARE
                v_atx_caller_error TEXT := adventureworks2022_dbo.atx_publish_caller_error((CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 1), '=', 2), '')::INTEGER, 35100) ELSE (CASE SQLSTATE WHEN '23505' THEN 2627 WHEN '23503' THEN 547 WHEN '23514' THEN 547 WHEN '23502' THEN 515 WHEN '22012' THEN 8134 WHEN '22001' THEN 8152 WHEN '22003' THEN 8115 WHEN '22P02' THEN 245 WHEN '22007' THEN 241 WHEN '22008' THEN 242 WHEN '40P01' THEN 1205 WHEN '42P01' THEN 208 WHEN '42703' THEN 207 WHEN 'P0001' THEN 50000 ELSE 50000 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%;state=%;severity=%' THEN NULLIF(split_part(split_part(v_atx_error_detail, ';', 3), '=', 2), '')::INTEGER ELSE (CASE SQLSTATE WHEN '23505' THEN 14 WHEN '40P01' THEN 13 ELSE 16 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN (CASE WHEN split_part(split_part(v_atx_error_detail, ';', 1), '=', 2) = '' THEN 10 ELSE COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 2), '=', 2), '')::INTEGER, 0) END) ELSE 1 END), 'iPurchaseOrderDetail' /* FLAG:LLM ERROR_PROCEDURE: the name of this routine; SQL Server gives the name of the module that raised the error, which can be a routine that the TRY block runs */, COALESCE(substring(v_atx_error_context from 'line ([0-9]+)')::INTEGER, 0), SQLERRM);
            BEGIN
                CALL adventureworks2022_dbo.uspprinterror();
                v_atx_caller_error := adventureworks2022_dbo.atx_restore_caller_error(v_atx_caller_error);
            END;
            -- Pattern 1135: a trigger always runs inside a transaction (@@TRANCOUNT > 0), so the source's ROLLBACK always runs:
                RAISE; -- ROLLBACK TRANSACTION: the statement and its transaction roll back
            DECLARE
                v_atx_caller_error TEXT := adventureworks2022_dbo.atx_publish_caller_error((CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 1), '=', 2), '')::INTEGER, 35100) ELSE (CASE SQLSTATE WHEN '23505' THEN 2627 WHEN '23503' THEN 547 WHEN '23514' THEN 547 WHEN '23502' THEN 515 WHEN '22012' THEN 8134 WHEN '22001' THEN 8152 WHEN '22003' THEN 8115 WHEN '22P02' THEN 245 WHEN '22007' THEN 241 WHEN '22008' THEN 242 WHEN '40P01' THEN 1205 WHEN '42P01' THEN 208 WHEN '42703' THEN 207 WHEN 'P0001' THEN 50000 ELSE 50000 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%;state=%;severity=%' THEN NULLIF(split_part(split_part(v_atx_error_detail, ';', 3), '=', 2), '')::INTEGER ELSE (CASE SQLSTATE WHEN '23505' THEN 14 WHEN '40P01' THEN 13 ELSE 16 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN (CASE WHEN split_part(split_part(v_atx_error_detail, ';', 1), '=', 2) = '' THEN 10 ELSE COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 2), '=', 2), '')::INTEGER, 0) END) ELSE 1 END), 'iPurchaseOrderDetail' /* FLAG:LLM ERROR_PROCEDURE: the name of this routine; SQL Server gives the name of the module that raised the error, which can be a routine that the TRY block runs */, COALESCE(substring(v_atx_error_context from 'line ([0-9]+)')::INTEGER, 0), SQLERRM);
            BEGIN
                DECLARE
                    v_call_arg_1 INTEGER := 0;
                    v_call_arg_2 INTEGER := 0;
                BEGIN
                    CALL adventureworks2022_dbo.usplogerror(p_errorlogid => v_call_arg_1, p_return => v_call_arg_2);
                END;
                v_atx_caller_error := adventureworks2022_dbo.atx_restore_caller_error(v_atx_caller_error);
            END;
        END;
    END;
    RETURN NULL;
END;
$$;

DROP TRIGGER IF EXISTS ipurchaseorderdetail ON adventureworks2022_purchasing.PurchaseOrderDetail;

CREATE TRIGGER ipurchaseorderdetail
AFTER INSERT ON adventureworks2022_purchasing.PurchaseOrderDetail
REFERENCING NEW TABLE AS new_table
FOR EACH STATEMENT
EXECUTE FUNCTION adventureworks2022_purchasing.ipurchaseorderdetail_fn();

-- Converted (pattern 1034): UPDATE(ProductID) OR UPDATE(OrderQty) OR UPDATE(UnitPrice) is the trigger's column list (AFTER UPDATE OF productid, orderqty, unitprice, FOR EACH ROW); its own write of modifieddate does not fire it again
CREATE OR REPLACE FUNCTION adventureworks2022_purchasing.upurchaseorderdetail_fn()
RETURNS TRIGGER
LANGUAGE plpgsql
SET search_path = adventureworks2022_purchasing, public
AS $$
DECLARE
    v_trancount INTEGER := 0;
    v_rowcount INTEGER;
    v_count INTEGER;
BEGIN
    -- Pattern 1034: the whole body is IF UPDATE(ProductID) OR UPDATE(OrderQty) OR UPDATE(UnitPrice), so the trigger is
    -- AFTER UPDATE OF productid, orderqty, unitprice ... FOR EACH ROW: it fires when the statement sets one of the columns,
    -- also to the same value, as UPDATE() tests. Its own UPDATE of modifieddate sets none of them, so it does not fire
    -- this trigger again (SQL Server: RECURSIVE_TRIGGERS OFF). A statement that touches no row does not fire it.
    v_rowcount := 1;

    v_count := v_rowcount;
    IF v_count = 0 THEN
        RETURN NULL;
    END IF;

    BEGIN
        IF TRUE THEN
            BEGIN
                INSERT INTO adventureworks2022_production.transactionhistory (productid, referenceorderid, referenceorderlineid, transactiontype, transactiondate, quantity, actualcost) SELECT NEW.productid, NEW.purchaseorderid, NEW.purchaseorderdetailid, 'P', CURRENT_TIMESTAMP, NEW.orderqty, NEW.unitprice FROM adventureworks2022_purchasing.purchaseorderdetail WHERE NEW.purchaseorderid = adventureworks2022_purchasing.purchaseorderdetail.purchaseorderid;
                GET DIAGNOSTICS v_rowcount = ROW_COUNT;
                UPDATE adventureworks2022_purchasing.purchaseorderheader SET subtotal = (SELECT SUM(adventureworks2022_purchasing.purchaseorderdetail.linetotal) FROM adventureworks2022_purchasing.purchaseorderdetail WHERE adventureworks2022_purchasing.purchaseorderheader.purchaseorderid = adventureworks2022_purchasing.purchaseorderdetail.purchaseorderid) WHERE adventureworks2022_purchasing.purchaseorderheader.purchaseorderid = NEW.purchaseorderid;
                GET DIAGNOSTICS v_rowcount = ROW_COUNT;
                UPDATE adventureworks2022_purchasing.purchaseorderdetail SET modifieddate = CURRENT_TIMESTAMP WHERE NEW.purchaseorderid = adventureworks2022_purchasing.purchaseorderdetail.purchaseorderid AND NEW.purchaseorderdetailid = adventureworks2022_purchasing.purchaseorderdetail.purchaseorderdetailid;
                GET DIAGNOSTICS v_rowcount = ROW_COUNT;
            END;
        END IF;
    EXCEPTION WHEN OTHERS THEN
        DECLARE
            v_atx_error_detail TEXT;
            v_atx_error_context TEXT;
        BEGIN
            GET STACKED DIAGNOSTICS v_atx_error_detail = PG_EXCEPTION_DETAIL, v_atx_error_context = PG_EXCEPTION_CONTEXT;
            DECLARE
                v_atx_caller_error TEXT := adventureworks2022_dbo.atx_publish_caller_error((CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 1), '=', 2), '')::INTEGER, 35100) ELSE (CASE SQLSTATE WHEN '23505' THEN 2627 WHEN '23503' THEN 547 WHEN '23514' THEN 547 WHEN '23502' THEN 515 WHEN '22012' THEN 8134 WHEN '22001' THEN 8152 WHEN '22003' THEN 8115 WHEN '22P02' THEN 245 WHEN '22007' THEN 241 WHEN '22008' THEN 242 WHEN '40P01' THEN 1205 WHEN '42P01' THEN 208 WHEN '42703' THEN 207 WHEN 'P0001' THEN 50000 ELSE 50000 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%;state=%;severity=%' THEN NULLIF(split_part(split_part(v_atx_error_detail, ';', 3), '=', 2), '')::INTEGER ELSE (CASE SQLSTATE WHEN '23505' THEN 14 WHEN '40P01' THEN 13 ELSE 16 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN (CASE WHEN split_part(split_part(v_atx_error_detail, ';', 1), '=', 2) = '' THEN 10 ELSE COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 2), '=', 2), '')::INTEGER, 0) END) ELSE 1 END), 'uPurchaseOrderDetail' /* FLAG:LLM ERROR_PROCEDURE: the name of this routine; SQL Server gives the name of the module that raised the error, which can be a routine that the TRY block runs */, COALESCE(substring(v_atx_error_context from 'line ([0-9]+)')::INTEGER, 0), SQLERRM);
            BEGIN
                CALL adventureworks2022_dbo.uspprinterror();
                v_atx_caller_error := adventureworks2022_dbo.atx_restore_caller_error(v_atx_caller_error);
            END;
            -- Pattern 1135: a trigger always runs inside a transaction (@@TRANCOUNT > 0), so the source's ROLLBACK always runs:
                RAISE; -- ROLLBACK TRANSACTION: the statement and its transaction roll back
            DECLARE
                v_atx_caller_error TEXT := adventureworks2022_dbo.atx_publish_caller_error((CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 1), '=', 2), '')::INTEGER, 35100) ELSE (CASE SQLSTATE WHEN '23505' THEN 2627 WHEN '23503' THEN 547 WHEN '23514' THEN 547 WHEN '23502' THEN 515 WHEN '22012' THEN 8134 WHEN '22001' THEN 8152 WHEN '22003' THEN 8115 WHEN '22P02' THEN 245 WHEN '22007' THEN 241 WHEN '22008' THEN 242 WHEN '40P01' THEN 1205 WHEN '42P01' THEN 208 WHEN '42703' THEN 207 WHEN 'P0001' THEN 50000 ELSE 50000 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%;state=%;severity=%' THEN NULLIF(split_part(split_part(v_atx_error_detail, ';', 3), '=', 2), '')::INTEGER ELSE (CASE SQLSTATE WHEN '23505' THEN 14 WHEN '40P01' THEN 13 ELSE 16 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN (CASE WHEN split_part(split_part(v_atx_error_detail, ';', 1), '=', 2) = '' THEN 10 ELSE COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 2), '=', 2), '')::INTEGER, 0) END) ELSE 1 END), 'uPurchaseOrderDetail' /* FLAG:LLM ERROR_PROCEDURE: the name of this routine; SQL Server gives the name of the module that raised the error, which can be a routine that the TRY block runs */, COALESCE(substring(v_atx_error_context from 'line ([0-9]+)')::INTEGER, 0), SQLERRM);
            BEGIN
                DECLARE
                    v_call_arg_1 INTEGER := 0;
                    v_call_arg_2 INTEGER := 0;
                BEGIN
                    CALL adventureworks2022_dbo.usplogerror(p_errorlogid => v_call_arg_1, p_return => v_call_arg_2);
                END;
                v_atx_caller_error := adventureworks2022_dbo.atx_restore_caller_error(v_atx_caller_error);
            END;
        END;
    END;
    RETURN NULL;
END;
$$;

DROP TRIGGER IF EXISTS upurchaseorderdetail ON adventureworks2022_purchasing.PurchaseOrderDetail;

CREATE TRIGGER upurchaseorderdetail
AFTER UPDATE OF productid, orderqty, unitprice ON adventureworks2022_purchasing.PurchaseOrderDetail
FOR EACH ROW
EXECUTE FUNCTION adventureworks2022_purchasing.upurchaseorderdetail_fn();

-- FLAG:LLM UPDATE(Status) compares the old and the new values; SQL Server tests whether the statement sets the column, also with the same value
-- FLAG:LLM trigger upurchaseorderheader writes its own table: a firing that its own write causes returns at once, as SQL Server's RECURSIVE_TRIGGERS OFF skips it
CREATE OR REPLACE FUNCTION adventureworks2022_purchasing.upurchaseorderheader_fn()
RETURNS TRIGGER
LANGUAGE plpgsql
SET search_path = adventureworks2022_purchasing, public
AS $$
DECLARE
    v_trancount INTEGER := 0;
    v_rowcount INTEGER;
    v_count INTEGER;
BEGIN
    IF position(',' || (pg_trigger_depth() - 1) || ',' IN current_setting('atx_self_firing.t_upurchaseorderheader_fn_19f58088', true)) > 0 THEN
        RETURN NULL;
    END IF;
    PERFORM set_config('atx_self_firing.t_upurchaseorderheader_fn_19f58088', coalesce(nullif(current_setting('atx_self_firing.t_upurchaseorderheader_fn_19f58088', true), ''), ',') || pg_trigger_depth() || ',', true);
    v_rowcount := (SELECT count(*) FROM new_table);

    v_count := v_rowcount;
    IF v_count = 0 THEN
        PERFORM set_config('atx_self_firing.t_upurchaseorderheader_fn_19f58088', replace(current_setting('atx_self_firing.t_upurchaseorderheader_fn_19f58088', true), ',' || pg_trigger_depth() || ',', ','), true); RETURN NULL;
    END IF;

    BEGIN
        IF NOT EXISTS (SELECT 1 FROM new_table AS n JOIN old_table AS o ON n.purchaseorderid = o.purchaseorderid WHERE n.status IS DISTINCT FROM o.status) THEN
            BEGIN
                UPDATE adventureworks2022_purchasing.purchaseorderheader SET revisionnumber = adventureworks2022_purchasing.purchaseorderheader.revisionnumber + 1 WHERE adventureworks2022_purchasing.purchaseorderheader.purchaseorderid IN (SELECT new_table.purchaseorderid FROM new_table);
                GET DIAGNOSTICS v_rowcount = ROW_COUNT;
            END;
        END IF;
    EXCEPTION WHEN OTHERS THEN
        DECLARE
            v_atx_error_detail TEXT;
            v_atx_error_context TEXT;
        BEGIN
            GET STACKED DIAGNOSTICS v_atx_error_detail = PG_EXCEPTION_DETAIL, v_atx_error_context = PG_EXCEPTION_CONTEXT;
            DECLARE
                v_atx_caller_error TEXT := adventureworks2022_dbo.atx_publish_caller_error((CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 1), '=', 2), '')::INTEGER, 35100) ELSE (CASE SQLSTATE WHEN '23505' THEN 2627 WHEN '23503' THEN 547 WHEN '23514' THEN 547 WHEN '23502' THEN 515 WHEN '22012' THEN 8134 WHEN '22001' THEN 8152 WHEN '22003' THEN 8115 WHEN '22P02' THEN 245 WHEN '22007' THEN 241 WHEN '22008' THEN 242 WHEN '40P01' THEN 1205 WHEN '42P01' THEN 208 WHEN '42703' THEN 207 WHEN 'P0001' THEN 50000 ELSE 50000 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%;state=%;severity=%' THEN NULLIF(split_part(split_part(v_atx_error_detail, ';', 3), '=', 2), '')::INTEGER ELSE (CASE SQLSTATE WHEN '23505' THEN 14 WHEN '40P01' THEN 13 ELSE 16 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN (CASE WHEN split_part(split_part(v_atx_error_detail, ';', 1), '=', 2) = '' THEN 10 ELSE COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 2), '=', 2), '')::INTEGER, 0) END) ELSE 1 END), 'uPurchaseOrderHeader', COALESCE(substring(v_atx_error_context from 'line ([0-9]+)')::INTEGER, 0), SQLERRM);
            BEGIN
                CALL adventureworks2022_dbo.uspprinterror();
                v_atx_caller_error := adventureworks2022_dbo.atx_restore_caller_error(v_atx_caller_error);
            END;
            -- Pattern 1135: a trigger always runs inside a transaction (@@TRANCOUNT > 0), so the source's ROLLBACK always runs:
                RAISE; -- ROLLBACK TRANSACTION: the statement and its transaction roll back
            DECLARE
                v_atx_caller_error TEXT := adventureworks2022_dbo.atx_publish_caller_error((CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 1), '=', 2), '')::INTEGER, 35100) ELSE (CASE SQLSTATE WHEN '23505' THEN 2627 WHEN '23503' THEN 547 WHEN '23514' THEN 547 WHEN '23502' THEN 515 WHEN '22012' THEN 8134 WHEN '22001' THEN 8152 WHEN '22003' THEN 8115 WHEN '22P02' THEN 245 WHEN '22007' THEN 241 WHEN '22008' THEN 242 WHEN '40P01' THEN 1205 WHEN '42P01' THEN 208 WHEN '42703' THEN 207 WHEN 'P0001' THEN 50000 ELSE 50000 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%;state=%;severity=%' THEN NULLIF(split_part(split_part(v_atx_error_detail, ';', 3), '=', 2), '')::INTEGER ELSE (CASE SQLSTATE WHEN '23505' THEN 14 WHEN '40P01' THEN 13 ELSE 16 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN (CASE WHEN split_part(split_part(v_atx_error_detail, ';', 1), '=', 2) = '' THEN 10 ELSE COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 2), '=', 2), '')::INTEGER, 0) END) ELSE 1 END), 'uPurchaseOrderHeader', COALESCE(substring(v_atx_error_context from 'line ([0-9]+)')::INTEGER, 0), SQLERRM);
            BEGIN
                DECLARE
                    v_call_arg_1 INTEGER := 0;
                    v_call_arg_2 INTEGER := 0;
                BEGIN
                    CALL adventureworks2022_dbo.usplogerror(p_errorlogid => v_call_arg_1, p_return => v_call_arg_2);
                END;
                v_atx_caller_error := adventureworks2022_dbo.atx_restore_caller_error(v_atx_caller_error);
            END;
        END;
    END;
    PERFORM set_config('atx_self_firing.t_upurchaseorderheader_fn_19f58088', replace(current_setting('atx_self_firing.t_upurchaseorderheader_fn_19f58088', true), ',' || pg_trigger_depth() || ',', ','), true);
    RETURN NULL;
END;
$$;

DROP TRIGGER IF EXISTS upurchaseorderheader ON adventureworks2022_purchasing.PurchaseOrderHeader;

CREATE TRIGGER upurchaseorderheader
AFTER UPDATE ON adventureworks2022_purchasing.PurchaseOrderHeader
REFERENCING NEW TABLE AS new_table OLD TABLE AS old_table
FOR EACH STATEMENT
EXECUTE FUNCTION adventureworks2022_purchasing.upurchaseorderheader_fn();

-- Converted (pattern 1027): INSTEAD OF DELETE trigger dvendor on adventureworks2022_purchasing.Vendor is a BEFORE DELETE FOR EACH ROW trigger that prints the source message and aborts the delete, as SQL Server's trigger ROLLBACK does
CREATE OR REPLACE FUNCTION adventureworks2022_purchasing.dvendor_fn()
RETURNS TRIGGER
LANGUAGE plpgsql
SET search_path = adventureworks2022_purchasing, public
AS $$
DECLARE
    v_deletecount INTEGER;
BEGIN
    -- Pattern 1027: INSTEAD OF DELETE on a table becomes BEFORE DELETE ... FOR EACH ROW (PostgreSQL INSTEAD OF triggers are
    -- view-only, and a BEFORE trigger cannot read transition tables). The trigger fires only for a row being deleted, so
    -- SQL Server's "@@ROWCOUNT = 0 → RETURN" and "@DeleteCount > 0" checks hold whenever it runs.
    v_deletecount := 1;
    IF v_deletecount > 0 THEN
        -- RAISERROR severity 10 is informational: a message, not an error.
        RAISE NOTICE 'Vendors cannot be deleted. They can only be marked as not active.';
        -- Pattern 1135: inside a trigger @@TRANCOUNT is always > 0, so the ROLLBACK TRANSACTION always runs. It is not an
        -- error (the CATCH block does not run); SQL Server rolls the transaction back and aborts the batch with error 3609.
        -- RAISE EXCEPTION rolls the DELETE and its transaction back the same way.
        RAISE EXCEPTION USING
            MESSAGE = 'The transaction ended in the trigger. The batch has been aborted.',
            DETAIL = 'error_number=3609;state=1;severity=16',
            ERRCODE = '40000';
    END IF;
    -- INSTEAD OF: the row is never deleted.
    RETURN NULL;
END;
$$;

DROP TRIGGER IF EXISTS dvendor ON adventureworks2022_purchasing.Vendor;

CREATE TRIGGER dvendor
BEFORE DELETE ON adventureworks2022_purchasing.Vendor
FOR EACH ROW
EXECUTE FUNCTION adventureworks2022_purchasing.dvendor_fn();

-- Converted (pattern 1028): the XML .modify() of Person.Demographics TotalPurchaseYTD is a read-modify-write (xpath + regexp_replace) in each branch
-- FLAG:LLM UPDATE(ProductID) compares the old and the new values; SQL Server tests whether the statement sets the column, also with the same value
-- FLAG:LLM UPDATE(OrderQty) compares the old and the new values; SQL Server tests whether the statement sets the column, also with the same value
-- FLAG:LLM UPDATE(UnitPrice) compares the old and the new values; SQL Server tests whether the statement sets the column, also with the same value
-- FLAG:LLM UPDATE(UnitPriceDiscount) compares the old and the new values; SQL Server tests whether the statement sets the column, also with the same value
CREATE OR REPLACE FUNCTION adventureworks2022_sales.idusalesorderdetail_fn()
RETURNS TRIGGER
LANGUAGE plpgsql
SET search_path = adventureworks2022_sales, public
AS $$
DECLARE
    v_trancount INTEGER := 0;
    v_rowcount INTEGER;
    v_count INTEGER;
BEGIN
    IF TG_OP = 'INSERT' THEN
        v_rowcount := (SELECT count(*) FROM new_table);

        v_count := v_rowcount;
        IF v_count = 0 THEN
            RETURN NULL;
        END IF;

        BEGIN
            IF TRUE OR TRUE OR TRUE OR TRUE THEN
                BEGIN
                    INSERT INTO adventureworks2022_production.transactionhistory (productid, referenceorderid, referenceorderlineid, transactiontype, transactiondate, quantity, actualcost) SELECT new_table.productid, new_table.salesorderid, new_table.salesorderdetailid, 'S', CURRENT_TIMESTAMP, new_table.orderqty, new_table.unitprice FROM new_table INNER JOIN adventureworks2022_sales.salesorderheader ON new_table.salesorderid = adventureworks2022_sales.salesorderheader.salesorderid;
                    GET DIAGNOSTICS v_rowcount = ROW_COUNT;
                    -- Pattern 1028: the source XML modify of Demographics that replaces the value of TotalPurchaseYTD with that
                    -- value plus inserted.LineTotal is a read-modify-write: xpath reads the value, regexp_replace writes the sum
                    -- back as the element text. A person whose Demographics has no non-empty TotalPurchaseYTD is left unchanged.
                    UPDATE adventureworks2022_person.person AS per
                    SET demographics = CAST(regexp_replace(CAST(per.demographics AS TEXT), '<TotalPurchaseYTD>.*?</TotalPurchaseYTD>', '<TotalPurchaseYTD>' || CAST(CAST(array_to_string(xpath('string(/s:IndividualSurvey/s:TotalPurchaseYTD)', per.demographics, CAST('{{s,http://schemas.microsoft.com/sqlserver/2004/07/adventure-works/IndividualSurvey}}' AS TEXT ARRAY)), '') AS NUMERIC) + inserted.linetotal AS TEXT) || '</TotalPurchaseYTD>') AS XML)
                    FROM new_table AS inserted
                    INNER JOIN adventureworks2022_sales.salesorderheader AS soh ON inserted.salesorderid = soh.salesorderid
                    INNER JOIN adventureworks2022_sales.customer AS c ON soh.customerid = c.customerid
                    WHERE c.personid = per.businessentityid
                      AND xpath_exists('/s:IndividualSurvey/s:TotalPurchaseYTD/text()', per.demographics, CAST('{{s,http://schemas.microsoft.com/sqlserver/2004/07/adventure-works/IndividualSurvey}}' AS TEXT ARRAY))
                      AND btrim(array_to_string(xpath('string(/s:IndividualSurvey/s:TotalPurchaseYTD)', per.demographics, CAST('{{s,http://schemas.microsoft.com/sqlserver/2004/07/adventure-works/IndividualSurvey}}' AS TEXT ARRAY)), '')) <> '';
                    GET DIAGNOSTICS v_rowcount = ROW_COUNT;
                END;
            END IF;
            UPDATE adventureworks2022_sales.salesorderheader SET subtotal = (SELECT SUM(adventureworks2022_sales.salesorderdetail.linetotal) FROM adventureworks2022_sales.salesorderdetail WHERE adventureworks2022_sales.salesorderheader.salesorderid = adventureworks2022_sales.salesorderdetail.salesorderid) WHERE adventureworks2022_sales.salesorderheader.salesorderid IN (SELECT new_table.salesorderid FROM new_table);
            GET DIAGNOSTICS v_rowcount = ROW_COUNT;
            -- The second XML modify of the source subtracts deleted.LineTotal: an INSERT has no deleted rows, so it
            -- changes nothing here.
        EXCEPTION WHEN OTHERS THEN
            DECLARE
                v_atx_error_detail TEXT;
                v_atx_error_context TEXT;
            BEGIN
                GET STACKED DIAGNOSTICS v_atx_error_detail = PG_EXCEPTION_DETAIL, v_atx_error_context = PG_EXCEPTION_CONTEXT;
                DECLARE
                    v_atx_caller_error TEXT := adventureworks2022_dbo.atx_publish_caller_error((CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 1), '=', 2), '')::INTEGER, 35100) ELSE (CASE SQLSTATE WHEN '23505' THEN 2627 WHEN '23503' THEN 547 WHEN '23514' THEN 547 WHEN '23502' THEN 515 WHEN '22012' THEN 8134 WHEN '22001' THEN 8152 WHEN '22003' THEN 8115 WHEN '22P02' THEN 245 WHEN '22007' THEN 241 WHEN '22008' THEN 242 WHEN '40P01' THEN 1205 WHEN '42P01' THEN 208 WHEN '42703' THEN 207 WHEN 'P0001' THEN 50000 ELSE 50000 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%;state=%;severity=%' THEN NULLIF(split_part(split_part(v_atx_error_detail, ';', 3), '=', 2), '')::INTEGER ELSE (CASE SQLSTATE WHEN '23505' THEN 14 WHEN '40P01' THEN 13 ELSE 16 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN (CASE WHEN split_part(split_part(v_atx_error_detail, ';', 1), '=', 2) = '' THEN 10 ELSE COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 2), '=', 2), '')::INTEGER, 0) END) ELSE 1 END), 'iduSalesOrderDetail' /* FLAG:LLM ERROR_PROCEDURE: the name of this routine; SQL Server gives the name of the module that raised the error, which can be a routine that the TRY block runs */, COALESCE(substring(v_atx_error_context from 'line ([0-9]+)')::INTEGER, 0), SQLERRM);
                BEGIN
                    CALL adventureworks2022_dbo.uspprinterror();
                    v_atx_caller_error := adventureworks2022_dbo.atx_restore_caller_error(v_atx_caller_error);
                END;
                -- Pattern 1135: a trigger always runs inside a transaction (@@TRANCOUNT > 0), so the source's ROLLBACK always runs:
                    RAISE; -- ROLLBACK TRANSACTION: the statement and its transaction roll back
                DECLARE
                    v_atx_caller_error TEXT := adventureworks2022_dbo.atx_publish_caller_error((CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 1), '=', 2), '')::INTEGER, 35100) ELSE (CASE SQLSTATE WHEN '23505' THEN 2627 WHEN '23503' THEN 547 WHEN '23514' THEN 547 WHEN '23502' THEN 515 WHEN '22012' THEN 8134 WHEN '22001' THEN 8152 WHEN '22003' THEN 8115 WHEN '22P02' THEN 245 WHEN '22007' THEN 241 WHEN '22008' THEN 242 WHEN '40P01' THEN 1205 WHEN '42P01' THEN 208 WHEN '42703' THEN 207 WHEN 'P0001' THEN 50000 ELSE 50000 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%;state=%;severity=%' THEN NULLIF(split_part(split_part(v_atx_error_detail, ';', 3), '=', 2), '')::INTEGER ELSE (CASE SQLSTATE WHEN '23505' THEN 14 WHEN '40P01' THEN 13 ELSE 16 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN (CASE WHEN split_part(split_part(v_atx_error_detail, ';', 1), '=', 2) = '' THEN 10 ELSE COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 2), '=', 2), '')::INTEGER, 0) END) ELSE 1 END), 'iduSalesOrderDetail' /* FLAG:LLM ERROR_PROCEDURE: the name of this routine; SQL Server gives the name of the module that raised the error, which can be a routine that the TRY block runs */, COALESCE(substring(v_atx_error_context from 'line ([0-9]+)')::INTEGER, 0), SQLERRM);
                BEGIN
                    DECLARE
                        v_call_arg_1 INTEGER := 0;
                        v_call_arg_2 INTEGER := 0;
                    BEGIN
                        CALL adventureworks2022_dbo.usplogerror(p_errorlogid => v_call_arg_1, p_return => v_call_arg_2);
                    END;
                    v_atx_caller_error := adventureworks2022_dbo.atx_restore_caller_error(v_atx_caller_error);
                END;
            END;
        END;
    ELSIF TG_OP = 'UPDATE' THEN
        v_rowcount := (SELECT count(*) FROM new_table);

        v_count := v_rowcount;
        IF v_count = 0 THEN
            RETURN NULL;
        END IF;

        BEGIN
            IF EXISTS (SELECT 1 FROM new_table AS n JOIN old_table AS o ON n.salesorderid = o.salesorderid AND n.salesorderdetailid = o.salesorderdetailid WHERE n.productid IS DISTINCT FROM o.productid) OR EXISTS (SELECT 1 FROM new_table AS n JOIN old_table AS o ON n.salesorderid = o.salesorderid AND n.salesorderdetailid = o.salesorderdetailid WHERE n.orderqty IS DISTINCT FROM o.orderqty) OR EXISTS (SELECT 1 FROM new_table AS n JOIN old_table AS o ON n.salesorderid = o.salesorderid AND n.salesorderdetailid = o.salesorderdetailid WHERE n.unitprice IS DISTINCT FROM o.unitprice) OR EXISTS (SELECT 1 FROM new_table AS n JOIN old_table AS o ON n.salesorderid = o.salesorderid AND n.salesorderdetailid = o.salesorderdetailid WHERE n.unitpricediscount IS DISTINCT FROM o.unitpricediscount) THEN
                BEGIN
                    INSERT INTO adventureworks2022_production.transactionhistory (productid, referenceorderid, referenceorderlineid, transactiontype, transactiondate, quantity, actualcost) SELECT new_table.productid, new_table.salesorderid, new_table.salesorderdetailid, 'S', CURRENT_TIMESTAMP, new_table.orderqty, new_table.unitprice FROM new_table INNER JOIN adventureworks2022_sales.salesorderheader ON new_table.salesorderid = adventureworks2022_sales.salesorderheader.salesorderid;
                    GET DIAGNOSTICS v_rowcount = ROW_COUNT;
                    -- Pattern 1028: XML modify of Demographics (TotalPurchaseYTD plus inserted.LineTotal) as a read-modify-write.
                    UPDATE adventureworks2022_person.person AS per
                    SET demographics = CAST(regexp_replace(CAST(per.demographics AS TEXT), '<TotalPurchaseYTD>.*?</TotalPurchaseYTD>', '<TotalPurchaseYTD>' || CAST(CAST(array_to_string(xpath('string(/s:IndividualSurvey/s:TotalPurchaseYTD)', per.demographics, CAST('{{s,http://schemas.microsoft.com/sqlserver/2004/07/adventure-works/IndividualSurvey}}' AS TEXT ARRAY)), '') AS NUMERIC) + inserted.linetotal AS TEXT) || '</TotalPurchaseYTD>') AS XML)
                    FROM new_table AS inserted
                    INNER JOIN adventureworks2022_sales.salesorderheader AS soh ON inserted.salesorderid = soh.salesorderid
                    INNER JOIN adventureworks2022_sales.customer AS c ON soh.customerid = c.customerid
                    WHERE c.personid = per.businessentityid
                      AND xpath_exists('/s:IndividualSurvey/s:TotalPurchaseYTD/text()', per.demographics, CAST('{{s,http://schemas.microsoft.com/sqlserver/2004/07/adventure-works/IndividualSurvey}}' AS TEXT ARRAY))
                      AND btrim(array_to_string(xpath('string(/s:IndividualSurvey/s:TotalPurchaseYTD)', per.demographics, CAST('{{s,http://schemas.microsoft.com/sqlserver/2004/07/adventure-works/IndividualSurvey}}' AS TEXT ARRAY)), '')) <> '';
                    GET DIAGNOSTICS v_rowcount = ROW_COUNT;
                END;
            END IF;
            UPDATE adventureworks2022_sales.salesorderheader SET subtotal = (SELECT SUM(adventureworks2022_sales.salesorderdetail.linetotal) FROM adventureworks2022_sales.salesorderdetail WHERE adventureworks2022_sales.salesorderheader.salesorderid = adventureworks2022_sales.salesorderdetail.salesorderid) WHERE adventureworks2022_sales.salesorderheader.salesorderid IN (SELECT new_table.salesorderid FROM new_table);
            GET DIAGNOSTICS v_rowcount = ROW_COUNT;
            -- Pattern 1028: XML modify of Demographics (TotalPurchaseYTD minus deleted.LineTotal) as a read-modify-write.
            UPDATE adventureworks2022_person.person AS per
            SET demographics = CAST(regexp_replace(CAST(per.demographics AS TEXT), '<TotalPurchaseYTD>.*?</TotalPurchaseYTD>', '<TotalPurchaseYTD>' || CAST(CAST(array_to_string(xpath('string(/s:IndividualSurvey/s:TotalPurchaseYTD)', per.demographics, CAST('{{s,http://schemas.microsoft.com/sqlserver/2004/07/adventure-works/IndividualSurvey}}' AS TEXT ARRAY)), '') AS NUMERIC) - deleted.linetotal AS TEXT) || '</TotalPurchaseYTD>') AS XML)
            FROM old_table AS deleted
            INNER JOIN adventureworks2022_sales.salesorderheader AS soh ON deleted.salesorderid = soh.salesorderid
            INNER JOIN adventureworks2022_sales.customer AS c ON c.customerid = soh.customerid
            WHERE c.personid = per.businessentityid
              AND xpath_exists('/s:IndividualSurvey/s:TotalPurchaseYTD/text()', per.demographics, CAST('{{s,http://schemas.microsoft.com/sqlserver/2004/07/adventure-works/IndividualSurvey}}' AS TEXT ARRAY))
              AND btrim(array_to_string(xpath('string(/s:IndividualSurvey/s:TotalPurchaseYTD)', per.demographics, CAST('{{s,http://schemas.microsoft.com/sqlserver/2004/07/adventure-works/IndividualSurvey}}' AS TEXT ARRAY)), '')) <> '';
            GET DIAGNOSTICS v_rowcount = ROW_COUNT;
        EXCEPTION WHEN OTHERS THEN
            DECLARE
                v_atx_error_detail TEXT;
                v_atx_error_context TEXT;
            BEGIN
                GET STACKED DIAGNOSTICS v_atx_error_detail = PG_EXCEPTION_DETAIL, v_atx_error_context = PG_EXCEPTION_CONTEXT;
                DECLARE
                    v_atx_caller_error TEXT := adventureworks2022_dbo.atx_publish_caller_error((CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 1), '=', 2), '')::INTEGER, 35100) ELSE (CASE SQLSTATE WHEN '23505' THEN 2627 WHEN '23503' THEN 547 WHEN '23514' THEN 547 WHEN '23502' THEN 515 WHEN '22012' THEN 8134 WHEN '22001' THEN 8152 WHEN '22003' THEN 8115 WHEN '22P02' THEN 245 WHEN '22007' THEN 241 WHEN '22008' THEN 242 WHEN '40P01' THEN 1205 WHEN '42P01' THEN 208 WHEN '42703' THEN 207 WHEN 'P0001' THEN 50000 ELSE 50000 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%;state=%;severity=%' THEN NULLIF(split_part(split_part(v_atx_error_detail, ';', 3), '=', 2), '')::INTEGER ELSE (CASE SQLSTATE WHEN '23505' THEN 14 WHEN '40P01' THEN 13 ELSE 16 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN (CASE WHEN split_part(split_part(v_atx_error_detail, ';', 1), '=', 2) = '' THEN 10 ELSE COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 2), '=', 2), '')::INTEGER, 0) END) ELSE 1 END), 'iduSalesOrderDetail' /* FLAG:LLM ERROR_PROCEDURE: the name of this routine; SQL Server gives the name of the module that raised the error, which can be a routine that the TRY block runs */, COALESCE(substring(v_atx_error_context from 'line ([0-9]+)')::INTEGER, 0), SQLERRM);
                BEGIN
                    CALL adventureworks2022_dbo.uspprinterror();
                    v_atx_caller_error := adventureworks2022_dbo.atx_restore_caller_error(v_atx_caller_error);
                END;
                -- Pattern 1135: a trigger always runs inside a transaction (@@TRANCOUNT > 0), so the source's ROLLBACK always runs:
                    RAISE; -- ROLLBACK TRANSACTION: the statement and its transaction roll back
                DECLARE
                    v_atx_caller_error TEXT := adventureworks2022_dbo.atx_publish_caller_error((CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 1), '=', 2), '')::INTEGER, 35100) ELSE (CASE SQLSTATE WHEN '23505' THEN 2627 WHEN '23503' THEN 547 WHEN '23514' THEN 547 WHEN '23502' THEN 515 WHEN '22012' THEN 8134 WHEN '22001' THEN 8152 WHEN '22003' THEN 8115 WHEN '22P02' THEN 245 WHEN '22007' THEN 241 WHEN '22008' THEN 242 WHEN '40P01' THEN 1205 WHEN '42P01' THEN 208 WHEN '42703' THEN 207 WHEN 'P0001' THEN 50000 ELSE 50000 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%;state=%;severity=%' THEN NULLIF(split_part(split_part(v_atx_error_detail, ';', 3), '=', 2), '')::INTEGER ELSE (CASE SQLSTATE WHEN '23505' THEN 14 WHEN '40P01' THEN 13 ELSE 16 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN (CASE WHEN split_part(split_part(v_atx_error_detail, ';', 1), '=', 2) = '' THEN 10 ELSE COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 2), '=', 2), '')::INTEGER, 0) END) ELSE 1 END), 'iduSalesOrderDetail' /* FLAG:LLM ERROR_PROCEDURE: the name of this routine; SQL Server gives the name of the module that raised the error, which can be a routine that the TRY block runs */, COALESCE(substring(v_atx_error_context from 'line ([0-9]+)')::INTEGER, 0), SQLERRM);
                BEGIN
                    DECLARE
                        v_call_arg_1 INTEGER := 0;
                        v_call_arg_2 INTEGER := 0;
                    BEGIN
                        CALL adventureworks2022_dbo.usplogerror(p_errorlogid => v_call_arg_1, p_return => v_call_arg_2);
                    END;
                    v_atx_caller_error := adventureworks2022_dbo.atx_restore_caller_error(v_atx_caller_error);
                END;
            END;
        END;
    ELSIF TG_OP = 'DELETE' THEN
        -- DELETE: inserted is empty, so UPDATE() tests are FALSE and only the deleted-rows statements change data.
        v_rowcount := (SELECT count(*) FROM old_table);

        v_count := v_rowcount;
        IF v_count = 0 THEN
            RETURN NULL;
        END IF;

        BEGIN
            IF FALSE OR FALSE OR FALSE OR FALSE THEN
                BEGIN
                    INSERT INTO adventureworks2022_production.transactionhistory (productid, referenceorderid, referenceorderlineid, transactiontype, transactiondate, quantity, actualcost) SELECT inserted.productid, inserted.salesorderid, inserted.salesorderdetailid, 'S', CURRENT_TIMESTAMP, inserted.orderqty, inserted.unitprice FROM (SELECT * FROM old_table WHERE FALSE) AS inserted INNER JOIN adventureworks2022_sales.salesorderheader ON inserted.salesorderid = adventureworks2022_sales.salesorderheader.salesorderid;
                    GET DIAGNOSTICS v_rowcount = ROW_COUNT;
                    -- The first XML modify of the source adds inserted.LineTotal: a DELETE has no inserted rows (dead branch).
                END;
            END IF;
            UPDATE adventureworks2022_sales.salesorderheader SET subtotal = (SELECT SUM(adventureworks2022_sales.salesorderdetail.linetotal) FROM adventureworks2022_sales.salesorderdetail WHERE adventureworks2022_sales.salesorderheader.salesorderid = adventureworks2022_sales.salesorderdetail.salesorderid) WHERE adventureworks2022_sales.salesorderheader.salesorderid IN (SELECT inserted.salesorderid FROM (SELECT * FROM old_table WHERE FALSE) AS inserted);
            GET DIAGNOSTICS v_rowcount = ROW_COUNT;
            -- Pattern 1028: XML modify of Demographics (TotalPurchaseYTD minus deleted.LineTotal) as a read-modify-write.
            UPDATE adventureworks2022_person.person AS per
            SET demographics = CAST(regexp_replace(CAST(per.demographics AS TEXT), '<TotalPurchaseYTD>.*?</TotalPurchaseYTD>', '<TotalPurchaseYTD>' || CAST(CAST(array_to_string(xpath('string(/s:IndividualSurvey/s:TotalPurchaseYTD)', per.demographics, CAST('{{s,http://schemas.microsoft.com/sqlserver/2004/07/adventure-works/IndividualSurvey}}' AS TEXT ARRAY)), '') AS NUMERIC) - deleted.linetotal AS TEXT) || '</TotalPurchaseYTD>') AS XML)
            FROM old_table AS deleted
            INNER JOIN adventureworks2022_sales.salesorderheader AS soh ON deleted.salesorderid = soh.salesorderid
            INNER JOIN adventureworks2022_sales.customer AS c ON c.customerid = soh.customerid
            WHERE c.personid = per.businessentityid
              AND xpath_exists('/s:IndividualSurvey/s:TotalPurchaseYTD/text()', per.demographics, CAST('{{s,http://schemas.microsoft.com/sqlserver/2004/07/adventure-works/IndividualSurvey}}' AS TEXT ARRAY))
              AND btrim(array_to_string(xpath('string(/s:IndividualSurvey/s:TotalPurchaseYTD)', per.demographics, CAST('{{s,http://schemas.microsoft.com/sqlserver/2004/07/adventure-works/IndividualSurvey}}' AS TEXT ARRAY)), '')) <> '';
            GET DIAGNOSTICS v_rowcount = ROW_COUNT;
        EXCEPTION WHEN OTHERS THEN
            DECLARE
                v_atx_error_detail TEXT;
                v_atx_error_context TEXT;
            BEGIN
                GET STACKED DIAGNOSTICS v_atx_error_detail = PG_EXCEPTION_DETAIL, v_atx_error_context = PG_EXCEPTION_CONTEXT;
                DECLARE
                    v_atx_caller_error TEXT := adventureworks2022_dbo.atx_publish_caller_error((CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 1), '=', 2), '')::INTEGER, 35100) ELSE (CASE SQLSTATE WHEN '23505' THEN 2627 WHEN '23503' THEN 547 WHEN '23514' THEN 547 WHEN '23502' THEN 515 WHEN '22012' THEN 8134 WHEN '22001' THEN 8152 WHEN '22003' THEN 8115 WHEN '22P02' THEN 245 WHEN '22007' THEN 241 WHEN '22008' THEN 242 WHEN '40P01' THEN 1205 WHEN '42P01' THEN 208 WHEN '42703' THEN 207 WHEN 'P0001' THEN 50000 ELSE 50000 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%;state=%;severity=%' THEN NULLIF(split_part(split_part(v_atx_error_detail, ';', 3), '=', 2), '')::INTEGER ELSE (CASE SQLSTATE WHEN '23505' THEN 14 WHEN '40P01' THEN 13 ELSE 16 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN (CASE WHEN split_part(split_part(v_atx_error_detail, ';', 1), '=', 2) = '' THEN 10 ELSE COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 2), '=', 2), '')::INTEGER, 0) END) ELSE 1 END), 'iduSalesOrderDetail' /* FLAG:LLM ERROR_PROCEDURE: the name of this routine; SQL Server gives the name of the module that raised the error, which can be a routine that the TRY block runs */, COALESCE(substring(v_atx_error_context from 'line ([0-9]+)')::INTEGER, 0), SQLERRM);
                BEGIN
                    CALL adventureworks2022_dbo.uspprinterror();
                    v_atx_caller_error := adventureworks2022_dbo.atx_restore_caller_error(v_atx_caller_error);
                END;
                -- Pattern 1135: a trigger always runs inside a transaction (@@TRANCOUNT > 0), so the source's ROLLBACK always runs:
                    RAISE; -- ROLLBACK TRANSACTION: the statement and its transaction roll back
                DECLARE
                    v_atx_caller_error TEXT := adventureworks2022_dbo.atx_publish_caller_error((CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 1), '=', 2), '')::INTEGER, 35100) ELSE (CASE SQLSTATE WHEN '23505' THEN 2627 WHEN '23503' THEN 547 WHEN '23514' THEN 547 WHEN '23502' THEN 515 WHEN '22012' THEN 8134 WHEN '22001' THEN 8152 WHEN '22003' THEN 8115 WHEN '22P02' THEN 245 WHEN '22007' THEN 241 WHEN '22008' THEN 242 WHEN '40P01' THEN 1205 WHEN '42P01' THEN 208 WHEN '42703' THEN 207 WHEN 'P0001' THEN 50000 ELSE 50000 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%;state=%;severity=%' THEN NULLIF(split_part(split_part(v_atx_error_detail, ';', 3), '=', 2), '')::INTEGER ELSE (CASE SQLSTATE WHEN '23505' THEN 14 WHEN '40P01' THEN 13 ELSE 16 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN (CASE WHEN split_part(split_part(v_atx_error_detail, ';', 1), '=', 2) = '' THEN 10 ELSE COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 2), '=', 2), '')::INTEGER, 0) END) ELSE 1 END), 'iduSalesOrderDetail' /* FLAG:LLM ERROR_PROCEDURE: the name of this routine; SQL Server gives the name of the module that raised the error, which can be a routine that the TRY block runs */, COALESCE(substring(v_atx_error_context from 'line ([0-9]+)')::INTEGER, 0), SQLERRM);
                BEGIN
                    DECLARE
                        v_call_arg_1 INTEGER := 0;
                        v_call_arg_2 INTEGER := 0;
                    BEGIN
                        CALL adventureworks2022_dbo.usplogerror(p_errorlogid => v_call_arg_1, p_return => v_call_arg_2);
                    END;
                    v_atx_caller_error := adventureworks2022_dbo.atx_restore_caller_error(v_atx_caller_error);
                END;
            END;
        END;
    END IF;
    RETURN NULL;
END;
$$;

DROP TRIGGER IF EXISTS idusalesorderdetail ON adventureworks2022_sales.SalesOrderDetail;

CREATE TRIGGER idusalesorderdetail
AFTER INSERT ON adventureworks2022_sales.SalesOrderDetail
REFERENCING NEW TABLE AS new_table
FOR EACH STATEMENT
EXECUTE FUNCTION adventureworks2022_sales.idusalesorderdetail_fn();

DROP TRIGGER IF EXISTS idusalesorderdetail_update ON adventureworks2022_sales.SalesOrderDetail;

CREATE TRIGGER idusalesorderdetail_update
AFTER UPDATE ON adventureworks2022_sales.SalesOrderDetail
REFERENCING NEW TABLE AS new_table OLD TABLE AS old_table
FOR EACH STATEMENT
EXECUTE FUNCTION adventureworks2022_sales.idusalesorderdetail_fn();

DROP TRIGGER IF EXISTS idusalesorderdetail_delete ON adventureworks2022_sales.SalesOrderDetail;

CREATE TRIGGER idusalesorderdetail_delete
AFTER DELETE ON adventureworks2022_sales.SalesOrderDetail
REFERENCING OLD TABLE AS old_table
FOR EACH STATEMENT
EXECUTE FUNCTION adventureworks2022_sales.idusalesorderdetail_fn();

-- FLAG:LLM UPDATE(Status) compares the old and the new values; SQL Server tests whether the statement sets the column, also with the same value
-- FLAG:LLM UPDATE(SubTotal) compares the old and the new values; SQL Server tests whether the statement sets the column, also with the same value
-- FLAG:LLM trigger usalesorderheader writes its own table: a firing that its own write causes returns at once, as SQL Server's RECURSIVE_TRIGGERS OFF skips it
CREATE OR REPLACE FUNCTION adventureworks2022_sales.usalesorderheader_fn()
RETURNS TRIGGER
LANGUAGE plpgsql
SET search_path = adventureworks2022_sales, public
AS $$
DECLARE
    v_trancount INTEGER := 0;
    v_rowcount INTEGER;
    v_count INTEGER;
    v_startdate TIMESTAMP(3);
    v_enddate TIMESTAMP(3);
BEGIN
    IF position(',' || (pg_trigger_depth() - 1) || ',' IN current_setting('atx_self_firing.t_usalesorderheader_fn_12003f8b', true)) > 0 THEN
        RETURN NULL;
    END IF;
    PERFORM set_config('atx_self_firing.t_usalesorderheader_fn_12003f8b', coalesce(nullif(current_setting('atx_self_firing.t_usalesorderheader_fn_12003f8b', true), ''), ',') || pg_trigger_depth() || ',', true);
    v_rowcount := (SELECT count(*) FROM new_table);

    v_count := v_rowcount;
    IF v_count = 0 THEN
        PERFORM set_config('atx_self_firing.t_usalesorderheader_fn_12003f8b', replace(current_setting('atx_self_firing.t_usalesorderheader_fn_12003f8b', true), ',' || pg_trigger_depth() || ',', ','), true); RETURN NULL;
    END IF;

    BEGIN
        IF NOT EXISTS (SELECT 1 FROM new_table AS n JOIN old_table AS o ON n.salesorderid = o.salesorderid WHERE n.status IS DISTINCT FROM o.status) THEN
            BEGIN
                UPDATE adventureworks2022_sales.salesorderheader SET revisionnumber = adventureworks2022_sales.salesorderheader.revisionnumber + 1 WHERE adventureworks2022_sales.salesorderheader.salesorderid IN (SELECT new_table.salesorderid FROM new_table);
                GET DIAGNOSTICS v_rowcount = ROW_COUNT;
            END;
        END IF;
        IF EXISTS (SELECT 1 FROM new_table AS n JOIN old_table AS o ON n.salesorderid = o.salesorderid WHERE n.subtotal IS DISTINCT FROM o.subtotal) THEN
            BEGIN

                v_startdate := adventureworks2022_dbo.ufngetaccountingstartdate();
                v_enddate := adventureworks2022_dbo.ufngetaccountingenddate();
                UPDATE adventureworks2022_sales.salesperson SET salesytd = (SELECT SUM(adventureworks2022_sales.salesorderheader.subtotal) FROM adventureworks2022_sales.salesorderheader WHERE adventureworks2022_sales.salesperson.businessentityid = adventureworks2022_sales.salesorderheader.salespersonid AND (adventureworks2022_sales.salesorderheader.status = 5) /* Shipped */ AND adventureworks2022_sales.salesorderheader.orderdate BETWEEN v_startdate AND v_enddate) WHERE adventureworks2022_sales.salesperson.businessentityid IN (SELECT DISTINCT new_table.salespersonid FROM new_table WHERE new_table.orderdate BETWEEN v_startdate AND v_enddate);
                GET DIAGNOSTICS v_rowcount = ROW_COUNT;
                UPDATE adventureworks2022_sales.salesterritory SET salesytd = (SELECT SUM(adventureworks2022_sales.salesorderheader.subtotal) FROM adventureworks2022_sales.salesorderheader WHERE adventureworks2022_sales.salesterritory.territoryid = adventureworks2022_sales.salesorderheader.territoryid AND (adventureworks2022_sales.salesorderheader.status = 5) /* Shipped */ AND adventureworks2022_sales.salesorderheader.orderdate BETWEEN v_startdate AND v_enddate) WHERE adventureworks2022_sales.salesterritory.territoryid IN (SELECT DISTINCT new_table.territoryid FROM new_table WHERE new_table.orderdate BETWEEN v_startdate AND v_enddate);
                GET DIAGNOSTICS v_rowcount = ROW_COUNT;
            END;
        END IF;
    EXCEPTION WHEN OTHERS THEN
        DECLARE
            v_atx_error_detail TEXT;
            v_atx_error_context TEXT;
        BEGIN
            GET STACKED DIAGNOSTICS v_atx_error_detail = PG_EXCEPTION_DETAIL, v_atx_error_context = PG_EXCEPTION_CONTEXT;
            DECLARE
                v_atx_caller_error TEXT := adventureworks2022_dbo.atx_publish_caller_error((CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 1), '=', 2), '')::INTEGER, 35100) ELSE (CASE SQLSTATE WHEN '23505' THEN 2627 WHEN '23503' THEN 547 WHEN '23514' THEN 547 WHEN '23502' THEN 515 WHEN '22012' THEN 8134 WHEN '22001' THEN 8152 WHEN '22003' THEN 8115 WHEN '22P02' THEN 245 WHEN '22007' THEN 241 WHEN '22008' THEN 242 WHEN '40P01' THEN 1205 WHEN '42P01' THEN 208 WHEN '42703' THEN 207 WHEN 'P0001' THEN 50000 ELSE 50000 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%;state=%;severity=%' THEN NULLIF(split_part(split_part(v_atx_error_detail, ';', 3), '=', 2), '')::INTEGER ELSE (CASE SQLSTATE WHEN '23505' THEN 14 WHEN '40P01' THEN 13 ELSE 16 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN (CASE WHEN split_part(split_part(v_atx_error_detail, ';', 1), '=', 2) = '' THEN 10 ELSE COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 2), '=', 2), '')::INTEGER, 0) END) ELSE 1 END), 'uSalesOrderHeader' /* FLAG:LLM ERROR_PROCEDURE: the name of this routine; SQL Server gives the name of the module that raised the error, which can be a routine that the TRY block runs */, COALESCE(substring(v_atx_error_context from 'line ([0-9]+)')::INTEGER, 0), SQLERRM);
            BEGIN
                CALL adventureworks2022_dbo.uspprinterror();
                v_atx_caller_error := adventureworks2022_dbo.atx_restore_caller_error(v_atx_caller_error);
            END;
            -- Pattern 1135: a trigger always runs inside a transaction (@@TRANCOUNT > 0), so the source's ROLLBACK always runs:
                RAISE; -- ROLLBACK TRANSACTION: the statement and its transaction roll back
            DECLARE
                v_atx_caller_error TEXT := adventureworks2022_dbo.atx_publish_caller_error((CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 1), '=', 2), '')::INTEGER, 35100) ELSE (CASE SQLSTATE WHEN '23505' THEN 2627 WHEN '23503' THEN 547 WHEN '23514' THEN 547 WHEN '23502' THEN 515 WHEN '22012' THEN 8134 WHEN '22001' THEN 8152 WHEN '22003' THEN 8115 WHEN '22P02' THEN 245 WHEN '22007' THEN 241 WHEN '22008' THEN 242 WHEN '40P01' THEN 1205 WHEN '42P01' THEN 208 WHEN '42703' THEN 207 WHEN 'P0001' THEN 50000 ELSE 50000 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%;state=%;severity=%' THEN NULLIF(split_part(split_part(v_atx_error_detail, ';', 3), '=', 2), '')::INTEGER ELSE (CASE SQLSTATE WHEN '23505' THEN 14 WHEN '40P01' THEN 13 ELSE 16 END) END), (CASE WHEN v_atx_error_detail LIKE 'error_number=%' THEN (CASE WHEN split_part(split_part(v_atx_error_detail, ';', 1), '=', 2) = '' THEN 10 ELSE COALESCE(NULLIF(split_part(split_part(v_atx_error_detail, ';', 2), '=', 2), '')::INTEGER, 0) END) ELSE 1 END), 'uSalesOrderHeader' /* FLAG:LLM ERROR_PROCEDURE: the name of this routine; SQL Server gives the name of the module that raised the error, which can be a routine that the TRY block runs */, COALESCE(substring(v_atx_error_context from 'line ([0-9]+)')::INTEGER, 0), SQLERRM);
            BEGIN
                DECLARE
                    v_call_arg_1 INTEGER := 0;
                    v_call_arg_2 INTEGER := 0;
                BEGIN
                    CALL adventureworks2022_dbo.usplogerror(p_errorlogid => v_call_arg_1, p_return => v_call_arg_2);
                END;
                v_atx_caller_error := adventureworks2022_dbo.atx_restore_caller_error(v_atx_caller_error);
            END;
        END;
    END;
    PERFORM set_config('atx_self_firing.t_usalesorderheader_fn_12003f8b', replace(current_setting('atx_self_firing.t_usalesorderheader_fn_12003f8b', true), ',' || pg_trigger_depth() || ',', ','), true);
    RETURN NULL;
END;
$$;

DROP TRIGGER IF EXISTS usalesorderheader ON adventureworks2022_sales.SalesOrderHeader;

CREATE TRIGGER usalesorderheader
AFTER UPDATE ON adventureworks2022_sales.SalesOrderHeader
REFERENCING NEW TABLE AS new_table OLD TABLE AS old_table
FOR EACH STATEMENT
EXECUTE FUNCTION adventureworks2022_sales.usalesorderheader_fn();

CREATE OR REPLACE FUNCTION adventureworks2022_dbo.ufngetcontactinformation(
    p_personid INTEGER
)
RETURNS TABLE(personid INTEGER, firstname VARCHAR(50), lastname VARCHAR(50), jobtitle VARCHAR(50), businessentitytype VARCHAR(50))
LANGUAGE plpgsql
SET search_path = adventureworks2022_dbo, public
AS $$
#variable_conflict use_column
BEGIN
    IF NOT p_personid IS NULL THEN
        BEGIN
            IF EXISTS(SELECT * FROM adventureworks2022_humanresources.employee AS e WHERE e.businessentityid = p_personid) THEN
                RETURN QUERY SELECT q.c1, q.c2, q.c3, q.c4, CAST(q.c5 AS VARCHAR(50)) FROM (SELECT p_personid, p.FirstName, p.LastName, e.jobtitle, 'Employee' FROM adventureworks2022_humanresources.employee AS e INNER JOIN adventureworks2022_person.person AS p ON p.businessentityid = e.businessentityid WHERE e.businessentityid = p_personid) AS q(c1, c2, c3, c4, c5);
            END IF;
            IF EXISTS(SELECT * FROM adventureworks2022_purchasing.vendor AS v INNER JOIN adventureworks2022_person.businessentitycontact AS bec ON bec.businessentityid = v.businessentityid WHERE bec.personid = p_personid) THEN
                RETURN QUERY SELECT q.c1, q.c2, q.c3, q.c4, CAST(q.c5 AS VARCHAR(50)) FROM (SELECT p_personid, p.FirstName, p.LastName, ct.name, 'Vendor Contact' FROM adventureworks2022_purchasing.vendor AS v INNER JOIN adventureworks2022_person.businessentitycontact AS bec ON bec.businessentityid = v.businessentityid INNER JOIN adventureworks2022_person.ContactType AS ct ON ct.contacttypeid = bec.contacttypeid INNER JOIN adventureworks2022_person.person AS p ON p.businessentityid = bec.personid WHERE bec.personid = p_personid) AS q(c1, c2, c3, c4, c5);
            END IF;
            IF EXISTS(SELECT * FROM adventureworks2022_sales.store AS s INNER JOIN adventureworks2022_person.businessentitycontact AS bec ON bec.businessentityid = s.businessentityid WHERE bec.personid = p_personid) THEN
                RETURN QUERY SELECT q.c1, q.c2, q.c3, q.c4, CAST(q.c5 AS VARCHAR(50)) FROM (SELECT p_personid, p.FirstName, p.LastName, ct.name, 'Store Contact' FROM adventureworks2022_sales.store AS s INNER JOIN adventureworks2022_person.businessentitycontact AS bec ON bec.businessentityid = s.businessentityid INNER JOIN adventureworks2022_person.ContactType AS ct ON ct.contacttypeid = bec.contacttypeid INNER JOIN adventureworks2022_person.person AS p ON p.businessentityid = bec.personid WHERE bec.personid = p_personid) AS q(c1, c2, c3, c4, c5);
            END IF;
            IF EXISTS(SELECT * FROM adventureworks2022_person.person AS p INNER JOIN adventureworks2022_sales.customer AS c ON c.personid = p.businessentityid WHERE p.businessentityid = p_personid AND c.storeid IS NULL) THEN
                RETURN QUERY SELECT q.c1, q.c2, q.c3, CAST(q.c4 AS VARCHAR(50)), CAST(q.c5 AS VARCHAR(50)) FROM (SELECT p_personid, p.FirstName, p.LastName, NULL, 'Consumer' FROM adventureworks2022_person.person AS p INNER JOIN adventureworks2022_sales.customer AS c ON c.personid = p.businessentityid WHERE p.businessentityid = p_personid AND c.storeid IS NULL) AS q(c1, c2, c3, c4, c5);
            END IF;
        END;
    END IF;
    RETURN;
END;
$$;

-- [COMMENTED_OUT: UNCONVERTIBLE xml-index] PRIMARY XML INDEX [PXML_Person_AddContact]
-- PostgreSQL has no XML index
-- CREATE PRIMARY XML INDEX [PXML_Person_AddContact] ON [person].[Person]
-- (
-- 	[AdditionalContactInfo]
-- );

-- [COMMENTED_OUT: UNCONVERTIBLE xml-index] PRIMARY XML INDEX [PXML_Person_Demographics]
-- PostgreSQL has no XML index
-- CREATE PRIMARY XML INDEX [PXML_Person_Demographics] ON [person].[Person]
-- (
-- 	[Demographics]
-- );

-- [COMMENTED_OUT: UNCONVERTIBLE xml-index] PRIMARY XML INDEX [PXML_ProductModel_CatalogDescription]
-- PostgreSQL has no XML index
-- CREATE PRIMARY XML INDEX [PXML_ProductModel_CatalogDescription] ON [production].[ProductModel]
-- (
-- 	[CatalogDescription]
-- );

-- [COMMENTED_OUT: UNCONVERTIBLE xml-index] PRIMARY XML INDEX [PXML_ProductModel_Instructions]
-- PostgreSQL has no XML index
-- CREATE PRIMARY XML INDEX [PXML_ProductModel_Instructions] ON [production].[ProductModel]
-- (
-- 	[Instructions]
-- );

-- [COMMENTED_OUT: UNCONVERTIBLE xml-index] PRIMARY XML INDEX [PXML_Store_Demographics]
-- PostgreSQL has no XML index
-- CREATE PRIMARY XML INDEX [PXML_Store_Demographics] ON [sales].[Store]
-- (
-- 	[Demographics]
-- );

-- [COMMENTED_OUT: UNCONVERTIBLE xml-index] XML INDEX [XMLPATH_Person_Demographics]
-- PostgreSQL has no XML index
-- CREATE XML INDEX [XMLPATH_Person_Demographics] ON [person].[Person]
-- (
-- 	[Demographics]
-- )
-- USING XML INDEX [PXML_Person_Demographics] FOR PATH;

-- [COMMENTED_OUT: UNCONVERTIBLE xml-index] XML INDEX [XMLPROPERTY_Person_Demographics]
-- PostgreSQL has no XML index
-- CREATE XML INDEX [XMLPROPERTY_Person_Demographics] ON [person].[Person]
-- (
-- 	[Demographics]
-- )
-- USING XML INDEX [PXML_Person_Demographics] FOR PROPERTY;

-- [COMMENTED_OUT: UNCONVERTIBLE xml-index] XML INDEX [XMLVALUE_Person_Demographics]
-- PostgreSQL has no XML index
-- CREATE XML INDEX [XMLVALUE_Person_Demographics] ON [person].[Person]
-- (
-- 	[Demographics]
-- )
-- USING XML INDEX [PXML_Person_Demographics] FOR VALUE;

-- ============================================
-- Views (0)
-- ============================================
-- ============================================
-- Routines (procedures, functions)
-- ============================================
-- ============================================
-- Foreign Key Constraints (90)
-- ============================================
ALTER TABLE adventureworks2022_humanresources.employee ADD CONSTRAINT fk_employee_person_businessentityid FOREIGN KEY (businessentityid) REFERENCES adventureworks2022_person.person (
    businessentityid
  );

ALTER TABLE adventureworks2022_humanresources.employeedepartmenthistory ADD CONSTRAINT fk_employeedepartmenthistory_department_departmentid FOREIGN KEY (departmentid) REFERENCES adventureworks2022_humanresources.department (
    departmentid
  );

ALTER TABLE adventureworks2022_humanresources.employeedepartmenthistory ADD CONSTRAINT fk_employeedepartmenthistory_employee_businessentityid FOREIGN KEY (businessentityid) REFERENCES adventureworks2022_humanresources.employee (
    businessentityid
  );

ALTER TABLE adventureworks2022_humanresources.employeedepartmenthistory ADD CONSTRAINT fk_employeedepartmenthistory_shift_shiftid FOREIGN KEY (shiftid) REFERENCES adventureworks2022_humanresources.shift (
    shiftid
  );

ALTER TABLE adventureworks2022_humanresources.employeepayhistory ADD CONSTRAINT fk_employeepayhistory_employee_businessentityid FOREIGN KEY (businessentityid) REFERENCES adventureworks2022_humanresources.employee (
    businessentityid
  );

ALTER TABLE adventureworks2022_humanresources.jobcandidate ADD CONSTRAINT fk_jobcandidate_employee_businessentityid FOREIGN KEY (businessentityid) REFERENCES adventureworks2022_humanresources.employee (
    businessentityid
  );

ALTER TABLE adventureworks2022_person.address ADD CONSTRAINT fk_address_stateprovince_stateprovinceid FOREIGN KEY (stateprovinceid) REFERENCES adventureworks2022_person.stateprovince (
    stateprovinceid
  );

ALTER TABLE adventureworks2022_person.businessentityaddress ADD CONSTRAINT fk_businessentityaddress_address_addressid FOREIGN KEY (addressid) REFERENCES adventureworks2022_person.address (
    addressid
  );

ALTER TABLE adventureworks2022_person.businessentityaddress ADD CONSTRAINT fk_businessentityaddress_addresstype_addresstypeid FOREIGN KEY (addresstypeid) REFERENCES adventureworks2022_person.addresstype (
    addresstypeid
  );

ALTER TABLE adventureworks2022_person.businessentityaddress ADD CONSTRAINT fk_businessentityaddress_businessentity_businessentityid FOREIGN KEY (businessentityid) REFERENCES adventureworks2022_person.businessentity (
    businessentityid
  );

ALTER TABLE adventureworks2022_person.businessentitycontact ADD CONSTRAINT fk_businessentitycontact_businessentity_businessentityid FOREIGN KEY (businessentityid) REFERENCES adventureworks2022_person.businessentity (
    businessentityid
  );

ALTER TABLE adventureworks2022_person.businessentitycontact ADD CONSTRAINT fk_businessentitycontact_contacttype_contacttypeid FOREIGN KEY (contacttypeid) REFERENCES adventureworks2022_person.contacttype (
    contacttypeid
  );

ALTER TABLE adventureworks2022_person.businessentitycontact ADD CONSTRAINT fk_businessentitycontact_person_personid FOREIGN KEY (personid) REFERENCES adventureworks2022_person.person (
    businessentityid
  );

ALTER TABLE adventureworks2022_person.emailaddress ADD CONSTRAINT fk_emailaddress_person_businessentityid FOREIGN KEY (businessentityid) REFERENCES adventureworks2022_person.person (
    businessentityid
  );

ALTER TABLE adventureworks2022_person.password ADD CONSTRAINT fk_password_person_businessentityid FOREIGN KEY (businessentityid) REFERENCES adventureworks2022_person.person (
    businessentityid
  );

ALTER TABLE adventureworks2022_person.person ADD CONSTRAINT fk_person_businessentity_businessentityid FOREIGN KEY (businessentityid) REFERENCES adventureworks2022_person.businessentity (
    businessentityid
  );

ALTER TABLE adventureworks2022_person.personphone ADD CONSTRAINT fk_personphone_person_businessentityid FOREIGN KEY (businessentityid) REFERENCES adventureworks2022_person.person (
    businessentityid
  );

ALTER TABLE adventureworks2022_person.personphone ADD CONSTRAINT fk_personphone_phonenumbertype_phonenumbertypeid FOREIGN KEY (phonenumbertypeid) REFERENCES adventureworks2022_person.phonenumbertype (
    phonenumbertypeid
  );

ALTER TABLE adventureworks2022_person.stateprovince ADD CONSTRAINT fk_stateprovince_countryregion_countryregioncode FOREIGN KEY (countryregioncode) REFERENCES adventureworks2022_person.countryregion (
    countryregioncode
  );

ALTER TABLE adventureworks2022_person.stateprovince ADD CONSTRAINT fk_stateprovince_salesterritory_territoryid FOREIGN KEY (territoryid) REFERENCES adventureworks2022_sales.salesterritory (
    territoryid
  );

ALTER TABLE adventureworks2022_production.billofmaterials ADD CONSTRAINT fk_billofmaterials_product_componentid FOREIGN KEY (componentid) REFERENCES adventureworks2022_production.product (
    productid
  );

ALTER TABLE adventureworks2022_production.billofmaterials ADD CONSTRAINT fk_billofmaterials_product_productassemblyid FOREIGN KEY (productassemblyid) REFERENCES adventureworks2022_production.product (
    productid
  );

ALTER TABLE adventureworks2022_production.billofmaterials ADD CONSTRAINT fk_billofmaterials_unitmeasure_unitmeasurecode FOREIGN KEY (unitmeasurecode) REFERENCES adventureworks2022_production.unitmeasure (
    unitmeasurecode
  );

ALTER TABLE adventureworks2022_production.document ADD CONSTRAINT fk_document_employee_owner FOREIGN KEY ("owner") REFERENCES adventureworks2022_humanresources.employee (
    businessentityid
  );

ALTER TABLE adventureworks2022_production.product ADD CONSTRAINT fk_product_productmodel_productmodelid FOREIGN KEY (productmodelid) REFERENCES adventureworks2022_production.productmodel (
    productmodelid
  );

ALTER TABLE adventureworks2022_production.product ADD CONSTRAINT fk_product_productsubcategory_productsubcategoryid FOREIGN KEY (productsubcategoryid) REFERENCES adventureworks2022_production.productsubcategory (
    productsubcategoryid
  );

ALTER TABLE adventureworks2022_production.product ADD CONSTRAINT fk_product_unitmeasure_sizeunitmeasurecode FOREIGN KEY (sizeunitmeasurecode) REFERENCES adventureworks2022_production.unitmeasure (
    unitmeasurecode
  );

ALTER TABLE adventureworks2022_production.product ADD CONSTRAINT fk_product_unitmeasure_weightunitmeasurecode FOREIGN KEY (weightunitmeasurecode) REFERENCES adventureworks2022_production.unitmeasure (
    unitmeasurecode
  );

ALTER TABLE adventureworks2022_production.productcosthistory ADD CONSTRAINT fk_productcosthistory_product_productid FOREIGN KEY (productid) REFERENCES adventureworks2022_production.product (
    productid
  );

ALTER TABLE adventureworks2022_production.productdocument ADD CONSTRAINT fk_productdocument_document_documentnode FOREIGN KEY (documentnode) REFERENCES adventureworks2022_production.document (
    documentnode
  );

ALTER TABLE adventureworks2022_production.productdocument ADD CONSTRAINT fk_productdocument_product_productid FOREIGN KEY (productid) REFERENCES adventureworks2022_production.product (
    productid
  );

ALTER TABLE adventureworks2022_production.productinventory ADD CONSTRAINT fk_productinventory_location_locationid FOREIGN KEY (locationid) REFERENCES adventureworks2022_production.location (
    locationid
  );

ALTER TABLE adventureworks2022_production.productinventory ADD CONSTRAINT fk_productinventory_product_productid FOREIGN KEY (productid) REFERENCES adventureworks2022_production.product (
    productid
  );

ALTER TABLE adventureworks2022_production.productlistpricehistory ADD CONSTRAINT fk_productlistpricehistory_product_productid FOREIGN KEY (productid) REFERENCES adventureworks2022_production.product (
    productid
  );

ALTER TABLE adventureworks2022_production.productmodelillustration ADD CONSTRAINT fk_productmodelillustration_illustration_illustrationid FOREIGN KEY (illustrationid) REFERENCES adventureworks2022_production.illustration (
    illustrationid
  );

ALTER TABLE adventureworks2022_production.productmodelillustration ADD CONSTRAINT fk_productmodelillustration_productmodel_productmodelid FOREIGN KEY (productmodelid) REFERENCES adventureworks2022_production.productmodel (
    productmodelid
  );

ALTER TABLE adventureworks2022_production.productmodelproductdescriptionculture ADD CONSTRAINT fk_productmodelproductdescriptionculture_culture_cultureid FOREIGN KEY (cultureid) REFERENCES adventureworks2022_production.culture (
    cultureid
  );

ALTER TABLE adventureworks2022_production.productmodelproductdescriptionculture ADD CONSTRAINT fk_productmodelproductdescriptionculture_productdescriptio_bccd FOREIGN KEY (productdescriptionid) REFERENCES adventureworks2022_production.productdescription (
    productdescriptionid
  );

ALTER TABLE adventureworks2022_production.productmodelproductdescriptionculture ADD CONSTRAINT fk_productmodelproductdescriptionculture_productmodel_prod_1f02 FOREIGN KEY (productmodelid) REFERENCES adventureworks2022_production.productmodel (
    productmodelid
  );

ALTER TABLE adventureworks2022_production.productproductphoto ADD CONSTRAINT fk_productproductphoto_product_productid FOREIGN KEY (productid) REFERENCES adventureworks2022_production.product (
    productid
  );

ALTER TABLE adventureworks2022_production.productproductphoto ADD CONSTRAINT fk_productproductphoto_productphoto_productphotoid FOREIGN KEY (productphotoid) REFERENCES adventureworks2022_production.productphoto (
    productphotoid
  );

ALTER TABLE adventureworks2022_production.productreview ADD CONSTRAINT fk_productreview_product_productid FOREIGN KEY (productid) REFERENCES adventureworks2022_production.product (
    productid
  );

ALTER TABLE adventureworks2022_production.productsubcategory ADD CONSTRAINT fk_productsubcategory_productcategory_productcategoryid FOREIGN KEY (productcategoryid) REFERENCES adventureworks2022_production.productcategory (
    productcategoryid
  );

ALTER TABLE adventureworks2022_production.transactionhistory ADD CONSTRAINT fk_transactionhistory_product_productid FOREIGN KEY (productid) REFERENCES adventureworks2022_production.product (
    productid
  );

ALTER TABLE adventureworks2022_production.workorder ADD CONSTRAINT fk_workorder_product_productid FOREIGN KEY (productid) REFERENCES adventureworks2022_production.product (
    productid
  );

ALTER TABLE adventureworks2022_production.workorder ADD CONSTRAINT fk_workorder_scrapreason_scrapreasonid FOREIGN KEY (scrapreasonid) REFERENCES adventureworks2022_production.scrapreason (
    scrapreasonid
  );

ALTER TABLE adventureworks2022_production.workorderrouting ADD CONSTRAINT fk_workorderrouting_location_locationid FOREIGN KEY (locationid) REFERENCES adventureworks2022_production.location (
    locationid
  );

ALTER TABLE adventureworks2022_production.workorderrouting ADD CONSTRAINT fk_workorderrouting_workorder_workorderid FOREIGN KEY (workorderid) REFERENCES adventureworks2022_production.workorder (
    workorderid
  );

ALTER TABLE adventureworks2022_purchasing.productvendor ADD CONSTRAINT fk_productvendor_product_productid FOREIGN KEY (productid) REFERENCES adventureworks2022_production.product (
    productid
  );

ALTER TABLE adventureworks2022_purchasing.productvendor ADD CONSTRAINT fk_productvendor_unitmeasure_unitmeasurecode FOREIGN KEY (unitmeasurecode) REFERENCES adventureworks2022_production.unitmeasure (
    unitmeasurecode
  );

ALTER TABLE adventureworks2022_purchasing.productvendor ADD CONSTRAINT fk_productvendor_vendor_businessentityid FOREIGN KEY (businessentityid) REFERENCES adventureworks2022_purchasing.vendor (
    businessentityid
  );

ALTER TABLE adventureworks2022_purchasing.purchaseorderdetail ADD CONSTRAINT fk_purchaseorderdetail_product_productid FOREIGN KEY (productid) REFERENCES adventureworks2022_production.product (
    productid
  );

ALTER TABLE adventureworks2022_purchasing.purchaseorderdetail ADD CONSTRAINT fk_purchaseorderdetail_purchaseorderheader_purchaseorderid FOREIGN KEY (purchaseorderid) REFERENCES adventureworks2022_purchasing.purchaseorderheader (
    purchaseorderid
  );

ALTER TABLE adventureworks2022_purchasing.purchaseorderheader ADD CONSTRAINT fk_purchaseorderheader_employee_employeeid FOREIGN KEY (employeeid) REFERENCES adventureworks2022_humanresources.employee (
    businessentityid
  );

ALTER TABLE adventureworks2022_purchasing.purchaseorderheader ADD CONSTRAINT fk_purchaseorderheader_shipmethod_shipmethodid FOREIGN KEY (shipmethodid) REFERENCES adventureworks2022_purchasing.shipmethod (
    shipmethodid
  );

ALTER TABLE adventureworks2022_purchasing.purchaseorderheader ADD CONSTRAINT fk_purchaseorderheader_vendor_vendorid FOREIGN KEY (vendorid) REFERENCES adventureworks2022_purchasing.vendor (
    businessentityid
  );

ALTER TABLE adventureworks2022_purchasing.vendor ADD CONSTRAINT fk_vendor_businessentity_businessentityid FOREIGN KEY (businessentityid) REFERENCES adventureworks2022_person.businessentity (
    businessentityid
  );

ALTER TABLE adventureworks2022_sales.countryregioncurrency ADD CONSTRAINT fk_countryregioncurrency_countryregion_countryregioncode FOREIGN KEY (countryregioncode) REFERENCES adventureworks2022_person.countryregion (
    countryregioncode
  );

ALTER TABLE adventureworks2022_sales.countryregioncurrency ADD CONSTRAINT fk_countryregioncurrency_currency_currencycode FOREIGN KEY (currencycode) REFERENCES adventureworks2022_sales.currency (
    currencycode
  );

ALTER TABLE adventureworks2022_sales.currencyrate ADD CONSTRAINT fk_currencyrate_currency_fromcurrencycode FOREIGN KEY (fromcurrencycode) REFERENCES adventureworks2022_sales.currency (
    currencycode
  );

ALTER TABLE adventureworks2022_sales.currencyrate ADD CONSTRAINT fk_currencyrate_currency_tocurrencycode FOREIGN KEY (tocurrencycode) REFERENCES adventureworks2022_sales.currency (
    currencycode
  );

ALTER TABLE adventureworks2022_sales.customer ADD CONSTRAINT fk_customer_person_personid FOREIGN KEY (personid) REFERENCES adventureworks2022_person.person (
    businessentityid
  );

ALTER TABLE adventureworks2022_sales.customer ADD CONSTRAINT fk_customer_salesterritory_territoryid FOREIGN KEY (territoryid) REFERENCES adventureworks2022_sales.salesterritory (
    territoryid
  );

ALTER TABLE adventureworks2022_sales.customer ADD CONSTRAINT fk_customer_store_storeid FOREIGN KEY (storeid) REFERENCES adventureworks2022_sales.store (
    businessentityid
  );

ALTER TABLE adventureworks2022_sales.personcreditcard ADD CONSTRAINT fk_personcreditcard_creditcard_creditcardid FOREIGN KEY (creditcardid) REFERENCES adventureworks2022_sales.creditcard (
    creditcardid
  );

ALTER TABLE adventureworks2022_sales.personcreditcard ADD CONSTRAINT fk_personcreditcard_person_businessentityid FOREIGN KEY (businessentityid) REFERENCES adventureworks2022_person.person (
    businessentityid
  );

ALTER TABLE adventureworks2022_sales.salesorderdetail ADD CONSTRAINT fk_salesorderdetail_salesorderheader_salesorderid FOREIGN KEY (salesorderid) REFERENCES adventureworks2022_sales.salesorderheader (
    salesorderid
  ) ON DELETE CASCADE;

ALTER TABLE adventureworks2022_sales.salesorderdetail ADD CONSTRAINT fk_salesorderdetail_specialofferproduct_specialofferidproductid FOREIGN KEY (specialofferid, productid) REFERENCES adventureworks2022_sales.specialofferproduct (
    specialofferid,
    productid
  );

ALTER TABLE adventureworks2022_sales.salesorderheader ADD CONSTRAINT fk_salesorderheader_address_billtoaddressid FOREIGN KEY (billtoaddressid) REFERENCES adventureworks2022_person.address (
    addressid
  );

ALTER TABLE adventureworks2022_sales.salesorderheader ADD CONSTRAINT fk_salesorderheader_address_shiptoaddressid FOREIGN KEY (shiptoaddressid) REFERENCES adventureworks2022_person.address (
    addressid
  );

ALTER TABLE adventureworks2022_sales.salesorderheader ADD CONSTRAINT fk_salesorderheader_creditcard_creditcardid FOREIGN KEY (creditcardid) REFERENCES adventureworks2022_sales.creditcard (
    creditcardid
  );

ALTER TABLE adventureworks2022_sales.salesorderheader ADD CONSTRAINT fk_salesorderheader_currencyrate_currencyrateid FOREIGN KEY (currencyrateid) REFERENCES adventureworks2022_sales.currencyrate (
    currencyrateid
  );

ALTER TABLE adventureworks2022_sales.salesorderheader ADD CONSTRAINT fk_salesorderheader_customer_customerid FOREIGN KEY (customerid) REFERENCES adventureworks2022_sales.customer (
    customerid
  );

ALTER TABLE adventureworks2022_sales.salesorderheader ADD CONSTRAINT fk_salesorderheader_salesperson_salespersonid FOREIGN KEY (salespersonid) REFERENCES adventureworks2022_sales.salesperson (
    businessentityid
  );

ALTER TABLE adventureworks2022_sales.salesorderheader ADD CONSTRAINT fk_salesorderheader_salesterritory_territoryid FOREIGN KEY (territoryid) REFERENCES adventureworks2022_sales.salesterritory (
    territoryid
  );

ALTER TABLE adventureworks2022_sales.salesorderheader ADD CONSTRAINT fk_salesorderheader_shipmethod_shipmethodid FOREIGN KEY (shipmethodid) REFERENCES adventureworks2022_purchasing.shipmethod (
    shipmethodid
  );

ALTER TABLE adventureworks2022_sales.salesorderheadersalesreason ADD CONSTRAINT fk_salesorderheadersalesreason_salesorderheader_salesorderid FOREIGN KEY (salesorderid) REFERENCES adventureworks2022_sales.salesorderheader (
    salesorderid
  ) ON DELETE CASCADE;

ALTER TABLE adventureworks2022_sales.salesorderheadersalesreason ADD CONSTRAINT fk_salesorderheadersalesreason_salesreason_salesreasonid FOREIGN KEY (salesreasonid) REFERENCES adventureworks2022_sales.salesreason (
    salesreasonid
  );

ALTER TABLE adventureworks2022_sales.salesperson ADD CONSTRAINT fk_salesperson_employee_businessentityid FOREIGN KEY (businessentityid) REFERENCES adventureworks2022_humanresources.employee (
    businessentityid
  );

ALTER TABLE adventureworks2022_sales.salesperson ADD CONSTRAINT fk_salesperson_salesterritory_territoryid FOREIGN KEY (territoryid) REFERENCES adventureworks2022_sales.salesterritory (
    territoryid
  );

ALTER TABLE adventureworks2022_sales.salespersonquotahistory ADD CONSTRAINT fk_salespersonquotahistory_salesperson_businessentityid FOREIGN KEY (businessentityid) REFERENCES adventureworks2022_sales.salesperson (
    businessentityid
  );

ALTER TABLE adventureworks2022_sales.salestaxrate ADD CONSTRAINT fk_salestaxrate_stateprovince_stateprovinceid FOREIGN KEY (stateprovinceid) REFERENCES adventureworks2022_person.stateprovince (
    stateprovinceid
  );

ALTER TABLE adventureworks2022_sales.salesterritory ADD CONSTRAINT fk_salesterritory_countryregion_countryregioncode FOREIGN KEY (countryregioncode) REFERENCES adventureworks2022_person.countryregion (
    countryregioncode
  );

ALTER TABLE adventureworks2022_sales.salesterritoryhistory ADD CONSTRAINT fk_salesterritoryhistory_salesperson_businessentityid FOREIGN KEY (businessentityid) REFERENCES adventureworks2022_sales.salesperson (
    businessentityid
  );

ALTER TABLE adventureworks2022_sales.salesterritoryhistory ADD CONSTRAINT fk_salesterritoryhistory_salesterritory_territoryid FOREIGN KEY (territoryid) REFERENCES adventureworks2022_sales.salesterritory (
    territoryid
  );

ALTER TABLE adventureworks2022_sales.shoppingcartitem ADD CONSTRAINT fk_shoppingcartitem_product_productid FOREIGN KEY (productid) REFERENCES adventureworks2022_production.product (
    productid
  );

ALTER TABLE adventureworks2022_sales.specialofferproduct ADD CONSTRAINT fk_specialofferproduct_product_productid FOREIGN KEY (productid) REFERENCES adventureworks2022_production.product (
    productid
  );

ALTER TABLE adventureworks2022_sales.specialofferproduct ADD CONSTRAINT fk_specialofferproduct_specialoffer_specialofferid FOREIGN KEY (specialofferid) REFERENCES adventureworks2022_sales.specialoffer (
    specialofferid
  );

ALTER TABLE adventureworks2022_sales.store ADD CONSTRAINT fk_store_businessentity_businessentityid FOREIGN KEY (businessentityid) REFERENCES adventureworks2022_person.businessentity (
    businessentityid
  );

ALTER TABLE adventureworks2022_sales.store ADD CONSTRAINT fk_store_salesperson_salespersonid FOREIGN KEY (salespersonid) REFERENCES adventureworks2022_sales.salesperson (
    businessentityid
  );
