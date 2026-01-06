page 51523325 "Student Academic Leave List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Student Academic Leave";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                }
                field("Student No."; Rec."Student No.")
                {
                    Editable = false;
                }
                field(Programme; Rec.Programme)
                {
                }
                field(From; Rec.From)
                {
                }
                field("To"; Rec."To")
                {
                }
                field(Reason; Rec.Reason)
                {
                }
                field("Application Date"; Rec."Application Date")
                {
                }
                field("Student Names"; Rec."Student Names")
                {
                }
                field(Semester; Rec.Semester)
                {
                }
                field(Status; Rec.Status)
                {

                    trigger OnValidate()
                    begin
                        Rec.TESTFIELD(Reason);

                        /* IF Rec.Status = Rec.Status::"4" THEN BEGIN
                            IF Stud.GET(Rec."Student No.") THEN BEGIN
                                Stud.Status := Stud.Status::Leave;
                                Stud."Leave Form" := Rec.From;
                                Stud."Leave To" := Rec."To";
                                Stud.MODIFY;
                            END;
                        END; *///todo
                    end;
                }
            }
        }
    }

    actions
    {
    }

    var
        Stud: Record Customer;
}

