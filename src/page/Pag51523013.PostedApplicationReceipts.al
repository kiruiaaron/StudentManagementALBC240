

page 51523013 "Posted Application Receipts"
{
    CardPageID = "Posted App Receipt Header";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Application Receipt";
    SourceTableView = WHERE(Posted = CONST(true));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Receipt No."; Rec."Receipt No.")
                {
                }
                field(Application; Rec.Application)
                {
                }
                field("Receipt Date"; Rec."Receipt Date")
                {
                }
                field("Charge ID"; Rec."Charge ID")
                {
                }
                field(Campus; Rec.Campus)
                {
                }
                field(Programme; Rec.Programme)
                {
                }
                field("Payment Mode"; Rec."Payment Mode")
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field("Bank Code"; Rec."Bank Code")
                {
                }
                field("Applicant Name"; Rec."Applicant Name")
                {
                }
                field("Posted By"; Rec."Posted By")
                {
                }
                field("Payment Document No."; Rec."Payment Document No.")
                {
                }
                field("Payment Document Date"; Rec."Payment Document Date")
                {
                }
                field("Converted to Application"; Rec."Converted to Application")
                {
                }
                field("No Series"; Rec."No Series")
                {
                }
                field(Posted; Rec.Posted)
                {
                }
                field("Journal Template Name"; Rec."Journal Template Name")
                {
                }
                field("Jounal Batch Name"; Rec."Jounal Batch Name")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Total Charges"; Rec."Total Charges")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field(Reversed; Rec.Reversed)
                {
                }
                field(Surname; Rec.Surname)
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                }
                field("Campus Code"; Rec."Campus Code")
                {
                }
                field("Exist in GL"; Rec."Exist in GL")
                {
                }
                field("GL User"; Rec."GL User")
                {
                }
            }
            part(ApptRec; "Application Receipt Lines1")
            {
                SubPageLink = "No." = FIELD("Receipt No.");
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Functions")
            {
                Caption = '&Functions';
                action("Print Receipt")
                {
                    Image = ReceivableBill;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                    RunObject = Report "Receipt - Student2";

                    trigger OnAction()
                    begin
                        Receipts.RESET;
                        Receipts.SETRANGE(Receipts."Receipt No.", Rec."Receipt No.");
                        IF Receipts.FIND('-') THEN
                            REPORT.RUN(50090, TRUE, FALSE, Receipts);
                    end;
                }
            }
        }
    }

    var
        Receipts: Record "Application Receipt";
}

