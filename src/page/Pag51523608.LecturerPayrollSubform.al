

page 51523608 "Lecturer Payroll Subform"
{
    PageType = ListPart;
    SourceTable = "Lecturer Payroll Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee No."; Rec."Employee No.")
                {
                }
                field("Employee Name"; Rec."Employee Name")
                {
                }
                field("Unit Code"; Rec."Unit Code")
                {
                }
                field("Unit Name"; Rec."Unit Name")
                {
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                    Editable = false;
                    Visible = false;
                }
                field(Amount; Rec.Amount)
                {
                }
                field(Programme; Rec.Programme)
                {
                }
                field(Mode; Rec.Mode)
                {
                }
                field(Code; Rec.Code)
                {
                }
                field("Credit Hrs"; Rec."Credit Hrs")
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                }
                field(Campus; Rec.Campus)
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
            }
        }
    }

    actions
    {
    }
}

