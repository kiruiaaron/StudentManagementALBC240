page 51523221 "Training Needs"
{
    CardPageID = "Training Need Card";
    PageType = List;
    SourceTable = "Training Needs";

    layout
    {
        area(content)
        {
            repeater("")
            {
                field("Employee No.";Rec."Employee No.")
                {
                }
                field(Code;Rec.Code)
                {
                    Editable = false;
                }
                field("Training Description";Rec."Training Description")
                {
                }
                field("Training Need Source";Rec."Training Need Source")
                {
                }
                field("Department Code";Rec."Department Code")
                {
                }
                field("Start Date";Rec."Start Date")
                {
                }
                field("Training Qualification";Rec."Training Qualification")
                {
                }
                field("End Date";Rec."End Date")
                {
                }
                field("Duration Units";Rec."Duration Units")
                {
                }
                field("Training Duration";Rec."Training Duration")
                {
                }
                field(Source;Rec.Source)
                {
                }
                field(Provider;Rec.Provider)
                {
                }
                field("Cost Of Training";Rec."Cost Of Training")
                {
                }
                field("Re-Assessment Date";Rec."Re-Assessment Date")
                {
                }
                field(Post;Rec.Post)
                {
                }
                field(Posted;Rec.Posted)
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
                // }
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
                // }
                action(Posts)
                {
                    Caption = 'Post';
                    Image = Post;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                }
                // separator()
                // {
                // }
            }
        }
    }

    var
        GenJournal: Record "Gen. Journal Line";
        TrainingCharges: Record "R. Shortlisting Criteria";
        GenJournalPost: Record "Gen. Journal Line";
        LineNo: Integer;
        InteractTemplLanguage: Record "Interaction Tmpl. Language";
        "Profile": Record "PR NSSF Tiers";
        Vendors: Record Vendor;
        Progs: Record "R. Shortlisting Criteria";
}

