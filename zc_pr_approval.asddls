@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchase Requisition Approval'

@UI.headerInfo: { 
  typeName: 'Purchase Request', 
  typeNamePlural: 'Purchase Requests',
  title: { type: #STANDARD, value: 'RequestId' },
  description: { value: 'EmployeeName' }
}

define view entity ZC_PR_APPROVAL 
  as select from zpr_request 
{
  @UI.lineItem: [{ position: 10 }]
  @EndUserText.label: 'Request ID'
  key request_id    as RequestId,

  @UI.lineItem: [{ position: 20 }]
  @UI.selectionField: [{ position: 10 }]
  @EndUserText.label: 'Employee ID'
  emp_id            as EmployeeId,

  @UI.lineItem: [{ position: 30 }]
  @EndUserText.label: 'Employee Name'
  emp_name          as EmployeeName,

  @UI.lineItem: [{ position: 40 }]
  @UI.selectionField: [{ position: 20 }]
  @EndUserText.label: 'Department'
  department        as Department,

  @UI.lineItem: [{ position: 50 }]
  @EndUserText.label: 'Material'
  material          as Material,

  @UI.lineItem: [{ position: 60 }]
  @EndUserText.label: 'Quantity'
  quantity          as Quantity,

  @UI.lineItem: [{ position: 70 }]
  @EndUserText.label: 'Unit Price'
  unit_price        as UnitPrice,

  @UI.lineItem: [{ position: 80 }]
  @EndUserText.label: 'Total Amount'
  total_amount      as TotalAmount,

  @UI.lineItem: [{ position: 90 }]
  @EndUserText.label: 'Approval Level'
  approval_level    as ApprovalLevel,

  @UI.lineItem: [{ position: 100 }]
  @UI.selectionField: [{ position: 30 }]
  @EndUserText.label: 'Status'
  status            as Status,

  @UI.lineItem: [{ position: 110 }]
  @EndUserText.label: 'Approver'
  approver          as Approver,

  @UI.lineItem: [{ position: 120 }]
  @EndUserText.label: 'Remarks'
  remarks           as Remarks,

  @UI.lineItem: [{ position: 130 }]
  @EndUserText.label: 'Created By'
  created_by        as CreatedBy,

  @UI.lineItem: [{ position: 140 }]
  @EndUserText.label: 'Created On'
  created_on        as CreatedOn
}
