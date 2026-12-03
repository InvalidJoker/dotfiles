
# Herd injected PHP binary.
eval "$(starship init zsh)"
export PATH=$PATH:$(go env GOPATH)/bin
alias dev-prod="git push origin dev:prod"

export PATH="/opt/homebrew/opt/llvm/bin:$PATH"

# bun completions
[ -s "/Users/jannis/.bun/_bun" ] && source "/Users/jannis/.bun/_bun"

# terminal-wakatime setup
#export PATH="$HOME/.wakatime:$PATH"
#eval "$(terminal-wakatime init)"

alias ssh='TERM=xterm-256color ssh'
export PATH="/opt/homebrew/opt/mysql-client/bin:$PATH"
export EDITOR="zed --wait"
export VISUAL="$EDITOR"

alias killport='f() { local pid=$(lsof -ti:"$1"); [[ -n $pid ]] && kill -9 $pid || echo "Nothing running on port $1"; }; f'

gh_pr_review_threads() {
  local pr="$1"

  gh api graphql -f query="
    query {
      repository(owner: \"$(gh repo view --json owner --jq '.owner.login')\",
                 name: \"$(gh repo view --json name --jq '.name')\") {
        pullRequest(number: $pr) {
          id
          reviewThreads(first: 100) {
            nodes {
              id
              isResolved
              path
              line
              comments(first: 10) {
                nodes {
                  id
                  databaseId
                  body
                  author {
                    login
                  }
                }
              }
            }
          }
        }
      }
    }
  " | jq '
    .data.repository.pullRequest.reviewThreads.nodes
    | map(select(.isResolved == false))
  '
}
gitlab_mr_review_threads() {
  local mr="$1"

  glab api \
    "projects/:fullpath/merge_requests/${mr}/discussions?per_page=100" |
    jq '
      map(
        select(any(.notes[]; .resolvable == true and .resolved == false))
      )
      | map({
          id,
          isResolved: false,
          path: (
            .notes[]
            | select(.resolvable == true and .resolved == false)
            | .position.new_path // .position.old_path
          ),
          line: (
            .notes[]
            | select(.resolvable == true and .resolved == false)
            | .position.new_line // .position.old_line
          ),
          comments: [
            .notes[]
            | {
                id: (.id | tostring),
                databaseId: .id,
                body,
                author: .author.username
              }
          ]
        })
    '
}

# pnpm
export PNPM_HOME='/Users/jannis/Library/pnpm'
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end
export PATH="$HOME/.local/bin:$PATH"

# nub
export PATH="$HOME/.nub/bin:$PATH"
