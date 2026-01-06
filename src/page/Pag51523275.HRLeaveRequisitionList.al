Page 51523275 "HR Leave Requisition List"
{
    CardPageID = "HR Leave Requisition List";
    PageType = List;
    SourceTable = "Employee Leave Applicationold";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                Caption = 'General';
                Editable = false;
                field("Employee No"; Rec."Employee No")
                {
                }
                field("Application Code"; Rec."Application Code")
                {
                }
                field("Leave Code"; Rec."Leave Code")
                {
                }
                field("Days Applied"; Rec."Days Applied")
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                field("End Date"; Rec."End Date")
                {
                }
                field("Application Date"; Rec."Application Date")
                {
                }
                field("Approved Days"; Rec."Approved Days")
                {
                }
                field("Approved Start Date"; Rec."Approved Start Date")
                {
                }
                field("Verified By Manager"; Rec."Verified By Manager")
                {
                }
                field("Verification Date"; Rec."Verification Date")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("Approved End Date"; Rec."Approved End Date")
                {
                }
                field("Approval Date"; Rec."Approval Date")
                {
                }
                field(Comments; Rec.Comments)
                {
                }
                field(Taken; Rec.Taken)
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("&Functions")
            {
                Caption = '&Functions';
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        //UpdateControls;
    end;

    trigger OnOpenPage()
    begin
        /*
        IF UserMgt.GetPurchasesFilter() <> '' THEN BEGIN
       Rec.FILTERGROUP(2);
          SETRANGE("Responsibility Center" ,UserMgt.GetPurchasesFilter());
     Rec.FILTERGROUP(0);
        END;
        
        //SETFILTER("User ID",USERID);
        UpdateControls;
        */

    end;

    procedure UpdateControls()
    begin
    end;
}

