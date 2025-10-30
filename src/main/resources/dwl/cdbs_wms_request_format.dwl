%dw 2.0
output application/json	
---
{
	"order": {
		"warehouseId": payload.header.orgCode,
		"transactionType": payload.header.orderTransactionType,
		"orderNumber": payload.header.orderNumber,
		"orderType": payload.header.orderType,
		"shipToCustomer": payload.header.shipToCustomer,
		"shipToHostAddrId": payload.header.shipToCustId,
		"routeToCustomer": payload.header.routeToCustomer,
		"routeToCustomerAddrId": payload.header.soldToCustId,
		"billToCustomer": payload.header.billToCustomer,
		"billToCustomerAddrId": payload.header.billToCustomerAddrId,		
		"notes": payload.header.notes map {
			"orderNumber": $.orderNumber,
			"lineNumber": $.lineNumber,
			"text": $.text,
			"type": $.'type'
		},
		"lines": payload.header.lines map ((lineItem, lineIndex) -> {
			"orderNumber": lineItem.orderNumber,
			"lineNumber": lineItem.orderLineNumber,
			"itemNumber": lineItem.partNumber,
			"orderQuantity": lineItem.orderedQuantity,
			"earlyShipDate": lineItem.earlyShipDate,
			"earlyDeliveryDate": lineItem.earlyDeliveryDate,
			"lateShipDate": lineItem.lateShipDate,
			"lateDeliveryDate": lineItem.lateDeliveryDate,
			"hostOriginalOrderQty": lineItem.hostOriginalOrderQty,
			"marriedCode": lineItem.marriedCode,
			"cancelledFlag": lineItem.cancelledFlag,
			"inventoryStatusProgression": lineItem.inventoryStatusProgression,
			"deliveryNumber": lineItem.deliveryNumber,
			"pickGroup1": lineItem.pickGroup1 ,
  			"btoDeliveryCode":lineItem.btoDeliveryCode
		})
	}
}