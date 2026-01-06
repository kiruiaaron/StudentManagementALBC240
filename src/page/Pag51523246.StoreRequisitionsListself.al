page 51523246 "Store Requisitions List- self"
{
    CardPageID = "Store Requisition Card";
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Store Requisition";
    /* SourceTableView = SORTING("No.")
                      ORDER(Descending)
                      WHERE(Status = FILTER(New | Pending Approval)); *///TODO

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field("Document Date"; Rec."Document Date")
                {
                }
                field("Date Requisitioned"; Rec."Date Requisitioned")
                {
                }
                field("Date Required"; Rec."Date Required")
                {
                }
                field("Requisitioned By"; Rec."Requisitioned By")
                {
                }
                field(Department; Rec.Department)
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
                field(Status; Rec.Status)
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        UserPersonalization.RESET;
        userSecID := USERSECURITYID;
        UserPersonalization.SETRANGE("User SID", userSecID);
        IF UserPersonalization.FIND('-') THEN BEGIN
            // GET profile id
            IF NOT (UserPersonalization."Profile ID" IN ['PROCUREMENT', 'IT MANAGER']) THEN BEGIN
                Rec.SETRANGE("Requisitioned By", USERID);
            END;

        END;
    end;

    trigger OnInit()
    begin
        CurrPage.LOOKUPMODE := TRUE;
    end;

    trigger OnOpenPage()
    begin
        Rec.SETRANGE("Requisitioned By", USERID);
    end;

    var
        UserPersonalization: Record "User Personalization";
        userSecID: Text;
}

