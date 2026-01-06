

report 51523167 "ACA-Clearance Approval Val"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem("ACA-Clearance Approval Entries";"ACA-Clearance Approval Entries")
        {
            DataItemTableView = WHERE("Priority Level"=FILTER("Final level"),
                                      Status=FILTER(Created));
            column(ClearanceLevelCode_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries"."Clearance Level Code")
            {
            }
            column(Department_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries".Department)
            {
            }
            column(InitiatedBy_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries"."Initiated By")
            {
            }
            column(InitiatedDate_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries"."Initiated Date")
            {
            }
            column(InitiatedTime_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries"."Initiated Time")
            {
            }
            column(LastDateModified_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries"."Last Date Modified")
            {
            }
            column(LastTimeModified_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries"."Last Time Modified")
            {
            }
            column(StudentIntake_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries"."Student Intake")
            {
            }
            column(ClearByID_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries"."Clear By ID")
            {
            }
            column(Cleared_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries".Cleared)
            {
            }
            column(PriorityLevel_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries"."Priority Level")
            {
            }
            column(StudentID_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries"."Student ID")
            {
            }
            column(AcademicYear_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries"."Academic Year")
            {
            }
            column(Semester_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries".Semester)
            {
            }
            column(Status_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries".Status)
            {
            }
            column(StudentName_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries"."Student Name")
            {
            }
            column(DeptStatus_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries"."Dept Status")
            {
            }
            column(FinanceUserId_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries"."Finance UserId")
            {
            }
            column(LibraryUserId_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries"."Library UserId")
            {
            }
            column(FacultyUserId_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries"."Faculty UserId")
            {
            }
            column(ExamsUserID_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries"."Exams UserID")
            {
            }
            column(STDAffairsUserID_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries"."STD Affairs UserID")
            {
            }
            column(STDFinanceUserID_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries"."STD Finance UserID")
            {
            }
            column(FinancialAccUserID_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries"."Financial Acc UserID")
            {
            }
            column(RejectionComments_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries"."Rejection Comments")
            {
            }
            column(LastModifiedBy_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries"."Last Modified By")
            {
            }
            column(Campus_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries".Campus)
            {
            }
            column(ClearerName_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries"."Clearer Name")
            {
            }
            column(Programme_ACAClearanceApprovalEntries;"ACA-Clearance Approval Entries".Programme)
            {
            }

            trigger OnAfterGetRecord()
            begin
                    "ACA-Clearance Approval Entries".Status:="ACA-Clearance Approval Entries".Status::Open;
                    "ACA-Clearance Approval Entries".MODIFY;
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
}

