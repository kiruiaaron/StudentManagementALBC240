

report 51523193 "Admission Letter_LogoSOT"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Admission Letter_LogoSOT.rdlc';

    dataset
    {
        dataitem("Admission Form Header"; "Admission Form Header")
        {
            DataItemTableView = SORTING("Admission No.")
                                WHERE("Admission No." = FILTER(<> ''));
            RequestFilterFields = "Admission No.", "Degree Admitted To";
            column(AdmissionNo_AdmissionFormHeader; "Admission Form Header"."Registration No")
            {
            }
            column(TelephoneNo1_AdmissionFormHeader; "Admission Form Header"."Telephone No. 1")
            {
            }
            column(FullName; FullName)
            {
            }
            column(Initials; Reg)
            {
            }
            column(CorrespondenceAddress1_AdmissionFormHeader; "Admission Form Header"."Correspondence Address 1")
            {
            }
            column(CorrespondenceAddress2_AdmissionFormHeader; "Admission Form Header"."Correspondence Address 2")
            {
            }
            column(Surname_AdmissionFormHeader; "Admission Form Header".Surname)
            {
            }
            column(Admissable; Admissable)
            {
            }
            column(Cstring; cstring)
            {
            }
            column(Rstring; rstring)
            {
            }
            column(ModeofStudy; Modeofstudy)
            {
            }
            column(Date; DateStr)
            {
            }
            column(Course; Course)
            {
            }
            column(Registra; Desc)
            {
            }
            column(FacultyAdmittedTo_AdmissionFormHeader; "Admission Form Header"."Faculty Admitted To")
            {
            }
            column(Exam; UPPERCASE(Exam))
            {
            }
            column(CampusName; CampusName)
            {
            }
            column(TelephoneNo1_AdmissionFormHeader1; "Admission Form Header"."Telephone No. 1")
            {
            }
            column(TelephoneNo2_AdmissionFormHeader; "Admission Form Header"."Telephone No. 2")
            {
            }
            column(IndexNumber_AdmissionFormHeader; "Admission Form Header"."Index Number")
            {
            }
            column(CompanyInfoPicture; CompanyInfo.Picture)
            {
            }
            dataitem("New Student Charges"; "New Student Charges")
            {
                DataItemLink = "Programme Code" = FIELD("Degree Admitted To");

                trigger OnAfterGetRecord()
                begin

                    TAmount := TAmount + "New Student Charges".Amount;
                    IntC := IntC + 1;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                /*TAmount:=0;
                IntC:=0;
                TFee:=0;*/
                Counter := 1;
                DateStr := FORMAT(TODAY, 0, '<Month Text>,<Day>,20<Year>');
                Registra.GET();
                Reg := Registra."User ID";
                //registra name
                Users.RESET;
                Users.SETRANGE(Users."User Name", Registra."User ID");
                IF Users.FIND('-') THEN
                    Desc := Users."Full Name"
                ELSE
                    Desc := '';
                Desc := Registra."Registrar Name";//Temp name
                                                  //registra signature



                UserSetup.GET(USERID);
                //TODO  UserSetup.TESTFIELD("Name Initials");

                //TODO  Reg := UserSetup."Name Initials" + '/' + FORMAT(DATE2DMY(TODAY, 3));
                Users.RESET;
                Users.SETRANGE(Users."User Name", Registra."User ID");
                IF Users.FIND('-') THEN;
                //Pictu.GET(Pictu."User ID");
                //Users.CALCFIELDS(Picture);


                //Admissable status
                Application.SETRANGE(Application."Application No.", "Admission Form Header"."Application No.");
                IF Application.FIND('-') THEN
                    //Application.GET("Admission Form Header"."Application No.");
                    Admissable := Application."Admissible Status";

                Application.SETRANGE(Application."Application No.", "Admission Form Header"."Application No.");
                IF Application.FIND('-') THEN BEGIN
                    IF Application."Mode of Study" = Application."Mode of Study"::"FT-Module I" THEN
                        Modeofstudy := 'Full Time';

                    IF Application."Mode of Study" = Application."Mode of Study"::"PT-Module II" THEN
                        Modeofstudy := 'Part Time';
                    IF Application."Mode of Study" = Application."Mode of Study"::"WK-Module III" THEN
                        Modeofstudy := 'Weekend';
                    Exam := FORMAT(Application.Examination) + ' ' + FORMAT(Application."Year of Examination");
                END;

                FeeByStage.RESET;
                FeeByStage.SETRANGE(FeeByStage."Programme Code", "Admission Form Header"."Degree Admitted To");
                FeeByStage.SETRANGE(FeeByStage."Stage Code", "Admission Form Header"."Stage Admitted To");
                FeeByStage.SETRANGE(FeeByStage.Semester, "Admission Form Header"."Semester Admitted To");
                FeeByStage.SETRANGE(FeeByStage."Settlemet Type", "Admission Form Header"."Settlement Type");
                IF FeeByStage.FIND('-') THEN BEGIN TFee := FeeByStage."Break Down"; END;
                Application.GET("Admission Form Header"."Application No.");
                FullName := "Admission Form Header".Surname + ' ' + "Admission Form Header"."Other Names";


                IF ProgrammeSetUp.GET("Admission Form Header"."Degree Admitted To") THEN BEGIN
                    Course := ProgrammeSetUp.Description;
                END;
                //Faculty Admited to
                // IF ProgrammeSetUp.GET("Admission Form Header"."Faculty Admitted To" THEN BEGIN
                //   FacultyAd:=ProgrammeSetUp.fa
                // END;


                IF AppBatch.GET(Application."Batch No.") THEN BEGIN
                    AdmissionDate := AppBatch."Admission Date";
                    AdmDateStr := FORMAT(AdmissionDate, 0, '<Month Text>,<Day>,20<Year>');
                    AdmissionDeadLine := AppBatch."Dead Line";
                    AdmDateStrDeadLine := FORMAT(AdmissionDeadLine, 0, '<Month Text>,<Day>,20<Year>');

                END;
                TotalFee := 0;
                StageCharges.RESET;
                //StageCharges.SETCURRENTKEY(StageCharges.Rank);
                StageCharges.SETRANGE(StageCharges."Programme Code", "Admission Form Header"."Degree Admitted To");
                StageCharges.SETRANGE(StageCharges."Stage Code", "Admission Form Header"."Stage Admitted To");
                IF StageCharges.FIND('-') THEN BEGIN
                    REPEAT
                        Fee[Counter] := FORMAT(StageCharges.Amount);
                        "Fee Desc"[Counter] := StageCharges.Description;
                        Counter := Counter + 1;
                        TotalFee := TotalFee + StageCharges.Amount;
                        TotalDesc := FORMAT(ROUND(TotalFee, 1));
                    UNTIL StageCharges.NEXT = 0;
                END;


                //sign
                /*Picture.GET(Picture);
                   Picture.CALCFIELDS("User ID");
                IF Picture.Picture.HASVALUE THEN
                      CompInfoRight.Picture := Picture.Picture;
                    //ELSE
                     // CompInfoRight.Picture := CompanyInfo2.Picture;
                  //END;
                */

                rdate := Registra."Reporting Date";
                rstring := FORMAT(rdate, 0, '<Month Text>,<Day>,20<Year>');
                cdate := Registra."Class Begin";
                cstring := FORMAT(cdate, 0, '<Month Text>,<Day>,20<Year>');
                //"Admission Form Header".CALCFIELDS(Campus);
                CampusName := '';
                DimensionValue.RESET;
                DimensionValue.SETRANGE(Code, "Admission Form Header".Campus);
                IF DimensionValue.FINDFIRST THEN
                    CampusName := DimensionValue.Name;

            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin

        CompanyInfo.RESET();
        CompanyInfo.GET();
        CompanyInfo.CALCFIELDS(Picture);
    end;

    var
        CompanyInfo: Record "Control InformationL";
        TAmount: Decimal;
        IntC: Integer;
        TFee: Decimal;
        FeeByStage: Record "Fee By Stage";
        Application: Record "Application Form Header";
        FullName: Text[100];
        Course: Code[100];
        ProgrammeSetUp: Record Programme;
        AppBatch: Record "Application Form Batch";
        AdmissionDate: Date;
        AdmDateStr: Text[100];
        StageCharges: Record "Stage Charges";
        Fee: array[100] of Text[50];
        Counter: Integer;
        TotalFee: Decimal;
        AdmissionDeadLine: Date;
        AdmDateStrDeadLine: Text[100];
        "Fee Desc": array[100] of Text[100];
        TotalDesc: Text[30];
        Modeofstudy: Text[30];
        DateStr: Text[100];
        Reg: Text[100];
        Registra: Record "General Set-Up";
        Pictu: Record 2000000120;
        rdate: Date;
        rstring: Text[30];
        cdate: Date;
        cstring: Text[30];
        Desc: Text[30];
        Pic: File;
        Admissable: Code[20];
        Users: Record 2000000120;
        signature: Guid;
        CompInfoRight2: Record 2000000120;
        Exam: Text;
        DimensionValue: Record "Dimension Value";
        CampusName: Text;
        UserSetup: Record "User Setup";
        CompanyInformation: Record 79;
}

