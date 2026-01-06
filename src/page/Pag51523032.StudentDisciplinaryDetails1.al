page 51523032 "Student Disciplinary Details1"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Student Disciplinary Details";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Date; Rec.Date)
                {
                }
                field("Disciplinary Case"; Rec."Disciplinary Case")
                {
                }
                field("Disciplinary Action"; Rec."Disciplinary Action")
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
                field("End Date"; Rec."End Date")
                {
                }
                field(Status; Rec.Status)
                {

                    trigger OnValidate()
                    begin
                        IF Rec.Status = Rec.Status::Approved THEN BEGIN
                            IF Stud.GET(Rec."Student No.") THEN BEGIN
                                // todo Stud.Status := Stud.Status::Discplinary;
                                Stud.MODIFY;
                            END;
                        END;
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

