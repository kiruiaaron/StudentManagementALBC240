
page 51523402 "HR Course List"
{
    CardPageID = "HR Course Card";
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    PromotedActionCategories = 'New,Process,Report,Functions';
    SourceTable = "HR Training Courses";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Editable = false;
                field("Course Code";Rec."Course Code")
                {
                    Importance = Promoted;
                    Style = StrongAccent;
                    StyleExpr = TRUE;
                }
                field("Course Tittle";Rec."Course Tittle")
                {
                    Importance = Promoted;
                }
                field(Duration; Rec.Duration)
                {
                }
                field("Duration Units"; Rec."Duration Units")
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                field("End Date"; Rec."End Date")
                {
                }
                field("Re-Assessment Date"; Rec."Re-Assessment Date")
                {
                }
                field(Location; Rec.Location)
                {
                }
                field(Provider; Rec.Provider)
                {
                }
                field("Cost Of Training"; Rec."Cost Of Training")
                {
                }
                field("No of Participants Required";Rec."No of Participants Required")
                {
                }
                field(Posted; Rec.Posted)
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Outlook; Outlook)
            {
            }
            systempart(Notes; Notes)
            {
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Training Needs")
            {
                Caption = 'Training Needs';
                action("&Card")
                {
                    Caption = '&Card';
                    Image = Card;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "HR Course List";
                    RunPageLink = "Course Code"=FIELD("Course Code");
                }
            }
        }
    }
}

