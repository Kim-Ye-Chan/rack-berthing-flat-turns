# Verifiable history of the working repository
`history.pack` holds every commit (32) and every directory listing (tree) of the local repository behind the paper, and the contents of the test plans, main scripts, solvers and result tables. Other file contents are left out: third-party papers used for the literature check, a Lean toolchain, private notes and bulky raw output.
Git names each object by a hash of its content, so the commits here are the originals: their hashes equal those in Appendix G and `commit_log.txt`, and nothing in them could be changed without changing the hashes.

    bash ./open_history.sh            # needs only git; creates history.git
    git -C history.git log --format='%h %ad %s' --date=iso
    git -C history.git log --format=%h -- e2e/PLAN_E2E.md        # commits that changed a plan
    git -C history.git show d94bdf58:e2e/PLAN_E2E.md             # the plan as it was then
    git -C history.git ls-tree -r --name-only d94bdf58 e2e       # which files existed at that commit

Showing a file whose content is left out gives "bad object" or a similar message.
What this does not show: commit times come from the clock of the author's machine and no outside party recorded them, so the history shows a consistent order of commits, not independent proof of the times. Where a plan was committed only after its runs, Table 7 of the paper says so.
