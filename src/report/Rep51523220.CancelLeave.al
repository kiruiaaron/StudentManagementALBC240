

report 51523220 "Cancel Leave"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Cancel Leave.rdlc';

    dataset
    {
        dataitem("Leave Application"; "Leave Application")
        {
            DataItemTableView = WHERE("Leave Status" = CONST(Cancelled));

            trigger OnAfterGetRecord()
            begin
               //TODO ApprovalsMgmt.OnCancelLeaveApprovalRequest("Leave Application");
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
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
}

