page 51523547 "Admission Subform"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "Admission Form Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Application No."; Rec."Application No.")
                {
                }
                field(Date; Rec.Date)
                {
                }
                field(Surname; Rec.Surname)
                {
                }
                field("Other Names"; Rec."Other Names")
                {
                }
                field("Registration No"; Rec."Registration No")
                {
                }
                field("Degree Admitted To"; Rec."Degree Admitted To")
                {
                    Caption = 'Prog. Code';

                    trigger OnValidate()
                    begin
                        GetDegreeName(Rec."Degree Admitted To", DegreeName);
                    end;
                }
                // field(DegreeName; Rec.DegreeName)
                // {
                //     Caption = 'Prog. Name';
                //     Editable = false;
                //     Visible = false;
                // }//todo
                field(Cohorts; Rec.Cohorts)
                {
                    Caption = 'Intake Code';
                }
            }
        }
    }

    actions
    {
    }

    var
        DegreeName: Text[200];

    procedure GetDegreeName(var DegreeCode: Code[20]; var DegreeName: Text[200])
    var
        Programme: Record Programme;
    begin
        /*get the degree name and display the results*/
        Programme.RESET;
        DegreeName := '';
        IF Programme.GET(DegreeCode) THEN BEGIN
            DegreeName := Programme.Description;
        END;

    end;
}

