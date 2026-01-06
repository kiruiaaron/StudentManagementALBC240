page 51523033 "Student Units Exemptions"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Student Units Exemptions";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Programme; Rec.Programme)
                {

                    trigger OnValidate()
                    begin
                        Rec."Application Date" := TODAY;
                        Rec."User ID" := DATABASE.USERID;
                    end;
                }
                field("Register for"; Rec."Register for")
                {
                    Visible = false;
                }
                field(Stage; Rec.Stage)
                {
                }
                field(Unit; Rec.Unit)
                {
                }
                field(Semester; Rec.Semester)
                {
                }
                field("Application Date"; Rec."Application Date")
                {
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                }
                field("Approval Date"; Rec."Approval Date")
                {
                }
                field("User ID"; Rec."User ID")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        Units.RESET;
        Units.SETRANGE(Units."Programme Code", Rec.Programme);
        Units.SETRANGE(Units."Stage Code", Rec.Stage);
        Units.SETRANGE(Units.Code, Rec.Unit);
        IF Units.FIND('-') THEN
            Desc := Units.Desription
        ELSE
            Desc := '';
    end;

    trigger OnOpenPage()
    begin
        Desc := '';
    end;

    var
        Units: Record "Units/Subjects";
        Desc: Text[250];
}

