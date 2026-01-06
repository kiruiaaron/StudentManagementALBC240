codeunit 51523045 Recruitment
{

    trigger OnRun()
    begin
    end;

    procedure FnSuggestapplicants(CandidateSelectionHeader: Record "Candidate Selection Header")
    var
        JobApplications: Record "HR Job Applications";
        CandidateShortlistMatrix: Record "Candidate Shortlist Matrix";
    begin
        JobApplications.RESET;
        JobApplications.SETRANGE("Employee Requisition No",CandidateSelectionHeader."Vacancy ID");
        IF JobApplications.FINDSET THEN BEGIN
          REPEAT
            CandidateShortlistMatrix.INIT;
            CandidateShortlistMatrix."Document Type":=CandidateSelectionHeader."Document Type";
            CandidateShortlistMatrix."Document No":=CandidateSelectionHeader."Document No.";
            CandidateShortlistMatrix."Vacancy ID":=CandidateSelectionHeader."Vacancy ID";
            CandidateShortlistMatrix."Application No.":=JobApplications."Application No";
            CandidateShortlistMatrix."Candidate No":=JobApplications."Application No";
            CandidateShortlistMatrix."First Name":=JobApplications."First Name";
            CandidateShortlistMatrix."Middle Name":=JobApplications."Middle Name";
            CandidateShortlistMatrix."Last Name":=JobApplications."Last Name";
            CandidateShortlistMatrix."Phone No.":=JobApplications."Cell Phone Number";
            CandidateShortlistMatrix."Mobile Phone No.":=JobApplications."Cell Phone Number";
            CandidateShortlistMatrix.Email:=JobApplications."E-Mail";
            CandidateShortlistMatrix."Birth Date":=JobApplications."Date Of Birth";
            //CandidateShortlistMatrix."Management Experience (Years)":=JobApplications."Management Experience (Years)";
            //CandidateShortlistMatrix."Work Experience (Years)":=JobApplications."Work Experience (Years)";
            CandidateShortlistMatrix.Gender:=JobApplications.Gender;
            //CandidateShortlistMatrix."Passport No.":=JobApplications."Passport No.";
            CandidateShortlistMatrix."Tax Registration No.":=JobApplications."PIN Number";
            EVALUATE(CandidateShortlistMatrix."ID Number",JobApplications."ID Number");
            CandidateShortlistMatrix."Marital Status":=JobApplications."Marital Status";
            CandidateShortlistMatrix."Ethnic Group":=FORMAT(JobApplications."Ethnic Origin");
            //CandidateShortlistMatrix.Religion:=JobApplications.Religion;
           // CandidateShortlistMatrix.Disabled:=FORMAT(JobApplications.Disabled);
            CandidateShortlistMatrix."Disability Code":=FORMAT(JobApplications."Disability Grade");
            CandidateShortlistMatrix."Disability Description":=JobApplications."Disabling Details";
            //CandidateShortlistMatrix."Disability Certificate No":=JobApplications."Disability Certificate No";
            //CandidateShortlistMatrix."Specialization Area":=JobApplications."Specialization Area";
            CandidateShortlistMatrix.Nationality:=JobApplications.Citizenship;
            //CandidateShortlistMatrix."Qualification Name":=JobApplications."Qualification Name";
            //CandidateShortlistMatrix."Highest Academic Qualification":=JobApplications."Highest Academic Qualification";
            CandidateShortlistMatrix.INSERT(TRUE);
            UNTIL JobApplications.NEXT=0;
          MESSAGE('Successful');
          END;
    end;

    procedure CreateInterviewInvitation(SelectionHeader: Record "Candidate Selection Header")
    var
        CandidateSelection: Record "Candidate Selection Header";
        CandidateShortlistMatrix: Record "Candidate Shortlist Matrix";
        ShortlistMatrix: Record "Candidate Interview Line";
        DocumentNo: Code[30];
        NoSeriesMgt: Codeunit NoSeriesManagement;
        HRSetup: Record "Human Resources Setup";
    begin
        SelectionHeader.RESET;
        SelectionHeader.SETRANGE("Document No.",SelectionHeader."Document No.");
        SelectionHeader.SETRANGE(Posted,FALSE);
        IF SelectionHeader.FINDSET THEN
        CandidateSelection.INIT;
        CandidateSelection."Document Type":=CandidateSelection."Document Type"::"Interview Invitation";
        HRSetup.GET;
        HRSetup.TESTFIELD("Interview Invitation Nos.");
        NoSeriesMgt.InitSeries(HRSetup."Interview Invitation Nos.",HRSetup."Interview Invitation Nos.",0D,DocumentNo,HRSetup."Interview Invitation Nos.");
        CandidateSelection."Document No.":=DocumentNo;
        CandidateSelection."Document Type":=CandidateSelection."Document Type"::"Interview Invitation";
        CandidateSelection.Description:=SelectionHeader.Description;
        CandidateSelection."Vacancy ID":=SelectionHeader."Vacancy ID";
        //CandidateSelection.
        CandidateSelection."Created By":=USERID;
        CandidateSelection."Document Date":=TODAY;
        CandidateSelection."Source Type":=CandidateSelection."Document Type"::"Interview Invitation";
        CandidateSelection."Source Document No.":=SelectionHeader."Document No.";
        CandidateSelection."Commitee ID":=SelectionHeader."Commitee ID";
        CandidateSelection."Selection Committee Chair":=SelectionHeader."Selection Committee Chair";
        CandidateSelection."Position ID":=SelectionHeader."Position ID";
        CandidateSelection."Job Title":=SelectionHeader."Job Title";
        CandidateSelection."No. of openings":=SelectionHeader."No. of openings";
        CandidateSelection.Campus:=SelectionHeader.Campus;
        CandidateSelection.Department:=SelectionHeader.Department;
        CandidateSelection.Region:=SelectionHeader.Region;
        CandidateSelection."Seniority Level":=SelectionHeader."Seniority Level";
        CandidateSelection."Default Terms of Service Code":=SelectionHeader."Default Terms of Service Code";
        CandidateSelection."Employee Type":=SelectionHeader."Employee Type";
        CandidateSelection."Application Closing Date":=SelectionHeader."Application Closing Date";
        CandidateSelection."Application Closing Time":=SelectionHeader."Application Closing Time";
        CandidateSelection."Created On":=CURRENTDATETIME;
        IF CandidateSelection.INSERT=TRUE THEN BEGIN
        CandidateShortlistMatrix.RESET;
        CandidateShortlistMatrix.SETRANGE("Document No",SelectionHeader."Document No.");
        CandidateShortlistMatrix.SETRANGE("Shortlisting Outcome",CandidateShortlistMatrix."Shortlisting Outcome"::"Not Recommended");
        IF CandidateShortlistMatrix.FINDSET THEN BEGIN
          REPEAT
            ShortlistMatrix.INIT;
            //ShortlistMatrix.TRANSFERFIELDS(CandidateShortlistMatrix);
            ShortlistMatrix."Document Type":=ShortlistMatrix."Document Type"::"Interview Invitation";
            ShortlistMatrix."Document No.":=CandidateSelection."Document No.";
            ShortlistMatrix."Vacancy ID":=CandidateShortlistMatrix."Vacancy ID";
            ShortlistMatrix."Application No.":=CandidateShortlistMatrix."Application No.";
            ShortlistMatrix."Candidate No.":=CandidateShortlistMatrix."Candidate No";
            ShortlistMatrix."First Name":=CandidateShortlistMatrix."First Name";
            ShortlistMatrix."Middle Name":=CandidateShortlistMatrix."Middle Name";
            ShortlistMatrix."Last Name":=CandidateShortlistMatrix."Last Name";
            ShortlistMatrix."Phone No.":=CandidateShortlistMatrix."Phone No.";
            ShortlistMatrix."Mobile Phone No.":=CandidateShortlistMatrix."Mobile Phone No.";
            ShortlistMatrix.Email:=CandidateShortlistMatrix.Email;
            ShortlistMatrix."Birth Date":=CandidateShortlistMatrix."Birth Date";
            ShortlistMatrix."Management Experience Yrs":=CandidateShortlistMatrix."Management Experience (Years)";
            ShortlistMatrix."General Work Experience Yrs":=CandidateShortlistMatrix."Work Experience (Years)";
            ShortlistMatrix.Gender:=CandidateShortlistMatrix.Gender;
            ShortlistMatrix."Passport No.":=CandidateShortlistMatrix."Passport No.";
            ShortlistMatrix."Tax Registration(PIN)":=CandidateShortlistMatrix."Tax Registration No.";
            ShortlistMatrix."ID Number":=CandidateShortlistMatrix."ID Number";
            ShortlistMatrix."Marital Status":=CandidateShortlistMatrix."Marital Status";
            ShortlistMatrix."Ethnic Group":=CandidateShortlistMatrix."Ethnic Group";
            ShortlistMatrix.Religion:=CandidateShortlistMatrix.Religion;
            ShortlistMatrix.Disabled:=CandidateShortlistMatrix.Disabled;
            ShortlistMatrix."Disability Code":=CandidateShortlistMatrix."Disability Code";
            ShortlistMatrix."Disability Description":=CandidateShortlistMatrix."Disability Description";
            ShortlistMatrix."Disability Cert No.":=CandidateShortlistMatrix."Disability Certificate No";
            ShortlistMatrix."Specialization Area":=CandidateShortlistMatrix."Specialization Area";
            ShortlistMatrix."Candidate Shortlist Voucher":=SelectionHeader."Document No.";
            ShortlistMatrix.Nationality:=CandidateShortlistMatrix.Nationality;
            ShortlistMatrix."Academic Qualification Name":=CandidateShortlistMatrix."Qualification Name";
            ShortlistMatrix."Highest Academic Qualification":=CandidateShortlistMatrix."Highest Academic Qualification";
            //ShortlistMatrix."Document No.":=DocumentNo;
            //ShortlistMatrix."Document Type":=ShortlistMatrix."Document Type"::"Candidate Shortlisting";
            ShortlistMatrix.INSERT(TRUE);
          UNTIL CandidateShortlistMatrix.NEXT=0;
        END;
        /*CandidateSelectionCommittee.RESET;
        CandidateSelectionCommittee.SETRANGE("Document No.",SelectionHeader."Document No.");
        IF CandidateSelectionCommittee.FINDSET THEN BEGIN
          REPEAT
            CandidateSelectionCommittee2.INIT;
            CandidateSelectionCommittee2."Document No.":=CandidateSelection."Document No.";
            CandidateSelectionCommittee2."Document Type":=CandidateSelectionCommittee2."Document Type"::"Formal Interview Invitation";
            CandidateSelectionCommittee2."Appointed Committee ID":=CandidateSelectionCommittee."Appointed Committee ID";
            CandidateSelectionCommittee2."Member No.":=CandidateSelectionCommittee."Member No.";
            CandidateSelectionCommittee2.Role:=CandidateSelectionCommittee.Role;
            CandidateSelectionCommittee2.Name:=CandidateSelectionCommittee.Name;
            CandidateSelectionCommittee2.Email:=CandidateSelectionCommittee.Email;
            CandidateSelectionCommittee2."Phone No.":=CandidateSelectionCommittee."Phone No.";
            CandidateSelectionCommittee2.Designation:=CandidateSelectionCommittee.Designation;
            CandidateSelectionCommittee2."Staff No.":=CandidateSelectionCommittee."Staff No.";
            CandidateSelectionCommittee2.INSERT:=TRUE;
            UNTIL CandidateSelectionCommittee.NEXT=0;
          END;*/
        SelectionHeader.Posted:=TRUE;
        SelectionHeader.MODIFY(TRUE);
        
        END;

    end;

    procedure GetShortlistedCandiates(CandidateSelectionHeader: Record "Candidate Selection Header")
    var
        InterviewLine: Record "Candidate Shortlist Matrix";
        JobApplications: Record "HR Job Applications";
        LineNo: Integer;
        TXT001: Label 'Job Applicants succesfully suggested for the Vacancy %1';
        TXT002: Label 'There are no job applicants found for the Vacancy %1';
        TXT003: Label 'There are no succesfull candidates found for the Vacancy %1';
        CandidateShortlistMatrix: Record "Candidate Shortlist Matrix";
        CandidateInterviewLine: Record "Candidate Interview Line";
        CandidateSelectionHeader2: Record "Candidate Selection Header";
    begin
        WITH CandidateSelectionHeader DO BEGIN
          TESTFIELD("Reference No.");


          CandidateInterviewLine.RESET;
          CandidateInterviewLine.SETRANGE("Document Type","Document Type");
          CandidateInterviewLine.SETRANGE("Document No.","Document No.");
          CandidateInterviewLine.DELETEALL;

          CandidateShortlistMatrix.RESET;
          CandidateShortlistMatrix.SETRANGE("Document Type",CandidateShortlistMatrix."Document Type"::Shortlisting);
          CandidateShortlistMatrix.SETRANGE("Document No","Reference No.");
          CandidateShortlistMatrix.SETRANGE("Shortlisting Outcome",CandidateShortlistMatrix."Shortlisting Outcome"::Recommended);
          IF CandidateShortlistMatrix.FINDSET THEN BEGIN
            REPEAT
              CandidateInterviewLine."Document Type":=CandidateInterviewLine."Document Type"::"Interview Invitation";
              CandidateInterviewLine."Document No.":="Document No.";
              CandidateInterviewLine."Vacancy ID":=CandidateShortlistMatrix."Vacancy ID";
              CandidateInterviewLine."Application No.":=CandidateShortlistMatrix."Application No.";
              CandidateInterviewLine."Candidate No.":=CandidateShortlistMatrix."Candidate No";
              CandidateInterviewLine."First Name":=CandidateShortlistMatrix."First Name";
              CandidateInterviewLine."First Name":=CandidateShortlistMatrix."First Name";
              CandidateInterviewLine."Middle Name":=CandidateShortlistMatrix."Middle Name";
              CandidateInterviewLine."Last Name":=CandidateShortlistMatrix."Last Name";
              CandidateInterviewLine."Phone No.":=CandidateShortlistMatrix."Phone No.";
              CandidateInterviewLine."Mobile Phone No.":=CandidateShortlistMatrix."Mobile Phone No.";
              CandidateInterviewLine.Email:=CandidateShortlistMatrix.Email;
              CandidateInterviewLine.INSERT;
              UNTIL CandidateShortlistMatrix.NEXT=0;
          END;

        END;
    end;

    procedure GetInvitedCandidates(CandidateSelectionHeader: Record "Candidate Selection Header")
    var
        InterviewLine: Record "Candidate Shortlist Matrix";
        JobApplications: Record "HR Job Applications";
        CandidateInterviewLine: Record "Candidate Interview Line";
        LineNo: Integer;
        CandidateInterviewLine2: Record "Candidate Interview Line";
        TXT001: Label 'Job Applicants succesfully suggested for the Vacancy %1';
        TXT002: Label 'There are no job applicants found for the Vacancy %1';
        TXT003: Label 'There are no succesfull candidates found for the Vacancy %1';
        CandidateInterviewLine3: Record "Candidate Interview Line";
        CandidateSelectionHeader2: Record "Candidate Selection Header";
    begin
        WITH CandidateSelectionHeader DO BEGIN
          TESTFIELD("Reference No.");

          CandidateInterviewLine.RESET;
          CandidateInterviewLine.SETRANGE("Document Type","Document Type");
          CandidateInterviewLine.SETRANGE("Document No.","Document No.");
          CandidateInterviewLine.DELETEALL;

          CandidateInterviewLine2.RESET;
          CandidateInterviewLine2.SETRANGE("Document Type",CandidateInterviewLine2."Document Type"::"Interview Invitation");
          CandidateInterviewLine2.SETRANGE("Document No.","Reference No.");
          CandidateInterviewLine2.SETRANGE("Candidate Attendance Status",CandidateInterviewLine2."Candidate Attendance Status"::Confirmed);
          IF CandidateInterviewLine2.FINDSET THEN BEGIN
            REPEAT
              CandidateInterviewLine3.INIT;
              CandidateInterviewLine3."Document Type":=CandidateInterviewLine."Document Type"::Interview;
              CandidateInterviewLine3."Document No.":="Document No.";
              CandidateInterviewLine3."Vacancy ID":=CandidateInterviewLine2."Vacancy ID";
              CandidateInterviewLine3."Application No.":=CandidateInterviewLine2."Application No.";
              CandidateInterviewLine3."Candidate No.":=CandidateInterviewLine2."Candidate No.";
              CandidateInterviewLine3."First Name":=CandidateInterviewLine2."First Name";
              CandidateInterviewLine3."First Name":=CandidateInterviewLine2."First Name";
              CandidateInterviewLine3."Middle Name":=CandidateInterviewLine2."Middle Name";
              CandidateInterviewLine3."Last Name":=CandidateInterviewLine2."Last Name";
              CandidateInterviewLine3."Phone No.":=CandidateInterviewLine2."Phone No.";
              CandidateInterviewLine3."Mobile Phone No.":=CandidateInterviewLine2."Mobile Phone No.";
              CandidateInterviewLine3.Email:=CandidateInterviewLine2.Email;
              CandidateInterviewLine3.INSERT;
            UNTIL CandidateInterviewLine2.NEXT=0;
          END;

        END;
    end;

    //TODO procedure NotifyInterviewCandidates(SelectionHeader: Record "Candidate Selection Header")
    // var
    //     InterviewLine: Record "Candidate Interview Line";
    //     Body: Text;
    //     SMTP: Codeunit "400";
    //     Email: Text;
    //     Email2: Text;
    //     SMTPMailSetup: Record "409";
    //     Counter: Integer;
    // begin
    //     InterviewLine.RESET;
    //     InterviewLine.SETRANGE("Document No.",SelectionHeader."Document No.");
    //     IF InterviewLine.FINDSET THEN BEGIN
    //       InterviewLine.TESTFIELD(Email);
    //       REPEAT
    //         //notify attendees
    //          SMTPMailSetup.GET;
    //          Email:=SMTPMailSetup."User ID";//SMTPMailSetup."Email Sender Address";
    //          Email2:=InterviewLine.Email;
    //          SMTP.CreateMessage(Email2,Email2,
    //                 Email,'Application'+'No: '+InterviewLine."Application No.",'<u>RE:INVITATION FOR AN INTERVIEW</u><BR><BR>'+
    //                 'Dear'+' '+InterviewLine."First Name"+',<BR><BR>'+
    //                  ' You are hereby notified that an interview has been scheduled in line with the application for the vacancy:'+
    //                  ' <b>'+SelectionHeader."Job Title"+'</b><br>The following are the details for the interview:<BR>'+
    //                  'Venue:'+' '+InterviewLine."Interview Venue"+'<BR>'+'Room No:'+' '+InterviewLine."Room No."+'<BR>'+
    //                  ' '+'Date:'+' '+FORMAT(InterviewLine."Interview Date")+ '<BR>Duration:'+' '+FORMAT(InterviewLine."Interview Start Time")+' '+'to'+' '+FORMAT(InterviewLine."Interview End Time")+'<BR>',TRUE);
    //                 SMTP.AppendBody('We look forward to hearing from you.<BR>');
    //                 SMTP.AddCC(Email2);
    //                 SMTP.AppendBody('<BR><BR><b>Kind Regards,'+'<BR><BR>THE HR. Department<BR>');
    //                 SMTP.Send();

    //       UNTIL InterviewLine.NEXT=0;
    //       InterviewLine.Notified:=TRUE;
    //       InterviewLine."Notified On":=CURRENTDATETIME;
    //       InterviewLine.MODIFY(TRUE);
    //     END
    // end;

    procedure NotifyInterviewCandidates(SelectionHeader: Record "Candidate Selection Header")
    var
        InterviewLine: Record "Candidate Interview Line";
        Body: Text;
        SMTP: Codeunit "Email Message";
        Email: Text;
        Email2: Text;
        SMTPMailSetup: Record "Email Account";
        Counter: Integer;
        EmailSend: Codeunit Email;
    begin
        InterviewLine.RESET;
        InterviewLine.SETRANGE("Document No.",SelectionHeader."Document No.");
        IF InterviewLine.FINDSET THEN BEGIN
          InterviewLine.TESTFIELD(Email);
          REPEAT
            //notify attendees
             SMTPMailSetup.GET;
             Email:=SMTPMailSetup."Email Address";  //SMTPMailSetup."Email Sender Address";
             Email2:=InterviewLine.Email;
             Body := 'Dear'+' '+InterviewLine."First Name"+',<BR><BR>'+
                     ' You are hereby notified that an interview has been scheduled in line with the application for the vacancy:'+
                     ' <b>'+SelectionHeader."Job Title"+'</b><br>The following are the details for the interview:<BR>'+
                     'Venue:'+' '+InterviewLine."Interview Venue"+'<BR>'+'Room No:'+' '+InterviewLine."Room No."+'<BR>'+
                     ' '+'Date:'+' '+FORMAT(InterviewLine."Interview Date")+ '<BR>Duration:'+' '+FORMAT(InterviewLine."Interview Start Time")+' '+'to'+' '+FORMAT(InterviewLine."Interview End Time")+'<BR>';
            Body += 'We look forward to hearing from you.<BR>';
            Body += Email;
            Body += '<BR><BR><b>Kind Regards,'+'<BR><BR>THE HR. Department<BR>';
            SMTP.Create(Email2, 'RE:INVITATION FOR AN INTERVIEW', Body,true);
            EmailSend.Send(SMTP, Enum::"email scenario"::Default);


          UNTIL InterviewLine.NEXT=0;
          InterviewLine.Notified:=TRUE;
          InterviewLine."Notified On":=CURRENTDATETIME;
          InterviewLine.MODIFY(TRUE);
        END
    end;

    procedure NotifyInterviewPanelist(SelectionHeader: Record "Candidate Selection Header")
    var
        Body: Text;
        SMTP: Codeunit "Email Message";
        Email: Text;
        Email2: Text;
        SMTPMailSetup: Record "Email Account";
        Counter: Integer;
        FileName: Text;
        FileDirectory: Text;
        InterviewLine: Record "Candidate Interview Line";
    begin
        /*SelectionCommittee.RESET;
        SelectionCommittee.SETRANGE("Document No",SelectionHeader."Document No.");
        IF SelectionCommittee.FINDSET THEN BEGIN
           REPEAT
          SelectionCommittee1.RESET;
          SelectionCommittee1.SETRANGE("Panel ID",SelectionCommittee."Panel ID");
          IF SelectionCommittee1.FINDSET THEN BEGIN
            REPEAT
          //LOOP PANELIST
            SelectionCommittee1.TESTFIELD(Email);
        
            //notify attendees
             SMTPMailSetup.GET;
             Email:=SMTPMailSetup."Email Sender Address";
             Email2:=SelectionCommittee1.Email;
             SMTP.CreateMessage(Email2,Email2,
                    Email,'<u>RE:INVITATION FOR A SELECTION  PANEL</u>','Dear'+SelectionCommittee1.Name+',<BR><BR>'+
                     ' You are hereby notified that  interviews have been scheduled in line with the applications for the vacancy:'+
                     ' '+SelectionHeader."Job Title"+'<br>The following are the details for the interviews:<BR>'+
                     'Contact Person Name:'+' '+SelectionHeader."Primary Contact Person"+'<BR>'+'Contact Person Email'+' '+SelectionHeader."Primary Contact Email"+'<BR>'+
                     ' '+'Contact Person Phone:'+' '+SelectionHeader."Primary Contact Phone"+ '<BR>+Duration:'+' '+FORMAT(SelectionHeader."Planned Start Date")+' '+'to'+' '+FORMAT(SelectionHeader."Planned end Date"),TRUE);
                    SMTP.AppendBody('Thank you for the continued support.<BR>');
                    FileDirectory:='C:\Files\'+FORMAT(SelectionHeader."Document No.")+'.pdf';
                    FileName:='Interviewees_'+FORMAT(SelectionHeader."Document No.")+'.pdf';
                    InterviewLine.RESET;
                    InterviewLine.SETRANGE("Document No.",SelectionHeader."Document No.");
                    IF InterviewLine.FINDSET THEN BEGIN
                     REPORT.SAVEASPDF(69624,FileDirectory,InterviewLine);///Send interviewwers
                     SMTP.AddAttachment(FileDirectory,FileName);
                    END;
                    //Add copy of evaluation tool
                    SMTP.AddCC(Email2);
                    SMTP.AppendBody('<BR><BR><b>Kind Regards,'+'<BR><BR>THE Hr. Department<BR>');
        
                    SMTP.Send();
                    UNTIL SelectionCommittee1.NEXT=0;
        SelectionCommittee1.Notified:=TRUE;
        SelectionCommittee1."Notified On":=CURRENTDATETIME;
        SelectionCommittee1.MODIFY(TRUE);
        END
          UNTIL SelectionCommittee.NEXT=0;
         END;
         */

    end;

    //TODO procedure SendRegretLetter(CandidateSelectionHeader: Record "Candidate Selection Header")
    // var
    //     Body: Text;
    //     SMTP: Codeunit "400";
    //     SMTPMailSetup: Record "409";
    //     Counter: Integer;
    //     CI: Record "Company Information";
    //     TXT001: Label 'The notification has been succesfully sent to %1';
    //     FileDirectory: Text;
    //     FileName: Text;
    //     HumanResourcesSetup: Record "Human Resources Setup";
    //     JobApplications: Record "HR Job Applications";
    //     CandidateShortlistMatrix: Record "Candidate Shortlist Matrix";
    //     TXT002: Label 'Notifications sent succesfully';
    // begin
    //     CI.GET;
    //     SMTPMailSetup.GET;
    //     HumanResourcesSetup.GET;
    //     HumanResourcesSetup.TESTFIELD("Recruitment File Path");
    //     JobApplications.RESET;
    //     JobApplications.SETRANGE("Employee Requisition No",CandidateSelectionHeader."Vacancy ID");
    //     IF JobApplications.FINDSET THEN BEGIN
    //       REPEAT
    //             CandidateShortlistMatrix.RESET;
    //             CandidateShortlistMatrix.SETRANGE("Document No",CandidateSelectionHeader."Document No.");
    //             CandidateShortlistMatrix.SETRANGE("Application No.",JobApplications."Application No");
    //             IF NOT CandidateShortlistMatrix.FINDSET THEN BEGIN
    //               //send regret email
    //                 SMTP.CreateMessage(CI.Name,SMTPMailSetup."User ID",JobApplications."E-Mail",'Application'+'No: '+JobApplications."Application No",'<u>RE:REGRET LETTER</u><BR><BR>'+
    //                 'Dear'+' '+JobApplications."First Name"+',<BR><BR>'+
    //                 'We regret to notify you that you have not qualified for the vacancy:'+' '+JobApplications."Job Applied for Description",TRUE);
    //                 SMTP.AppendBody('<BR><BR>Thank you for the interest in working with us.<BR>');
    //                 //attach regret letter
    //                             FileDirectory:=HumanResourcesSetup."Recruitment File Path";
    //                 FileName:='Employment_Regret.pdf';
    //                 REPORT.SAVEASPDF(51523265,FileDirectory+FileName,JobApplications);
    //                 SMTP.AddAttachment(FileDirectory+FileName,FileName);
    //                 SMTP.AddCC(SMTPMailSetup."User ID");
    //                 SMTP.AppendBody('<BR><BR><b>Kind Regards,'+'<BR><BR>THE Hr. Department<BR>');
    //                 SMTP.Send();
    //             END;
    //       UNTIL JobApplications.NEXT=0;
    //       MESSAGE(TXT002);
    //     END;

    // end;
    procedure SendRegretLetter(CandidateSelectionHeader: Record "Candidate Selection Header")
    var
        Body: Text;
        SMTP: Codeunit "Email Message";
        SMTPMailSetup: Record "Email Account";
        SendEmail: Codeunit Email;
        Counter: Integer;
        CI: Record "Company Information";
        TXT001: Label 'The notification has been succesfully sent to %1';
        FileDirectory: Text;
        FileName: Text;
        HumanResourcesSetup: Record "Human Resources Setup";
        JobApplications: Record "HR Job Applications";
        CandidateShortlistMatrix: Record "Candidate Shortlist Matrix";
        TXT002: Label 'Notifications sent succesfully';
        FileMngt: Codeunit "File Management";
        AttachmentInstream : InStream;
        AttachmentOutStream: OutStream;
        AttachmentTempBlob : Codeunit "Temp Blob";
    begin
        CI.GET;
        SMTPMailSetup.GET;
        HumanResourcesSetup.GET;
        HumanResourcesSetup.TESTFIELD("Recruitment File Path");
        JobApplications.RESET;
        JobApplications.SETRANGE("Employee Requisition No",CandidateSelectionHeader."Vacancy ID");
        IF JobApplications.FINDSET THEN BEGIN
          REPEAT
                CandidateShortlistMatrix.RESET;
                CandidateShortlistMatrix.SETRANGE("Document No",CandidateSelectionHeader."Document No.");
                CandidateShortlistMatrix.SETRANGE("Application No.",JobApplications."Application No");
                IF NOT CandidateShortlistMatrix.FINDSET THEN BEGIN
                  //send regret email
                  Body:= 'Dear'+' '+JobApplications."First Name"+',<BR><BR>'+
                    'We regret to notify you that you have not qualified for the vacancy:'+' '+JobApplications."Job Applied for Description";
                  Body += '<BR><BR>Thank you for the interest in working with us.<BR>';
                  Body += SMTPMailSetup."Account Id";
                  Body += '<BR><BR><b>Kind Regards,'+'<BR><BR>THE Hr. Department<BR>';

                  
                  SMTP.Create( 
                    JobApplications."E-Mail",
                    'RE:REGRET LETTER',
                    Body,
                    true
                  );
                
                    //attach regret letter
                    FileDirectory:=HumanResourcesSetup."Recruitment File Path";
                    FileName:='Employment_Regret.pdf';
                    AttachmentTempBlob.CreateOutStream(AttachmentOutStream);

                    REPORT.SAVEASPDF(51523265,FileDirectory+FileName,JobApplications);
                    AttachmentTempBlob.CreateInStream(AttachmentInstream);
                    SMTP.AddAttachment(FileDirectory+FileName,'PDF',AttachmentInstream);
                    SendEmail.Send(SMTP, Enum::"Email Scenario"::Default);
                END;
          UNTIL JobApplications.NEXT=0;
          MESSAGE(TXT002);
        END;

    end;

    procedure SendOfferLetter()
    var
        Body: Text;
        SMTP: Codeunit "Email Message";
        SMTPMailSetup: Record "Email Account";
        Counter: Integer;
        CI: Record "Company Information";
        TXT001: Label 'The notification has been succesfully sent to %1';
        FileDirectory: Text;
        FileName: Text;
        HumanResourcesSetup: Record "Human Resources Setup";
    begin
        /*EmploymentOffer.TESTFIELD(Email);
        CI.GET;
        SMTPMailSetup.GET;
        HumanResourcesSetup.GET;
        HumanResourcesSetup.TESTFIELD("Recruitment File Path");
        SMTP.CreateMessage(CI.Name,SMTPMailSetup."Email Sender Address",EmploymentOffer.Email,'Application'+'No: '+EmploymentOffer."Application No.",'<u>RE:OFFER LETTER</u><BR><BR>'+
        'Dear'+EmploymentOffer."First Name"+',<BR><BR>'+
        ' You are hereby notified that you have been a succesfull applicant for the vacancy:'+
        ' '+EmploymentOffer."Job Title/Designation"+'<br>Attached herein is an employment offer letter which you are required to have given a response:<BR>'+
        'by'+' '+FORMAT(EmploymentOffer."Candidate Response Date")+'. A Later date shall nullify your qualification.',TRUE);
        SMTP.AppendBody('We Look foward to earing from you.<BR>');
        //attach offer letter
        //69628
        FileDirectory:=HumanResourcesSetup."Recruitment File Path";
        FileName:='Employment_Offer.pdf';
        REPORT.SAVEASPDF(69628,FileDirectory+FileName,EmploymentOffer);
        SMTP.AddAttachment(FileDirectory+FileName,FileName);
        SMTP.AddCC(SMTPMailSetup."Email Sender Address");
        SMTP.AppendBody('<BR><BR><b>Kind Regards,'+'<BR><BR>THE HR. Department<BR>');
        SMTP.Send();
        MESSAGE(TXT001,EmploymentOffer."Application No."+' '+EmploymentOffer."First Name");*/
        

    end;

    //TODO procedure SuggestShortlistCriteria(CandidateSelectionHeader: Record "Candidate Selection Header")
    // var
    //     ShortlistScoring: Record "51523378";
    //     ShortlistScoreGuide: Record "51523379";
    //     LineNo: Integer;
    //     RecruitmentRequisition: Record "51523381";
    //     CandidateShortlistCriteria: Record "51523374";
    //     ShortlistingScoreCode: Record "51523380";
    // begin
    //     RecruitmentRequisition.RESET;
    //     RecruitmentRequisition.SETRANGE("Document Type",RecruitmentRequisition."Document Type"::"Job Vacancy");
    //     RecruitmentRequisition.SETRANGE("Document No.",CandidateSelectionHeader."Vacancy ID");
    //     IF RecruitmentRequisition.FINDSET THEN BEGIN
    //       REPEAT
    //           //insert
    //           ShortlistScoreGuide.RESET;
    //           ShortlistScoreGuide.SETRANGE("Document No.",CandidateSelectionHeader."Document No.");
    //           IF ShortlistScoreGuide.FINDSET THEN
    //           ShortlistScoreGuide.DELETEALL;

    //           //insert
    //           CandidateShortlistCriteria.RESET;
    //           CandidateShortlistCriteria.SETRANGE("Document No.",CandidateSelectionHeader."Document No.");
    //           IF CandidateShortlistCriteria.FINDSET THEN
    //           CandidateShortlistCriteria.DELETEALL;

    //     CandidateShortlistCriteria."Document Type":=CandidateShortlistCriteria."Document Type"::"Candidate Shortlisting";
    //     CandidateShortlistCriteria."Document No.":=CandidateSelectionHeader."Document No.";
    //     CandidateShortlistCriteria."Requirement Type":=RecruitmentRequisition."Requirement Type";
    //     CandidateShortlistCriteria."Requiement ID.":=RecruitmentRequisition."Requirement ID";
    //     CandidateShortlistCriteria."Qualification Code":=RecruitmentRequisition."Qualification Code";
    //     CandidateShortlistCriteria."Qualification Category":=RecruitmentRequisition."Qualification Category";
    //     CandidateShortlistCriteria.Description:=RecruitmentRequisition.Description;
    //     CandidateShortlistCriteria.INSERT;

    //         //update weights
    //         ShortlistingScoreCode.RESET;
    //         IF ShortlistingScoreCode.FINDSET THEN BEGIN
    //         REPEAT
    //             ShortlistScoreGuide.INIT;
    //             ShortlistScoreGuide."Document Type":=ShortlistScoreGuide."Document Type"::"Candidate Shortlisting";
    //             ShortlistScoreGuide."Document No.":=CandidateSelectionHeader."Document No.";
    //             ShortlistScoreGuide."Requirement ID":=RecruitmentRequisition."Requirement ID";
    //             ShortlistScoreGuide."Score Code":=ShortlistingScoreCode.Code;
    //             ShortlistScoreGuide."Requirement Name":=RecruitmentRequisition.Description;
    //             ShortlistScoreGuide.VALIDATE("Score Code");
    //             ShortlistScoreGuide.INSERT;
    //         UNTIL ShortlistingScoreCode.NEXT=0
    //         END;
    //     UNTIL RecruitmentRequisition.NEXT=0;
    //     END
    // end;

    procedure ShortlistBasedOnDefinedParameters(SelectionHeader: Record "Candidate Selection Header")
    var
        JobApplications: Record "HR Job Applications";
        EntryNo: Integer;
        Passed: Boolean;
        SelectionLine: Record "Candidate Shortlist Matrix";
        Qualification: Record Qualification;
        Qualification1: Record Qualification;
        HierarchyCode: Integer;
    begin
        //delete qualified amd failed entries
        /*SelectionLine.RESET;
        SelectionLine.SETRANGE("Document No",SelectionHeader."Document No.");
        IF SelectionLine.FINDSET THEN BEGIN
        SelectionLine.DELETEALL;
        END;
        
        ShortlistFailedAcademic.RESET;
        ShortlistFailedAcademic.SETRANGE("Document No.",SelectionHeader."Document No.");
        IF ShortlistFailedAcademic.FINDSET THEN BEGIN
          ShortlistFailedAcademic.DELETEALL;
        END;
        
        ShortlistFailedGeneral.RESET;
        ShortlistFailedGeneral.SETRANGE("Document No.",SelectionHeader."Document No.");
        IF ShortlistFailedGeneral.FINDSET THEN BEGIN
          ShortlistFailedGeneral.DELETEALL;
        END;
        
        
        ShortlistFailedManagement.RESET;
        ShortlistFailedManagement.SETRANGE("Document No.",SelectionHeader."Document No.");
        IF ShortlistFailedManagement.FINDSET THEN BEGIN
          ShortlistFailedManagement.DELETEALL;
        END;
        
        //end delete  qualified and failed entries
        
        JobApplications.RESET;
        JobApplications.SETRANGE("Application Status",JobApplications."Application Status"::"System Shortlisting");
        JobApplications.SETRANGE("Vacancy Id",SelectionHeader."Vacancy ID");
        IF JobApplications.FINDSET THEN BEGIN
          REPEAT
            //academic
        
                  IF SelectionHeader."Minimum Academic Qualification"<>'' THEN BEGIN
                    Qualification.RESET;
                    Qualification.SETRANGE(Code,SelectionHeader."Minimum Academic Qualification");
                    IF Qualification.FINDSET THEN BEGIN
                      //get the hierarchy code
                      HierarchyCode:=Qualification."Academic Hierachy Code";
                      JobApplications.TESTFIELD("Highest Academic Qualification");
                      Qualification1.RESET;
                      Qualification1.SETRANGE(Code,JobApplications."Highest Academic Qualification");
                      IF Qualification1.FINDSET THEN BEGIN
                        IF Qualification1."Academic Hierachy Code"<HierarchyCode THEN BEGIN
                          Passed:=FALSE;
                        //insert on academic table
                        CreateFailedApplicantAcc(JobApplications,SelectionHeader);
                        END
                        ELSE
                          Passed:=TRUE
                      END
                    END;
                  END;
        
             //General experience
              IF Passed=TRUE THEN BEGIN
                IF SelectionHeader."Minimum Work Experience"<>0 THEN BEGIN
                  IF JobApplications."Work Experience (Years)"<SelectionHeader."Minimum Work Experience" THEN
                    BEGIN
                    Passed:=FALSE;
                     CreateFailedApplicantGen(JobApplications,SelectionHeader);
                     END
                  ELSE
                    Passed:=TRUE
                END;
              END;
            //Management experience
               IF Passed=TRUE THEN BEGIN
              IF SelectionHeader."Minimum Mngmnt Experience"<>0 THEN BEGIN
              //check if appplication meets
              IF JobApplications."Management Experience (Years)"<SelectionHeader."Minimum Mngmnt Experience" THEN
                BEGIN
                Passed:=FALSE;
        
                 CreateFailedApplicantMgmnt(JobApplications,SelectionHeader);
                 END
              ELSE
                Passed:=TRUE
             END;
              END;
              IF Passed=TRUE THEN BEGIN
              //insert in selection line
        
                SelectionLine.INIT;
                SelectionLine."Document Type":=SelectionLine."Document Type"::"Candidate Shortlisting";
                SelectionLine."Document No":=SelectionHeader."Document No.";
                SelectionLine."Application No.":=JobApplications."Application No.";
                SelectionLine.VALIDATE("Application No.");
                SelectionLine.INSERT:=TRUE;
        
              END;
            UNTIL JobApplications.NEXT=0;
        END
        // JobApplications.RESET;
        // //JobApplications.SETRANGE("Application Status",JobApplications."Application Status"::"System Shortlisting");
        // JobApplications.SETRANGE("Vacancy Id",SelectionHeader."Vacancy ID");
        // IF JobApplications.FINDSET THEN BEGIN
        //  REPEAT
        //    //academic
        //
        //          IF SelectionHeader."Minimum Academic Qualification"<>'' THEN BEGIN
        //            Qualification.RESET;
        //            Qualification.SETRANGE(Code,SelectionHeader."Minimum Academic Qualification");
        //            IF Qualification.FINDSET THEN BEGIN
        //              //get the hierarchy code
        //              HierarchyCode:=Qualification."Academic Hierachy Code";
        //              JobApplications.TESTFIELD("Highest Academic Qualification");
        //              Qualification1.RESET;
        //              Qualification1.SETRANGE(Code,JobApplications."Highest Academic Qualification");
        //              IF Qualification1.FINDSET THEN BEGIN
        //                IF Qualification1."Academic Hierachy Code"<HierarchyCode THEN BEGIN
        //                  Passed:=FALSE;
        //                //insert on academic table
        //                CreateFailedApplicantAcc(JobApplications,SelectionHeader);
        //                END
        //                ELSE
        //                  Passed:=TRUE
        //              END
        //            END;
        //          END;
        //
        //     //General experience
        //      IF Passed=TRUE THEN BEGIN
        //        IF SelectionHeader."Minimum Work Experience"<>0 THEN BEGIN
        //          IF JobApplications."Work Experience (Years)"<SelectionHeader."Minimum Work Experience" THEN
        //            BEGIN
        //            Passed:=FALSE;
        //             CreateFailedApplicantGen(JobApplications,SelectionHeader);
        //             END
        //          ELSE
        //            Passed:=TRUE
        //        END;
        //      END;
        //    //Management experience
        //       IF Passed=TRUE THEN BEGIN
        //      IF SelectionHeader."Minimum Mngmnt Experience"<>0 THEN BEGIN
        //      //check if appplication meets
        //      IF JobApplications."Management Experience (Years)"<SelectionHeader."Minimum Mngmnt Experience" THEN
        //        BEGIN
        //        Passed:=FALSE;
        //
        //         CreateFailedApplicantMgmnt(JobApplications,SelectionHeader);
        //         END
        //      ELSE
        //        Passed:=TRUE
        //     END;
        //      END;
        //      IF Passed=TRUE THEN BEGIN
        //      //insert in selection line
        //
        //        SelectionLine.RESET;
        //        SelectionLine.SETRANGE("Document No",SelectionHeader."Document No.");
        //        IF SelectionLine.FINDSET THEN BEGIN
        //          SelectionLine.DELETEALL;
        //        END;
        // //        JobApplications.RESET;
        // //        JobApplications.SETRANGE("Application No.",JobApplications."Application No.");
        // //        IF JobApplications.FINDSET THEN BEGIN
        // //          REPEAT
        //        SelectionLine.INIT;
        //        SelectionLine."Document Type":=SelectionLine."Document Type"::"Candidate Shortlisting";
        //        SelectionLine."Document No":=SelectionHeader."Document No.";
        //        SelectionLine."Application No.":=JobApplications."Application No.";
        //        SelectionLine.VALIDATE("Application No.");
        //        SelectionLine.INSERT:=TRUE;
        //        //UNTIL JobApplications.NEXT=0;
        //      END;
        //      //END;
        //  UNTIL JobApplications.NEXT=0;
        // END
        */

    end;
}

