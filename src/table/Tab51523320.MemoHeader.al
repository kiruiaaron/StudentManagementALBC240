table 51523320 "Memo Header"
{

    fields
    {
        field(1;"No.";Code[20])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(2;"Document Date";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(36;"Department Code";Code[20])
        {
            DataClassification = ToBeClassified;
          //todo  TableRelation = "Dimension Value".Code WHERE ("Dimension Code"=CONST(DEPARTMENT));

            trigger OnValidate()
            begin
                 /*
                  { IF (("Department Code" <> xRec."Department Code") AND (xRec."Department Code" <> '')) THEN BEGIN
                       CareerEvent.SetMessage('Department Changed');
                       CareerEvent.RUNMODAL;
                       OK:= CareerEvent.ReturnResult;
                        IF OK THEN BEGIN
                           IF NOT CareerHistory.FIND('-') THEN
                            CareerHistory."Line No.":=1
                          ELSE BEGIN
                            CareerHistory.FIND('+');
                            CareerHistory."Line No.":=CareerHistory."Line No."+1;
                          END;
                           CareerHistory.INIT;
                           CareerHistory."Employee No.":= "No.";
                           CareerHistory."Date Of Event":= WORKDATE;
                           CareerHistory."Career Event":= 'Department Changed';
                           CareerHistory.Department:="Department Code";
                           CareerHistory."Employee First Name":= "Known As";
                           CareerHistory."Employee Last Name":= "Last Name";
                           CareerHistory.INSERT;
                        END;
                      //  Code below commented by Linus
                       {
                        IF ("Resource No." <> '') AND Res.WRITEPERMISSION THEN
                          EmployeeResUpdate.ResUpdate(Rec)
                       }
                    END;
                 }
                //Added to change dept on employee table and assignment matrix table
                //employee payroll
                IF Payroll.GET("No.") THEN BEGIN
                Payroll."Department Code":="Department Code";
                Payroll.MODIFY;
                END;
                
                //
                 GetPayPeriod;
                // "Payroll Period":=PayStartDate;
                //  "Pay Period":=PayPeriodText;
                
                //Employee No,Type,Code,Payroll Period,Department Code
                
                
                AssMatrix.RESET;
                AssMatrix.SETRANGE(AssMatrix."Employee No","No.");
                AssMatrix.SETRANGE("Payroll Period",PayStartDate);
                IF AssMatrix.FIND('-') THEN BEGIN
                 REPEAT
                  AssMatrixTemp.TRANSFERFIELDS(AssMatrix);
                  AssMatrixTemp."Department Code":="Department Code";
                  AssMatrixTemp.INSERT;
                  AssMatrix.DELETE;
                 UNTIL AssMatrix.NEXT=0;
                END;
                
                
                AssMatrixTemp.RESET;
                AssMatrixTemp.SETRANGE(AssMatrixTemp."Employee No","No.");
                AssMatrixTemp.SETRANGE("Payroll Period",PayStartDate);
                IF AssMatrixTemp.FIND('-') THEN BEGIN
                 REPEAT
                  AssMatrix.TRANSFERFIELDS(AssMatrixTemp);
                  //AssMatrix."Department Code":="Department Code";
                  AssMatrix.INSERT;
                 AssMatrixTemp.DELETE;
                 UNTIL AssMatrixTemp.NEXT=0;
                END;
                 */

            end;
        }
        field(177;Campus;Code[20])
        {
            DataClassification = ToBeClassified;
          //todo  TableRelation = "Dimension Value".Code WHERE ("Dimension Code"=CONST(CAMPUS));
        }
        field(178;"Employee No.";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "HR Employee"."No.";

            trigger OnValidate()
            begin
                IF HREmployeeRec.GET("Employee No.") THEN BEGIN
                "Employee Name":=HREmployeeRec.FullName;
                  "Job Title":=HREmployeeRec."Job Title";
                  END
                ELSE
                  ERROR('invalid no!');
            end;
        }
        field(179;"Employee Name";Text[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(180;"Approval Status";Option)
        {
            DataClassification = ToBeClassified;
            Editable = true;
            OptionCaption = 'Open,Pending Approval,Approved,Rejected';
            OptionMembers = Open,"Pending Approval",Approved,Rejected;
        }
        field(181;Subject;Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(182;Description;Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(183;"No. Series";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(184;Category;Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Memo Category"."Category Code";

            trigger OnValidate()
            begin
                MemoCategory.RESET;
                MemoCategory.SETRANGE("Category Code",Category);
                IF MemoCategory.FINDFIRST THEN BEGIN
                  "Category Name":=MemoCategory."Category Name";
                  "Off Duty":=MemoCategory."Away Permission";
                END;
            end;
        }
        field(185;"Category Name";Text[100])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(186;"Description 2";Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(187;"User ID";Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = "User Setup";
        }
        field(188;"Sourcing Type";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Multiple Sourcing,Single Sourcing';
            OptionMembers = "Multiple Sourcing","Single Sourcing";
        }
        field(189;"Off Duty";Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(190;"Start Date";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(191;"No Of Days";Decimal)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF "Start Date"<>0D THEN
                 "End Date":= CALCDATE(FORMAT("No Of Days")+'M',"Start Date");
            end;
        }
        field(192;"End Date";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(193;"Job Title";Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(194;"Destination Type";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Local,International';
            OptionMembers = " ","Local",International;
        }
        field(195;Allocated;Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(196;"Allocated Document No.";Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(197;"Allocated By";Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(198;"Allocated Date";DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(199;"Memo Status";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Utilized';
            OptionMembers = Open,Utilized;
        }
    }

    keys
    {
        key(Key1;"No.")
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
        IF "No."='' THEN BEGIN
          "Document Date":=WORKDATE;
          PurchSetup.GET;
         //todo PurchSetup.TESTFIELD("Memo Nos");
         //todo NoSeriesMgt.InitSeries(PurchSetup."Memo Nos",xRec."No. Series",WORKDATE,"No.","No. Series");
          END;
          "User ID":=USERID;
    end;

    var
        HREmployeeRec: Record "HR Employee";
        PurchSetup: Record "Purchases & Payables Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        MemoCategory: Record "51523322";
}

