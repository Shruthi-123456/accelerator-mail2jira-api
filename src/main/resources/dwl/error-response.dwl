%dw 2.0
output application/json
---
{
  "errorCode": error.errorMessage.attributes.statusCode default "500",
  "errorMessage": error.description,
  "errorType": error.errorType.identifier default "MULE" ++ ":" ++ error.errorType.namespace default "ANY",
  "correlationId": correlationId,
  "timeStamp": now()
}