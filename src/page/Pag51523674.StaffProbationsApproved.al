

page 51523674 "Staff Probations Approved"
{
    CardPageID = "Staff Probation";
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Staff Probation Appraisal";
    SourceTableView = WHERE(Status = FILTER(Released));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Appraisal No"; Rec."Appraisal No")
                {
                }
                field("Appraisal Period"; Rec."Appraisal Period")
                {
                }
                field(Date; Rec.Date)
                {
                }
                field("Employee No"; Rec."Employee No")
                {
                }
                field("Employee Name"; Rec."Employee Name")
                {
                }
                field(Status; Rec.Status)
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
            }
        }
    }

    actions
    {
    }
}

