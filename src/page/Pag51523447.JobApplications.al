page 51523447 "Job Applications"
{
    CardPageID = "Job Application Card";
    PageType = List;
    SourceTable = "HR Job Applications";
   //todo SourceTableView = WHERE(Shortlist=CONST(No));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Application No";Rec."Application No")
                {
                }
                field("First Name";Rec."First Name")
                {
                }
                field("Middle Name";Rec."Middle Name")
                {
                }
                field("Last Name";Rec."Last Name")
                {
                }
                field(Gender;Rec.Gender)
                {
                }
                field(County;Rec.County)
                {
                }
                field("ID Number";Rec."ID Number")
                {
                }
                field("Home Phone Number";Rec."Home Phone Number")
                {
                }
                field("Cell Phone Number";Rec."Cell Phone Number")
                {
                }
                field("Work Phone Number";Rec."Work Phone Number")
                {
                }
                field("E-Mail";Rec."E-Mail")
                {
                }
                field("Job Applied For";Rec."Job Applied For")
                {
                    Caption = 'Job ID';
                }
                field("Job Applied for Description";Rec."Job Applied for Description")
                {
                    Caption = 'Job Title';
                }
            }
        }
        area(factboxes)
        {
            //todo systempart(Qualifications;51523455)
            // {
            //     Caption = 'Qualifications';
            //     SubPageLink = Application No.=FIELD("Application No");
            // }
            part("Work Experiences";"Job Application W. Experience")
            {
                Caption = 'Work Experiences';
                //todoSubPageLink = "Application No."=FIELD("Application No");
            }
            part(Referees;51523457)
            {
                Caption = 'Referees';
               //todo SubPageLink = No=FIELD("Application No");
            }
        }
    }

    actions
    {
    }
}

