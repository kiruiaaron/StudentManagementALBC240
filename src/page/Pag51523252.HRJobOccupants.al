page 51523252 "HR Job Occupants"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    ApplicationArea = All;
    PromotedActionCategories = 'New,Process,Report';
    SourceTable = "Company jobs";

    layout
    {
        area(content)
        {
            group("Job Details")
            {
                Caption = 'Job Details';
                Editable = false;
                field("Job ID"; Rec."Job ID")
                {
                    Enabled = false;
                    Importance = Promoted;
                }
                field("Job Description"; Rec."Job Description")
                {
                    Enabled = false;
                    Importance = Promoted;
                }
            }
            part("Job Occupants"; "HR Employee List")
            {
                Caption = 'Job Occupants';
                Editable = false;
                SubPageLink = "Job Title"=FIELD("Job ID");
            }
        }
        area(factboxes)
        {
            part("HR Employee List";  "HR Employee List")
            {
                SubPageLink = "Job Title"=FIELD("Job ID");
            }
            systempart(Oulook; Outlook)
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Print HR Job Occupants")
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
               //todo RunObject = Report 39005547;

                trigger OnAction()
                begin
                    //Display report
                    //HrJob.SETRANGE(HrJob."Witholding Tax Rate (%)","Job ID");
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        IF Rec.ISEMPTY THEN
            ERROR('No jobs have been setup');
    end;

    var
        Text19006026: Label 'Job Occupants';
        HrJob: Record "Farmer Purchase Broker Setup";
}

