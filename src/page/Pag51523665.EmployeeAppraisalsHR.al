page 51523665 "Employee Appraisals-HR"
{
    CardPageID = "Appraisal Form";
    DeleteAllowed = false;
    PageType = List;
    SourceTable = "Employee Appraisal";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Appraisal No";Rec."Appraisal No")
                {
                }
                field("Employee No";Rec."Employee No")
                {
                }
                field("Employee Name";Rec."Employee Name")
                {
                }
                field("Department Code";Rec."Department Code")
                {
                }
                field(Date;rEC.Date)
                {
                }
                field("Appraisal Type";Rec."Appraisal Type")
                {
                }
                field("Appraisal Period";Rec."Appraisal Period")
                {
                }
                field("General Comments";Rec."General Comments")
                {
                }
                //todo field("Is Targets Returned";Rec."Is Targets Returned")
                // {
                // }
                //todo field("Targets Returned Comments";Rec."Targets Returned Comments")
                // {
                // }
                //todo field("Appaisal Stages";Rec."Appaisal Stages")
                // {
                // }
                field("Appraiser ID";Rec."Appraiser ID")
                {
                }
                field("Appraisee ID";Rec."Appraisee ID")
                {
                }
                //todo field("HOD User  ID";Rec."HOD User  ID")
                // {
                // }
                //todo field("Weighted Score";Rec."Weighted Score")
                // {
                // }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Summary Report")
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    EmployeeApp.RESET;
                    EmployeeApp.SETRANGE("Appraisal No",Rec."Appraisal No");
                    IF EmployeeApp.FIND('-') THEN
                      REPORT.RUN(51523240,TRUE,TRUE,EmployeeApp);
                end;
            }
            action("Detailed Report")
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    EmployeeApp.RESET;
                    EmployeeApp.SETRANGE("Appraisal No",Rec."Appraisal No");
                    IF EmployeeApp.FIND('-') THEN
                      REPORT.RUN(51523173,TRUE,TRUE,EmployeeApp);
                end;
            }
        }
        area(navigation)
        {
            action("Goals Intiatives")
            {
                Image = AdjustEntries;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                RunObject = Page 51523668;
                RunPageLink = "Appraisal No."=FIELD("Appraisal No"),
                              "Initiative Status"=FILTER(Monitoring);
            }
        }
    }

    var
        EmployeeApp: Record "Employee Appraisal";
}

