   
table 51523309 "Approvals Cue"
{

    fields
    {
        field(1;"Primaray key";Code[10])
        {
        }
        field(2;Preq;Integer)
        {
           /*  CalcFormula = Count("Approval Entry" WHERE (Status=FILTER(Open),
                                                        "Approver ID"=CONST('KCAU\IWAKINDIKI'),
                                                        "Document Type"=CONST("Purchase Requisition"))); *///TODO
            FieldClass = FlowField;
        }
        field(3;PO;Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE (Status=FILTER(Open),
                                                        "Approver ID"=CONST('KCAU\IWAKINDIKI'),
                                                        "Document Type"=CONST(Order)));
            FieldClass = FlowField;
        }
        field(4;IMP;Integer)
        {
            /* CalcFormula = Count("Approval Entry" WHERE (Status=FILTER(Open),
                                                        "Approver ID"=CONST('KCAU\IWAKINDIKI'),
                                                        "Document Type"=CONST(Imprest))); *///TODO
            FieldClass = FlowField;
        }
        field(5;PVS;Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE (Status=FILTER(Open),
                                                        "Document Type"=CONST(Payment),
                                                        "Approver ID"=CONST('KCAU\IWAKINDIKI')));
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1;"Primaray key")
        {
        }
    }

    fieldgroups
    {
    }
}

