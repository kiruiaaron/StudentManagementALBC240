table 51523370 "Candidate Selection Header"
{

    fields
    {
        field(1;"Document Type";Option)
        {
            DataClassification = ToBeClassified;
            Editable = false;
            OptionCaption = 'Shortlisting,Interview Invitation,Interview';
            OptionMembers = Shortlisting,"Interview Invitation",Interview;
        }
        field(2;"Document No.";Code[30])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(3;"Source Type";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Final Shortlisting,Previous Interview';
            OptionMembers = " ","Final Shortlisting","Previous Interview";
        }
        field(4;"Source Document No.";Code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = IF ("Source Type"=FILTER("Final Shortlisting")) "Candidate Selection Header"."Document No." WHERE ("Document Type"=FILTER(Shortlisting),
                                                                                                                           "Vacancy ID"=FIELD("Vacancy ID"))
                                                                                                                           ELSE IF ("Source Type"=FILTER("Previous Interview")) "Candidate Selection Header"."Document No." WHERE ("Document Type"=FILTER(Interview),
                                                                                                                                                                                                                               "Vacancy ID"=FIELD("Vacancy ID"),
                                                                                                                                                                                                                               Posted=FILTER(true));
        }
        field(5;"Interview Invitation No.";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(6;"Document Date";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7;"Candidate Shortlist No.";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(8;"Ability Test Report ID";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(9;"Phone Interview ID";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(10;"Vacancy ID";Code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "HR Employee Requisitions";

            trigger OnValidate()
            begin
                RequisitionHeader.RESET;
                RequisitionHeader.SETRANGE("Requisition No.","Vacancy ID");
                IF RequisitionHeader.FINDFIRST THEN BEGIN
                  Description:=FORMAT(RequisitionHeader."Job Description");
                  "No. of openings":=RequisitionHeader."Required Positions";
                  //RequisitionHeader.CALCFIELDS("No. of Applications");
                  //"No. of Submitted Applications":=RequisitionHeader."No. of Applications";
                  Region:=RequisitionHeader."Global Dimension 2 Code";
                  "Employee Type":=RequisitionHeader."Employee Type";
                 "Type Of Contract":=RequisitionHeader."Type Of Contract";
                  "Position ID":=RequisitionHeader."Job ID";
                  "Job Title":=FORMAT(RequisitionHeader."Job Description");
                  "Planned Start Date":=RequisitionHeader."Opening Date";
                  Campus:=RequisitionHeader."Global Dimension 2 Code";
                  Department:=RequisitionHeader."Shortcut Dimension 3 Code";
                  "Minimum Academic Qualification":=RequisitionHeader."Min Academic Qualifications";
                  //"Default Terms of Service Code":=RequisitionHeader."Default Terms of Service Code";
                  //"Application Closing Date":=RequisitionHeader."Application Closing Date";
                  //"Application Closing Time":=RequisitionHeader."Application Closing Time";
                 // "Seniority Level":=RequisitionHeader."Seniority Level";
                  //Region:=RequisitionHeader.Region;
                  END
            end;
        }
        field(11;"Commitee ID";Code[30])
        {
            DataClassification = ToBeClassified;
          //todo  TableRelation = "Commitee Appointment" WHERE ("Vacancy ID"=FIELD("Vacancy ID"));

            trigger OnValidate()
            begin
                /*CommiteeAppointedMember.RESET;
                CommiteeAppointedMember.SETRANGE("Document No.","Appointed Selection Comm ID");
                IF CommiteeAppointedMember.FINDSET THEN BEGIN
                  REPEAT
                  CandidateSelectionCommittee.INIT;
                  CandidateSelectionCommittee."Document No.":="Document No.";
                  CandidateSelectionCommittee."Appointed Committee ID":=CommiteeAppointedMember."Document No.";
                  CandidateSelectionCommittee."Member No.":=CommiteeAppointedMember."Member No.";
                  CandidateSelectionCommittee.Name:=CommiteeAppointedMember."Member Name";
                  CandidateSelectionCommittee."Phone No.":=CommiteeAppointedMember."Telephone No.";
                  CandidateSelectionCommittee.Email:=CommiteeAppointedMember."Member Email";
                  CandidateSelectionCommittee."Staff No.":=CommiteeAppointedMember."Staff No.";
                  CandidateSelectionCommittee.Designation:=CommiteeAppointedMember.Designation;
                  CandidateSelectionCommittee.INSERT:=TRUE;
                  UNTIL CommiteeAppointedMember.NEXT=0;
                  END;*/
                

            end;
        }
        field(12;"Selection Committee Chair";Code[30])
        {
            DataClassification = ToBeClassified;
          //todo  TableRelation = "Commitee Members"."Member No." WHERE (Role=FILTER(Chairperson));
        }
        field(13;"Lead HR Officer";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(14;Description;Text[250])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(15;"Primary Contact Person";Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(16;"Primary Contact Phone";Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(17;"Primary Contact Email";Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(18;"Additional Comments";Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(19;"Interview Mode";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Physical(Face to Face),Phone Interview,Online';
            OptionMembers = " ","Physical(Face to Face)","Phone Interview",Online;
        }
        field(20;"Position ID";Code[30])
        {
            DataClassification = ToBeClassified;
          //todo  TableRelation = "Company Positions";

            trigger OnValidate()
            begin
                //todo CompanyPositions.RESET;
                //todo CompanyPositions.SETRANGE("Position ID","Position ID");
                //todo IF CompanyPositions.FINDFIRST THEN BEGIN
                //todo   "Job Title":=CompanyPositions."Job Title";
                //todo   Campus:=CompanyPositions.Directorate;
                //todo   Department:=CompanyPositions.Department;
                //todo   "Seniority Level":=CompanyPositions."Seniority Level";
                //todo   "Default Terms of Service Code":=CompanyPositions."Default Terms of Service";
                //todo END;
            end;
        }
        field(21;"Job Title";Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(22;"No. of openings";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(23;Campus;Code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(1));
        }
        field(24;Department;Code[30])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No."=CONST(3));
        }
        field(25;Region;Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(26;"Seniority Level";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Entry-Level,Mid-Level,Senior Level,Executive';
            OptionMembers = ,"Entry-Level","Mid-Level","Senior Level",Executive;
        }
        field(27;"Default Terms of Service Code";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(28;"Employee Type";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Academic,Admin';
            OptionMembers = Academic,Admin;
        }
        field(29;"Application Closing Date";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(30;"Application Closing Time";Time)
        {
            DataClassification = ToBeClassified;
        }
        field(31;"Minimum Academic Qualification";Code[250])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                //IF Qualification.GET("Minimum Academic Qualification") THEN
                  //"Min Academic Hierarchy Pointer":=Qualification."Academic Hierachy Code";
            end;
        }
        field(32;"Min Academic Hierarchy Pointer";Integer)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(33;"Minimum Work Experience";Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(34;"Minimum Mngmnt Experience";Integer)
        {
            Caption = 'Minimum Management Experience';
            DataClassification = ToBeClassified;
        }
        field(35;"Shortlisting Venue";Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(36;"Planned Start Date";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(37;"Planned end Date";Date)
        {
            DataClassification = ToBeClassified;
        }
        field(38;"No. of Submitted Applications";Integer)
        {
            CalcFormula = Count("HR Job Applications" WHERE ("Employee Requisition No"=FIELD("Vacancy ID"),
                                                             Status=FILTER(<>Pending)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(39;"No. of Apptitude Invitees";Integer)
        {
            Editable = false;
        }
        field(40;"No. of Final Shortlisted Candi";Integer)
        {
            CalcFormula = Count("Candidate Shortlist Matrix" WHERE ("Vacancy ID"=FIELD("Vacancy ID"),
                                                                    "Document Type"=FILTER(Shortlisting)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(41;"Missed Academic Total";Integer)
        {
            Editable = false;
        }
        field(42;"Missed Management Total";Integer)
        {
            Editable = false;
        }
        field(43;"Missed General Total";Integer)
        {
            Editable = false;
        }
        field(44;"Document Status";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Active,Cancelled';
            OptionMembers = Active,Cancelled;
        }
        field(45;"Created By";Code[30])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(46;"Created On";DateTime)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(47;Posted;Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(48;"No. Series";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(49;"Interview Scoresheet Template";Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50;"Type Of Contract";Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Fulltime,Part Time,Temporary';
            OptionMembers = Fulltime,"Part Time","Temporary",Intership;
        }
        field(51;"Approval Status";Option)
        {
            DataClassification = ToBeClassified;
            Editable = false;
            OptionCaption = 'Open,Pending Approval,Released,Rejected';
            OptionMembers = Open,"Pending Approval",Released,Rejected;
        }
        field(52;"Remarks 1";Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(53;"Remarks 2";Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(54;"Remarks 3";Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(55;"Reference No.";Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = IF ("Document Type"=FILTER("Interview Invitation")) "Candidate Selection Header"."Document No." WHERE ("Document Type"=FILTER(Shortlisting),
                                                                                                                               "Approval Status"=FILTER(Released))
                                                                                                                               ELSE IF ("Document Type"=FILTER(Interview)) "Candidate Selection Header"."Document No." WHERE ("Document Type"=FILTER("Interview Invitation"),
                                                                                                                                                                                                                            Posted=FILTER(true));

            trigger OnValidate()
            begin
                IF "Document Type"="Document Type"::"Interview Invitation" THEN BEGIN
                  IF CandidateSelectionHeader.GET("Document Type"::Shortlisting,"Reference No.") THEN
                    VALIDATE("Vacancy ID",CandidateSelectionHeader."Vacancy ID");
                END;
                IF "Document Type"="Document Type"::Interview THEN BEGIN
                  IF CandidateSelectionHeader.GET("Document Type"::"Interview Invitation","Reference No.") THEN
                    VALIDATE("Vacancy ID",CandidateSelectionHeader."Vacancy ID");
                END;
            end;
        }
        field(56;"Remarks 4";Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(57;"Remarks 5";Text[250])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1;"Document Type","Document No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        CandidateInterviewLine.RESET;
        CandidateInterviewLine.SETRANGE("Document Type","Document Type");
        CandidateInterviewLine.SETRANGE("Document No.","Document No.");
        CandidateInterviewLine.DELETEALL;
    end;

    trigger OnInsert()
    begin
        HRSetup.GET;
        IF "Document Type"="Document Type"::Shortlisting THEN BEGIN
          HRSetup.TESTFIELD("Shortlisting Nos.");
          NoSeriesMgt.InitSeries(HRSetup."Shortlisting Nos.",xRec."No. Series",0D,"Document No.","No. Series");
        END;
          IF "Document Type"="Document Type"::"Interview Invitation" THEN BEGIN
            HRSetup.TESTFIELD("Interview Invitation Nos.");
            NoSeriesMgt.InitSeries(HRSetup."Interview Invitation Nos.",xRec."No. Series",0D,"Document No.","No. Series");
        END;
         IF "Document Type"="Document Type"::Interview THEN BEGIN
           HRSetup.TESTFIELD("Interview Nos.");
           NoSeriesMgt.InitSeries(HRSetup."Interview Nos.",xRec."No. Series",0D,"Document No.","No. Series");
        END;
        "Created By":=USERID;
        "Created On":=CURRENTDATETIME;
        "Document Date":=TODAY;
    end;

    var
        Qualification: Record Qualification;
      //tood  CompanyPositions: Record "51523375";
        RequisitionHeader: Record "51523283";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        HRSetup: Record "Human Resources Setup";
      //todo  CommiteeAppointedMember: Record "51523319";
       //todo CandidateSelectionCommittee: Record "51523319";
        CandidateInterviewLine: Record "Candidate Interview Line";
        CandidateSelectionHeader: Record "Candidate Selection Header";
}

