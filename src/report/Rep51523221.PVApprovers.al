

report 51523221 "PV Approvers"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/PV Approvers.rdlc';

    dataset
    {
        dataitem("Payments Header"; "Payments Header")
        {
           /*  DataItemTableView = WHERE("No." = FILTER(PV-22332|PV-22333|PV-22334|PV-22335|PV-22336|PV-22337|PV-22338|PV-22339|PV-22340|PV-22341|PV-22342|PV-22343|PV-22344|PV-22345|PV-22346|PV-22347|PV-22348|PV-22349|PV-22350|PV-22351|PV-22352|PV-22353|PV-22354|PV-22355|PV-22356)); *///TODO
            column(No_PaymentsHeader; "Payments Header"."No.")
            {
            }
            dataitem("Approval Entry"; "Approval Entry")
            {
                DataItemLink = "Document No." = FIELD("No.");
                column(SequenceNo_ApprovalEntry; "Approval Entry"."Sequence No.")
                {
                }
                column(ApproverID_ApprovalEntry; "Approval Entry"."Approver ID")
                {
                }
                column(LastDateTimeModified_ApprovalEntry; "Approval Entry"."Last Date-Time Modified")
                {
                }
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }
}

