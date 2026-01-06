
page 51523446 "Training Need Card"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Training Needs";

    layout
    {
        area(content)
        {
            group(Group)
            {
                field(Code; Rec.Code)
                {
                    Editable = false;
                }
                //todo field(Description; Rec.Description)
                // {
                // }
                //todo field("Need Source"; Rec."Need Source")
                // {
                // }
                field("Department Code"; Rec."Department Code")
                {
                }
                field("Department Name"; Rec."Department Name")
                {
                    Editable = false;
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                //todo field(Qualification; Rec.Qualification)
                // {
                // }
                field("End Date"; Rec."End Date")
                {
                }
                field("Duration Units"; Rec."Duration Units")
                {
                }
                //todo field(Duration; Rec.Duration)
                // {
                // }
                field(Source; Rec.Source)
                {
                }
                field(Provider; Rec.Provider)
                {
                }
                field("Cost Of Training"; Rec."Cost Of Training")
                {
                }
                field("Re-Assessment Date"; Rec."Re-Assessment Date")
                {
                }
                // field(Post; Rec.Post)
                // {
                // }
                field(Posted; Rec.Posted)
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("Training Needs")
            {
                Caption = 'Training Needs';
                action("Close Training")
                {
                    Caption = 'Close Training';
                    Image = Close;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = false;
                }
                // separator()
                // {
                // }//todo
                action("Linked Documents")
                {
                    Caption = 'Linked Documents';
                    Image = Link;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action("Send Invitations")
                {
                    Caption = 'Send Invitations';
                    Image = SendMail;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                // separator()
                // {
                // }//todo
                action(Post)
                {
                    Caption = 'Post';
                    Image = Post;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                }
                // separator()
                // {
                // }//todo
            }
        }
    }

    var
        GenJournal: Record "Gen. Journal Line";
        TrainingCharges: Record "R. Shortlisting Criteria";
        GenJournalPost: Record "Gen. Journal Line";
        LineNo: Integer;
        InteractTemplLanguage: Record 5103;
        "Profile": Record "PR NSSF Tiers";
        Vendors: Record 23;
        Progs: Record "R. Shortlisting Criteria";
}

