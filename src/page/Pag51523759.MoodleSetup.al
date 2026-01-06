page 51523759 "Moodle Setup"
{
    PageType = Card;
    SourceTable = "Moodle Setup";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Base URL";Rec."Base URL")
                {
                }
                field("New API Token";Rec."New API Token")
                {
                }
                field("Old API Token";Rec."Old API Token")
                {
                }
                field("Default Password";Rec."Default Password")
                {
                    ExtendedDatatype = Masked;
                }
                field("Send Email Notification";Rec."Send Email Notification")
                {
                    ToolTip = 'Send Email on User Creation,Deactivation,Reactivation,Deletion and Course Enrollment,Un-Enrollment';
                }
                field("Minimum Paid Fee %";Rec."Minimum Paid Fee %")
                {
                }
            }
        }
    }

    actions
    {
    }
}

