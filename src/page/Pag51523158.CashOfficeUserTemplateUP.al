

page 51523158 "Cash Office User Template UP"
{
    DataCaptionFields = UserID;
    PageType = Card;
    ApplicationArea = All;
    SourceTable =  "Cash Office User Template";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(UserID;UserID)
                {
                }
                field("Receipt Journal Template";Rec."Receipt Journal Template")
                {
                }
                field("Receipt Journal Batch";Rec."Receipt Journal Batch")
                {
                }
                field("Imprest Template";Rec."Imprest Template")
                {
                }
                field("Imprest  Batch";Rec."Imprest  Batch")
                {
                }
                field("Default Receipts Bank";Rec."Default Receipts Bank")
                {
                }
                field("Default Petty Cash Bank";Rec."Default Petty Cash Bank")
                {
                }
                field("Default Payment Bank";Rec."Default Payment Bank")
                {
                }
                field("Payment Journal Template";Rec."Payment Journal Template")
                {
                }
                field("Payment Journal Batch";Rec."Payment Journal Batch")
                {
                }
                field("Petty Cash Template";Rec."Petty Cash Template")
                {
                }
                field("Petty Cash Batch";Rec."Petty Cash Batch")
                {
                }
                field("Inter Bank Template Name";Rec."Inter Bank Template Name")
                {
                }
                field("Inter Bank Batch Name";Rec."Inter Bank Batch Name")
                {
                }
                field("Bank Pay In Journal Template";Rec."Bank Pay In Journal Template")
                {
                }
                field("Bank Pay In Journal Batch";Rec."Bank Pay In Journal Batch")
                {
                }
            }
        }
    }

    actions
    {
    }
}

