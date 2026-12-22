-- Portfolio copy: replace bucket and account placeholders before deployment.
CREATE VIEW irworkshopgluedatabase.unified_cloudtrail AS
SELECT
  t.eventversion
, t.useridentity
, t.eventtime
, t.eventsource
, t.eventname
, t.awsregion
, t.sourceipaddress
, t.useragent
, t.errorcode
, t.errormessage
, t.requestparameters
, t.responseelements
, t.additionaleventdata
, CAST(null AS VARCHAR) requestid
, t.eventid
, t.resources
, t.eventtype
, t.apiversion
, t.readonly
, t.recipientaccountid
, t.serviceeventdetails
, t.sharedeventid
, t.vpcendpointid
, t.date_partition
, t.region_partition
, t.account_partition
, 'native_cloudtrail' evidence_source
FROM
  irworkshopgluedatabase.irworkshopgluetablecloudtrail t
UNION ALL SELECT
  r.eventversion
, r.useridentity
, r.eventtime
, r.eventsource
, r.eventname
, r.awsregion
, r.sourceipaddress
, r.useragent
, r.errorcode
, r.errormessage
, r.requestparameters
, r.responseelements
, r.additionaleventdata
, r.requestid
, r.eventid
, r.resources
, r.eventtype
, r.apiversion
, r.readonly
, r.recipientaccountid
, r.serviceeventdetails
, r.sharedeventid
, r.vpcendpointid
, REPLACE(SUBSTR(r.eventtime, 1, 10), '-', '/') date_partition
, r.awsregion region_partition
, 'YOUR_AWS_ACCOUNT_ID' account_partition
, 'recovered_event_history' evidence_source
FROM
  irworkshopgluedatabase.recovered_cloudtrail r
WHERE (NOT (EXISTS (SELECT 1
FROM
  irworkshopgluedatabase.irworkshopgluetablecloudtrail t
WHERE (t.eventid = r.eventid)
)));
