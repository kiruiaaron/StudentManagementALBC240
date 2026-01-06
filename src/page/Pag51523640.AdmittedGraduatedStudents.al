

page 51523640 "Admitted & Graduated Students"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Admission Form Header";
    SourceTableView = WHERE(Status = CONST(Graduated));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Admission No."; Rec."Admission No.")
                {
                }
                field("Application No."; Rec."Application No.")
                {
                }
                field("Registration No"; Rec."Registration No")
                {
                }
                field(Date; Rec.Date)
                {
                }
                field("Degree Admitted To"; Rec."Degree Admitted To")
                {
                }
                field("Stage Admitted To"; Rec."Stage Admitted To")
                {
                }
                field("Academic Year"; Rec."Academic Year")
                {
                }
                field("Faculty Admitted To"; Rec."Faculty Admitted To")
                {
                }
                field("Semester Admitted To"; Rec."Semester Admitted To")
                {
                }
                field(Surname; Rec.Surname)
                {
                }
                field("Other Names"; Rec."Other Names")
                {
                }
                field("Date Of Birth"; Rec."Date Of Birth")
                {
                }
                field(Gender; Rec.Gender)
                {
                }
                field("Telephone No. 1"; Rec."Telephone No. 1")
                {
                }
                field("Telephone No. 2"; Rec."Telephone No. 2")
                {
                }
                field("E-Mail"; Rec."E-Mail")
                {
                }
                field("Government Sponsered?"; Rec."Government Sponsered?")
                {
                }
            }
        }
    }

    actions
    {
    }
}

