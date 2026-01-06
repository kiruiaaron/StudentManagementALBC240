page 51523510 "Student Units Claimed"
{
    DeleteAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Student Units";
    SourceTableView = ORDER(Ascending);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Reg. Transacton ID"; Rec."Reg. Transacton ID")
                {
                    Editable = true;
                }
                field("Student No."; Rec."Student No.")
                {
                    DrillDown = true;
                    TableRelation = Customer."No.";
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
                field(Desc; Desc)
                {
                    Caption = 'Description';
                }
                field("Student Type"; Rec."Student Type")
                {
                }
                field(Campus; Rec.Campus)
                {
                }
                field("Register for"; Rec."Register for")
                {
                    Visible = false;
                }
                field("Unit Type"; Rec."Unit Type")
                {
                    Visible = false;
                }
                field(Taken; Rec.Taken)
                {
                    Visible = false;

                    trigger OnValidate()
                    begin
                        Rec.TESTFIELD("Student Type");

                        UnitExcept.RESET;
                        UnitExcept.SETRANGE(UnitExcept.Programme, Rec.Programme);
                        UnitExcept.SETRANGE(UnitExcept.Stage, Rec.Stage);
                        UnitExcept.SETRANGE(UnitExcept.Unit, Rec.Unit);
                        IF UnitExcept.FIND('-') THEN BEGIN
                            Rec.Exempted := TRUE;
                            MESSAGE('This Unit has been Exempted');
                            Rec.Taken := FALSE;
                            Rec.MODIFY;
                        END;
                        /*
                        IF Taken=TRUE THEN BEGIN
                        StudUnits.RESET;
                        StudUnits.SETRANGE(StudUnits.Programme,Programme);
                        StudUnits.SETRANGE(StudUnits.Unit,Unit);
                        StudUnits.SETRANGE(StudUnits.Taken,TRUE);
                        StudUnits.SETRANGE(StudUnits."Repeat Unit",FALSE);
                        IF StudUnits.FIND('-') THEN BEGIN
                        IF  StudUnits.COUNT>1 THEN BEGIN
                        Taken:=FALSE;
                       Rec.MODIFY;
                        MESSAGE('This Unit has Been done and Passed you can not register again') ;
                        END;
                        END;
                        END;

                      // Check Registration grace period
                      Creg.RESET;
                      Creg.SETRANGE(Creg."Reg. Transacton ID","Reg. Transacton ID");
                      IF Creg.FIND('-') THEN BEGIN
                      IF Prog.GET(Programme) THEN
                      //IF Prog."Grace Period Days">(TODAY-Creg."Registration Date") THEN
                      IF Creg."Reg. Transacton ID"="Reg. Transacton ID" THEN BEGIN
                       Taken:=FALSE;
                      Rec.MODIFY;
                       MESSAGE('Please Note That you can NOT Register after the Grace Period');
                       END;
                      END;
                       */

                    end;
                }
                field("Repeat Unit"; Rec."Repeat Unit")
                {
                    Caption = 'Re-sit';
                    Visible = false;
                }
                field(Audit; Rec.Audit)
                {
                    Visible = false;
                }
                field(Exempted; Rec.Exempted)
                {
                    Visible = false;
                }
                field(Attendance; Rec.Attendance)
                {
                    Visible = false;
                }
                field(Remarks; Rec.Remarks)
                {
                    Visible = false;
                }
                field("Allow Supplementary"; Rec."Allow Supplementary")
                {
                    Visible = false;
                }
                field("Sat Supplementary"; Rec."Sat Supplementary")
                {
                    Visible = false;
                }
                field(Supplimentray; Rec."Repeat Unit")
                {
                    Visible = false;

                    trigger OnValidate()
                    begin

                        IF UserRec.GET(DATABASE.USERID) THEN BEGIN
                            //todo IF UserRec."Allow Marks Cancellation" = FALSE THEN ERROR('Please note that you dont have the rights to tick the unit marks');
                            IF CONFIRM('Do you really want to tick the Unit ') THEN BEGIN
                                //IF Comments='' THEN ERROR('Please enter the Comments before Canceling the Marks');
                                // Cancelled:=TRUE;
                                //"Cancelled By":=DATABASE.USERID;
                                //MODIFY;
                            END ELSE BEGIN
                                ERROR('Please note that you dont have the rights to cancel marks');
                            END;
                        END ELSE BEGIN
                            ERROR('Please note that you dont have the rights to cancel marks');
                        END;
                    end;
                }
                field(Claimed; Rec.Claimed)
                {
                }
                field("Claimed By"; Rec."Claimed By")
                {
                }
                field("Claiment By Name"; Rec."Claiment By Name")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("UnSelect All Units")
            {
                Caption = 'UnSelect All Units';
                Image = SelectLineToApply;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    StudUnits.RESET;
                    StudUnits.SETRANGE(StudUnits."Student No.", Rec."Student No.");
                    StudUnits.SETRANGE(StudUnits.Semester, Rec.Semester);
                    IF StudUnits.FIND('-') THEN BEGIN
                        REPEAT
                            IF StudUnits.Taken = TRUE THEN BEGIN
                                StudUnits.Taken := FALSE;
                                StudUnits.MODIFY;
                            END;
                        UNTIL StudUnits.NEXT = 0;
                    END;
                end;
            }
            action("Delete Untaken Units")
            {
                Caption = 'Delete Untaken Units';
                Image = Delete;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    StudUnits.RESET;
                    StudUnits.SETRANGE(StudUnits."Student No.", Rec."Student No.");
                    StudUnits.SETRANGE(StudUnits.Semester, Rec.Semester);
                    IF StudUnits.FIND('-') THEN BEGIN
                        REPEAT
                            IF StudUnits.Taken = FALSE THEN
                                StudUnits.DELETE;
                        UNTIL StudUnits.NEXT = 0;
                    END;
                end;
            }
            action("Print Registered Courses")
            {
                Caption = 'Print Registered Courses';
                Image = Print;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    CReg.RESET;
                    CReg.SETFILTER(CReg.Semester, Rec.Semester);
                    CReg.SETFILTER(CReg."Student No.", Rec."Student No.");
                    IF CReg.FIND('-') THEN
                        REPORT.RUN(39005951, TRUE, TRUE, CReg);
                end;
            }
        }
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

    trigger OnDeleteRecord(): Boolean
    begin
        /*IF Taken=TRUE THEN
        ERROR('Please Note that you can Not delete a taken unit');

        IF Exempted=TRUE THEN ERROR('Please Note that you can Not delete an Exempted unit');

        IF PreRegistered=TRUE THEN ERROR('Please Note that you can Not delete a pre-Registered unit');

        Rec.DELETE;
        MESSAGE('Unit Deleted Sucessfully') ;*/

    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        GenSetup.GET();
        CReg.RESET;
        CReg.SETRANGE(CReg."Reg. Transacton ID", Rec."Reg. Transacton ID");
        CReg.SETRANGE(CReg."Student No.", Rec."Student No.");
        CReg.SETRANGE(CReg.Programme, Rec.Programme);
        CReg.SETRANGE(CReg.Stage, Rec.Stage);
        CReg.SETRANGE(CReg.Semester, Rec.Semester);
        IF CReg.FIND('-') THEN
            IF CReg.Posted = TRUE THEN
                IF GenSetup."Allow Units Add. in Posted Sem" = FALSE THEN ERROR('Addition of Units to Posted Registration is Blocked');
    end;

    trigger OnOpenPage()
    begin
        Desc := '';
    end;

    var
        UnitsS: Record "Units/Subjects.";
        Desc: Text[250];
        UnitStage: Code[20];
        Prog: Record Programme;
        ProgDesc: Text[200];
        CReg: Record "Course Registration";
        StudUnits: Record "Student Units";
        Units: Record "Units/Subjects.";
        UnitExcept: Record "Unit Exceptions";
        GenSetup: Record "General Set-Up";
        UserRec: Record "User Setup";
        Customer: Record Customer;

    local procedure UnitOnActivate()
    begin
        IF Rec."Reg. Transacton ID" = '' THEN BEGIN
            CReg.RESET;
            CReg.SETRANGE(CReg."Student No.", Rec."Student No.");
            IF CReg.FIND('-') THEN BEGIN
                Rec."Reg. Transacton ID" := CReg."Reg. Transacton ID";
                Rec.Programme := CReg.Programme;
                Rec.Stage := CReg.Stage;
                Rec.Semester := CReg.Semester;
            END;
        END;

        UnitsS.RESET;
        //UnitsS.SETRANGE(UnitsS."Programme Code",Programme);
        //UnitsS.SETRANGE(UnitsS."Stage Code",Stage);
        UnitsS.SETRANGE(UnitsS.Code, Rec.Unit);
        IF UnitsS.FIND('-') THEN BEGIN
            Desc := UnitsS.Desription;
            UnitStage := UnitsS."Stage Code";
        END ELSE
            Desc := '';
    end;
}

