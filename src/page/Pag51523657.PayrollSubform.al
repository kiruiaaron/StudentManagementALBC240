

page 51523657 "Payroll Subform"
{
    PageType = ListPart;
    SourceTable = "Payroll Line";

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
                field("Payroll Period"; Rec."Payroll Period")
                {
                }
                field("Gross Amount"; Rec."Gross Amount")
                {
                }
                field("Previous Payroll Period"; Rec."Previous Payroll Period")
                {
                }
                field("Previous Gross Amount"; Rec."Previous Gross Amount")
                {
                }
                field(Variance; Rec.Variance)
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
        area(processing)
        {
            action("Employee Salary Card")
            {
                Image = Employee;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Employee Salary Card";
                RunPageLink = "No." = FIELD("Employee No.");
            }
        }
    }

    trigger OnModifyRecord(): Boolean
    begin
        PayrollHeader.RESET;
        PayrollHeader.SETRANGE("No.", Rec."Payroll Code");
        IF PayrollHeader.FINDLAST THEN BEGIN
            IF PayrollHeader.Status = PayrollHeader.Status::Approved THEN
                ERROR('You are not allowed to make changes when the document is approved');
        END;
    end;

    var
        PayrollHeader: Record "Payroll Header";
}

