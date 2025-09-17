%dw 2.0
output application/json
import * from dw::core::Strings
---
{
  "fields": {
    "assignee": {
      "id":  p('mail2jira-api.jira.assignee.id')
    },
 "summary":   vars.attributes.subject,
    "description": {
      "content": [
        {
          "content": [
            {
              "text": ((vars.inputData.body substringBefore  "<") replace "\n" with "") replace "\r" with " ",
              "type": "text"
            }
          ],
          "type": "paragraph"
        }
      ],
      "type": "doc",
      "version": 1
    },    
    "issuetype": {
   "name": p('mail2jira-api.jira.issuetype.name'),
      "id":  p('mail2jira-api.jira.issuetype.id')
    },
    "project": {
      "key":  p('mail2jira-api.jira.projectkey')
    },
    "reporter": {
      "id":   p('mail2jira-api.jira.reporter.id')
    }
  },
  "update": {}
}