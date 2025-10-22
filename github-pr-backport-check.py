# https://gitlab.cee.redhat.com/mmccausl/tech-writer-resources/-/blob/main/git/github-pr-backport-check.py?ref_type=heads
import requests
import webbrowser

def check_my_prs_for_backports(url, no_results_found_message):
    response = requests.get(url)
    if response.status_code == 200:
        if no_results_found_message in response.text:
            print("No action needed - all your merged PRs have associated backports")
        else:
            print(f"Action needed - you have a merged PR that needs a backport: {url}")
            webbrowser.open(response.url)
    else:
        print("Failed to retrieve the page. Please try again.")

#This is the URL that contains the specific PR filter criteria
#Update this to replace michellemacrh with your GitHub username
github_url = "https://github.com/ansible/aap-docs/pulls?q=author%3Aariordan-redhat+base%3Amain+is%3Amerged+is%3Apr+-label%3A%22Backported+to+2.4%22%2C%22Backported+to+2.3%22%2C%22Backported+to+2.2%22%2C%22Backported+to+2.1%22%2C%22Backported+to+2.0-ea%22%2C%22Backported+to+1.2%22%2C+%22Backports+Confirmed%22+"

#This is the text that's displayed on the PR screen when no results are returned for the filter.
#It is taken directly from GitHub.
no_results_found_message = "No results matched your search"

check_my_prs_for_backports(github_url, no_results_found_message)

