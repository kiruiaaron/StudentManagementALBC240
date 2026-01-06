

page 51523575 "Approved Purchase req Self"
{
    CardPageID = "Approved Purchase Req Header";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Purchase Req Header";
    SourceTableView = SORTING("No.", "Document Type")
                      ORDER(Descending)
                      WHERE(Status = FILTER(Approved));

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
                field("Proc Officer ID"; Rec."Proc Officer ID")
                {
                }
                field("Date Required"; Rec."Date Required")
                {
                }
                field("Requisitioned By"; Rec."Requisitioned By")
                {
                }
                field(Campus; Rec.Campus)
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
                field("Entered By"; Rec."Entered By")
                {
                }
                field("Units Due"; Rec."Units Due")
                {
                    Visible = false;
                }
                field("Units Issued"; Rec."Units Issued")
                {
                    Visible = false;
                }
                field(Status; Rec.Status)
                {
                }
                field("No. Series"; Rec."No. Series")
                {
                    Visible = false;
                }
                field(Remaining; Rec.Remaining)
                {
                    Visible = false;
                }
                field(Select; Rec.Select)
                {
                    Visible = false;
                }
                field("Prepared By"; Rec."Prepared By")
                {
                    Visible = false;
                }
                field("Date Prepared"; Rec."Date Prepared")
                {
                    Visible = false;
                }
                field("Time Prepared"; Rec."Time Prepared")
                {
                    Visible = false;
                }
                field(AppStatus; Rec.AppStatus)
                {
                    Visible = false;
                }
                field(Department; Rec.Department)
                {
                }
                field("Dept. Name"; Rec."Dept. Name")
                {
                    Visible = false;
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

    trigger OnOpenPage()
    begin
        Rec.FILTERGROUP(2);
        Rec.SETFILTER("Requisitioned By", '=%1', USERID);
        Rec.FILTERGROUP(7);
    end;

    var
        UserPersonalization: Record "User Personalization";
        userSecID: Text;
}

