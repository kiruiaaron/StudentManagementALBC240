
page 51523393 "Employee Appraisals"
{
    CardPageID = "Appraisal Form";
    DeleteAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Employee Appraisal";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Appraisal No"; Rec."Appraisal No")
                {
                }
                field("Employee No"; Rec."Employee No")
                {
                }
                field("Employee Name"; Rec."Employee Name")
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                }
                field(Position; Rec.Position)
                {
                }
                field("Job Title"; Rec."Job Title")
                {
                }
                field(Date; Rec.Date)
                {
                }
                field("Appraisal Type"; Rec."Appraisal Type")
                {
                }
                field("Appraisal Period"; Rec."Appraisal Period")
                {
                }
                field("General Comments"; Rec."General Comments")
                {
                }
                //todo field("Appaisal Stages"; Rec."Appaisal Stages")
                // {
                // }
                field("Appraiser ID"; Rec."Appraiser ID")
                {
                }
                field("Appraisee ID"; Rec."Appraisee ID")
                {
                }
                //todo field("HOD User  ID"; Rec."HOD User  ID")
                // {
                // }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Appraisal Report_Individual")
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    EmployeeApp.RESET;
                    EmployeeApp.SETRANGE("Appraisal No", Rec."Appraisal No");
                    IF EmployeeApp.FIND('-') THEN
                        REPORT.RUN(51523240, TRUE, TRUE, EmployeeApp);
                end;
            }
        }
    }

    var
        EmployeeApp: Record "Employee Appraisal";
}

