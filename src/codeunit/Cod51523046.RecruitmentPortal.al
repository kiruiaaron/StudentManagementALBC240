codeunit 51523046 "Recruitment Portal"
{

    trigger OnRun()
    begin
    end;

    var
        NoSeriesManagement: Codeunit NoSeriesManagement;
        LineNo: Integer;

    // procedure ProcessJobApplication(JobApplicationJSON: BigText): Text
    // var
    //     JobApplicationArray: array [5] of JsonArray;
    //     JobApplicationObject: array [5] of JsonObject;
    //     JobApplicationArrayStr: array [5] of Text;
    //     JobApplicationJSONStr: array [5] of Text;
    //     str: Text;
    //     JobApplicationNo: Code[20];
    //     JobApplicationAlreadyExist: Boolean;
    // begin
    //     JobApplicationJSONStr[1]:=FORMAT(JobApplicationJSON);

    //     IF JobApplicationJSONStr[1] <> '' THEN BEGIN
    //       JobApplicationObject[1] := JobApplicationObject[1].Parse(FORMAT(JobApplicationJSONStr[1]));
    //       JobApplicationObject[2] := JobApplicationObject[2].Parse(FORMAT(JobApplicationJSONStr[1]));
    //       JobApplicationObject[3] := JobApplicationObject[3].Parse(FORMAT(JobApplicationJSONStr[1]));
    //       JobApplicationObject[4] := JobApplicationObject[4].Parse(FORMAT(JobApplicationJSONStr[1]));
    //     END;

    //     //Create Job Application
    //     CreateJobApplication(JobApplicationObject[1].SelectToken('jobapplication').ToString,JobApplicationNo,JobApplicationAlreadyExist);
    //     CLEAR(JobApplicationObject[1]);
    //     CLEAR(JobApplicationArrayStr[1]);


    //     //Create Qualifications
    //     IF ((JobApplicationNo<>'') AND (NOT JobApplicationAlreadyExist)) THEN BEGIN
    //       LineNo:=0;
    //       JobApplicationArrayStr[2] := JobApplicationObject[2].SelectToken('qualifications').ToString;
    //       JobApplicationArray[2] := JobApplicationArray[2].Parse(JobApplicationArrayStr[2]);
    //       FOREACH JobApplicationObject IN JobApplicationArray[2] DO BEGIN
    //         LineNo:=LineNo+1000;
    //         CreateQualifications(JobApplicationNo,
    //                              FORMAT(JobApplicationObject[2].GetValue('id')),
    //                              FORMAT(JobApplicationObject[2].GetValue('qualificationType')),
    //                              FORMAT(JobApplicationObject[2].GetValue('qualification')),
    //                              FORMAT(JobApplicationObject[2].GetValue('startDate')),
    //                              FORMAT(JobApplicationObject[2].GetValue('endDate')),
    //                              FORMAT(JobApplicationObject[2].GetValue('institutionName')),
    //                              FORMAT(JobApplicationObject[2].GetValue('grade')),
    //                              FORMAT(JobApplicationObject[2].GetValue('attachment')),

    //                              LineNo);
    //       END;
    //       CLEAR(JobApplicationObject[2]);
    //       CLEAR(JobApplicationArrayStr[2]);
    //     END;


    //     //Create Work Experiences
    //     IF ((JobApplicationNo<>'') AND (NOT JobApplicationAlreadyExist)) THEN BEGIN
    //       LineNo:=0;
    //       JobApplicationArrayStr[3] := JobApplicationObject[3].SelectToken('workexperiences').ToString;
    //       JobApplicationArray[3] := JobApplicationArray[3].Parse(JobApplicationArrayStr[3]);
    //       FOREACH JobApplicationObject IN JobApplicationArray[3] DO BEGIN
    //         LineNo:=LineNo+1000;
    //         CreateWorkExperience(JobApplicationNo,
    //                              FORMAT(JobApplicationObject[3].GetValue('employerName')),
    //                              FORMAT(JobApplicationObject[3].GetValue('jobTitle')),
    //                              FORMAT(JobApplicationObject[3].GetValue('startDate')),
    //                              FORMAT(JobApplicationObject[3].GetValue('endDate')),
    //                              FORMAT(JobApplicationObject[3].GetValue('roles')),
    //                              FORMAT(JobApplicationObject[3].GetValue('isCurrentEmployer')),
    //                              LineNo);
    //       END;
    //       CLEAR(JobApplicationObject[3]);
    //       CLEAR(JobApplicationArrayStr[3]);
    //     END;

    //     //Create Referees
    //     IF ((JobApplicationNo<>'') AND (NOT JobApplicationAlreadyExist)) THEN BEGIN
    //       LineNo:=0;
    //       JobApplicationArrayStr[4] := JobApplicationObject[4].SelectToken('referees').ToString;
    //       JobApplicationArray[4] := JobApplicationArray[4].Parse(JobApplicationArrayStr[4]);
    //       FOREACH JobApplicationObject IN JobApplicationArray[4] DO BEGIN
    //         LineNo:=LineNo+1000;
    //         CreateReferees(JobApplicationNo,
    //                        FORMAT(JobApplicationObject[4].GetValue('fullName')),
    //                        FORMAT(JobApplicationObject[4].GetValue('designation')),
    //                        FORMAT(JobApplicationObject[4].GetValue('employerName')),
    //                        FORMAT(JobApplicationObject[4].GetValue('postalAddress')),
    //                        FORMAT(JobApplicationObject[4].GetValue('phoneNumber')),
    //                        FORMAT(JobApplicationObject[4].GetValue('emailAddress')),
    //                        LineNo);
    //       END;
    //       CLEAR(JobApplicationObject[4]);
    //       CLEAR(JobApplicationArrayStr[4]);
    //       END;
    //     EXIT('Job Application Successful');
    // end;

    procedure ProcessJobApplication(JobApplicationJSON: BigText): Text
    var
        JobApplicationArray: array [5] of JsonArray;
        JobApplicationObject: array [5] of JsonObject;
        JobApplicationArrayStr: array [5] of Text;
        JobApplicationJSONStr: array [5] of Text;
        str: Text;
        JobApplicationNo: Code[20];
        JobApplicationAlreadyExist: Boolean;
        TempToken: JsonToken;
    begin
        JobApplicationJSONStr[1]:=FORMAT(JobApplicationJSON);

        IF JobApplicationJSONStr[1] <> '' THEN BEGIN
          TempToken.ReadFrom(JobApplicationJSONStr[1]);
          JobApplicationObject[1] := TempToken.AsObject();
          JobApplicationObject[2] := TempToken.AsObject();
          JobApplicationObject[3] := TempToken.AsObject();
          JobApplicationObject[4] := TempToken.AsObject();
        END;

        //Create Job Application
        //todo  CreateJobApplication(
        // JobApplicationObject[1].SelectToken('jobapplication').ToString,
        // JobApplicationNo,
        // JobApplicationAlreadyExist
        // );  
        CLEAR(JobApplicationObject[1]);
        CLEAR(JobApplicationArrayStr[1]);

    End;
        //Create Qualifications
        //todo IF ((JobApplicationNo<>'') AND (NOT JobApplicationAlreadyExist)) THEN BEGIN
        //   LineNo:=0;
        //   JobApplicationArrayStr[2] := JobApplicationObject[2].SelectToken('qualifications').ToString;
        //   JobApplicationArray[2] := JobApplicationArray[2].Parse(JobApplicationArrayStr[2]);
        //   FOREACH JobApplicationObject IN JobApplicationArray[2] DO BEGIN
        //     LineNo:=LineNo+1000;
        //     CreateQualifications(JobApplicationNo,
        //                          FORMAT(JobApplicationObject[2].GetValue('id')),
        //                          FORMAT(JobApplicationObject[2].GetValue('qualificationType')),
        //                          FORMAT(JobApplicationObject[2].GetValue('qualification')),
        //                          FORMAT(JobApplicationObject[2].GetValue('startDate')),
        //                          FORMAT(JobApplicationObject[2].GetValue('endDate')),
        //                          FORMAT(JobApplicationObject[2].GetValue('institutionName')),
        //                          FORMAT(JobApplicationObject[2].GetValue('grade')),
        //                          FORMAT(JobApplicationObject[2].GetValue('attachment')),

        //                          LineNo);
        //   END;
        //   CLEAR(JobApplicationObject[2]);
        //   CLEAR(JobApplicationArrayStr[2]);
        // END;


        //Create Work Experiences
        //TODO IF ((JobApplicationNo<>'') AND (NOT JobApplicationAlreadyExist)) THEN BEGIN
        //   LineNo:=0;
        //   JobApplicationArrayStr[3] := JobApplicationObject[3].SelectToken('workexperiences').ToString;
        //   JobApplicationArray[3] := JobApplicationArray[3].Parse(JobApplicationArrayStr[3]);
        //   FOREACH JobApplicationObject IN JobApplicationArray[3] DO BEGIN
        //     LineNo:=LineNo+1000;
        //     CreateWorkExperience(JobApplicationNo,
        //                          FORMAT(JobApplicationObject[3].GetValue('employerName')),
        //                          FORMAT(JobApplicationObject[3].GetValue('jobTitle')),
        //                          FORMAT(JobApplicationObject[3].GetValue('startDate')),
        //                          FORMAT(JobApplicationObject[3].GetValue('endDate')),
        //                          FORMAT(JobApplicationObject[3].GetValue('roles')),
        //                          FORMAT(JobApplicationObject[3].GetValue('isCurrentEmployer')),
        //                          LineNo);
        //   END;
        //   CLEAR(JobApplicationObject[3]);
        //   CLEAR(JobApplicationArrayStr[3]);
        // END;

        //Create Referees
    // TODO    IF ((JobApplicationNo<>'') AND (NOT JobApplicationAlreadyExist)) THEN BEGIN
    //       LineNo:=0;
    //       JobApplicationArrayStr[4] := JobApplicationObject[4].SelectToken('referees').ToString;
    //       JobApplicationArray[4] := JobApplicationArray[4].Parse(JobApplicationArrayStr[4]);
    //       FOREACH JobApplicationObject IN JobApplicationArray[4] DO BEGIN
    //         LineNo:=LineNo+1000;
    //         CreateReferees(JobApplicationNo,
    //                        FORMAT(JobApplicationObject[4].GetValue('fullName')),
    //                        FORMAT(JobApplicationObject[4].GetValue('designation')),
    //                        FORMAT(JobApplicationObject[4].GetValue('employerName')),
    //                        FORMAT(JobApplicationObject[4].GetValue('postalAddress')),
    //                        FORMAT(JobApplicationObject[4].GetValue('phoneNumber')),
    //                        FORMAT(JobApplicationObject[4].GetValue('emailAddress')),
    //                        LineNo);
    //       END;
    //       CLEAR(JobApplicationObject[4]);
    //       CLEAR(JobApplicationArrayStr[4]);
    //       END;
    //     EXIT('Job Application Successful');
    // end;

    local procedure CreateJobApplication(JobApplicationStr: Text;var JobApplicationNo: Code[20];var JobApplicationAlreadyExist: Boolean)
    var
        HRJobApplication: Record "HR Job Applications";
        HumanResourcesSetup: Record "Human Resources Setup";
        JobApplicationObject:  JsonObject;
       //todo TempBlob: Record "99008535";
    begin
        HumanResourcesSetup.GET;
        HumanResourcesSetup.TESTFIELD(HumanResourcesSetup."Job Application Nos");
        JobApplicationNo:=NoSeriesManagement.GetNextNo(HumanResourcesSetup."Job Application Nos",TODAY,TRUE);
       //todo JobApplicationObject := JobApplicationObject.Parse(FORMAT(JobApplicationStr));
      //todo  JobApplicationAlreadyExist:=IsJobApplicationAlreadyExist(JobApplicationObject.SelectToken('idNumber').ToString,JobApplicationObject.SelectToken('jobId').ToString);

        HRJobApplication.INIT;
        HRJobApplication."Application No":=JobApplicationNo;
        HRJobApplication."Applicant No.":=JobApplicationNo;
        //TODO HRJobApplication.VALIDATE("Job Advert No.",JobApplicationObject.SelectToken('jobId').ToString);
        //TODO HRJobApplication."First Name":=JobApplicationObject.SelectToken('firstName').ToString;
        //TODO HRJobApplication."Middle Name":=JobApplicationObject.SelectToken('middleName').ToString;
        //TODO HRJobApplication."Last Name":=JobApplicationObject.SelectToken('lastName').ToString;
        //TODO HRJobApplication.Initials:=JobApplicationObject.SelectToken('initials').ToString;
        //TODO EVALUATE(HRJobApplication.Gender,JobApplicationObject.SelectToken('gender').ToString);
        //TODO EVALUATE(HRJobApplication."Date Of Birth",JobApplicationObject.SelectToken('dob').ToString);
        //TODO HRJobApplication."ID Number":=JobApplicationObject.SelectToken('idNumber').ToString;
        //TODO HRJobApplication."Cell Phone Number":=JobApplicationObject.SelectToken('cellPhoneNumber').ToString;
        //TODO HRJobApplication."Home Phone Number":=JobApplicationObject.SelectToken('homePhoneNumber').ToString;
        //TODO HRJobApplication."Work Phone Number":=JobApplicationObject.SelectToken('workPhoneNumber').ToString;
        //TODO HRJobApplication."Post Code":=JobApplicationObject.SelectToken('postCode').ToString;
        //TODO HRJobApplication."Postal Address":=JobApplicationObject.SelectToken('postalAddress').ToString;
        //TODO HRJobApplication.City:=JobApplicationObject.SelectToken('city').ToString;
        //TODO HRJobApplication."E-Mail":=JobApplicationObject.SelectToken('emailAdddress').ToString;
        //TODO EVALUATE(HRJobApplication."Marital Status",JobApplicationObject.SelectToken('maritalStatus').ToString);
        //TODO HRJobApplication.Citizenship:=JobApplicationObject.SelectToken('citizenship').ToString;
        //TODO EVALUATE(HRJobApplication."Ethnic Origin",JobApplicationObject.SelectToken('ethnicRegion').ToString);
        //TODO HRJobApplication.County:=JobApplicationObject.SelectToken('county').ToString;
        //TODO HRJobApplication."Passport Number":=JobApplicationObject.SelectToken('passportNumber').ToString;
        //TODO HRJobApplication."Driving Licence":=JobApplicationObject.SelectToken('drivingLicenseNumber').ToString;
        //TODO HRJobApplication."PIN Number":=JobApplicationObject.SelectToken('pinNumber').ToString;
        //TODO HRJobApplication.Region:=JobApplicationObject.SelectToken('region').ToString;
        //TODO HRJobApplication."Disability Code":=JobApplicationObject.SelectToken('ethnicCode').ToString;
        //TODO HRJobApplication."PIN Number":=JobApplicationObject.SelectToken('pinNumber').ToString;
        //TODO EVALUATE(HRJobApplication.Disabled,JobApplicationObject.SelectToken('disabled').ToString);
        //TODO EVALUATE(HRJobApplication."Ethnic Code",JobApplicationObject.SelectToken('disabilityCode').ToString);
        //TODO HRJobApplication."Disabling Details":=JobApplicationObject.SelectToken('disabilityDetails').ToString;
        //TODO EVALUATE(HRJobApplication."Current Salary",JobApplicationObject.SelectToken('currentSalary').ToString);
        //TODO EVALUATE(HRJobApplication."Expected Salary",JobApplicationObject.SelectToken('expectedSalary').ToString);
        //TODO HRJobApplication."Date Applied":=TODAY;
        //TODO CLEAR(TempBlob);
        //TODO TempBlob.FromBase64String(JobApplicationObject.SelectToken('cv').ToString);
        //TODO HRJobApplication."Attachment 1" := TempBlob.Blob;
        //TODO CLEAR(TempBlob);
        //TODO TempBlob.FromBase64String(JobApplicationObject.SelectToken('coverLetter').ToString);
        //TODO HRJobApplication."Attachment 2" := TempBlob.Blob;
        //TODO CLEAR(TempBlob);
        //TODO TempBlob.FromBase64String(JobApplicationObject.SelectToken('nationalId').ToString);
        //TODO HRJobApplication."Attachment 3" := TempBlob.Blob;
        //TODO CLEAR(TempBlob);
        //TODO TempBlob.FromBase64String(JobApplicationObject.SelectToken('kraPIN').ToString);
        //TODO HRJobApplication."Attachment 4" := TempBlob.Blob;

        HRJobApplication.Status:=HRJobApplication.Status::Submitted;
        IF NOT JobApplicationAlreadyExist THEN HRJobApplication.INSERT;
    end;

    local procedure CreateQualifications(JobApplicationNo: Code[20];QualificationCode: Code[20];QualificationType: Text;Description: Text[50];StartDate: Text[20];EndDate: Text[20];employerName: Text[50];Grade: Code[20];AttachmentBase64Str: Text;LineNo: Integer)
    var
        JobApplicationQualification: Record "Job Application Qualification";
        //TODO TempBlob2: Record "99008535";
    begin
        JobApplicationQualification.INIT;
        JobApplicationQualification."Application No.":=JobApplicationNo;
        EVALUATE(JobApplicationQualification."Qualification Type",QualificationType);
        JobApplicationQualification."Qualification Code":=QualificationCode;
        JobApplicationQualification."Line No.":=LineNo;
        EVALUATE(JobApplicationQualification."From Date",StartDate);
        EVALUATE(JobApplicationQualification."To Date",EndDate);
        JobApplicationQualification.Type:=JobApplicationQualification.Type::External;
        JobApplicationQualification.Description:=Description;
        JobApplicationQualification.Qualification:=Description;
        JobApplicationQualification."Institution/Company":=employerName;
        JobApplicationQualification.Cost:=0;
        JobApplicationQualification."Course Grade":=Grade;
        JobApplicationQualification."Employee Status":=JobApplicationQualification."Employee Status"::Active;
        JobApplicationQualification.Comment:=FALSE;
        JobApplicationQualification."Expiration Date":=TODAY;
        JobApplicationQualification."Score ID":=0;
       //TODO CLEAR(TempBlob2);
       //TODO TempBlob2.FromBase64String(AttachmentBase64Str);
       //TODO JobApplicationQualification.Attachment := TempBlob2.Blob;
        JobApplicationQualification.INSERT;
    end;

    local procedure CreateWorkExperience(JobApplicationNo: Code[20];EmployerName: Text[50];JobTitle: Text[50];StartDate: Text[20];EndDate: Text[20];Roles: Text[250];IsCurrentEmployer: Text;LineNo: Integer)
    var
        JobApplicationExperience: Record "Job Application Experience";
    begin
        JobApplicationExperience.INIT;
        JobApplicationExperience."Application No.":=JobApplicationNo;
        JobApplicationExperience."Position Code":=FORMAT(LineNo);
        JobApplicationExperience."Line No.":=LineNo;
        EVALUATE(JobApplicationExperience."From Date",StartDate);
        EVALUATE(JobApplicationExperience."To Date",EndDate);
        JobApplicationExperience.Position:=JobTitle;
        JobApplicationExperience.Responsibility:=Roles;
        JobApplicationExperience."Institution/Company":=EmployerName;
        JobApplicationExperience."Experience No":=0;
        JobApplicationExperience.Salary:=0;
        EVALUATE(JobApplicationExperience."Is Current Employer",IsCurrentEmployer);
        JobApplicationExperience.INSERT;
    end;

    local procedure CreateReferees(JobApplicationNo: Code[20];FullName: Text[50];Designation: Text[50];EmployerName: Text[50];PhysicalAddress: Text[50];PhoneNumber: Text[20];EmailAddress: Text[50];LineNo: Integer)
    var
        JobApplicationReferee: Record "Job Application Referees";
    begin
        JobApplicationReferee.INIT;
        JobApplicationReferee.No:=JobApplicationNo;
        JobApplicationReferee."Line No.":=LineNo;
        JobApplicationReferee.Names:=FullName;
        JobApplicationReferee.Designation:=Designation;
        JobApplicationReferee.Company:=EmployerName;
        JobApplicationReferee.Address:=PhysicalAddress;
        JobApplicationReferee."Telephone No":=PhoneNumber;
        JobApplicationReferee."E-Mail":=EmailAddress;
        JobApplicationReferee.INSERT;
    end;

    procedure DownloadAllAttachments(HRJobApplication: Record "HR Job Applications")
    var
        IStream: InStream;
        FileName: array [10] of Text[50];
        JobApplicationQualification: Record "Job Application Qualification";
        Text000: Label 'Download CV';
        Text001: Label 'Download Qualification';
        Text002: Label 'Download Cover Letter';
        Text003: Label 'Download National ID';
        Text004: Label 'Download KRA PIN';
    begin
        WITH HRJobApplication DO BEGIN
          CLEAR(FileName[1]);
          FileName[1]:="Application No"+'-CV.pdf';

          CALCFIELDS("Attachment 1");
          IF NOT "Attachment 1".HASVALUE THEN
            EXIT;
          "Attachment 1".CREATEINSTREAM(IStream);
          DOWNLOADFROMSTREAM(IStream,Text000,'','',FileName[1]);

          CLEAR(FileName[3]);
          FileName[3]:="Application No"+'-CoverLetter.pdf';

          CALCFIELDS("Attachment 2");
          IF NOT "Attachment 2".HASVALUE THEN
            EXIT;
          "Attachment 2".CREATEINSTREAM(IStream);
          DOWNLOADFROMSTREAM(IStream,Text002,'','',FileName[3]);

          CLEAR(FileName[4]);
          FileName[4]:="Application No"+'-NationalID.pdf';

          CALCFIELDS("Attachment 3");
          IF NOT "Attachment 3".HASVALUE THEN
            EXIT;
          "Attachment 3".CREATEINSTREAM(IStream);
          DOWNLOADFROMSTREAM(IStream,Text003,'','',FileName[4]);

          CLEAR(FileName[5]);
          FileName[5]:="Application No"+'-KRAPIN.pdf';

          CALCFIELDS("Attachment 4");
          IF NOT "Attachment 4".HASVALUE THEN
            EXIT;
          "Attachment 4".CREATEINSTREAM(IStream);
          DOWNLOADFROMSTREAM(IStream,Text004,'','',FileName[5]);

          JobApplicationQualification.RESET;
          JobApplicationQualification.SETRANGE("Application No.","Application No");
          IF JobApplicationQualification.FINDSET THEN BEGIN
            REPEAT
              CLEAR(FileName[2]);
              FileName[2]:=JobApplicationQualification."Application No."+FORMAT(JobApplicationQualification."Line No.")+'-Qualification.pdf';

            //TODO  JobApplicationQualification.CALCFIELDS(Attachment);
           //TODO   IF NOT JobApplicationQualification.Attachment.HASVALUE THEN
             //   EXIT;
          //TODO    JobApplicationQualification.Attachment.CREATEINSTREAM(IStream);
              DOWNLOADFROMSTREAM(IStream,Text001,'','',FileName[2]);
            UNTIL JobApplicationQualification.NEXT=0;
          END;
        END;
    end;

    local procedure IsJobApplicationAlreadyExist(IdNumber: Code[20];JobId: Code[20]): Boolean
    var
        HRJobApplication: Record "HR Job Applications";
    begin
        HRJobApplication.RESET;
        HRJobApplication.SETRANGE("ID Number",IdNumber);
        HRJobApplication.SETRANGE("Job Advert No.",JobId);
        EXIT(HRJobApplication.FINDFIRST);
    end;
}

