

table 51523122 "HR Employee"
{
    DrillDownPageID = 51523540;
    LookupPageID = 51523540;

    fields
    {
        field(1; "No."; Code[20])
        {
            NotBlank = false;

            trigger OnValidate()
            begin
                /*
                IF "No." <> xRec."No." THEN BEGIN
                  HumanResSetup.GET;
                  NoSeriesMgt.TestManual(HumanResSetup."Employee Nos.");
                  "No. Series" := '';
                END;
                */
                //This is for staff to Library Dataport don't Delete!
                IF "No." <> '' THEN
                    Category := 'STAFF';

            end;
        }
        field(2; "First Name"; Text[80])
        {
        }
        field(3; "Middle Name"; Text[50])
        {
        }
        field(4; "Last Name"; Text[50])
        {

            trigger OnValidate()
            var
                Reason: Text[30];
            begin
                IF (("Last Name" <> xRec."Last Name") AND (xRec."Last Name" <> '')) THEN BEGIN
                    CareerEvent.SetMessage('Changing Surname in Career History');
                    CareerEvent.RUNMODAL;
                    OK := CareerEvent.ReturnResult;
                    IF OK THEN BEGIN
                        IF NOT CareerHistory.FIND('-') THEN
                            CareerHistory."Line No." := 1
                        ELSE BEGIN
                            CareerHistory.FIND('+');
                            CareerHistory."Line No." := CareerHistory."Line No." + 1;
                        END;

                        CareerHistory.INIT;
                        CareerHistory.Reason := CareerEvent.ReturnReason;
                        CareerHistory."Employee No." := "No.";
                        CareerHistory."Date Of Event" := WORKDATE;
                        CareerHistory."Career Event" := 'Surname Changed';
                        CareerHistory."Last Name" := "Last Name";
                        CareerHistory."Employee First Name" := "Known As";
                        CareerHistory."Employee Last Name" := "Last Name";
                        CareerHistory.INSERT;
                    END;
                END;



                Names := "First Name" + ' ' + "Middle Name" + ' ' + "Last Name";
            end;
        }
        field(5; Initials; Text[15])
        {

            trigger OnValidate()
            begin
                IF ("Search Name" = UPPERCASE(xRec.Initials)) OR ("Search Name" = '') THEN
                    "Search Name" := Initials;
            end;
        }
        field(7; "Search Name"; Code[50])
        {
        }
        field(8; "Postal Address"; Text[80])
        {
        }
        field(9; "Residential Address"; Text[80])
        {
        }
        field(10; City; Text[30])
        {

            trigger OnValidate()
            begin
                IF (City <> xRec.City) THEN BEGIN
                    CareerEvent.SetMessage('Location Changed');
                    CareerEvent.RUNMODAL;
                    OK := CareerEvent.ReturnResult;
                    IF OK THEN BEGIN
                        IF NOT CareerHistory.FIND('-') THEN
                            CareerHistory."Line No." := 1
                        ELSE BEGIN
                            CareerHistory.FIND('+');
                            CareerHistory."Line No." := CareerHistory."Line No." + 1;
                        END;

                        CareerHistory.INIT;
                        CareerHistory."Employee No." := "No.";
                        CareerHistory."Date Of Event" := WORKDATE;
                        CareerHistory."Career Event" := 'Location Changed';
                        CareerHistory.Location := City;
                        CareerHistory."Employee First Name" := "Known As";
                        CareerHistory."Employee Last Name" := "Last Name";
                        CareerHistory.INSERT;
                    END;
                END;
            end;
        }
        field(11; "Post Code"; Code[20])
        {
            TableRelation = "Post Code";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                IF PostCode.GET("Post Code") THEN
                    City := PostCode.City;
                IF ((City <> xRec.City) AND (xRec.City <> '')) THEN BEGIN
                    CareerEvent.SetMessage('Location Changed');
                    CareerEvent.RUNMODAL;
                    OK := CareerEvent.ReturnResult;
                    IF OK THEN BEGIN
                        IF NOT CareerHistory.FIND('-') THEN
                            CareerHistory."Line No." := 1
                        ELSE BEGIN
                            CareerHistory.FIND('+');
                            CareerHistory."Line No." := CareerHistory."Line No." + 1;
                        END;

                        CareerHistory.INIT;
                        CareerHistory."Employee No." := "No.";
                        CareerHistory."Date Of Event" := WORKDATE;
                        CareerHistory."Career Event" := 'Location Changed';
                        CareerHistory.Location := City;
                        CareerHistory."Employee First Name" := "Known As";
                        CareerHistory."Employee Last Name" := "Last Name";
                        CareerHistory.INSERT;
                    END;
                END;
            end;
        }
        field(12; County; Text[30])
        {
        }
        field(13; "Home Phone Number"; Text[30])
        {
        }
        field(14; "Cellular Phone Number"; Text[30])
        {

            trigger OnValidate()
            begin
                CardRegisterRec.RESET;
                CardRegisterRec.SETRANGE("Account Number", "No.");
                IF CardRegisterRec.FINDFIRST THEN BEGIN
                    CardRegisterRec.Phone := "Job Title";
                    //get the department name
                    CardRegisterRec.SynU := TRUE;
                    CardRegisterRec.Sync := TRUE;
                    CardRegisterRec.MODIFY(TRUE);
                END ELSE BEGIN
                    CardRegistrationCu.PopulateCardRegisterEmployee(Rec);
                END;
            end;
        }
        field(15; "Work Phone Number"; Text[30])
        {
        }
        field(16; "Ext."; Text[7])
        {
        }
        field(17; "E-Mail"; Text[80])
        {
        }
        field(19; Picture; BLOB)
        {
            Compressed = false;
            SubType = Bitmap;
        }
        field(21; "ID Number"; Text[30])
        {
        }
        field(22; "Union Code"; Code[10])
        {
            TableRelation = Union;
        }
        field(23; "UIF Number"; Text[30])
        {
        }
        field(24; Gender; Option)
        {
            OptionMembers = Female,Male;
        }
        field(25; "Country Code"; Code[10])
        {
            TableRelation = "Country/Region";
        }
        field(28; "Statistics Group Code"; Code[10])
        {
            TableRelation = "Employee Statistics Group";
        }
        field(31; Status; Option)
        {
            OptionCaption = 'Normal,Resigned,Discharged,Retrenched,Pension,Disabled';
            OptionMembers = Normal,Resigned,Discharged,Retrenched,Pension,Disabled;

            trigger OnValidate()
            begin
                IF (Status <> xRec.Status) THEN BEGIN
                    IF (Status = Status::Disabled) THEN
                       //todo Disabled := Disabled::true;

                    CareerEvent.SetMessage('Status Changed');
                    CareerEvent.RUNMODAL;
                    OK := CareerEvent.ReturnResult;
                    IF OK THEN BEGIN
                        IF NOT CareerHistory.FIND('-') THEN
                            CareerHistory."Line No." := 1
                        ELSE BEGIN
                            CareerHistory.FIND('+');
                            CareerHistory."Line No." := CareerHistory."Line No." + 1;
                        END;

                        CareerHistory.INIT;
                        CareerHistory."Employee No." := "No.";
                        CareerHistory."Date Of Event" := WORKDATE;
                        CareerHistory."Career Event" := 'Status Changed';
                        CareerHistory.Status := Status;
                        CareerHistory."Employee First Name" := "Known As";
                        CareerHistory."Employee Last Name" := "Last Name";
                        CareerHistory.INSERT;
                    END;
                END;

                IF Status IN [Status::Normal, Status::Disabled] THEN
                    SendSeparationEmail;
            end;
        }
        field(36; "Department Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('DEPARTMENT'));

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
        field(37; Office; Code[10])
        {
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('BRANCH'));

            trigger OnValidate()
            begin
                IF ("Resource No." <> '') AND Res.WRITEPERMISSION THEN
                    EmployeeResUpdate.ResUpdate(Rec)
            end;
        }
        field(38; "Resource No."; Code[20])
        {
            TableRelation = Resource;

            trigger OnValidate()
            begin
                IF ("Resource No." <> '') AND Res.WRITEPERMISSION THEN
                    EmployeeResUpdate.ResUpdate(Rec)
            end;
        }
        field(39; Comment; Boolean)
        {
            CalcFormula = Exist("HR Human Resource Comments" WHERE("Table Name" = CONST(Employee),
                                                                    "No." = FIELD("No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(40; "Last Date Modified"; Date)
        {
            Editable = false;
        }
        field(41; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
        }
        field(42; "Department Filter"; Code[10])
        {
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));
        }
        field(43; "Office Filter"; Code[10])
        {
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(47; "Employee No. Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = Employee;
        }
        field(49; "Fax Number"; Text[30])
        {
        }
        field(50; "Company E-Mail"; Text[80])
        {
        }
        field(51; Title; Option)
        {
            OptionCaption = 'MR,MRS,MISS,MS,DR,PROFF,REV';
            OptionMembers = MR,MRS,MISS,MS,DR,PROFF,REV;

            trigger OnValidate()
            begin
                IF (Title <> xRec.Title) THEN BEGIN
                    CareerEvent.SetMessage('Title Changed');
                    CareerEvent.RUNMODAL;
                    OK := CareerEvent.ReturnResult;
                    IF OK THEN BEGIN
                        IF NOT CareerHistory.FIND('-') THEN
                            CareerHistory."Line No." := 1
                        ELSE BEGIN
                            CareerHistory.FIND('+');
                            CareerHistory."Line No." := CareerHistory."Line No." + 1;
                        END;

                        CareerHistory.INIT;
                        CareerHistory."Employee No." := "No.";
                        CareerHistory."Date Of Event" := WORKDATE;
                        CareerHistory."Career Event" := 'Title Changed';
                        CareerHistory.Title := Title;
                        CareerHistory."Employee First Name" := "Known As";
                        CareerHistory."Employee Last Name" := "Last Name";
                        CareerHistory.INSERT;
                    END;
                END;
            end;
        }
        field(52; "Salespers./Purch. Code"; Code[10])
        {

            trigger OnValidate()
            begin
                IF ("Salespers./Purch. Code" <> '') AND SalespersonPurchaser.WRITEPERMISSION THEN
                    EmployeeSalespersonUpdate.SalesPersonUpdate(Rec)
            end;
        }
        field(53; "No. Series"; Code[10])
        {
            Editable = false;
            TableRelation = "No. Series";
        }
        field(54; "Known As"; Text[30])
        {

            trigger OnValidate()
            begin
                IF (("Known As" <> xRec."Known As") AND (xRec."Known As" <> '')) THEN BEGIN
                    CareerEvent.SetMessage('Changing First Name in Career History');
                    CareerEvent.RUNMODAL;
                    OK := CareerEvent.ReturnResult;
                    IF OK THEN BEGIN
                        CareerHistory.INIT;
                        IF NOT CareerHistory.FIND('-') THEN
                            CareerHistory."Line No." := 1
                        ELSE BEGIN
                            CareerHistory.FIND('+');
                            CareerHistory."Line No." := CareerHistory."Line No." + 1;
                        END;

                        CareerHistory.Reason := CareerEvent.ReturnReason;
                        CareerHistory."Employee No." := "No.";
                        CareerHistory."Date Of Event" := WORKDATE;
                        CareerHistory."Career Event" := 'Surname Changed';
                        CareerHistory."Last Name" := "Last Name";
                        CareerHistory."Employee First Name" := "Known As";
                        CareerHistory."Employee Last Name" := "Last Name";

                        CareerHistory.INSERT;
                    END;
                END;
            end;
        }
        field(55; Position; Text[30])
        {
            TableRelation = "Company jobs";

            trigger OnValidate()
            begin
                /*
                    IF ((Position <> xRec.Position) AND (xRec.Position <> '')) THEN BEGIN
                      Jobs.RESET;
                      Jobs.SETRANGE(Jobs."Job ID",Position);
                      IF Jobs.FIND('-') THEN BEGIN
                          Payroll.RESET;
                          Payroll.SETRANGE(Payroll.Code,"No.");
                          IF Payroll.FIND('-') THEN BEGIN
                              Payroll."Salary Scheme Category":=Jobs.Category;
                              Payroll."Salary Steps":=Jobs.Grade;
                              Payroll.VALIDATE(Payroll."Salary Steps");
                              Payroll.MODIFY;
                          END
                      END



                     CareerEvent.SetMessage('Job Title Changed');
                     CareerEvent.RUNMODAL;
                     OK:= CareerEvent.ReturnResult;
                      IF OK THEN BEGIN
                         CareerHistory.INIT;
                         IF NOT CareerHistory.FIND('-') THEN
                          CareerHistory."Line No.":=1
                        ELSE BEGIN
                          CareerHistory.FIND('+');
                          CareerHistory."Line No.":=CareerHistory."Line No."+1;
                        END;

                         CareerHistory."Employee No.":= "No.";
                         CareerHistory."Date Of Event":= WORKDATE;
                         CareerHistory."Career Event":= 'Job Title Changed';
                         CareerHistory."Job Title":= "Position Title";
                         CareerHistory."Employee First Name":= "Known As";
                         CareerHistory."Employee Last Name":= "Last Name";
                         CareerHistory.INSERT;
                      END;


                  END;
               */
                CareerEvent.SetMessage('Job Title Changed');
                CareerEvent.RUNMODAL;
                OK := CareerEvent.ReturnResult;
                IF OK THEN BEGIN
                    CareerHistory.INIT;
                    IF NOT CareerHistory.FIND('-') THEN
                        CareerHistory."Line No." := 1
                    ELSE BEGIN
                        CareerHistory.FIND('+');
                        CareerHistory."Line No." := CareerHistory."Line No." + 1;
                    END;

                    CareerHistory."Employee No." := "No.";
                    CareerHistory."Date Of Event" := WORKDATE;
                    CareerHistory."Career Event" := 'Job Title Changed';
                    CareerHistory."Job Title" := Position;
                    CareerHistory."Employee First Name" := "Known As";
                    CareerHistory."Employee Last Name" := "Last Name";
                    CareerHistory.INSERT;
                END;
                //card details
                CardRegisterRec.RESET;
                CardRegisterRec.SETRANGE("Account Number", "No.");
                IF CardRegisterRec.FINDFIRST THEN BEGIN
                    CardRegisterRec."Account sub Name" := "Job Title";
                    //get the department name
                    CardRegisterRec.SynU := TRUE;
                    CardRegisterRec.Sync := TRUE;
                    CardRegisterRec.MODIFY(TRUE);
                END ELSE BEGIN
                    CardRegistrationCu.PopulateCardRegisterEmployee(Rec);
                END;

            end;
        }
        field(57; "Full / Part Time"; Option)
        {
            OptionMembers = "Full Time"," Part Time",Contract;

            trigger OnValidate()
            begin
                IF ("Full / Part Time" <> xRec."Full / Part Time") THEN BEGIN
                    CareerEvent.SetMessage('Full / Part Time Changed');
                    CareerEvent.RUNMODAL;
                    OK := CareerEvent.ReturnResult;
                    IF OK THEN BEGIN
                        CareerHistory.INIT;
                        IF NOT CareerHistory.FIND('-') THEN
                            CareerHistory."Line No." := 1
                        ELSE BEGIN
                            CareerHistory.FIND('+');
                            CareerHistory."Line No." := CareerHistory."Line No." + 1;
                        END;

                        CareerHistory."Employee No." := "No.";
                        CareerHistory."Date Of Event" := WORKDATE;
                        CareerHistory."Career Event" := 'Full / Part Time Changed';
                        CareerHistory."Full/Part Time" := "Full / Part Time";
                        CareerHistory."Employee First Name" := "Known As";
                        CareerHistory."Employee Last Name" := "Last Name";
                        CareerHistory.INSERT;
                    END;
                END;
            end;
        }
        field(58; "Contract Type"; Code[20])
        {
            TableRelation = "Contract Types".Contract;
        }
        field(59; "Contract End Date"; Date)
        {
        }
        field(60; "Notice Period"; Code[10])
        {
            TableRelation = "HR Notice Period".Code;
        }
        field(61; "Union Member?"; Boolean)
        {
        }
        field(62; "Shift Worker?"; Boolean)
        {
        }
        field(63; "Contracted Hours"; Decimal)
        {
        }
        field(64; "Pay Period"; Option)
        {
            OptionMembers = Weekly,"2 Weekly","4 Weekly",Monthly," ";
        }
        field(65; "Pay Per Period"; Decimal)
        {
        }
        field(66; "Cost Code"; Code[10])
        {

            trigger OnValidate()
            begin
                CurrentPayDetails;
            end;
        }
        field(68; "PAYE Number"; Text[30])
        {
        }
        field(69; "UIF Contributor?"; Boolean)
        {
        }
        field(73; "Marital Status"; Option)
        {
            OptionMembers = " ",Single,Married,Separated,Divorced,"Widow(er)",Other;

            trigger OnValidate()
            begin
                IF ("Marital Status" <> xRec."Marital Status") THEN BEGIN
                    CareerEvent.SetMessage('Marital Status Changed');
                    CareerEvent.RUNMODAL;
                    OK := CareerEvent.ReturnResult;
                    IF OK THEN BEGIN
                        CareerHistory.INIT;
                        IF NOT CareerHistory.FIND('-') THEN
                            CareerHistory."Line No." := 1
                        ELSE BEGIN
                            CareerHistory.FIND('+');
                            CareerHistory."Line No." := CareerHistory."Line No." + 1;
                        END;

                        CareerHistory."Employee No." := "No.";
                        CareerHistory."Date Of Event" := WORKDATE;
                        CareerHistory."Career Event" := 'Marital Status Changed';
                        CareerHistory."Marital Status" := "Marital Status";
                        CareerHistory."Employee First Name" := "Known As";
                        CareerHistory."Employee Last Name" := "Last Name";
                        CareerHistory.INSERT;
                    END;
                END;
            end;
        }
        field(74; "Ethnic Origin"; Option)
        {
            OptionMembers = African,Indian,White,Coloured;

            trigger OnValidate()
            begin
                /*  EmployeeEquity.SETRANGE("Employee No.","No.");
                  OK:= EmployeeEquity.FIND('-');
                  IF OK THEN BEGIN
                    EmployeeEquity."Ethnic Origin":= "Ethnic Origin";
                    EmployeeEquity.MODIFY;
                  END;*/

            end;
        }
        field(75; "First Language (R/W/S)"; Code[10])
        {
            TableRelation = "HR Language Preference";
        }
        field(76; "Driving Licence"; Code[10])
        {
            TableRelation = "HR Drivers Licence";
        }
        field(77; "Vehicle Registration Number"; Code[10])
        {

            trigger OnValidate()
            begin
                IF ("Vehicle Registration Number" <> xRec."Vehicle Registration Number") AND ("Vehicle Registration Number" <> '') THEN BEGIN
                    CareerEvent.SetMessage('Vehicle Registration Number Changed');
                    CareerEvent.RUNMODAL;
                    OK := CareerEvent.ReturnResult;
                    IF OK THEN BEGIN
                        CareerHistory.INIT;
                        IF NOT CareerHistory.FIND('-') THEN
                            CareerHistory."Line No." := 1
                        ELSE BEGIN
                            CareerHistory.FIND('+');
                            CareerHistory."Line No." := CareerHistory."Line No." + 1;
                        END;

                        CareerHistory."Employee No." := "No.";
                        CareerHistory."Date Of Event" := WORKDATE;
                        CareerHistory."Career Event" := 'Vehicle Registration Number Changed';
                        CareerHistory."Vehicle Registration" := "Vehicle Registration Number";
                        CareerHistory."Employee First Name" := "Known As";
                        CareerHistory."Employee Last Name" := "Last Name";
                        CareerHistory.INSERT;
                    END;
                END;
            end;
        }
        field(78; Disabled; Option)
        {
            OptionMembers = No,Yes," ";

            trigger OnValidate()
            begin
                //todo IF (Disabled = Disabled::true) THEN
                //     Status := Status::Disabled;
            end;
        }
        field(79; "Health Assesment?"; Boolean)
        {
        }
        field(80; "Health Assesment Date"; Date)
        {
        }
        field(81; "Date Of Birth"; Date)
        {

            trigger OnValidate()
            begin
                Age := Dates.DetermineAge("Date Of Birth", TODAY);
                MODIFY;
            end;
        }
        field(82; Age; Text[80])
        {
        }
        field(83; "Date Of Join"; Date)
        {

            trigger OnValidate()
            begin
                // Age:= Dates.DetermineAge("Date Of Birth","Date Of Join");


                IF ("Date Of Join" <> 0D) THEN BEGIN
                    IF ("Date Of Leaving" = 0D) THEN
                        "Length Of Service" := Dates.DetermineAge("Date Of Join", TODAY)
                    ELSE
                        "Length Of Service" := Dates.DetermineAge("Date Of Join", "Date Of Leaving");
                    MODIFY;
                END;
                //    IF ("Date Of Join" <> 0D) THEN BEGIN
                //       CareerEvent.SetMessage('Joined The Company');
                //       CareerEvent.RUNMODAL;
                //       OK:= CareerEvent.ReturnResult;
                //        IF OK THEN BEGIN
                //           CareerHistory.INIT;
                //           CareerHistory."Employee No.":= "No.";
                //           CareerHistory."Date Of Event":= "Date Of Join";
                //           CareerHistory."Career Event":= 'Joined The Company';
                //           CareerHistory.Joined:= TRUE;
                //           CareerHistory."Employee First Name":= "Known As";
                //           CareerHistory."Employee Last Name":= "Last Name";
                //           CareerHistory.INSERT;
                //        END;
                //    END;
                //update card register
                CardRegisterRec.RESET;
                CardRegisterRec.SETRANGE("Account Number", "No.");
                IF CardRegisterRec.FINDFIRST THEN BEGIN
                    CardRegisterRec."Allow From" := "Date Of Join";
                    //get the department name
                    CardRegisterRec.SynU := TRUE;
                    CardRegisterRec.Sync := TRUE;
                    CardRegisterRec.MODIFY(TRUE);
                END ELSE BEGIN
                    CardRegistrationCu.PopulateCardRegisterEmployee(Rec);
                END;
            end;
        }
        field(84; "Length Of Service"; Text[80])
        {
        }
        field(85; "End Of Probation Date"; Date)
        {
        }
        field(86; "Pension Scheme Join"; Date)
        {

            trigger OnValidate()
            begin
                IF ("Date Of Leaving" <> 0D) AND ("Pension Scheme Join" <> 0D) THEN
                    "Time Pension Scheme" := Dates.DetermineAge("Pension Scheme Join", "Date Of Leaving");
            end;
        }
        field(87; "Time Pension Scheme"; Text[80])
        {
        }
        field(88; "Medical Scheme Join"; Date)
        {

            trigger OnValidate()
            begin
                IF ("Date Of Leaving" <> 0D) AND ("Medical Scheme Join" <> 0D) THEN
                    "Time Medical Scheme" := Dates.DetermineAge("Medical Scheme Join", "Date Of Leaving");
            end;
        }
        field(89; "Time Medical Scheme"; Text[80])
        {
            //This property is currently not supported
            //TestTableRelation = true;
            //The property 'ValidateTableRelation' can only be set if the property 'TableRelation' is set
            //ValidateTableRelation = true;
        }
        field(90; "Date Of Leaving"; Date)
        {

            trigger OnValidate()
            begin
                IF ("Date Of Join" <> 0D) AND ("Date Of Leaving" <> 0D) THEN
                    "Length Of Service" := Dates.DetermineAge("Date Of Join", "Date Of Leaving");
                IF ("Pension Scheme Join" <> 0D) AND ("Date Of Leaving" <> 0D) THEN
                    "Time Pension Scheme" := Dates.DetermineAge("Pension Scheme Join", "Date Of Leaving");
                IF ("Medical Scheme Join" <> 0D) AND ("Date Of Leaving" <> 0D) THEN
                    "Time Medical Scheme" := Dates.DetermineAge("Medical Scheme Join", "Date Of Leaving");


                IF ("Date Of Leaving" <> 0D) AND ("Date Of Leaving" <> xRec."Date Of Leaving") THEN BEGIN
                    /* ExitInterviews.SETRANGE("Employee No.","No.");
                     OK:= ExitInterviews.FIND('-');
                     IF OK THEN BEGIN
                       ExitInterviews."Date Of Leaving":= "Date Of Leaving";
                       ExitInterviews.MODIFY;
                     END;*///New_JK
                    COMMIT();
                END;


                IF ("Date Of Leaving" <> 0D) AND ("Date Of Leaving" <> xRec."Date Of Leaving") THEN BEGIN
                    CareerEvent.SetMessage('Left The Company');
                    CareerEvent.RUNMODAL;
                    OK := CareerEvent.ReturnResult;
                    IF OK THEN BEGIN
                        CareerHistory.INIT;
                        IF NOT CareerHistory.FIND('-') THEN
                            CareerHistory."Line No." := 1
                        ELSE BEGIN
                            CareerHistory.FIND('+');
                            CareerHistory."Line No." := CareerHistory."Line No." + 1;
                        END;

                        CareerHistory."Employee No." := "No.";
                        CareerHistory."Date Of Event" := "Date Of Leaving";
                        CareerHistory."Career Event" := 'Left The Company';
                        CareerHistory."Employee First Name" := "Known As";
                        CareerHistory."Employee Last Name" := "Last Name";

                        CareerHistory.INSERT;
                    END;
                END;

            end;
        }
        field(91; Paterson; Code[10])
        {
        }
        field(92; Peromnes; Code[10])
        {
        }
        field(93; Hay; Code[10])
        {
        }
        field(94; Castellion; Code[10])
        {
        }
        field(95; "Per Annum"; Decimal)
        {
        }
        field(96; "Allow Overtime"; Option)
        {
            OptionMembers = Yes,No," ";
        }
        field(97; "Medical Scheme No."; Text[30])
        {

            trigger OnValidate()
            begin
                //MedicalAidBenefit.SETRANGE("Employee No.","No.");
                // OK := MedicalAidBenefit.FIND('+');
                //IF OK THEN BEGIN
                // REPEAT
                //  MedicalAidBenefit."Medical Aid Number":= "Medical Aid Number";
                //   MedicalAidBenefit.MODIFY;
                //   COMMIT();
                //UNTIL MedicalAidBenefit.NEXT = 0;
                // END;

                IF ("Medical Scheme No." <> xRec."Medical Scheme No.") AND ("Medical Scheme No." <> '') THEN BEGIN
                    CareerEvent.SetMessage('Medical Aid Number Changed');
                    CareerEvent.RUNMODAL;
                    OK := CareerEvent.ReturnResult;
                    IF OK THEN BEGIN
                        CareerHistory.INIT;
                        IF NOT CareerHistory.FIND('-') THEN
                            CareerHistory."Line No." := 1
                        ELSE BEGIN
                            CareerHistory.FIND('+');
                            CareerHistory."Line No." := CareerHistory."Line No." + 1;
                        END;

                        CareerHistory."Employee No." := "No.";
                        CareerHistory."Date Of Event" := WORKDATE;
                        CareerHistory."Career Event" := 'Medical Aid Number Changed';
                        CareerHistory."Medical Aid Number" := "Medical Scheme No.";
                        CareerHistory."Employee First Name" := "Known As";
                        CareerHistory."Employee Last Name" := "Last Name";
                        CareerHistory.INSERT;
                    END;
                END;
            end;
        }
        field(98; "Medical Scheme Head Member"; Text[60])
        {

            trigger OnValidate()
            begin
                //  MedicalAidBenefit.SETRANGE("Employee No.","No.");
                //   OK := MedicalAidBenefit.FIND('+');
                //  IF OK THEN BEGIN
                //  REPEAT
                //   MedicalAidBenefit."Medical Aid Head Member":= "Medical Aid Head Member";
                //    MedicalAidBenefit.MODIFY;
                //  UNTIL MedicalAidBenefit.NEXT = 0;
                // END;
            end;
        }
        field(99; "Number Of Dependants"; Integer)
        {

            trigger OnValidate()
            begin
                // MedicalAidBenefit.SETRANGE("Employee No.","No.");
                // OK := MedicalAidBenefit.FIND('+');
                // IF OK THEN BEGIN
                //REPEAT
                //  MedicalAidBenefit."Number Of Dependants":= "Number Of Dependants";
                //  MedicalAidBenefit.MODIFY;
                //UNTIL MedicalAidBenefit.NEXT = 0;
                // END;
            end;
        }
        field(100; "Medical Scheme Name"; Text[50])
        {
            TableRelation = "Medical Scheme"."Medical Scheme";

            trigger OnValidate()
            begin
                //MedicalAidBenefit.SETRANGE("Employee No.","No.");
                //OK := MedicalAidBenefit.FIND('+');
                //IF OK THEN BEGIN
                // REPEAT
                // MedicalAidBenefit."Medical Aid Name":= "Medical Aid Name";
                //  MedicalAidBenefit.MODIFY;
                // UNTIL MedicalAidBenefit.NEXT = 0;
                // END;
            end;
        }
        field(101; "Amount Paid By Employee"; Decimal)
        {

            trigger OnValidate()
            begin
                //  MedicalAidBenefit.SETRANGE("Employee No.","No.");
                //  OK := MedicalAidBenefit.FIND('+');
                //   IF OK THEN BEGIN
                //     REPEAT
                //      MedicalAidBenefit."Amount Paid By Employee":= "Amount Paid By Employee";
                //       MedicalAidBenefit.MODIFY;
                //     UNTIL MedicalAidBenefit.NEXT = 0;
                //    END;
            end;
        }
        field(102; "Amount Paid By Company"; Decimal)
        {

            trigger OnValidate()
            begin
                //  MedicalAidBenefit.SETRANGE("Employee No.","No.");
                //   OK := MedicalAidBenefit.FIND('+');
                //  IF OK THEN BEGIN
                // REPEAT
                //      MedicalAidBenefit."Amount Paid By Company":= "Amount Paid By Company";
                //      MedicalAidBenefit.MODIFY;
                // UNTIL MedicalAidBenefit.NEXT = 0;
                //   END;
            end;
        }
        field(103; "Receiving Car Allowance ?"; Boolean)
        {
        }
        field(104; "Second Language (R/W/S)"; Code[10])
        {
            TableRelation = "HR Language Preference".Code;
        }
        field(105; "Additional Language"; Code[10])
        {
            TableRelation = "HR Language Preference".Code;
        }
        field(106; "Cell Phone Reimbursement?"; Boolean)
        {
        }
        field(107; "Amount Reimbursed"; Decimal)
        {
        }
        field(108; "UIF Country"; Code[10])
        {
            TableRelation = "Country/Region".Code;
        }
        field(109; "Direct/Indirect"; Option)
        {
            OptionMembers = Direct,Indirect;
        }
        field(110; "Primary Skills Category"; Option)
        {
            OptionMembers = Auditors,Consultants,Training,Certification,Administration,Marketing,Management,"Business Development",Other;

            trigger OnValidate()
            begin
                IF ("Resource No." <> '') AND Res.WRITEPERMISSION THEN
                    EmployeeResUpdate.ResUpdate(Rec)
            end;
        }
        field(111; Level; Option)
        {
            OptionMembers = " ","Level 1","Level 2","Level 3","Level 4","Level 5","Level 6","Level 7";

            trigger OnValidate()
            begin
                IF ("Resource No." <> '') AND Res.WRITEPERMISSION THEN
                    EmployeeResUpdate.ResUpdate(Rec)
            end;
        }
        field(112; "Termination Category"; Option)
        {
            OptionMembers = " ",Resignation,"Non-Renewal Of Contract",Dismissal,Retirement,Death,Other;

            trigger OnValidate()
            var
                "Lrec Resource": Record 156;
                OK: Boolean;
            begin
                //**Added by ACR 12/08/2002
                //**Block resource if Terminated

                IF "Resource No." <> '' THEN BEGIN
                    OK := "Lrec Resource".GET("Resource No.");
                    "Lrec Resource".Blocked := TRUE;
                    "Lrec Resource".MODIFY;
                END;

                //**
            end;
        }
        field(113; "Job Specification"; Code[50])
        {
        }
        field(114; DateOfBirth; Text[8])
        {
        }
        field(115; DateEngaged; Text[8])
        {
        }
        field(116; "Postal Address2"; Text[30])
        {
        }
        field(117; "Postal Address3"; Text[20])
        {
        }
        field(118; "Residential Address2"; Text[30])
        {
        }
        field(119; "Residential Address3"; Text[20])
        {
        }
        field(120; "Post Code2"; Code[20])
        {
            TableRelation = "Post Code";
        }
        field(121; Citizenship; Code[10])
        {
            TableRelation = "Country/Region".Code;
        }
        field(122; "Name Of Manager"; Text[45])
        {
        }
        field(123; "User ID"; Code[30])
        {
            TableRelation = "User Setup"."User ID";
            //This property is currently not supported
            //TestTableRelation = true;

            trigger OnValidate()
            begin
                IF ("User ID" <> '') AND User.WRITEPERMISSION THEN
                    EmployeeResUpdate.UserUpdate(Rec)
            end;
        }
        field(124; "Disabling Details"; Text[50])
        {
        }
        field(125; "Disability Grade"; Text[30])
        {
        }
        field(126; "Passport Number"; Text[30])
        {
        }
        field(127; "2nd Skills Category"; Option)
        {
            OptionMembers = " ",Auditors,Consultants,Training,Certification,Administration,Marketing,Management,"Business Development",Other;
        }
        field(128; "3rd Skills Category"; Option)
        {
            OptionMembers = " ",Auditors,Consultants,Training,Certification,Administration,Marketing,Management,"Business Development",Other;
        }
        field(129; PensionJoin; Text[8])
        {
        }
        field(130; DateLeaving; Text[30])
        {
        }
        field(131; Region; Code[10])
        {
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('REGION'));
        }
        field(132; "Manager Emp No"; Code[30])
        {
        }
        field(133; Temp; Text[20])
        {
        }
        field(134; "Employee Qty"; Integer)
        {
            CalcFormula = Count("HR Employee");
            FieldClass = FlowField;
        }
        field(135; "Employee Act. Qty"; Integer)
        {
            CalcFormula = Count("HR Employee" WHERE("Termination Category" = FILTER(= ' ')));
            FieldClass = FlowField;
        }
        field(136; "Employee Arc. Qty"; Integer)
        {
            CalcFormula = Count("HR Employee" WHERE("Termination Category" = FILTER(<> ' ')));
            FieldClass = FlowField;
        }
        field(137; "Contract Location"; Text[20])
        {
            Description = 'Location where contract was closed';

            trigger OnValidate()
            begin
                IF ("Contract Location" <> xRec."Contract Location") AND ("Contract Location" <> '') THEN BEGIN
                    CareerEvent.SetMessage('Change of Staff Location');
                    CareerEvent.RUNMODAL;
                    OK := CareerEvent.ReturnResult;
                    IF OK THEN BEGIN
                        CareerHistory.INIT;
                        IF NOT CareerHistory.FIND('-') THEN
                            CareerHistory."Line No." := 1
                        ELSE BEGIN
                            CareerHistory.FIND('+');
                            CareerHistory."Line No." := CareerHistory."Line No." + 1;
                        END;

                        CareerHistory."Employee No." := "No.";
                        CareerHistory."Date Of Event" := WORKDATE;
                        CareerHistory."Career Event" := 'Staff Location Change';
                        CareerHistory.Location := "Contract Location";
                        CareerHistory."Employee First Name" := "Known As";
                        CareerHistory."Employee Last Name" := "Last Name";
                        CareerHistory.INSERT;
                    END;
                END;
            end;
        }
        field(138; "First Language Read"; Boolean)
        {
        }
        field(139; "First Language Write"; Boolean)
        {
        }
        field(140; "First Language Speak"; Boolean)
        {
        }
        field(141; "Second Language Read"; Boolean)
        {
        }
        field(142; "Second Language Write"; Boolean)
        {
        }
        field(143; "Second Language Speak"; Boolean)
        {
        }
        field(144; "Custom Grading"; Code[10])
        {
        }
        field(145; "PIN Number"; Code[20])
        {

            trigger OnValidate()
            begin
                IF EmpPayroll.GET("No.") THEN BEGIN
                    EmpPayroll."P.I.N" := "PIN Number";
                    EmpPayroll.MODIFY;
                END;
            end;
        }
        field(146; "NSSF No."; Code[20])
        {

            trigger OnValidate()
            begin
                IF EmpPayroll.GET("No.") THEN BEGIN
                    EmpPayroll."Social Security No." := "NSSF No.";
                    EmpPayroll.MODIFY;
                END;
            end;
        }
        field(147; "NHIF No."; Code[20])
        {

            trigger OnValidate()
            begin
                IF EmpPayroll.GET("No.") THEN BEGIN
                    EmpPayroll."N.H.I.F No" := "NHIF No.";
                    EmpPayroll.MODIFY;
                END;
            end;
        }
        field(148; "Cause of Inactivity Code"; Code[10])
        {
            Caption = 'Cause of Inactivity Code';
            TableRelation = "Cause of Inactivity";
        }
        field(149; "Grounds for Term. Code"; Code[10])
        {
            Caption = 'Grounds for Term. Code';
            TableRelation = "Grounds for Termination";
        }
        field(150; "PAYROLL NO"; Code[10])
        {
        }
        field(151; "Period Filter"; Code[10])
        {
            FieldClass = FlowFilter;
        }
        field(152; "HELB No"; Text[30])
        {
        }
        field(153; "Co-Operative No"; Text[30])
        {
        }
        field(154; "Wedding Anniversary"; Date)
        {
        }
        field(155; "KPA Code"; Code[20])
        {
            FieldClass = FlowFilter;
        }
        field(156; "Competency Area"; Code[20])
        {
            FieldClass = FlowFilter;
        }
        field(157; "Cost Center Code"; Code[10])
        {
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('COURSE'));
        }
        field(158; "Position To Succeed"; Code[20])
        {
            TableRelation = "Company jobs"."Job ID";

            trigger OnValidate()
            begin
                /*SuccessionGap.RESET;
                SuccessionGap.SETRANGE(SuccessionGap."Employee No","No.");
                IF SuccessionGap.FIND('-') THEN
                SuccessionGap.DELETEALL;
                
                JobReq.RESET;
                JobReq.SETRANGE(JobReq."Job Id","Position To Succeed");
                IF JobReq.FIND('-') THEN
                BEGIN
                REPEAT
                IF NOT EmpQualification.GET("No.",JobReq."Qualification Code") THEN
                BEGIN
                SuccessionGap.INIT;
                SuccessionGap."Employee No":="No.";
                SuccessionGap."Job Id":=JobReq."Job Id";
                SuccessionGap."Qualification Type":=JobReq."Qualification Type";
                SuccessionGap."Qualification Code":=JobReq."Qualification Code";
                SuccessionGap.Qualification:=JobReq.Qualification;
                SuccessionGap.Priority:=JobReq.Priority;
                SuccessionGap.INSERT;
                END;
                UNTIL JobReq.NEXT = 0;
                END;
                 */

            end;
        }
        field(159; "Succesion Date"; Date)
        {
        }
        field(160; "Send Alert to"; Code[20])
        {
            TableRelation = "HR Employee"."No.";
        }
        field(161; Tribe; Code[20])
        {
            TableRelation = Tribe.Code;
        }
        field(162; Religion; Code[20])
        {
            TableRelation = Religion.Relegion;
        }
        field(163; "Job Title"; Text[100])
        {
        }
        field(164; "Post Office No"; Text[30])
        {
        }
        field(165; "Posting Group"; Code[50])
        {
            NotBlank = true;
            TableRelation = "HR Posting Groups"."Posting Group";
        }
        field(166; "Payroll Posting Group"; Code[10])
        {
            TableRelation = "Employee Posting GroupL".Code;
        }
        field(167; "Served Notice Period"; Boolean)
        {
        }
        field(168; "Exit Interview Date"; Date)
        {
        }
        field(169; "Exit Interview Done by"; Code[20])
        {
            TableRelation = "HR Employee"."No.";
        }
        field(170; "Allow Re-Employment In Future"; Boolean)
        {
        }
        field(171; "Medical Scheme Name #2"; Text[30])
        {
            TableRelation = "Medical Scheme"."Medical Scheme";

            trigger OnValidate()
            begin
                //MedicalAidBenefit.SETRANGE("Employee No.","No.");
                //OK := MedicalAidBenefit.FIND('+');
                //IF OK THEN BEGIN
                // REPEAT
                // MedicalAidBenefit."Medical Aid Name":= "Medical Aid Name";
                //  MedicalAidBenefit.MODIFY;
                // UNTIL MedicalAidBenefit.NEXT = 0;
                // END;
            end;
        }
        field(172; "Resignation Date"; Date)
        {
        }
        field(173; "Suspension Date"; Date)
        {
        }
        field(174; "Demised Date"; Date)
        {
        }
        field(175; "Retirement date"; Date)
        {
        }
        field(176; "Retrenchment date"; Date)
        {
        }
        field(177; Campus; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('CAMPUS'));
        }
        field(178; Permanent; Boolean)
        {

            trigger OnValidate()
            begin
                //Helps Filter Permanent and Casual employees
                IF Payroll.GET("No.") THEN BEGIN
                    Payroll.Permanent := Permanent;
                    Payroll.MODIFY;
                END;
            end;
        }
        field(179; "Library Category"; Option)
        {
            OptionMembers = "ADMIN STAFF","TEACHING STAFF",DIRECTORS;
        }
        field(180; Category; Code[10])
        {
        }
        field(181; "Payroll Departments"; Code[15])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));

            trigger OnValidate()
            begin
                //Added to change dept on employee table and assignment matrix table
                //employee payroll
                IF Payroll.GET("No.") THEN BEGIN
                    Payroll."Department Code" := "Payroll Departments";

                    Payroll.MODIFY;
                END;

                CardRegisterRec.RESET;
                CardRegisterRec.SETRANGE("Account Number", "No.");
                IF CardRegisterRec.FINDFIRST THEN BEGIN
                    CardRegisterRec."Department Code" := "Department Code";
                    //get the department name
                    DimensionValueRec.RESET;
                    DimensionValueRec.SETRANGE("Global Dimension No.", 3);
                    DimensionValueRec.SETRANGE(Code, "Payroll Departments");
                    IF DimensionValueRec.FINDFIRST THEN
                        CardRegisterRec."Department Name" := DimensionValueRec.Name;
                    CardRegisterRec.SynU := TRUE;
                    CardRegisterRec.Sync := TRUE;
                    CardRegisterRec.MODIFY(TRUE);
                END ELSE BEGIN
                    CardRegistrationCu.PopulateCardRegisterEmployee(Rec);
                END;
            end;
        }
        field(182; "Library Code"; Code[20])
        {
        }
        field(183; "Library Borrower Type"; Option)
        {
            OptionCaption = 'Staff';
            OptionMembers = Staff;
        }
        field(184; Names; Text[150])
        {
        }
        field(185; Lecturer; Boolean)
        {
        }
        field(186; "Application No"; Code[20])
        {
        }
        field(187; "Student No"; Code[20])
        {
            TableRelation = Customer."No." WHERE("Customer Type" = CONST(Student));
        }
        field(188; "Programme Filter"; Code[10])
        {
            FieldClass = FlowFilter;
            TableRelation = Programme.Code;
        }
        field(189; "Stage Filter"; Code[10])
        {
            FieldClass = FlowFilter;
            TableRelation = "Programme Stages".Code;
        }
        field(190; "Semester Filter"; Code[10])
        {
            FieldClass = FlowFilter;
            TableRelation = "Programme Semesters".Semester;
        }
        field(191; "Lecturer Password"; Text[10])
        {
        }
        field(192; "Job Grade"; Code[20])
        {
            TableRelation = Grades;

            trigger OnValidate()
            begin
                /*IF JobRec.GET("Job Code",JobRec.Responsibility) THEN
                  "Job Specification":=JobRec.Responsibility;
                  */

            end;
        }
        field(193; Signature; Media)
        {
            Caption = 'Image';
            DataClassification = ToBeClassified;
            ExtendedDatatype = Person;
        }
        field(2000; "HR Department"; Code[40])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(2001; "Allocated Leave Days"; Integer)
        {
        }
        field(2002; "Leave Balance"; Integer)
        {
        }
        field(2003; "Total Leave Taken"; Integer)
        {
        }
        field(2004; "Notice Send Date"; Date)
        {
        }
        field(2005; "Notice Send"; Boolean)
        {
        }
        field(2006; "Earned Leave Days"; Decimal)
        {
        }
        field(2007; "Cash - Leave Earned"; Decimal)
        {
        }
        field(2008; "Reimbursed Leave Days"; Decimal)
        {
        }
        field(2009; "Cash per Leave Day"; Decimal)
        {
        }
        field(2010; "Leave Category"; Option)
        {
            NotBlank = true;
            OptionCaption = 'Normal,Managerial';
            OptionMembers = Normal,Managerial;
        }
        field(2011; "Portal Password"; Text[250])
        {
            Editable = true;

            trigger OnValidate()
            begin
                "Changed Password" := FALSE;
                MODIFY;
            end;
        }
        field(2012; "Changed Password"; Boolean)
        {
            Editable = false;
        }
        field(2013; "Can Assign Project Marks"; Boolean)
        {
        }
        field(2014; "HR Password"; Text[250])
        {
            Editable = true;
        }
        field(2015; "Changed HR Password"; Boolean)
        {
            Editable = false;
        }
        field(2016; "Welfare Count"; Integer)
        {
            //TODOCalcFormula = Count("Assignment Matrix" WHERE(Description = FILTER(*Welfare*)));
            //FieldClass = FlowField;
        }
        field(2017; "Age Desc"; Text[50])
        {
        }
        field(2018; "LOS Desc"; Text[50])
        {
        }
        field(2019; "Is HOD"; Boolean)
        {
        }
        field(2020; "Is HR"; Boolean)
        {
        }
        field(2021; "Is VC"; Boolean)
        {
        }
        field(2022; "Is Dean/Director"; Boolean)
        {
        }
        field(2023; "Is Librarian"; Boolean)
        {
        }
        field(2024; "Is Credit Controller"; Boolean)
        {
        }
        field(2025; "Is Registrar"; Boolean)
        {
        }
        field(2026; SmartRead; Code[10])
        {
            InitValue = '''Y''';
        }
        field(2027; "Leave Balance1"; Decimal)
        {
        }
        field(2028; "Employee Supervisor ID"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "HR Employee";
        }
    }

    keys
    {
        key(Key1; "No.")
        {
        }
        key(Key2; "First Name")
        {
        }
        key(Key3; "Last Name")
        {
        }
        key(Key4; "ID Number")
        {
        }
        key(Key5; "Known As")
        {
        }
        key(Key6; "User ID")
        {
        }
        key(Key7; "Cost Code")
        {
        }
        key(Key8; "Date Of Join", "Date Of Leaving")
        {
        }
        key(Key9; "Termination Category")
        {
        }
        key(Key10; "Department Code")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DrillDown; "No.", "First Name", "Last Name")
        {
        }
        fieldgroup(DropDown; "No.", "First Name", "Last Name")
        {
        }
    }

    trigger OnDelete()
    begin
        /*EmployeeImages.SETRANGE("Employee No.","No.");
        EmployeeImages.DELETEALL;
        
        EmployeeNotes.SETRANGE("Employee No.","No.");
        EmployeeNotes.DELETEALL;
        
        EmployeeRelative.SETRANGE("Employee No.","No.");
        EmployeeRelative.DELETEALL;*/

        //VehicleUsage.SETRANGE("Employee No.","No.");
        //VehicleUsage.DELETEALL;

        /*CorrespondHistory.SETRANGE("Employee No.","No.");
        CorrespondHistory.DELETEALL;
        
        EmployeeEquity.SETRANGE("Employee No.","No.");
        EmployeeEquity.DELETEALL;
        
        HumanResComment.SETRANGE("No.","No.");
        HumanResComment.DELETEALL;
        
        //AssignAbsence.SETRANGE("Employee No.","No.");
        //AssignAbsence.DELETEALL;
        
        AbsenceHoliday.SETRANGE("Employee No.","No.");
        AbsenceHoliday.DELETEALL;
        
        EmployeePayment.SETRANGE("Employee No.","No.");
        EmployeePayment.DELETEALL;
        
        EmployeeBankDetails.SETRANGE("Employee No.","No.");
        EmployeeBankDetails.DELETEALL;
        
        EmployeeMaternity.SETRANGE("Employee No.","No.");
        EmployeeMaternity.DELETEALL;
        
        SAQATrainingHistory.SETRANGE("Employee No.","No.");
        SAQATrainingHistory.DELETEALL;
        
        EmploymentHistory.SETRANGE("Employee No.","No.");
        EmploymentHistory.DELETEALL;
        
        MedicalHistory.SETRANGE("Employee No.","No.");
        MedicalHistory.DELETEALL;
        
        CareerHistory.SETRANGE("Employee No.","No.");
        CareerHistory.DELETEALL;
        
        Appraisal.SETRANGE("Employee No.","No.");
        Appraisal.DELETEALL;
        
        Disciplinary.SETRANGE("Employee No.","No.");
        Disciplinary.DELETEALL;
        
        ExitInterviews.SETRANGE("Employee No.","No.");
        ExitInterviews.DELETEALL;
        
        Grievances.SETRANGE("Employee No.","No.");
        Grievances.DELETEALL;
        
        Appraisal.SETRANGE("Employee No.","No.");
        Appraisal.DELETEALL;
        
        //MedicalAidBenefit.SETRANGE("Employee No.","No.");
        //MedicalAidBenefit.DELETEALL;
        
        //PensionBenefit.SETRANGE("Employee No.","No.");
        //PensionBenefit.DELETEALL;
        
        //CarBenefit.SETRANGE("Employee No.","No.");
        //CarBenefit.DELETEALL;
        
        SAQATraining.SETRANGE("Employee No.","No.");
        SAQATraining.DELETEALL;
        
        LearningIntervention.SETRANGE("Employee No.","No.");
        LearningIntervention.DELETEALL;
        
        ExistingQualification.SETRANGE("Employee No.","No.");
        ExistingQualification.DELETEALL;
        
        ProfessionalMembership.SETRANGE("Employee No.","No.");
        ProfessionalMembership.DELETEALL;
        
        EducationAssistance.SETRANGE("Employee No.","No.");
        EducationAssistance.DELETEALL;
        
        InformalTraining.SETRANGE("Employee No.","No.");
        InformalTraining.DELETEALL;
        
        EmployeeSkillsLines.SETRANGE("Employee No.","No.");
        EmployeeSkillsLines.DELETEALL;
        
        EmployeeSkillsPlan.SETRANGE("Employee No.","No.");
        EmployeeSkillsPlan.DELETEALL;
        */

        ERROR('You are not allowed to Delete Employee Data');

    end;

    trigger OnInsert()
    begin
        /*CREATE NORMAL EMPLOYEE NUMBER OTHERWISE USE CASUAL NO SERIES*/
        IF "No." = '' THEN BEGIN
            HumanResSetup.GET;
            HumanResSetup.TESTFIELD("Employee Nos.");
            NoSeriesMgt.InitSeries(HumanResSetup."Employee Nos.", xRec."No. Series", 0D, "No.", "No. Series");
        END;
        /*
        IF "No." <> xRec."No." THEN BEGIN
          HumanResSetup.GET;
          HumanResSetup.TESTFIELD("Employee Nos.");
          NoSeriesMgt.TestManual(HumanResSetup."Employee Nos.");
          "No. Series" := '';
        END;
        */

        //CurrentPayDetails;
        /*
        TESTFIELD("ID Number");
        TESTFIELD("Department Code");
        TESTFIELD(Position);
        TESTFIELD("NSSF No.");
        TESTFIELD("PIN Number");
        TESTFIELD("NHIF No.");
        TESTFIELD("E-Mail");
        TESTFIELD("Date Of Birth");
        TESTFIELD("Cellular Phone Number");
        TESTFIELD("Date Of Join");
        TESTFIELD("Contract End Date");
        TESTFIELD("Notice Period");
        MESSAGE('Check if this employee is a lecturer and make sure to tick the is-lecturer option');
        */

    end;

    trigger OnModify()
    begin
        "Last Date Modified" := TODAY;
        IF Res.READPERMISSION THEN
            EmployeeResUpdate.HumanResToRes(xRec, Rec);
        IF SalespersonPurchaser.READPERMISSION THEN
            EmployeeSalespersonUpdate.HumanResToSalesPerson(xRec, Rec);
        CurrentPayDetails;

        IF ("Department Code" <> xRec."Department Code") OR
          (Office <> xRec.Office)
        THEN
            //  UpdtResUsersetp.OnModify(Rec);
            UpdtResUsersetp(Rec);
    end;

    trigger OnRename()
    begin
        "Last Date Modified" := TODAY;
    end;

    var
        HumanResSetup: Record "HR Human Resources Setup";
        PMEmployee: Record "HR Employee";
        Res: Record 156;
        PostCode: Record 225;
        HumanResComment: Record "HR Human Resource Comments";
        SalespersonPurchaser: Record 13;
        NoSeriesMgt: Codeunit NoSeriesManagement;
        EmployeeResUpdate: Codeunit "HR Employee/Resource";
        EmployeeSalespersonUpdate: Codeunit "HR Employee/SalespersonUpdate";
        Dates: Codeunit "HR Dates";
        EmployeePayment: Record "HR Employee Pay History";
        OK: Boolean;
        EmploymentHistory: Record "HR Employment History";
        CareerHistory: Record "HR Career History";
        CareerEvent: Page "HR Career Event Option Box";
        User: Record "User Setup";
        ReasonDiaglog: Dialog;
        Jobs: Record "Company jobs";
        Payroll: Record "Employee Payroll";
        JobReq: Record "Student Charges";
        EmpQualification: Record "Employee Qualification";
        AssMatrix: Record "Assignment Matrix";
        AssMatrixTemp: Record "Assignment Matrix";
        PayPeriod: Record "Payroll Period";
        PayStartDate: Date;
        PayPeriodText: Text[30];
        Assm: Record "Assignment Matrix";
        ERROR1: Label 'Employee Career History Starting Information already exist.';
        MSG1: Label 'Employee Career History Starting Information successfully created.';
        JobRec: Record "Job Responsiblities";
        CardRegisterRec: Record "Card Register";
        CardRegistrationCu: Codeunit "Card Registration";
        DimensionValueRec: Record "Dimension Value";
        EmpPayroll: Record "Employee Payroll";

    procedure AssistEdit(OldEmployee: Record "HR Employee"): Boolean
    begin
        WITH PMEmployee DO BEGIN
            PMEmployee := Rec;
            HumanResSetup.GET;
            HumanResSetup.TESTFIELD("Employee Nos.");
            HumanResSetup.TESTFIELD(HumanResSetup."Casual Staff No");
            IF NoSeriesMgt.SelectSeries(HumanResSetup."Casual Staff No", OldEmployee."No. Series", "No. Series") THEN BEGIN
                HumanResSetup.GET;
                HumanResSetup.TESTFIELD("Employee Nos.");
                NoSeriesMgt.SetSeries("No.");
                Rec := PMEmployee;
                EXIT(TRUE);
            END
        END;
    end;

    procedure FullName(): Text[100]
    begin
        IF "Middle Name" = '' THEN
            EXIT("Known As" + ' ' + "Last Name")
        ELSE
            EXIT("Known As" + ' ' + "Middle Name" + ' ' + "Last Name");
    end;

    procedure CurrentPayDetails()
    begin
        IF "No." = '' THEN BEGIN
            EmployeePayment.SETFILTER("Employee No.", "No.");
            OK := EmployeePayment.FIND('+');
            IF OK THEN BEGIN
                "Pay Period" := EmployeePayment."Pay Period";
                "Pay Per Period" := EmployeePayment."Pay Per Period";
                "Contracted Hours" := EmployeePayment."Contracted Hours";
                "Per Annum" := EmployeePayment."Annual Pay";
                "Allow Overtime" := EmployeePayment."Allow Overtime";
                MODIFY;
            END ELSE BEGIN
                "Pay Period" := 4;
                "Pay Per Period" := 0;
                "Contracted Hours" := 0;
                "Per Annum" := 0;
                "Allow Overtime" := 2;
                MODIFY;
            END;
        END;
    end;

    procedure UpdtResUsersetp(var HREmpl: Record "HR Employee")
    var
        Res: Record 156;
        Usersetup: Record "User Setup";
    begin
        /*
        ContMgtSetup.GET;
        IF ContMgtSetup."Customer Integration" =
           ContMgtSetup."Customer Integration"::"No Integration"
        THEN
          EXIT;
        */
        /*
        Res.SETCURRENTKEY("No.");
        Res.SETRANGE("No.",HREmpl."Resource No.");
        IF Res.FIND('-') THEN BEGIN
          Res."Global Dimension 1 Code" := HREmpl."Department Code";
          Res."Global Dimension 2 Code" := HREmpl.Office;
          Res.MODIFY;
        END;
        
        IF Usersetup.GET(HREmpl."User ID") THEN BEGIN
          Usersetup.Department := HREmpl."Department Code";
          Usersetup.Office := HREmpl.Office;
          Usersetup.MODIFY;
        END;
        */

    end;

    procedure SetEmployeeHistory()
    var
        "HR Career History": Record "HR Career History";
    begin
        IF NOT ("No." = '') THEN BEGIN
            "HR Career History".INIT;
            "HR Career History"."Employee No." := "No.";
            "HR Career History".VALIDATE("Employee No.");
            "HR Career History"."Date Of Event" := "Date Of Join";
            "HR Career History"."Career Event" := 'Joined The Company';
            "HR Career History".Location := City;
            "HR Career History".Status := Status;
            "HR Career History".Department := "Department Code";
            "HR Career History".Office := Office;
            "HR Career History".Title := Title;
            "HR Career History".Joined := TRUE;
            "HR Career History"."Job Title" := Position;
            "HR Career History"."Full/Part Time" := "Full / Part Time";
            "HR Career History"."Marital Status" := "Marital Status";
            "HR Career History"."Vehicle Registration" := "Vehicle Registration Number";
            "HR Career History"."Medical Aid Number" := "Medical Scheme No.";

            IF ("HR Career History".INSERT) THEN
                MESSAGE(MSG1)
            ELSE
                ERROR(ERROR1);
        END;
    end;

    procedure GetPayPeriod()
    begin

        PayPeriod.SETRANGE(PayPeriod."Close Pay", FALSE);
        IF PayPeriod.FIND('-') THEN
            PayStartDate := PayPeriod."Starting Date";
        PayPeriodText := PayPeriod.Name;
    end;

    local procedure SendSeparationEmail()
    var
        //SMTP: Record 409;
        FileName: Text;
        Body: Text;
        FilePath: Text;
        Subject: Text;
        SMTPEmail: Text;
        //SMTPMail: Codeunit "400";
        HRSetup: Record "Human Resources Setup";
    begin
        HRSetup.GET;

        /*TODO IF HRSetup."Send Separation Email" THEN BEGIN

            IF Status = Status::Disabled THEN
                Subject := 'SEPARATION WITH STAFF NO: -' + "No." + '-' + "First Name" + ' ' + "Middle Name" + ' ' + "Last Name";

            IF Status = Status::Normal THEN
                Subject := 'ACTIVATION OF NEW STAFF NO: -' + "No." + '-' + "First Name" + ' ' + "Middle Name" + ' ' + "Last Name";

            SMTP.GET;
            //SMTPMail.CreateMessage(SMTP."Sender Name",SMTP."Sender Email Address",Employee."Company E-Mail",Subject,'',TRUE);
            SMTPMail.CreateMessage('KCA', SMTP."User ID", 'it@kcau.ac.ke', Subject, '', TRUE); //
                                                                                               //SMTPMail.AddBCC('payrol@nakuruwater.co.ke')

            SMTPMail.AppendBody('Dear IT Team,');
            SMTPMail.AppendBody('<br><br>');
            Body := 'Kindly note as per the above subject for your action.';
            SMTPMail.AppendBody(Body);
            SMTPMail.AppendBody('<br><br>');
            SMTPMail.AppendBody('Thank you.');
            SMTPMail.AppendBody('<br><br>');
            SMTPMail.AppendBody('Regards,');
            SMTPMail.AppendBody('<br><br>');
            SMTPMail.AppendBody('Human Resource Department');
            SMTPMail.AppendBody('<br><br>');
            SMTPMail.AppendBody('<br><br>');
            SMTPMail.AppendBody('This is a system generated mail. Please do not reply to this Email');
            //SMTPMail.AddAttachment(FilePath,FileName);
            //SMTPMail.AddCC(HRSetup."Registrar Email");
            SMTPMail.Send;

            //MESSAGE('Deactivation Email has been sent to IT sent');
            //END;
        //END;*/
    end;
}

