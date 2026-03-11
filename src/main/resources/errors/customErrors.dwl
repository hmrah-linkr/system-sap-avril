%dw 2.0
output application/json

fun sapError(defaultMessage) = {
    httpStatus: 500,
    correlationId: vars.metadata.processCorrelationId,
    message: error.errorMessage.payload.message default defaultMessage
}
---
{
    "SAP:CONNECTIVITY": sapError("SAP connectivity error"),
    "SAP:RETRY_EXHAUSTED": sapError("SAP retry exhausted"),
    "SAP:TRANSACTION": sapError("SAP transaction error")
}
