

report 51523117 "Job Description"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Job Description.rdlc';

    dataset
    {
        dataitem(DataItem4742; "Company jobs")
        {
            DataItemTableView = SORTING("Job ID");
            RequestFilterFields = "Job ID";
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY, 0, 4))
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(USERID; USERID)
            {
            }
            column(Company_Jobs__Job_ID_; "Job ID")
            {
            }
            column(Company_Jobs__Job_Description_; "Job Description")
            {
            }
            column(Company_Jobs__Occupied_Position_; "Occupied Position")
            {
            }
            column(Company_Jobs__Vacant_Posistions_; "Vacant Posistions")
            {
            }
            column(Company_Jobs__Dimension_1_; "Dimension 1")
            {
            }
            column(Company_Jobs__No_of_Position_; "No of Position")
            {
            }
            column(Company_Jobs_Objective; Objective)
            {
            }
            column(Company_Jobs__Key_Position_; "Key Position")
            {
            }
            column(Company_Jobs_Category; Category)
            {
            }
            column(Company_Jobs_Grade; Grade)
            {
            }
            column(Job_DescriptionCaption; Job_DescriptionCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Company_Jobs__Job_ID_Caption; FIELDCAPTION("Job ID"))
            {
            }
            column(Company_Jobs__Job_Description_Caption; FIELDCAPTION("Job Description"))
            {
            }
            column(Company_Jobs__Occupied_Position_Caption; FIELDCAPTION("Occupied Position"))
            {
            }
            column(Company_Jobs__Vacant_Posistions_Caption; FIELDCAPTION("Vacant Posistions"))
            {
            }
            column(Company_Jobs__Dimension_1_Caption; FIELDCAPTION("Dimension 1"))
            {
            }
            column(Company_Jobs__No_of_Position_Caption; FIELDCAPTION("No of Position"))
            {
            }
            column(Position_Function_Objective_Caption; Position_Function_Objective_CaptionLbl)
            {
            }
            column(Company_Jobs__Key_Position_Caption; FIELDCAPTION("Key Position"))
            {
            }
            column(Company_Jobs_CategoryCaption; FIELDCAPTION(Category))
            {
            }
            column(Company_Jobs_GradeCaption; FIELDCAPTION(Grade))
            {
            }
            dataitem(DataItem6537; "Position Supervised")
            {
                DataItemLink = "Job ID"=FIELD("Job ID");
                column(Position_Supervised_Description; Description)
                {
                }
                column(Positions_Supervised_Caption; Positions_Supervised_CaptionLbl)
                {
                }
                column(Position_Supervised_Job_ID; "Job ID")
                {
                }
                column(Position_Supervised_Position_Supervised; "Position Supervised")
                {
                }
            }
            dataitem(DataItem4601; "Job Responsiblities")
            {
                DataItemLink = "Job ID"=FIELD("Job ID");
                column(Job_Responsiblities_Responsibility; Responsibility)
                {
                }
                column(Key_Responsibilities_Caption; Key_Responsibilities_CaptionLbl)
                {
                }
                column(EmptyStringCaption; EmptyStringCaptionLbl)
                {
                }
                column(Job_Responsiblities_Job_ID; "Job ID")
                {
                }
            }
            dataitem(DataItem9889; "Student Charges")
            {
                DataItemLink = "Student No." = FIELD("Job ID");
                DataItemTableView = SORTING("Student No.", "Reg. Transacton ID", "Transaction Type")
                                    ORDER(Ascending);
                column(Job_Requirement__Qualification_Type_; "Reg. Transacton ID")
                {
                }
                column(Job_Requirement_Qualification; Code)
                {
                }
                column(Job_Specifications_Caption; Job_Specifications_CaptionLbl)
                {
                }
                column(EmptyStringCaption_Control1000000010; EmptyStringCaption_Control1000000010Lbl)
                {
                }
                column(Job_Requirement_Job_Id; "Student No.")
                {
                }
                column(Job_Requirement_Qualification_Code; "Transaction Type")
                {
                }

                trigger OnPreDataItem()
                begin
                    LastFieldNo := FIELDNO("Reg. Transacton ID");
                end;
            }
            dataitem(DataItem2166; "Job Working Relationships")
            {
                DataItemLink = "Job ID"=FIELD("Job ID");
                column(Job_Working_Relationships_Type; Type)
                {
                }
                column(Job_Working_Relationships_Relationship; Relationship)
                {
                }
                column(Working_Relationships_Caption; Working_Relationships_CaptionLbl)
                {
                }
                column(EmptyStringCaption_Control1000000016; EmptyStringCaption_Control1000000016Lbl)
                {
                }
                column(Job_Working_Relationships_Job_ID; "Job ID")
                {
                }
            }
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

    var
        LastFieldNo: Integer;
        Job_DescriptionCaptionLbl: Label 'Job Description';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Position_Function_Objective_CaptionLbl: Label 'Position Function/Objective:';
        Positions_Supervised_CaptionLbl: Label 'Positions Supervised:';
        Key_Responsibilities_CaptionLbl: Label 'Key Responsibilities:';
        EmptyStringCaptionLbl: Label '-';
        Job_Specifications_CaptionLbl: Label 'Job Specifications:';
        EmptyStringCaption_Control1000000010Lbl: Label '-';
        Working_Relationships_CaptionLbl: Label 'Working Relationships:';
        EmptyStringCaption_Control1000000016Lbl: Label '-';
}

