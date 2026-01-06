

codeunit 51523051 "Card Registration"
{

    trigger OnRun()
    begin
        //MESSAGE(GetCardRegister('22/01529',TRUE,1,5,FALSE,FALSE,0,TRUE));
        //InsertImage
    end;

    var
        CardRegisterRec: Record "Card Register";
        NoofEntries: Integer;
        StartingEntry: Integer;
        EndingEntry: Integer;
        i: Integer;
        ExamCategoryRec: Record "Exam Category";
        CustomerRec: Record Customer;
        TempBlob: Codeunit "Temp Blob";
        PictureBase64Txt: Text;
        WebServiceMgt: Codeunit 9750;
        SharePointAPI: Text;
        SOAPRequest: Text;
        HTTPClient: Text;
        Stream: Text;

    procedure UpdateCardRegister(AccCategory: Option Student,Lecturer,Employee; AccNo: Code[20]; ModelId: Integer; Sync: Boolean; Syncu: Boolean; SearchAcc: Boolean; syncGateControl: Boolean; ElectionPeriod: Text; "Allow Voter": Boolean)
    begin
        //IF ModelId<>0 THEN BEGIN
        CardRegisterRec.RESET;
        //CardRegisterRec.SETRANGE("Account Category",AccCategory);
        CardRegisterRec.SETRANGE("Account Number", AccNo);
        IF CardRegisterRec.FINDFIRST THEN BEGIN

            IF SearchAcc = TRUE AND Sync = TRUE AND Syncu = TRUE THEN BEGIN
                CardRegisterRec.syncGateControl := TRUE;
                CardRegisterRec.SynU := FALSE;
                CardRegisterRec.SearchAcc := FALSE;
                CardRegisterRec.MODIFY;
                EXIT;
            END;
            CardRegisterRec."Moodle ID" := ModelId;
            CardRegisterRec.SearchAcc := SearchAcc;
            CardRegisterRec.Sync := Sync;
            CardRegisterRec.SynU := Syncu;
            CardRegisterRec.syncGateControl := syncGateControl;
            CardRegisterRec."Allow Voter" := "Allow Voter";
            CardRegisterRec.ElectionPeriod := ElectionPeriod;
            CardRegisterRec.MODIFY;
        END;
        // END;
    end;

    procedure GetCardRegister(AccNo: Code[20]; Sync: Boolean; pageNo: Integer; noofentriesperpage: Integer; SyncU: Boolean; SearchAcc: Boolean; AccountCategory: Option Student,Lecturer,Employee; syncGateControl: Boolean; "Allow Voter": Boolean) Result: Text
    begin
        IF pageNo = 0 THEN BEGIN
            IF noofentriesperpage <> 0 THEN BEGIN
                ERROR('If you specify No. of Entries per page, you must also specify Page Number');
            END;
        END;
        IF pageNo <> 0 THEN BEGIN
            IF noofentriesperpage = 0 THEN BEGIN
                ERROR('If you specify Page No, you must also specify number of Entries per page!');
            END;
        END;
        IF pageNo = 0 THEN BEGIN
            //ERROR('Provide Page No!');
            pageNo := 1;
        END;

        //Pagination===============================================================
        NoofEntries := 0;


        CardRegisterRec.RESET;

        IF AccNo <> '' THEN
            CardRegisterRec.SETRANGE("Account Number", AccNo);
        CardRegisterRec.SETRANGE("Account Category", AccountCategory);
        CardRegisterRec.SETRANGE(SearchAcc, SearchAcc);
        CardRegisterRec.SETRANGE(SynU, SyncU);
        CardRegisterRec.SETRANGE(Sync, Sync);
        CardRegisterRec.SETRANGE(syncGateControl, syncGateControl);
        CardRegisterRec.SETRANGE("Allow Voter", "Allow Voter");
        CardRegisterRec.SETASCENDING("Account Number", FALSE);
        IF CardRegisterRec.FINDSET THEN
            NoofEntries := CardRegisterRec.COUNT;

        StartingEntry := 0;
        EndingEntry := 0;
        StartingEntry := ((pageNo - 1) * noofentriesperpage) + 1;
        EndingEntry := (StartingEntry + noofentriesperpage - 1);
        //Pagination===============================================================End
        IF CardRegisterRec.FINDFIRST THEN BEGIN

            Result := '{"success":true,';
            Result += '"pageNo":' + FORMAT(pageNo) + ',';
            Result += '"maxEntriesinthispage":' + FORMAT(noofentriesperpage) + ',';
            Result += '"totalentries":' + FORMAT(NoofEntries) + ',';
            Result += '"Result":[';
            i := 0;
            REPEAT
                i += 1;
                IF (i >= StartingEntry) AND (i <= EndingEntry) THEN BEGIN

                    Result += '{"SN":"' + FORMAT(i) + '",';
                    Result += '"AccNo":"' + FORMAT(CardRegisterRec."Account Number") + '",';
                    Result += '"MoodleID":"' + FORMAT(CardRegisterRec."Moodle ID") + '",';
                    Result += '"AccName":"' + FORMAT(CardRegisterRec."Account Name") + '",';
                    Result += '"Email":"' + CardRegisterRec.Email + '",';
                    Result += '"AccJoinYear":"' + FORMAT(CardRegisterRec."Acc Join Year") + '",';
                    Result += '"AccCategory":"' + FORMAT(CardRegisterRec."Account Category") + '",';
                    Result += '"AccStatus":"' + FORMAT(CardRegisterRec."Account Status") + '",';
                    Result += '"AccSubCode":"' + FORMAT(CardRegisterRec."Account Sub code") + '",';
                    Result += '"AccSubName":"' + CardRegisterRec."Account sub Name" + '",';
                    Result += '"AllowFrom":"' + FORMAT(CardRegisterRec."Allow From") + '",';
                    Result += '"AllowTo":"' + FORMAT(CardRegisterRec."Allow To") + '",';
                    Result += '"TransDate":"' + FORMAT(CardRegisterRec."Trans Date") + '",';
                    Result += '"CardExpiryDate":"' + FORMAT(CardRegisterRec."Card Expiry Date") + '",';
                    Result += '"DateofBirth":"' + FORMAT(CardRegisterRec."Date of Birth") + '",';
                    Result += '"DepartmentCode":"' + CardRegisterRec."Department Code" + '",';
                    Result += '"DepartmentName":"' + FORMAT(CardRegisterRec."Department Name") + '",';
                    Result += '"Gender":"' + FORMAT(CardRegisterRec.Gender) + '",';

                    //convert to base 64
                    // TempBlob.INIT;
                    // CardRegisterRec.CALCFIELDS(Picture);
                    // TempBlob.Blob := CardRegisterRec.Picture;
                    // PictureBase64Txt := TempBlob.ToBase64String();

                    Result += '"Picture":"' + FORMAT(PictureBase64Txt) + '",';
                    Result += '"NationalID":"' + FORMAT(CardRegisterRec."National ID") + '",';
                    Result += '"Phone":"' + CardRegisterRec.Phone + '",';
                    Result += '"SearchAcc":"' + FORMAT(CardRegisterRec.SearchAcc) + '",';
                    Result += '"Sync":"' + FORMAT(CardRegisterRec.Sync) + '",';
                    Result += '"SyncU":"' + FORMAT(CardRegisterRec.SynU) + '",';
                    Result += '"syncGateControl":"' + FORMAT(CardRegisterRec.syncGateControl) + '"';
                    Result += '},';
                END;
            UNTIL CardRegisterRec.NEXT = 0;
            Result := COPYSTR(Result, 1, STRLEN(Result) - 1);
            Result += ']}';
        END ELSE BEGIN
            Result := '[{';
            Result += '"AccNo":"",';
            Result += '"MoodleID":"",';
            Result += '"AccName":"",';
            Result += '"Email":"",';
            Result += '"AccJoinYear":"",';
            Result += '"AccCategory":"",';
            Result += '"AccStatus":"",';
            Result += '"AccSubCode":"",';
            Result += '"AccSubName":"",';
            Result += '"AllowFrom":"",';
            Result += '"AllowTo":"",';
            Result += '"TransDate":"",';
            Result += '"CardExpiryDate":"",';
            Result += '"DateofBirth":"",';
            Result += '"DepartmentCode":"",';
            Result += '"DepartmentName":"",';
            Result += '"Gender":"",';
            Result += '"Picture":"",';
            Result += '"NationalID":"",';
            Result += '"Phone":"",';
            Result += '"SearchAcc":"",';
            Result += '"Sync":"",';
            Result += '"SyncU":"",';
            Result += '"syncGateControl":""';
            Result += '}]';
        END;
        //MESSAGE(Result);
    end;

    procedure PopulateCardRegister(var VarCustomer: Record 18)
    var
        CourseReg: Record "Course Registration";
        ProgrammeRec: Record Programme;
    begin
        WITH VarCustomer DO BEGIN
            CardRegisterRec.INIT;
            CardRegisterRec."Account Number" := "No.";
            CardRegisterRec."Account Name" := Name;
            CardRegisterRec.Email := "KCA Email";
            CardRegisterRec."Allow From" := "Allow Entrance From";
            CardRegisterRec."Allow To" := "Allow Entrance To";
            // IF "Date Registered"=0D THEN
            // CardRegisterRec."Trans Date":=TODAY
            //  ELSE
            CardRegisterRec."Trans Date" := "Date Registered";


            // CardRegisterRec.Gender := Gender;
            CardRegisterRec."Date of Birth" := "Date Of Birth";

            // CardRegisterRec."National ID" := "ID No";
            //  IF Status = StatusCurrent THEN
            CardRegisterRec."Account Status" := TRUE;
            //  ELSE
            // CardRegisterRec."Account Status":=FALSE;
            CardRegisterRec."Account Sub code" := "Global Dimension 2 Code";
            CardRegisterRec.Campus := "Global Dimension 1 Code";
            CardRegisterRec.Phone := COPYSTR("Phone No.", 1, 10);
            CardRegisterRec."Account Category" := CardRegisterRec."Account Category"::Student;
            //acc subs
            CourseReg.RESET;
            CourseReg.SETRANGE("Student No.", "No.");
            IF CourseReg.FINDFIRST THEN BEGIN
                CardRegisterRec."Account Sub code" := CourseReg.Programme;
                //programme
                ProgrammeRec.RESET;
                ProgrammeRec.SETRANGE(Code, CardRegisterRec."Account Sub code");
                IF ProgrammeRec.FINDFIRST THEN BEGIN
                    CardRegisterRec."Account sub Name" := ProgrammeRec.Description;
                    CardRegisterRec."Department Code" := ProgrammeRec."Exam Department";
                    //exam category
                    ExamCategoryRec.RESET;
                    ExamCategoryRec.SETRANGE(Code, ProgrammeRec."Exam Category");
                    IF ExamCategoryRec.FINDFIRST THEN BEGIN
                        IF CourseReg."Registration Date" <> 0D THEN
                            CardRegisterRec."Card Expiry Date" := CALCDATE(ExamCategoryRec."Programe Duration", CourseReg."Registration Date");
                    END;
                END;

            END;
            CardRegisterRec.Sync := TRUE;
            IF CardRegisterRec.INSERT THEN;
        END;
    end;

    procedure PopulateCardRegisterEmployee(var HREmployee: Record "HR Employee") OK: Boolean
    var
        CourseReg: Record "Course Registration";
        ProgrammeRec: Record Programme;
        DimensionValueRec: Record "Dimension Value";
    begin
        WITH HREmployee DO BEGIN
            CardRegisterRec.RESET;
            CardRegisterRec.SETRANGE("Account Number", HREmployee."No.");
            IF NOT CardRegisterRec.FINDFIRST THEN BEGIN
                CardRegisterRec.INIT;
                CardRegisterRec."Account Number" := "No.";
                CardRegisterRec."Account Name" := HREmployee.FullName;
                CardRegisterRec.Email := HREmployee."Company E-Mail";
                CardRegisterRec."Allow From" := "Date Of Join";
                IF HREmployee."Contract Type" = 'PERMANENT' THEN BEGIN
                    IF CardRegisterRec."Date of Birth" <> 0D THEN
                        CardRegisterRec."Allow To" := CALCDATE('60Y', "Date Of Birth");
                    CardRegisterRec."Card Expiry Date" := CardRegisterRec."Allow To";//HREmployee."Contract End Date";
                END
                ELSE BEGIN
                    CardRegisterRec."Allow To" := "Contract End Date";
                    CardRegisterRec."Card Expiry Date" := "Contract End Date";//HREmployee."Contract End Date";
                END;

                IF HREmployee."Date Of Join" <> 0D THEN BEGIN
                    // IF "Date Registered"=0D THEN
                    // CardRegisterRec."Trans Date":=TODAY
                    //  ELSE
                    CardRegisterRec."Trans Date" := "Date Of Join";
                    CardRegisterRec."Acc Join Year" := DATE2DMY("Date Of Join", 3);
                END;


                CardRegisterRec.Gender := Gender;
                CardRegisterRec."Date of Birth" := "Date Of Birth";

                CardRegisterRec."National ID" := "ID Number";
                //  IF Status = StatusCurrent THEN
                CardRegisterRec."Account Status" := TRUE;
                //  ELSE
                // CardRegisterRec."Account Status":=FALSE;

                CardRegisterRec.Phone := COPYSTR(HREmployee."Cellular Phone Number", 1, 10);
                IF Lecturer THEN
                    CardRegisterRec."Account Category" := CardRegisterRec."Account Category"::Lecturer
                ELSE
                    CardRegisterRec."Account Category" := CardRegisterRec."Account Category"::Employee;
                //acc subs
                CardRegisterRec."Account Sub code" := HREmployee.Position;
                //programme
                CardRegisterRec."Account sub Name" := HREmployee."Job Title";
                CardRegisterRec."Department Code" := HREmployee."Payroll Departments";
                //get departmenet name
                DimensionValueRec.RESET;
                DimensionValueRec.SETRANGE("Global Dimension No.", 3);
                DimensionValueRec.SETRANGE(Code, HREmployee."Payroll Departments");
                IF DimensionValueRec.FINDFIRST THEN
                    CardRegisterRec."Department Name" := DimensionValueRec.Name;
                CardRegisterRec.Sync := TRUE;
                IF CardRegisterRec.INSERT THEN
                    OK := TRUE;



            END ELSE BEGIN
                // CardRegisterRec.INIT;
                CardRegisterRec."Account Number" := "No.";
                CardRegisterRec."Account Name" := HREmployee.FullName;
                CardRegisterRec.Email := HREmployee."Company E-Mail";
                CardRegisterRec."Allow From" := "Date Of Join";
                IF HREmployee."Contract Type" = 'PERMANENT' THEN BEGIN
                    IF HREmployee."Date Of Join" <> 0D THEN
                        CardRegisterRec."Allow To" := CALCDATE('60Y', "Date Of Birth");
                    CardRegisterRec."Card Expiry Date" := CardRegisterRec."Allow To";//HREmployee."Contract End Date";
                END
                ELSE BEGIN
                    CardRegisterRec."Allow To" := "Contract End Date";
                    CardRegisterRec."Card Expiry Date" := "Contract End Date";//HREmployee."Contract End Date";

                END;

                IF HREmployee."Date Of Join" <> 0D THEN BEGIN
                    // IF "Date Registered"=0D THEN
                    // CardRegisterRec."Trans Date":=TODAY
                    //  ELSE
                    CardRegisterRec."Trans Date" := "Date Of Join";
                    CardRegisterRec."Acc Join Year" := DATE2DMY("Date Of Join", 3);
                END;


                CardRegisterRec.Gender := Gender;
                CardRegisterRec."Date of Birth" := "Date Of Birth";

                CardRegisterRec."National ID" := "ID Number";
                //  IF Status = StatusCurrent THEN
                CardRegisterRec."Account Status" := TRUE;
                //  ELSE
                // CardRegisterRec."Account Status":=FALSE;

                CardRegisterRec.Phone := COPYSTR(HREmployee."Cellular Phone Number", 1, 10);
                IF Lecturer THEN
                    CardRegisterRec."Account Category" := CardRegisterRec."Account Category"::Lecturer
                ELSE
                    CardRegisterRec."Account Category" := CardRegisterRec."Account Category"::Employee;
                //acc subs
                CardRegisterRec."Account Sub code" := HREmployee.Position;
                //programme
                CardRegisterRec."Account sub Name" := HREmployee."Job Title";
                CardRegisterRec."Department Code" := HREmployee."Payroll Departments";
                //get departmenet name
                DimensionValueRec.RESET;
                DimensionValueRec.SETRANGE("Global Dimension No.", 3);
                DimensionValueRec.SETRANGE(Code, HREmployee."Payroll Departments");
                IF DimensionValueRec.FINDFIRST THEN
                    CardRegisterRec."Department Name" := DimensionValueRec.Name;


                CardRegisterRec.Sync := TRUE;
                IF CardRegisterRec.MODIFY THEN
                    OK := TRUE;
            END;
        END;
    end;

    procedure InsertImage(AccNo: Code[20]; ImageBigText: Text) Modified: Boolean
    var
        oStream: OutStream;
    begin
        Modified := FALSE;
        CardRegisterRec.RESET;
        CardRegisterRec.SETRANGE("Account Number", AccNo);
        IF CardRegisterRec.FINDFIRST THEN BEGIN
            //CardRegisterRec.Picture.(ImageInstream,CardRegisterRec."Account Number"+' Image','JPEG');
            IF ImageBigText = '' THEN BEGIN
                CardRegisterRec.syncGateControl := FALSE;
                CardRegisterRec.Sync := FALSE;
                CardRegisterRec.MODIFY;
                EXIT;
            END;
            // TempBlob.INIT;//TODO
            // TempBlob.FromBase64String(ImageBigText);//TODO
            // CardRegisterRec.Picture := TempBlob.Blob;//TODO
            CardRegisterRec.syncGateControl := FALSE;
            CardRegisterRec.Sync := FALSE;

            IF CardRegisterRec.MODIFY THEN BEGIN

                CustomerRec.RESET;
                IF CustomerRec.GET(AccNo) THEN BEGIN
                    CardRegisterRec.CALCFIELDS(Picture);
                    // CustomerRec.Picture := CardRegisterRec.Picture;//todo
                    CustomerRec.MODIFY;
                    Modified := TRUE;

                END;

            END;
        END;
    end;

    procedure GetCardRegisterUpdates(AccNo: Code[10]; noofentriesperpage: Integer; PageNo: Integer; Sync: Boolean; SyncU: Boolean) Result: Text
    begin
        IF PageNo = 0 THEN BEGIN
            IF noofentriesperpage <> 0 THEN BEGIN
                ERROR('If you specify No. of Entries per page, you must also specify Page Number');
            END;
        END;
        IF PageNo <> 0 THEN BEGIN
            IF noofentriesperpage = 0 THEN BEGIN
                ERROR('If you specify Page No, you must also specify number of Entries per page!');
            END;
        END;
        IF PageNo = 0 THEN BEGIN
            //ERROR('Provide Page No!');
            PageNo := 1;
        END;

        //Pagination===============================================================
        NoofEntries := 0;


        CardRegisterRec.RESET;


        IF AccNo <> '' THEN
            CardRegisterRec.SETRANGE(SynU, SyncU);
        CardRegisterRec.SETRANGE(Sync, Sync);
        CardRegisterRec.SETASCENDING("Account Number", FALSE);
        IF CardRegisterRec.FINDSET THEN
            NoofEntries := CardRegisterRec.COUNT;

        StartingEntry := 0;
        EndingEntry := 0;
        StartingEntry := ((PageNo - 1) * noofentriesperpage) + 1;
        EndingEntry := (StartingEntry + noofentriesperpage - 1);
        //Pagination===============================================================End
        IF CardRegisterRec.FINDFIRST THEN BEGIN

            Result := '{"success":true,';
            Result += '"pageNo":' + FORMAT(PageNo) + ',';
            Result += '"maxEntriesinthispage":' + FORMAT(noofentriesperpage) + ',';
            Result += '"totalentries":' + FORMAT(NoofEntries) + ',';
            Result += '"Result":[';
            i := 0;
            REPEAT
                i += 1;
                IF (i >= StartingEntry) AND (i <= EndingEntry) THEN BEGIN

                    Result += '{"SN":"' + FORMAT(i) + '",';
                    Result += '"AccNo":"' + FORMAT(CardRegisterRec."Account Number") + '",';
                    Result += '"MoodleID":"' + FORMAT(CardRegisterRec."Moodle ID") + '",';
                    Result += '"AccName":"' + FORMAT(CardRegisterRec."Account Name") + '",';
                    Result += '"Email":"' + CardRegisterRec.Email + '",';
                    Result += '"AccJoinYear":"' + FORMAT(CardRegisterRec."Acc Join Year") + '",';
                    Result += '"AccCategory":"' + FORMAT(CardRegisterRec."Account Category") + '",';
                    Result += '"AccStatus":"' + FORMAT(CardRegisterRec."Account Status") + '",';
                    Result += '"AccSubCode":"' + FORMAT(CardRegisterRec."Account Sub code") + '",';
                    Result += '"AccSubName":"' + CardRegisterRec."Account sub Name" + '",';
                    Result += '"AllowFrom":"' + FORMAT(CardRegisterRec."Allow From") + '",';
                    Result += '"AllowTo":"' + FORMAT(CardRegisterRec."Allow To") + '",';
                    Result += '"TransDate":"' + FORMAT(CardRegisterRec."Trans Date") + '",';
                    Result += '"CardExpiryDate":"' + FORMAT(CardRegisterRec."Card Expiry Date") + '",';
                    Result += '"DateofBirth":"' + FORMAT(CardRegisterRec."Date of Birth") + '",';
                    Result += '"DepartmentCode":"' + CardRegisterRec."Department Code" + '",';
                    Result += '"DepartmentName":"' + FORMAT(CardRegisterRec."Department Name") + '",';
                    Result += '"Gender":"' + FORMAT(CardRegisterRec.Gender) + '",';

                    //convert to base 64
                    //TempBlob.INIT;
                    CardRegisterRec.CALCFIELDS(Picture);
                    // TempBlob.Blob := CardRegisterRec.Picture;
                    //PictureBase64Txt := TempBlob.ToBase64String();

                    Result += '"Picture":"' + FORMAT(PictureBase64Txt) + '",';
                    Result += '"NationalID":"' + FORMAT(CardRegisterRec."National ID") + '",';
                    Result += '"Phone":"' + CardRegisterRec.Phone + '",';
                    Result += '"SearchAcc":"' + FORMAT(CardRegisterRec.SearchAcc) + '",';
                    Result += '"Sync":"' + FORMAT(CardRegisterRec.Sync) + '",';
                    Result += '"SyncU":"' + FORMAT(CardRegisterRec.SynU) + '",';
                    Result += '"syncGateControl":"' + FORMAT(CardRegisterRec.syncGateControl) + '"';
                    Result += '},';
                END;
            UNTIL CardRegisterRec.NEXT = 0;
            Result := COPYSTR(Result, 1, STRLEN(Result) - 1);
            Result += ']}';
        END ELSE BEGIN
            Result := '[{';
            Result += '"AccNo":"",';
            Result += '"MoodleID":"",';
            Result += '"AccName":"",';
            Result += '"Email":"",';
            Result += '"AccJoinYear":"",';
            Result += '"AccCategory":"",';
            Result += '"AccStatus":"",';
            Result += '"AccSubCode":"",';
            Result += '"AccSubName":"",';
            Result += '"AllowFrom":"",';
            Result += '"AllowTo":"",';
            Result += '"TransDate":"",';
            Result += '"CardExpiryDate":"",';
            Result += '"DateofBirth":"",';
            Result += '"DepartmentCode":"",';
            Result += '"DepartmentName":"",';
            Result += '"Gender":"",';
            Result += '"Picture":"",';
            Result += '"NationalID":"",';
            Result += '"Phone":"",';
            Result += '"SearchAcc":"",';
            Result += '"Sync":"",';
            Result += '"SyncU":"",';
            Result += '"syncGateControl":""';
            Result += '}]';
        END;
        //MESSAGE(Result);
    end;

    local procedure SharePointConnect()
    begin
        // Define variables
        //WebServiceMgt := Codeunit.Web Service Management;
        /*//SharePointAPI := Codeunit.SharePointAPI;
        SOAPRequest := Codeunit.SOAPRequest;
        HTTPClient := Codeunit.HTTPClient;
        Stream := Codeunit.Stream;
        
        // Connect to SharePoint Online Web Service Endpoint
        WebServiceMgt.Init('SharePoint Online');
        SharePointAPI := WebServiceMgt.GetService('https://{yourdomain}.sharepoint.com/sites/{yoursitename}/_vti_bin/copy.asmx');
        
        // Authenticate with SharePoint Online
        SharePointAPI.SetAuthenticationType('NTLM');
        SharePointAPI.SetUser('{username}');
        SharePointAPI.SetPassword('{password}');
        
        // Create a new file in memory
        Stream.CREATEOUTSTREAM(OutStream);
        OutStream.WRITE('Hello, SharePoint!');
        
        // Save the file to SharePoint Online
        SOAPRequest.Init('CopyIntoItems');
        SOAPRequest.ADDPARAMETER('SourceUrl', '');
        SOAPRequest.ADDPARAMETER('DestinationUrls', '<DestinationUrl>https://{yourdomain}.sharepoint.com/sites/{yoursitename}/{yourfolder}/NewFile.txt</DestinationUrl>');
        SOAPRequest.ADDPARAMETER('Fields', '');
        SOAPRequest.ADDPARAMETER('Stream', Stream);
        SOAPRequest.ADDPARAMETER('PutOptions', 1);
        SOAPRequest.ADDPARAMETER('Result', '');
        
        HTTPClient.INIT('https://{yourdomain}.sharepoint.com/sites/{yoursitename}/_vti_bin/copy.asmx');
        HTTPClient.SETTIMEOUT(60000);
        
        SOAPRequest.SETENDPOINTURL(SharePointAPI.GetSoapEndpointURL());
        SOAPRequest.SETHEADER('SOAPAction', SharePointAPI.GetSoapAction('CopyIntoItems'));
        
        SOAPRequest.Execute(HTTPClient);
        
        MESSAGE('File saved to SharePoint Online!');*/ //JKN 15th March 2023

    end;
}

