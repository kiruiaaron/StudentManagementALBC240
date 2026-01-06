
table 51523350 "Payroll Header"
{

    fields
    {
        field(1; "No."; Code[30])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(10; "Payroll Period"; Date)
        {
            DataClassification = ToBeClassified;
            TableRelation = "Payroll Period"."Starting Date";

            trigger OnValidate()
            begin
                IF PayPeriod.GET("Payroll Period") THEN
                    "Pay Period" := PayPeriod.Name
                ELSE
                    "Pay Period" := '';
            end;
        }
        field(20; "Pay Period"; Text[30])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(30; Date; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(40; "User ID"; Code[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50; Narration; Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(60; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Pending Approval,Approved,Rejected';
            OptionMembers = Open,"Pending Approval",Approved,Rejected;
        }
        field(80; "Total Amount"; Decimal)
        {
            CalcFormula = Sum("Payroll Line"."Gross Amount" WHERE("Payroll Period" = FIELD("Payroll Period"),
                                                                   "Payroll Code" = FIELD("No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(90; "Shortcut Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Shortcut Dimension 1 Code';
            DataClassification = ToBeClassified;
            Description = 'Stores the reference to the first global dimension in the database';
            NotBlank = false;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));

            trigger OnValidate()
            begin
                DimVal.RESET;
                DimVal.SETRANGE(DimVal."Global Dimension No.", 1);
                DimVal.SETRANGE(DimVal.Code, "Shortcut Dimension 1 Code");
                IF DimVal.FIND('-') THEN;
                //"Function Name":=DimVal.Name;

                //UpdateHeaderToLine;
            end;
        }
        field(100; "Shortcut Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            DataClassification = ToBeClassified;
            Description = 'Stores the reference of the second global dimension in the database';
            NotBlank = false;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));

            trigger OnValidate()
            begin
                DimVal.RESET;
                DimVal.SETRANGE(DimVal."Global Dimension No.", 2);
                DimVal.SETRANGE(DimVal.Code, "Shortcut Dimension 2 Code");
                IF DimVal.FIND('-') THEN;
                //"Budget Center Name":=DimVal.Name;

                //UpdateHeaderToLine;
            end;
        }
        field(110; "Shortcut Dimension 3 Code"; Code[20])
        {
            CaptionClass = '1,2,3';
            Caption = 'Shortcut Dimension 3 Code';
            DataClassification = ToBeClassified;
            Description = 'Stores the reference of the Third global dimension in the database';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));

            trigger OnValidate()
            begin
                DimVal.RESET;
                DimVal.SETRANGE(DimVal.Code, "Shortcut Dimension 3 Code");
                IF DimVal.FIND('-') THEN BEGIN
                    //"Department Name":=DimVal.Name ;
                END;

                //UpdateHeaderToLine;
            end;
        }
        field(120; "Shortcut Dimension 4 Code"; Code[20])
        {
            CaptionClass = '1,2,4';
            Caption = 'Shortcut Dimension 4 Code';
            DataClassification = ToBeClassified;
            Description = 'Stores the reference of the Third global dimension in the database';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(4));

            trigger OnValidate()
            begin
                DimVal.RESET;
                //DimVal.SETRANGE(DimVal."Global Dimension No.",2);
                DimVal.SETRANGE(DimVal.Code, "Shortcut Dimension 4 Code");
                IF DimVal.FIND('-') THEN; //TODO
                    //Dim4:=DimVal.Name;

                //UpdateHeaderToLine;
            end;
        }
        field(130; "No of Approvals"; Integer)
        {
            // CalcFormula = Count("Approval Entry" WHERE("Document Type" = CONST('MainPayroll'),
            //                                             "Document No." = FIELD("No."),
            //                                             Status = FILTER(Open | Created | Approved)));
            // Editable = false;
            // FieldClass = FlowField;
        }
        field(140; "Pending  Approvals"; Integer)
        {
            // CalcFormula = Count("Approval Entry" WHERE("Document Type" = CONST('MainPayroll'),
            //                                             "Document No." = FIELD("No."),
            //                                             Status = FILTER(Open | Created)));
            // Editable = false;
            // FieldClass = FlowField;
        }
        field(150; "Previous Total Amount"; Decimal)
        {
            CalcFormula = Sum("Payroll Line"."Previous Gross Amount" WHERE("Payroll Period" = FIELD("Payroll Period"),
                                                                            "Payroll Code" = FIELD("No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(160; "Total Variance"; Decimal)
        {
            CalcFormula = Sum("Payroll Line".Variance WHERE("Payroll Period" = FIELD("Payroll Period")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(170; "No of Employees"; Integer)
        {
            CalcFormula = Count("Payroll Line" WHERE("Payroll Period" = FIELD("Payroll Period"),
                                                      "Payroll Code" = FIELD("No."),
                                                      "Gross Amount" = FILTER(<> 0)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(180; Type; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Fulltime,PartTime';
            OptionMembers = " ",Fulltime,PartTime;

            trigger OnValidate()
            begin
                Narration := (FORMAT(Type) + ' Payroll for Period ' + FORMAT("Payroll Period"));
            end;
        }
        field(190; "No. Series"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(200; "Prev. No of Employees"; Integer)
        {
            CalcFormula = Count("Payroll Line" WHERE("Payroll Period" = FIELD("Payroll Period"),
                                                      "Payroll Code" = FIELD("No."),
                                                      "Previous Gross Amount" = FILTER(<> 0)));
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        ERROR('You are not allowed to delete this record');
    end;

    trigger OnInsert()
    begin
        IF "No." = '' THEN BEGIN
            HRSetup.GET;
           //TODO HRSetup.TESTFIELD("Payroll Nos");
           // NoSeriesMgt.InitSeries(HRSetup."Payroll Nos", xRec."No. Series", WORKDATE, "No.", "No. Series");

            Date := WORKDATE;
            "User ID" := USERID;

            IF UserSetup.GET(USERID) THEN BEGIN
               // VALIDATE("Shortcut Dimension 1 Code", UserSetup."Global Dimension 1 Code");
               // VALIDATE("Shortcut Dimension 3 Code", UserSetup."Shortcut Dimension 3 Code");
            END;

            CurrentPeriod;
        END;
    end;

    var
        HREmployeeRec: Record "HR Employee";
        HRSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        PayPeriod: Record "Payroll Period";
        DimVal: Record "Dimension Value";
        UserSetup: Record "User Setup";

    local procedure CurrentPeriod()
    begin
        PayPeriod.RESET;
        PayPeriod.SETRANGE(PayPeriod."Close Pay", FALSE);
        IF PayPeriod.FIND('-') THEN BEGIN
            "Payroll Period" := PayPeriod."Starting Date";
            "Pay Period" := PayPeriod.Name;
        END;
    end;
}

