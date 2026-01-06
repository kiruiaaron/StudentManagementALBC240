page 51523690 "Training Needs List-Submitted"
{
    CardPageID = "Training Need Card";
    PageType = List;
    SourceTable = 51523289;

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
                field("Training Qualification";Rec."Training Qualification")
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
                field("End Date";Rec."End Date")
                {
                }
                field("Training Duration";Rec."Training Duration")
                {
                }
                field(Provider;Rec.Provider)
                {
                }
                field("Provider Name";Rec."Provider Name")
                {
                }
                field("Cost Of Training";Rec."Cost Of Training")
                {
                }
                field(Status;Rec.Status)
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
                // }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.SETRANGE(Status,Rec.Status::Closed);
    end;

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

