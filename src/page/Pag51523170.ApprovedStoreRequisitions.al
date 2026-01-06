

page 51523170 "Approved Store Requisitions"
{
    CardPageID = "Approved Store Requisitin Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Store Requisition";
    SourceTableView = SORTING("No.")
                      ORDER(Descending)
                      WHERE(Status = CONST(Approved));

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
                field(st; Rec.st)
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
            // GET profile id and compare
            IF NOT (UserPersonalization."Profile ID" IN ['PROCUREMENT', 'IT MANAGER']) THEN BEGIN
                Rec.SETRANGE("Requisitioned By", USERID);
            END;

        END;
    end;

    trigger OnInit()
    begin
        CurrPage.LOOKUPMODE := TRUE;
    end;

    var
        UserPersonalization: Record "User Personalization";
        userSecID: Text;
}

