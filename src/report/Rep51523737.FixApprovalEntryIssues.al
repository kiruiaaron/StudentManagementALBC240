report 51523737 "Fix Approval Entry Issues"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(DataItem1000000000;Integer)
        {
            DataItemTableView = SORTING(Number)
                                ORDER(Ascending);

            trigger OnAfterGetRecord()
            begin
                FixApprovalEntryMgt.FixAllMemos;
                FixApprovalEntryMgt.FixAllImprests;
                FixApprovalEntryMgt.FixAllImprestSurrenders;
                FixApprovalEntryMgt.FixAllPOs;
                FixApprovalEntryMgt.FixAllPRs;
                FixApprovalEntryMgt.FixAllPVs;
                FixApprovalEntryMgt.FixAllClearances;
            end;

            trigger OnPreDataItem()
            begin
                SETRANGE(Number,1);
            end;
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

    var
        FixApprovalEntryMgt: Codeunit "51523066";
}

