page 51523023 "Admitted Students"
{
    DeleteAllowed = false;
    InsertAllowed = true;
    ModifyAllowed = true;
    PageType = List;
    SourceTable = 51523040;
    SourceTableView = WHERE(Status=CONST(Filled));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Select;Rec.Select)
                {
                    Visible = false;
                }
                field("Admission No.";Rec."Admission No.")
                {
                }
                field("Application No.";Rec."Application No.")
                {
                    Editable = false;
                }
                field("Registration No";Rec."Registration No")
                {
                    Editable = false;
                }
                field(Date;Rec.Date)
                {
                    Editable = false;
                }
                field("Degree Admitted To";Rec."Degree Admitted To")
                {
                    Editable = true;
                }
                field("Stage Admitted To";Rec."Stage Admitted To")
                {
                }
                field("Academic Year";Rec."Academic Year")
                {
                    Editable = false;
                }
                field("Settlement Type";Rec."Settlement Type")
                {
                }
                field("Semester Admitted To";Rec."Semester Admitted To")
                {
                }
                field(Surname;Rec.Surname)
                {
                    Editable = false;
                }
                field("Other Names";Rec."Other Names")
                {
                    Editable = false;
                }
                field("Date Of Birth";Rec."Date Of Birth")
                {
                    Editable = false;
                }
                //todo field("Admission Status";Rec."Admissions.Student Status")
                // {
                // }
                field(Gender;Rec.Gender)
                {
                    Editable = false;
                }
                field("Telephone No. 1";Rec."Telephone No. 1")
                {
                }
                field("Telephone No. 2";Rec."Telephone No. 2")
                {
                }
                field("E-Mail";Rec."E-Mail")
                {
                }
                field("Marital Status";Rec."Marital Status")
                {
                    Editable = false;
                }
                field(Nationality;Rec.Nationality)
                {
                    Editable = false;
                }
                field(Cohorts;Rec.Cohorts)
                {
                }
                field(Campus;Rec.Campus)
                {
                }
                field("Student Posting Group";Rec."Student Posting Group")
                {
                }
                field("Continuing Student";Rec."Continuing Student")
                {
                }
                field("Contuing Student No";Rec."Contuing Student No")
                {
                }
                field("Paid Fees?";Paid)
                {
                }
                field("Former School Code";Rec."Former School Code")
                {
                }
                field("Government Sponsered?";Rec."Government Sponsered?")
                {
                }
                field("ID No";Rec."ID No")
                {
                }
                field("Index Number";Rec."Index Number")
                {
                }
                field(County;Rec.County)
                {
                }
                field("Gurdian Relationship";Rec."Gurdian Relationship")
                {
                }
                field("Gurdian Contacts";Rec."Gurdian Contacts")
                {
                }
                field("Gurdian Name";Rec."Gurdian Name")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("&Functions")
            {
                Caption = '&Functions';
                action("&Print Admission Letter")
                {
                    Caption = '&Print Admission Letter';
                    Image = Print;
                    Promoted = true;

                    trigger OnAction()
                    begin
                        
                        /*Ask for the user confirmation*/
                        IF CONFIRM('Print out Admissions Letters for Selected Admissions?',TRUE)=FALSE THEN BEGIN EXIT END;
                        Admissions.RESET;
                        Admissions.SETRANGE("Admission No.",Rec."Admission No.");
                        REPORT.RUN(51523091,TRUE,TRUE,Admissions)
                        //Changed 50101 to 51523091

                    end;
                }
            }
            action("Admission Card")
            {
                Image = Card;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                RunObject = Page 51523016;
                RunPageLink = "Application No."=FIELD("Application No.");
            }
            action("Posted Receipts")
            {
                Image = PostedReceipts;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                RunObject = Page 51523013;
                RunPageLink = Application=FIELD("Application No."),
                              Posted=FILTER(true);
            }
            action(Send)
            {
                Caption = 'Send Admission Letter';
                Image = SendEmailPDF;
                Promoted = true;

                trigger OnAction()
                var
                  //todo  AdmissionLetterRpt: Report "Student Units";
                    AdmissionFormHeaderRec: Record "Admission Form Header";
                    SMTP: Record "Email Account";
                    FileName: Text;
                    Body: Text;
                    FilePath: Text;
                    Subject: Text;
                    SMTPMail: Codeunit "Email Message";
                    TextDefaultCCEmailList : list of [Text];
                    TextDefaultBCCEmailList : list of [Text];
                    Recipients : list of [Text];
                    SendEmail : Codeunit Email;
                begin
                    GenSetup.GET;

                    IF GenSetup."Auto Send Application Letter" THEN BEGIN

                      GenSetup.TESTFIELD("File Path");

                    AdmissionFormHeaderRec.RESET;
                    AdmissionFormHeaderRec.SETRANGE("Admission No.",Rec."Admission No.");
                    IF AdmissionFormHeaderRec.FINDFIRST THEN
                      BEGIN

                    Rec.TESTFIELD("E-Mail");
                    FileName:=Rec.Surname+'_Admission_Letter.pdf';
                    FilePath:=GenSetup."File Path"+FileName;
                   //todo AdmissionLetterRpt.SETTABLEVIEW(AdmissionFormHeaderRec);
                    IF FILE.EXISTS(FilePath) THEN
                      FILE.ERASE(FilePath);
                  //todo  AdmissionLetterRpt.SAVEASPDF(FilePath);

                    Subject:='Admission Letter for -'+Rec.Surname+''+Rec."Other Names";
                    SMTP.GET;
                    //SMTPMail.CreateMessage(SMTP."Sender Name",SMTP."Sender Email Address",Employee."Company E-Mail",Subject,'',TRUE);
                    TextDefaultCCEmailList.add(GenSetup."Registrar Email");
                    Recipients.add(Rec."E-Mail");
                   
                    //SMTPMail.AddBCC('payrol@nakuruwater.co.ke')
                    Body := 'Dear'+' '+Rec.Surname+',';
                    Body += '<br><br>';
                    Body += 'Herein, Please find  attached  admission letter';
                    Body += '<br><br>';
                    Body += 'Thank you.';
                    Body += '<br><br>';
                    Body += 'Regards,';
                    Body += '<br><br>';
                    Body += 'Student Affairs Department';
                    Body += '<br><br>';
                    Body += '<br><br>';
                    Body += 'This is a system generated mail. Please do not reply to this Email';

                    SMTPMail.Create(Recipients,Subject,Body,TRUE,TextDefaultCCEmailList,TextDefaultBCCEmailList);
                    SMTPMail.AddAttachment(FilePath,FileName,'');
                    SendEmail.Send(SMTPMail);
                    AdmissionFormHeaderRec."Admission Letter Sent":=TRUE;
                    AdmissionFormHeaderRec.MODIFY;
                    MESSAGE('Admission Letter successfully sent');
                    END;
                    END;
                end;
            }
            action("GSS Admission Letter")
            {
                Caption = '<GSS SOT>';
                Image = Print;
                Promoted = true;
                RunObject = Report 51523193;

                trigger OnAction()
                begin
                    IF CONFIRM('Print out Admissions Letters for Selected Admissions?',TRUE)=FALSE THEN BEGIN EXIT END;
                    Admissions.RESET;
                    Admissions.SETRANGE("Admission No.",Rec."Admission No.");
                    REPORT.RUN(51523193,TRUE,TRUE,Admissions)
                end;
            }
            action("SOB GSS Letter")
            {
                Caption = '<GSS SOB>';
                RunObject = Report 51523194;

                trigger OnAction()
                begin
                    
                    /*Ask for the user confirmation*/
                    IF CONFIRM('Print out Admissions Letters for Selected Admissions?',TRUE)=FALSE THEN BEGIN EXIT END;
                    Admissions.RESET;
                    Admissions.SETRANGE("Admission No.",Rec."Admission No.");
                    REPORT.RUN(51523194,TRUE,TRUE,Admissions)

                end;
            }
            action("FOED GSS Letter")
            {
                Caption = '<GSS SOE>';
                RunObject = Report 51523195;

                trigger OnAction()
                begin
                    IF CONFIRM('Print out Admissions Letters for Selected Admissions?',TRUE)=FALSE THEN BEGIN EXIT END;
                    Admissions.RESET;
                    Admissions.SETRANGE("Admission No.",Rec."Admission No.");
                    REPORT.RUN(51523195,TRUE,TRUE,Admissions)
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        //CALCFIELDS("Registration No");
        CourseRegistration.SETFILTER(CourseRegistration."Student No.",Rec."Registration No");
        IF CourseRegistration.FIND('-') THEN
        Paid:=CourseRegistration.Posted;
    end;

    var
        Apps: Record "Admission Form Header";
        SendToPrinter: Boolean;
        progs: Record Programme;
        Admissions: Record "Admission Form Header";
        PrintToPrinter: Boolean;
        ReportAdm: Record "Admission Form Header";
        FacultyName: Text[30];
        DegreeName: Text[200];
        AgeText: Text[100];
        NationalityName: Text[30];
        ReligionName: Text[30];
        FormerSchoolName: Text[30];
        HasValue: Boolean;
        Cust: Record Customer;
        CourseRegistration: Record "Course Registration";
        AppRec: Record "Application Form Header";
        AdminSetup: Record "Admissions Number Setup";
        NewAdminCode: Code[100];
        NoSeriesMgt: Codeunit NoSeriesManagement;
        IDExist: Boolean;
        Custom_Log: Codeunit Custom_Log;
        TableNo: Integer;
        Paid: Boolean;
        GenSetup: Record "General Set-Up";

    procedure GetCountry(var CountryCode: Code[20];var CountryName: Text[30])
    var
        Country: Record "Country/Region";
    begin
        /*Get the country name and display the result*/
        Country.RESET;
        CountryName:='';
        IF Country.GET(CountryCode) THEN
          BEGIN
            CountryName:=Country.Name;
          END;

    end;

    procedure GetAge(var StartDate: Date;var AgeText: Text[100])
    var
        HRDates: Codeunit "HR Dates";
    begin
        /*Get the age based on the dates inserted*/
        IF StartDate=0D THEN BEGIN StartDate:=TODAY END;
        
        AgeText:=HRDates.DetermineAge(StartDate,TODAY);

    end;

    procedure GetDegreeName(var DegreeCode: Code[20]) DegreeName: Text[200]
    var
        Programme: Record Programme;
    begin
        /*This function gets the programme name and returns the resultant string*/
        Programme.RESET;
        IF Programme.GET(DegreeCode) THEN
          BEGIN
            DegreeName:=Programme.Description;
          END
        ELSE
          BEGIN
            DegreeName:='';
          END;

    end;

    procedure GetFacultyName(var DegreeCode: Code[20]) FacultyName: Text[200]
    var
        Programme: Record Programme;
        DimVal: Record "Dimension Value";
    begin
        /*The function gets and returns the faculty name to the calling client*/
        FacultyName:='';
        Programme.RESET;
        IF Programme.GET(DegreeCode) THEN
          BEGIN
            DimVal.RESET;
            DimVal.SETRANGE(DimVal."Dimension Code",'COURSE');
            //DimVal.SETRANGE(DimVal.Code,Programme."School Code");
            IF DimVal.FIND('-') THEN
              BEGIN
                FacultyName:=DimVal.Name;
              END;
          END;

    end;

    procedure getFormerSchool(var FormerSchoolCode: Code[20]) FormerSchoolName: Text[200]
    begin
        /*This function gets the description of the former school and returns the result to the calling client*/
        /*FormerSchool.RESET;
        FormerSchoolName:='';
        IF FormerSchool.GET(FormerSchoolCode) THEN
          BEGIN
            FormerSchoolName:=FormerSchool.Description;
          END;
        */

    end;

    procedure GetReligionName(var ReligionCode: Code[20];var ReligionName: Text[30])
    var
        Religion: Record Religion;
    begin
        /*Get the religion name and display the result*/
        /*Religion.RESET;
        ReligionName:='';
        IF Religion.GET(ReligionCode) THEN
          BEGIN
            ReligionName:=Religion.Description;
          END;*/

    end;

    procedure TakeStudentToRegistration()
    begin
           /*Admissions.RESET;
           Admissions.SETRANGE(Admissions.Status,Admissions.Status::New);
           Admissions.SETRANGE(Admissions.Select,TRUE);
           Admissions.SETRANGE(Admissions."Continuing Student",FALSE);
           Admissions.SETFILTER(Admissions.Campus,'<>%1','KSM');*/
        
           CurrPage.SETSELECTIONFILTER(Admissions);
           Admissions.SETRANGE(Admissions."Continuing Student",FALSE);
           IF Admissions.FIND('-') THEN BEGIN
           REPEAT
           Admissions.TESTFIELD(Admissions.Gender);
           IF AppRec.GET(Admissions."Application No.")  THEN BEGIN
           Cust.RESET;
           Cust.SETRANGE(Cust."ID No.",AppRec."ID Number");
           IF Cust.FIND('-') AND (AppRec."ID Number"<>'') THEN BEGIN
            IDExist:=TRUE;
            ERROR('ID Number No. '+AppRec."ID Number"+' Already Exist For Student No.'+Cust."No.");
           END;
           END;
            Admissions.CALCFIELDS(Admissions.Campus);
             AdminSetup.SETRANGE(AdminSetup.Campus,Admissions.Campus);
             IF AdminSetup.FIND('-') THEN
             BEGIN
               NewAdminCode:=NoSeriesMgt.GetNextNo(AdminSetup."No. Series",0D,TRUE);
               //NewAdminCode:=AdminSetup.Prefix + '-' +NewAdminCode+ '-' + AdminSetup.Year;
               NewAdminCode:=AdminSetup.Prefix  +NewAdminCode;
             END
           ELSE
             BEGIN
               ERROR('The Admission Number Setup For Campus ' +FORMAT(Admissions.Campus) + ' Does Not Exist');
           END;
        
                Cust.INIT;
                Cust."No.":=NewAdminCode;
                Cust.Name:=COPYSTR(Admissions.Surname + ' ' + Admissions."Other Names",1,30);
                Cust."Search Name":=UPPERCASE(COPYSTR(Admissions.Surname + ' ' + Admissions."Other Names",1,30));
                Cust.Address:=Admissions."Correspondence Address 1";
                Cust."Address 2":=COPYSTR(Admissions."Correspondence Address 2" + ',' +  Admissions."Correspondence Address 3",1,30);
                Cust."Phone No.":=Admissions."Telephone No. 1" + ',' + Admissions."Telephone No. 2";
                Cust."Telex No.":=Admissions."Fax No.";
                Cust."E-Mail":=Admissions."E-Mail";
                Cust.CBSLGender:=Admissions.Gender;
                Cust."Date Of Birth":=Admissions."Date Of Birth";
                Cust."Date Registered":=TODAY;
                Cust."Customer Type":=Cust."Customer Type"::Student;
        //        Cust."Student Type":=FORMAT(Enrollment."Student Type");
                IF AppRec.GET(Admissions."Admission No.")  THEN BEGIN
                Cust."ID No.":= AppRec."ID Number";
                Cust."Global Dimension 1 Code":=AppRec.Campus;
                Cust."Payments By":=AppRec."Payments By";
                Cust."Intake Period":=AppRec.Cohort;
                END;
                Cust."KCAU No" :=NewAdminCode;
                Cust."Marital Status":=Admissions."Marital Status";
                Cust.Citizenship:=FORMAT(Rec.Nationality);
                //TODO Cust.Religion:=FORMAT(Rec.Religion);
                 Cust."Application Method":=Cust."Application Method"::"Apply to Oldest";
                Cust."Customer Posting Group":=Rec."Student Posting Group";
                Cust."Name 2":=AppRec.Surname;
                Cust."Name3":=AppRec."Other Names";
                Cust."Phone No.":=Rec."Telephone No. 1";
                Cust."Telex No.":= Rec."Telephone No. 2";
                Cust."E-Mail":=Rec."E-Mail";
                Cust.VALIDATE(Cust."Customer Posting Group");
                //Cust.County:=AppRec."County Code";
                Cust.County:=Rec.County;//TS
                Cust.INSERT();
                //Replicator
              //  TableNo:=18;
              //  Custom_Log.Insert_Rec(TableNo,'No.='+NewAdminCode,'INS');
        
        
                //insert the course registration details
                    CourseRegistration.RESET;
                    CourseRegistration.INIT;
                       CourseRegistration."Reg. Transacton ID":='';
                       CourseRegistration.VALIDATE(CourseRegistration."Reg. Transacton ID");
                       CourseRegistration."Student No.":=NewAdminCode;
                       CourseRegistration.Programme:=Admissions."Degree Admitted To";
                       CourseRegistration.Semester:=Admissions."Semester Admitted To";
                     //  CourseRegistration.Stage:=Admissions."Degree Admitted To";
        
                       CourseRegistration."Student Type":=CourseRegistration."Student Type"::" ";
                       CourseRegistration."Registration Date":=TODAY;
                       //CourseRegistration."Settlement Type":=Admissions."Settlement Type";
                       //CourseRegistration.VALIDATE(CourseRegistration."Settlement Type");
                        CourseRegistration.VALIDATE(CourseRegistration.Programme);
                        IF AppRec.GET(Admissions."Admission No.")  THEN BEGIN
                        CourseRegistration."Intake Code":=AppRec.Cohort;
                        END;
                        CourseRegistration."User ID":=USERID;
        
                    CourseRegistration.INSERT;
        
                //Replicator
                TableNo:=39106364;
             //   Custom_Log.Insert_Rec(TableNo,'Reg. Transacton ID='+CourseRegistration."Reg. Transacton ID"+
             //   ',Student No.='+NewAdminCode+',Programme='+Admissions."Degree Admitted To",'INS');
        
        
                    CourseRegistration.RESET;
                    CourseRegistration.SETRANGE(CourseRegistration."Student No.",Rec."Admission No.");
                    IF CourseRegistration.FIND('+') THEN BEGIN
                    CourseRegistration."Registration Date":=TODAY;
                    CourseRegistration.VALIDATE(CourseRegistration."Registration Date");
                    //CourseRegistration."Settlement Type":=Admissions."Settlement Type";
                    //CourseRegistration.VALIDATE(CourseRegistration."Settlement Type");
                    CourseRegistration.MODIFY;
        
                    END;
        
        
        
                //insert the details related to the next of kin of the student into the database
                    /*AdminKin.RESET;
                    AdminKin.SETRANGE(AdminKin."Admission No.","Admission No.");
                    IF AdminKin.FIND('-') THEN
                        BEGIN
                            REPEAT
                                StudentKin.RESET;
                                StudentKin.INIT;
                                    StudentKin."Student No":=NewAdminCode;
                                    StudentKin.Relationship:=AdminKin.Relationship;
                                    StudentKin.SurName:=AdminKin."Full Name";
                                    //StudentKin."Other Names":=EnrollmentNextofKin."Other Names";
                                    //StudentKin."ID No/Passport No":=EnrollmentNextofKin."ID No/Passport No";
                                    //StudentKin."Date Of Birth":=EnrollmentNextofKin."Date Of Birth";
                                    //StudentKin.Occupation:=EnrollmentNextofKin.Occupation;
                                    StudentKin."Office Tel No":=AdminKin."Telephone No. 1";
                                    StudentKin."Home Tel No":=AdminKin."Telephone No. 2";
                                    //StudentKin.Remarks:=EnrollmentNextofKin.Remarks;
                                StudentKin.INSERT;
                            UNTIL AdminKin.NEXT=0;
                        END;
        
                //insert the details in relation to the guardian/sponsor into the database in relation to the current student
                IF "Mother Alive Or Dead"="Mother Alive Or Dead"::Alive THEN
                        BEGIN
                         IF "Mother Full Name"<>'' THEN BEGIN
                          StudentGuardian.RESET;
                          StudentGuardian.INIT;
                          StudentGuardian."Student No.":=NewAdminCode;
                          StudentGuardian.Names:="Mother Full Name";
                          StudentGuardian.INSERT;
                          END;
                        END;
                IF "Father Alive Or Dead"="Father Alive Or Dead"::Alive THEN
                        BEGIN
                        IF "Father Full Name"<>'' THEN BEGIN
                          StudentGuardian.RESET;
                          StudentGuardian.INIT;
                          StudentGuardian."Student No.":=NewAdminCode;
                          StudentGuardian.Names:=Admissions."Father Full Name";
                          StudentGuardian.INSERT;
                          END;
                        END;
                IF "Guardian Full Name"<>'' THEN
                        BEGIN
                        IF "Guardian Full 87Name"<>'' THEN BEGIN
                          StudentGuardian.RESET;
                          StudentGuardian.INIT;
                          StudentGuardian."Student No.":=NewAdminCode;
                          StudentGuardian.Names:=Admissions."Guardian Full Name";
                          StudentGuardian.INSERT;
                          END;
                        END;*/
                        IF IDExist=FALSE THEN BEGIN
                        Admissions.Status:=Admissions.Status::Filled;
                        Admissions."Registration No":=NewAdminCode;
                        Admissions.MODIFY;
                        END;
                        UNTIL Admissions.NEXT=0;
        
        
        /*
        
                //insert the details in relation to the student history as detailed in the application
                    EnrollmentEducationHistory.RESET;
                    EnrollmentEducationHistory.SETRANGE(EnrollmentEducationHistory."Enquiry No.",Enrollment."Enquiry No.");
                    IF EnrollmentEducationHistory.FIND('-') THEN
                        BEGIN
                            REPEAT
                                EducationHistory.RESET;
                                EducationHistory.INIT;
                                    EducationHistory."Student No.":=Rec."No.";
                                    EducationHistory.From:=EnrollmentEducationHistory.From;
                                    EducationHistory."To":=EnrollmentEducationHistory."To";
                                    EducationHistory.Qualifications:=EnrollmentEducationHistory.Qualifications;
                                    EducationHistory.Instituition:=EnrollmentEducationHistory.Instituition;
                                    EducationHistory.Remarks:=EnrollmentEducationHistory.Remarks;
                                    EducationHistory."Aggregate Result/Award":=EnrollmentEducationHistory."Aggregate Result/Award";
                                EducationHistory.INSERT;
                            UNTIL EnrollmentEducationHistory.NEXT=0;
                        END;
                //update the status of the application
                    Enrollment."Registration No":=Rec."No.";
                    Enrollment.Status:=Enrollment.Status::Admitted;
                    Enrollment.MODIFY;
        
         */
        END;
        
        // Contuing Students
           /*Admissions.RESET;
           Admissions.SETRANGE(Admissions.Status,Admissions.Status::New);
           Admissions.SETRANGE(Admissions.Select,TRUE);
           Admissions.SETRANGE(Admissions."Continuing Student",TRUE);*/
           CurrPage.SETSELECTIONFILTER(Admissions);
           Admissions.SETRANGE(Admissions."Continuing Student",TRUE);
           IF Admissions.FIND('-') THEN BEGIN
           REPEAT
             BEGIN
               Admissions.TESTFIELD(Admissions."Contuing Student No");
               IF Cust.GET(Admissions."Contuing Student No") THEN BEGIN
                 NewAdminCode:=Cust."No.";
                //Cust.Name:=COPYSTR(Admissions.Surname + ' ' + Admissions."Other Names",1,30);
                Cust."Search Name":=UPPERCASE(COPYSTR(Admissions.Surname + ' ' + Admissions."Other Names",1,30));
                Cust.Address:=Admissions."Correspondence Address 1";
                Cust."Address 2":=COPYSTR(Admissions."Correspondence Address 2" + ',' +  Admissions."Correspondence Address 3",1,30);
                Cust."Phone No.":=Admissions."Telephone No. 1" + ',' + Admissions."Telephone No. 2";
                Cust."Telex No.":=Admissions."Fax No.";
                Cust."E-Mail":=Admissions."E-Mail";
                Cust.CBSLGender:=Admissions.Gender;
                Cust."Date Of Birth":=Admissions."Date Of Birth";
               // Cust."Date Registered":=TODAY;
                Cust."Customer Type":=Cust."Customer Type"::Student;
        //        Cust."Student Type":=FORMAT(Enrollment."Student Type");
                IF AppRec.GET(Rec."Application No.")  THEN BEGIN
                Cust."ID No.":= AppRec."ID Number";
                Cust."Global Dimension 1 Code":=AppRec.Campus;
                Cust."Payments By":=AppRec."Payments By";
                END;
               // Cust."KCAU No" :=NewAdminCode;
                Cust."Marital Status":=Admissions."Marital Status";
                Cust.Citizenship:=FORMAT(Rec.Nationality);
                //TODOCust.Religion:=FORMAT(Rec.Religion);
                 Cust."Application Method":=Cust."Application Method"::"Apply to Oldest";
                Cust."Customer Posting Group":=Rec."Student Posting Group";
                Cust.VALIDATE(Cust."Customer Posting Group");
                Cust.MODIFY;
        
                TableNo:=18;
                Custom_Log.Insert_Rec(TableNo,'No.='+Cust."No.",'MOD');
        
        
                //insert the course registration details
                    CourseRegistration.RESET;
                    CourseRegistration.INIT;
                       CourseRegistration."Reg. Transacton ID":='';
                       CourseRegistration.VALIDATE(CourseRegistration."Reg. Transacton ID");
                       CourseRegistration."Student No.":=NewAdminCode;
                       CourseRegistration.Programme:=Admissions."Degree Admitted To";
                       CourseRegistration.Semester:=Admissions."Semester Admitted To";
                       CourseRegistration.Stage:=Admissions."Degree Admitted To";
                       CourseRegistration."Student Type":=CourseRegistration."Student Type"::" ";
                       CourseRegistration."Registration Date":=TODAY;
                       //CourseRegistration."Settlement Type":=Admissions."Settlement Type";
                       //CourseRegistration.VALIDATE(CourseRegistration."Settlement Type");
                        CourseRegistration.VALIDATE(CourseRegistration.Programme);
                        CourseRegistration."User ID":=USERID;
                        IF AppRec.GET(Admissions."Application No.") THEN
                             CourseRegistration."Intake Code":=AppRec.Cohort;
        
                        CourseRegistration.INSERT;
                //Replicator
                TableNo:=39106364;
              //  Custom_Log.Insert_Rec(TableNo,'Reg. Transacton ID='+CourseRegistration."Reg. Transacton ID"+
              //  ',Student No.='+NewAdminCode+',Programme='+Admissions."Degree Admitted To",'MOD');
        
        
                    CourseRegistration.RESET;
                    CourseRegistration.SETRANGE(CourseRegistration."Student No.",Rec."Admission No.");
                    IF CourseRegistration.FIND('+') THEN BEGIN
                    CourseRegistration."Registration Date":=TODAY;
                    CourseRegistration.VALIDATE(CourseRegistration."Registration Date");
                    //CourseRegistration."Settlement Type":=Admissions."Settlement Type";
                    //CourseRegistration.VALIDATE(CourseRegistration."Settlement Type");
                    IF AppRec.GET(Admissions."Application No.") THEN
                      CourseRegistration."Intake Code":=AppRec.Cohort;
        
                    CourseRegistration.MODIFY;
        
                    END;
        
        
        
                //insert the details related to the next of kin of the student into the database
                    /*AdminKin.RESET;
                    AdminKin.SETRANGE(AdminKin."Admission No.","Admission No.");
                    IF AdminKin.FIND('-') THEN
                        BEGIN
                            REPEAT
                                StudentKin.RESET;
                                StudentKin.INIT;
                                    StudentKin."Student No":=NewAdminCode;
                                    StudentKin.Relationship:=AdminKin.Relationship;
                                    StudentKin.SurName:=AdminKin."Full Name";
                                    //StudentKin."Other Names":=EnrollmentNextofKin."Other Names";
                                    //StudentKin."ID No/Passport No":=EnrollmentNextofKin."ID No/Passport No";
                                    //StudentKin."Date Of Birth":=EnrollmentNextofKin."Date Of Birth";
                                    //StudentKin.Occupation:=EnrollmentNextofKin.Occupation;
                                    StudentKin."Office Tel No":=AdminKin."Telephone No. 1";
                                    StudentKin."Home Tel No":=AdminKin."Telephone No. 2";
                                    //StudentKin.Remarks:=EnrollmentNextofKin.Remarks;
                                StudentKin.INSERT;
                            UNTIL AdminKin.NEXT=0;
                        END;
        
                //insert the details in relation to the guardian/sponsor into the database in relation to the current student
                IF "Mother Alive Or Dead"="Mother Alive Or Dead"::Alive THEN
                        BEGIN
                         IF "Mother Full Name"<>'' THEN BEGIN
                          StudentGuardian.RESET;
                          StudentGuardian.INIT;
                          StudentGuardian."Student No.":=NewAdminCode;
                          StudentGuardian.Names:="Mother Full Name";
                          StudentGuardian.INSERT;
                          END;
                        END;
                IF "Father Alive Or Dead"="Father Alive Or Dead"::Alive THEN
                        BEGIN
                        IF "Father Full Name"<>'' THEN BEGIN
                          StudentGuardian.RESET;
                          StudentGuardian.INIT;
                          StudentGuardian."Student No.":=NewAdminCode;
                          StudentGuardian.Names:=Admissions."Father Full Name";
                          StudentGuardian.INSERT;
                          END;
                        END;
                IF "Guardian Full Name"<>'' THEN
                        BEGIN
                        IF "Guardian Full Name"<>'' THEN BEGIN
                          StudentGuardian.RESET;
                          StudentGuardian.INIT;
                          StudentGuardian."Student No.":=NewAdminCode;
                          StudentGuardian.Names:=Admissions."Guardian Full Name";
                          StudentGuardian.INSERT;
                          END;
                        END;*/
                      END;
        
                      END;
                        Admissions.Status:=Admissions.Status::Filled;
                        Admissions."Registration No":=NewAdminCode;
                        Admissions.MODIFY;
        
                      UNTIL Admissions.NEXT=0;
        
        
        END;

    end;
}

