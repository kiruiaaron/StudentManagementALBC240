page 51523382 "Employee Appraisal ObjectivesC"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Appraisal Qualitative Lines";

    layout
    {
        area(content)
        {
            group("Section 1: Personal Details")
            {
                Caption = 'Section 1: Personal Details';
                Editable = false;
                // field("Objective No";Rec."Objective No")
                // {
                // }//todo
                field("Appraisal No";Rec."Appraisal No")
                {
                    Caption = 'Employee No(Appraisee)';
                }
                field("Appraisal Heading Type";Rec."Appraisal Heading Type")
                {
                }
                field("Appraisee's comments";Rec."Appraisee's comments")
                {
                }
                // field("Job ID"; Rec."Job ID")
                // {
                //     Caption = 'Appraisee Job ID';
                // }//todo
                field("Employee No"; Rec."Employee No")
                {
                }
                field("Supervisor Rating(%)";Rec."Supervisor Rating(%)")
                {
                }
                field("Appraiser's Comments";Rec."Appraiser's Comments")
                {
                }
                field(Bold; Rec.Bold)
                {
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    Editable = true;
                }
            }
            field("Appraisal Period";Rec."Appraisal Period")
            {
            }
            group("Section 2: Departmental Objectives")
            {
                Caption = 'Section 2: Departmental Objectives';
                part("Departmental Objectives";  "Departmental Performance Goals")
                {
                    Caption = 'Departmental Objectives';
                    Editable = false;
                    SubPageLink = Period = FIELD("Appraisal Period");
                }
            }
            group("Section 3: Performance Targets")
            {
                Caption = 'Section 3: Performance Targets';
                part(Targets; "Performance Goals")
                {
                    Caption = 'Targets';
                  //todo  SubPageLink = "Employee No"=FIELD(Field20);
                }
            }
            group("Behavioural Competencies")
            {
                Caption = 'Behavioural Competencies';
                Visible = false;
                part("Objectives Behavioural"; "Professional Goals")
                {
                    Caption = 'Objectives Behavioural';
                  //todo  SubPageLink = "Employee No"=FIELD(Field20);
                }
            }
        }
    }

    actions
    {
    }
}

