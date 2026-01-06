
page 51523048 Clearance
{
    DeleteAllowed = false;
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Clearance Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                }
                field(Date; Rec.Date)
                {
                }
                field("Date Completed"; Rec."Date Completed")
                {
                }
                field("Student No."; Rec."Student No.")
                {
                }
                field(Programme; Rec.Programme)
                {
                }
                field(Remarks; Rec.Remarks)
                {
                }
                field("Student Signature"; Rec."Student Signature")
                {
                }
                field("Library Cleared"; Rec."Library Cleared")
                {
                }
                field("Sports Cleared"; Rec."Sports Cleared")
                {
                }
                field("Finance Cleared"; Rec."Finance Cleared")
                {
                }
                field("Faculty Cleared"; Rec."Faculty Cleared")
                {
                }
            }
            group("Library Clearance")
            {
                field("Library Card No."; Rec."Library Card No.")
                {
                }
                field("Books Lost"; Rec."Books Lost")
                {
                }
                field("Library Amount"; Rec."Library Amount")
                {
                }
                field("Library Other Charges"; Rec."Library Other Charges")
                {
                }
                field("Library Clearance ID"; Rec."Library Clearance ID")
                {
                }
                field("Library Clearance Date"; Rec."Library Clearance Date")
                {
                }
                field("Library Clearance Time"; Rec."Library Clearance Time")
                {
                }
            }
            group("Registrar Clearance")
            {
            }
            group("Finance Clearance")
            {
                field("Fees Amount"; Rec."Fees Amount")
                {
                }
                field("Finance Clearance Remarks"; Rec."Finance Clearance Remarks")
                {
                }
                field("Finance Clearance ID"; Rec."Finance Clearance ID")
                {
                }
                field("Finance Clearance Date"; Rec."Finance Clearance Date")
                {
                }
                field("Finance Clearance Time"; Rec."Finance Clearance Time")
                {
                }
            }
            group("Faculty Clearance")
            {
                field("Faculty Clearance Remarks"; Rec."Faculty Clearance Remarks")
                {
                }
                field("Faculty Clearance ID"; Rec."Faculty Clearance ID")
                {
                }
                field("Faculty Clearance Date"; Rec."Faculty Clearance Date")
                {
                }
                field("Faculty Clearance Time"; Rec."Faculty Clearance Time")
                {
                }
            }
            group("Deans Clearance")
            {
                field("Deans Clearance Remarks"; Rec."Deans Clearance Remarks")
                {
                }
                field("Dean Clearance ID"; Rec."Dean Clearance ID")
                {
                }
                field("Deans Clearance Date"; Rec."Deans Clearance Date")
                {
                }
                field("Deans Clearance Time"; Rec."Deans Clearance Time")
                {
                }
            }
            group("Sports Clearance")
            {
                field("Sports Clearance Remarks"; Rec."Sports Clearance Remarks")
                {
                }
                field("Sports Clearance ID"; Rec."Sports Clearance ID")
                {
                }
                field("Sports Clearance Date"; Rec."Sports Clearance Date")
                {
                }
                field("Sports Clearance Time"; Rec."Sports Clearance Time")
                {
                }
            }
        }
        area(factboxes)
        {
            // part(; 785)
            // {
            //     ApplicationArea = Basic, Suite;
            //     SubPageLink = "No." = FIELD("Student No.");
            // }//todo
        }
    }

    actions
    {
        area(navigation)
        {
            group(Student)
            {
                Caption = 'Student';
                action("Markk As Cleared")
                {
                    Caption = 'Mark As Cleared';
                    Image = Register;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Course Registration1";
                    RunPageLink = "Student No." = FIELD("No.");

                    trigger OnAction()
                    begin
                        IF (Rec."Library Cleared" = FALSE) THEN ERROR('The student needs to be cleared by the Library Department first');
                        IF (Rec."Sports Cleared" = FALSE) THEN ERROR('The student needs to be cleared by the Sports Department first');
                        IF (Rec."Finance Cleared" = FALSE) THEN ERROR('The student needs to be cleared by the Finance Department first');
                        IF (Rec."Faculty Cleared" = FALSE) THEN ERROR('The student needs to be cleared by the Faculty Head of Department first');

                        Rec.Status := Rec.Status::Cleared;
                        Rec."Date Completed" := TODAY;
                        Rec.MODIFY;
                        Student.RESET;
                        IF Student.GET(Rec."Student No.") THEN BEGIN
                            // TODO Student.Status := Student.Status::Alluminae;
                            Student.MODIFY;
                        END;
                        CourseRegistration.RESET;
                        CourseRegistration.SETRANGE(CourseRegistration."Student No.", Rec."Student No.");
                        CourseRegistration.SETRANGE(CourseRegistration.Programme, Rec.Programme);
                        // CourseRegistration.SETRANGE(CourseRegistration.Stage,Rec."Programme Stage");
                        IF CourseRegistration.FIND('-') THEN BEGIN
                            CourseRegistration.Status := CourseRegistration.Status::Alluminae;
                            CourseRegistration.MODIFY;
                        END;

                        MESSAGE('The Student Has Been Cleared In Relation To The Course');
                    end;
                }
                action("Clear Student")
                {
                    Caption = 'Clear Student';
                    Image = BOMRegisters;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Student Units";
                    RunPageLink = "Student No." = FIELD("No.");

                    trigger OnAction()
                    begin
                        IF Rec."Library Cleared" = TRUE THEN BEGIN
                            ERROR('The student has already been cleared');
                        END
                        ELSE BEGIN
                            Rec."Library Cleared" := TRUE;
                            Rec."Library Clearance ID" := DATABASE.USERID;
                            Rec."Library Clearance Date" := TODAY;
                            Rec."Library Clearance Time" := TIME;
                            Rec.MODIFY;
                            MESSAGE('The Student has been cleared in the Library Department');
                        END;
                    end;
                }
                action("---------------------")
                {
                    Caption = '---------------------';
                    Image = CustomerLedger;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = true;
                }
            }
        }
    }

    var
        recProgramme: Record Programme;
        recProgrammeStage: Record "Programme Stages";
        ProgrammeName: Text[100];
        ProgrammeStageName: Text[100];
        StudentName: Text[100];
        DateJoined: Date;
        Student: Record Customer;
        CourseRegistration: Record "Course Registration";

    procedure getProgrammeName()
    begin
        recProgramme.RESET;
        IF recProgramme.GET(Rec.Programme) THEN BEGIN
            ProgrammeName := recProgramme.Description;
        END;
    end;

    procedure getProgrammeStageName()
    begin
    end;
}

