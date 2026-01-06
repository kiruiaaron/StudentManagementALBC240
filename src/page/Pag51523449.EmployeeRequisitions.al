

page 51523449 "Employee Requisitions"
{
    CardPageID = "Employee Requisition Card";
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "HR Employee Requisitions";
    SourceTableView = WHERE(Status = CONST(New));

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Job ID"; Rec."Job ID")
                {
                }
                field("Requisition Date"; Rec."Requisition Date")
                {
                }
                field(Priority; Rec.Priority)
                {
                }
                field(Positions; Rec.Positions)
                {
                }
                field(Approved; Rec.Approved)
                {
                }
                field("Date Approved"; Rec."Date Approved")
                {
                }
                field("Job Description"; Rec."Job Description")
                {
                }
                field(Stage; Rec.Stage)
                {
                }
                field(Score; Rec.Score)
                {
                }
                field("Stage Code"; Rec."Stage Code")
                {
                }
                field(Qualified; Rec.Qualified)
                {
                }
                field("Job Supervisor/Manager"; Rec."Job Supervisor/Manager")
                {
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                }
                field("Turn Around Time"; Rec."Turn Around Time")
                {
                }
                field("Grace Period"; Rec."Grace Period")
                {
                    Visible = false;
                }
                field(Closed; Rec.Closed)
                {
                    Visible = false;
                }
                field("Requisition Type"; Rec."Requisition Type")
                {
                    Caption = '<Type of Recruitment>';
                }
                field("Closing Date"; Rec."Closing Date")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("Required Positions"; Rec."Required Positions")
                {
                }
                field("Vacant Positions"; Rec."Vacant Positions")
                {
                }
                field("Reason for Request(Other)"; Rec."Reason for Request(Other)")
                {
                }
                field("Any Additional Information"; Rec."Any Additional Information")
                {
                }
                field("Job Grade"; Rec."Job Grade")
                {
                }
                field("Type of Contract Required"; Rec."Type of Contract Required")
                {
                }
                field("Reason For Request"; Rec."Reason For Request")
                {
                }
                field(Requestor; Rec.Requestor)
                {
                }
                field("Requisition No."; Rec."Requisition No.")
                {
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                }
                field(Gender; Rec.Gender)
                {
                    Visible = false;
                }
                field("Job Ref No"; Rec."Job Ref No")
                {
                }
                field(Advertised; Rec.Advertised)
                {
                    Visible = false;
                }
                field("Opening Date"; Rec."Opening Date")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Notes; Notes)
            {
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        Rec.FILTERGROUP(2);
        Rec.SETFILTER(Requestor, '=%1', USERID);
        Rec.FILTERGROUP(7);
    end;
}

