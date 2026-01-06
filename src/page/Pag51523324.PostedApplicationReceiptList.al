page 51523324 "Posted Application ReceiptList"
{
    CardPageID = "Posted Application Receipt";
    Editable = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Application Receipt";

    layout
    {
        area(content)
        {
            repeater(General)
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
                field(Campus; Rec.Campus)
                {
                }
                field(Programme; Rec.Programme)
                {
                }
                field("Payment Mode"; Rec."Payment Mode")
                {
                }
                field("Bank Code"; Rec."Bank Code")
                {
                }
                field(Surname; Rec.Surname)
                {
                }
                field("Applicant Name"; Rec."Applicant Name")
                {
                }
                field("Payment Document No."; Rec."Payment Document No.")
                {
                }
                field("Payment Document Date"; Rec."Payment Document Date")
                {
                }
                field("Posted By"; Rec."Posted By")
                {
                }
                field(Posted; Rec.Posted)
                {
                }
                field("Total Charges"; Rec."Total Charges")
                {
                }
            }
        }
    }

    actions
    {
    }
}

