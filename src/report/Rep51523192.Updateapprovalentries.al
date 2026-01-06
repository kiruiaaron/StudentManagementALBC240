

report 51523192 "Update approval entries"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Update approval entries.rdlc';

    dataset
    {
        dataitem("ACA-Clearance"; "ACA-Clearance")
        {
            DataItemTableView = WHERE("Approval Status" = FILTER("Pending Approval"));

            trigger OnAfterGetRecord()
            begin
                ApprovalEntryRec.RESET;
                ApprovalEntryRec.SETRANGE("Document No.", "ACA-Clearance"."No.");
                IF ApprovalEntryRec.FINDFIRST THEN
                    REPEAT
                        // ApprovalEntryRec."Student Name" := "ACA-Clearance".Name;//TODO
                        // ApprovalEntryRec."Student No." := "ACA-Clearance"."No.";//TODO
                        // ApprovalEntryRec.Programme := "ACA-Clearance".Programme;//TODO
                        // ApprovalEntryRec.Semester := "ACA-Clearance"."Clearance Semester";//TODO
                        //get stage/approver dept
                        IF UserSetupRec.GET(ApprovalEntryRec."Approver ID") THEN BEGIN
                            /* IF UserSetupRec."Employee ID" <> '' THEN BEGIN
                                IF HREmployeeRec.GET(UserSetupRec."Employee ID") THEN
                                    ApprovalEntryRec.Stage := HREmployeeRec."Department Code";
                            END; *///TODO
                        END;
                        ApprovalEntryRec.MODIFY;
                        CountModified += 1;
                    UNTIL ApprovalEntryRec.NEXT = 0;
            end;

            trigger OnPostDataItem()
            begin
                MESSAGE('%1 modified', CountModified);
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
        ApprovalEntryRec: Record "Approval Entry";
        UserSetupRec: Record "User Setup";
        HREmployeeRec: Record "HR Employee";
        CountModified: Integer;
}

