# bin/ci komutuyla calisir, surekli entegrasyon (CI) adimlarini tanimlar

CI.run do
  step "Setup", "bin/setup --skip-server" # bagimliliklari kurar

  step "Style: Ruby", "bin/rubocop" # kod stilini kontrol eder

  step "Security: Gem audit", "bin/bundler-audit" # gem'lerde bilinen acik var mi kontrol eder
  step "Security: Yarn vulnerability audit", "yarn audit"
  step "Security: Importmap vulnerability audit", "bin/importmap audit"
  step "Security: Brakeman code analysis", "bin/brakeman --quiet --no-pager --exit-on-warn --exit-on-error" # guvenlik taramasi
  step "Tests: Rails", "bin/rails test" # testleri calistirir
  step "Tests: Seeds", "env RAILS_ENV=test bin/rails db:seed:replant" # seed verisinin test ortaminda calistigini dogrular

  # Optional: Run system tests
  # step "Tests: System", "bin/rails test:system"

  # Optional: set a green GitHub commit status to unblock PR merge.
  # Requires the `gh` CLI and `gh extension install basecamp/gh-signoff`.
  # if success?
  #   step "Signoff: All systems go. Ready for merge and deploy.", "gh signoff"
  # else
  #   failure "Signoff: CI failed. Do not merge or deploy.", "Fix the issues and try again."
  # end
end
