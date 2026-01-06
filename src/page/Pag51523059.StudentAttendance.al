
page 51523059 "Student Attendance"
{
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Student Units";

    layout
    {
        area(content)
        {
            field("Programme Filter"; Rec."Programme Filter")
            {

                trigger OnValidate()
                begin

                    Rec.SETFILTER(Programme, '');
                    Rec.SETFILTER(Stage, '');
                    REC.SETFILTER(Unit, '');
                    Rec.SETFILTER(Semester, '');

                    Rec.SETFILTER("Semester Filter", '');
                    Rec.SETFILTER("Stage Filter", '');
                    REC.SETFILTER("Unit Filter", '');
                    rEC.SETFILTER(Programme, rEC.GETFILTER("Programme Filter"));
                end;
            }
            field("Stage Filter"; Rec."Stage Filter")
            {

                trigger OnValidate()
                begin
                    Rec.SETFILTER(Stage, '');
                    Rec.SETFILTER(Unit, '');
                    Rec.SETFILTER(Semester, '');

                    IF (rEC.GETFILTER("Programme Filter")) = '' THEN BEGIN
                        MESSAGE('The Programme Filter is not set');
                    END
                    ELSE BEGIN
                        Rec.SETFILTER(Programme, rEC.GETFILTER("Programme Filter"));
                        Rec.SETFILTER(Stage, Rec.GETFILTER("Stage Filter"));
                    END
                end;
            }
            field("Semester Filter"; Rec."Semester Filter")
            {

                trigger OnValidate()
                begin
                    Rec.SETFILTER(Semester, '');
                    Rec.SETFILTER(Unit, '');

                    IF (Rec.GETFILTER("Programme Filter") = '') THEN BEGIN
                        ERROR('The Programme Filter must be set');
                    END
                    ELSE IF (Rec.GETFILTER("Stage Filter") = '') THEN BEGIN
                        ERROR('The Stage Filter must be set');
                    END
                    ELSE BEGIN
                        Rec.SETFILTER(Programme, Rec.GETFILTER("Programme Filter"));
                        Rec.SETFILTER(Stage, Rec.GETFILTER("Stage Filter"));
                        Rec.SETFILTER(Semester, Rec.GETFILTER("Semester Filter"));
                    END;
                end;
            }
            field("Unit Filter"; Rec."Unit Filter")
            {

                trigger OnValidate()
                begin

                    Rec.SETFILTER(Unit, '');
                    Rec.SETFILTER(Semester, '');

                    IF (Rec.GETFILTER("Programme Filter") = '') THEN BEGIN
                        ERROR('The Programme Filter must be set');
                    END
                    ELSE IF (Rec.GETFILTER("Stage Filter") = '') THEN BEGIN
                        ERROR('The Stage Filter must be set');
                    END
                    ELSE IF (Rec.GETFILTER("Semester Filter") = '') THEN BEGIN
                        ERROR('The Semester Filter must be set');
                    END
                    ELSE BEGIN
                        Rec.SETFILTER(Programme, Rec.GETFILTER("Programme Filter"));
                        Rec.SETFILTER(Stage, Rec.GETFILTER("Stage Filter"));
                        Rec.SETFILTER(Semester, Rec.GETFILTER("Semester Filter"));
                        Rec.SETFILTER(Unit, Rec.GETFILTER("Unit Filter"));
                        RecUnits.SETFILTER(RecUnits."Programme Code", Rec.GETFILTER("Programme Filter"));
                        RecUnits.SETFILTER(RecUnits."Stage Code", Rec.GETFILTER("Stage Filter"));
                        RecUnits.SETFILTER(RecUnits.Code, Rec.GETFILTER("Unit Filter"));
                        IF RecUnits.FIND('-') THEN BEGIN
                            ClassAtt := RecUnits."Credit Hours";
                        END;
                    END;
                end;
            }
            field(Exempted; Rec.Exempted)
            {
            }
            field(ClassAtt; ClassAtt)
            {
                Caption = 'Required Attendance %';
            }
            repeater(Group)
            {
                field("Student No."; Rec."Student No.")
                {
                }
                field(StudentNames; StudentNames)
                {
                    Caption = 'Names';
                    Editable = false;
                }
                field(Attendance; Rec.Attendance)
                {
                }
                field(Programme; Rec.Programme)
                {
                }
                field(Stage; Rec.Stage)
                {
                }
                field(Semester; Rec.Semester)
                {
                }
                field(Unit; Rec.Unit)
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin

        IF Rec.GETFILTER("Programme Filter") <> '' THEN
            Rec.SETFILTER(Programme, Rec.GETFILTER("Programme Filter"));
        IF Rec.GETFILTER("Stage Filter") <> '' THEN
            Rec.SETFILTER(Stage, Rec.GETFILTER("Stage Filter"));
        IF Rec.GETFILTER("Semester Filter") <> '' THEN
            Rec.SETFILTER(Semester, Rec.GETFILTER("Semester Filter"));
        IF Rec.GETFILTER("Unit Filter") <> '' THEN
            Rec.SETFILTER(Unit, Rec.GETFILTER("Unit Filter"));
    end;

    trigger OnAfterGetRecord()
    begin

        Students.SETRANGE(Students."No.", Rec."Student No.");
        IF Students.FIND('-') THEN BEGIN
            StudentNames := Students.Name;
        END;
        IF Rec.GETFILTER("Programme Filter") <> '' THEN
            Rec.SETFILTER(Programme, Rec.GETFILTER("Programme Filter"));
        IF Rec.GETFILTER("Stage Filter") <> '' THEN
            Rec.SETFILTER(Stage, Rec.GETFILTER("Stage Filter"));
        IF Rec.GETFILTER("Semester Filter") <> '' THEN
            Rec.SETFILTER(Semester, Rec.GETFILTER("Semester Filter"));
        IF Rec.GETFILTER("Unit Filter") <> '' THEN
            Rec.SETFILTER(Unit, Rec.GETFILTER("Unit Filter"));
    end;

    trigger OnOpenPage()
    begin
        Rec.SETFILTER("Programme Filter", '');
        Rec.SETFILTER("Stage Filter", '');
        Rec.SETFILTER("Unit Filter", '');
        Rec.SETFILTER("Semester Filter", '');
        Rec.RESET;
    end;

    var
        ClassAtt: Decimal;
        RecUnits: Record "Units/Subjects.";
        Students: Record Customer;
        StudentNames: Text[150];
        fill: Text[30];
}

