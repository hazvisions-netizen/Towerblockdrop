# Working together

Use a separate clone per developer. Read AGENTS.md at session start. Store exactly Ben or Haz on one line in .developer.local after confirmation. Git author settings are separate. Never share tokens or edit the other developer's checkout.

## Claim on main

Read and update GitHub directly. Autonomously claim available work and proceed without human relays or mutual approval. Dependencies gate integration. A separate prototype branch or disposable Studio place can proceed before dependencies close, within claimed file boundaries. Never edit another owner's files or bypass exceptional operation locks. If work conflicts, record BLOCKED with the reason and next action, then pick another safe task. Reserve human approval for destructive or irreversible changes, breaking shared interfaces, major architecture decisions and conflicts agents cannot resolve. Preserve acceptance, testing and reviewed integration requirements.

1. Fetch origin. With a clean checkout switch to main and run `git merge --ff-only origin/main`. If a feature is in flight use a separate clean main worktree for register changes. Confirm identity in each worktree.
2. Read docs/TASKS.md on current main. Select only Unclaimed / UNCLAIMED with no ownership or lock conflict. For isolated work, record the branch, allowed files and outstanding integration gates. New tasks use the next unused DA number. Keep IDs forever. Coordinate shared files first.
3. Set your name, CLAIMED, update date and intended branch, e.g. ben/DA-002-build-controls or haz/DA-003-server-limits. Stage only docs/TASKS.md. Check the staged diff, commit the claim and run `git push origin main`.
4. Fetch again and inspect `git show origin/main:docs/TASKS.md`. Verify ID, owner, status, branch and locks. Only then create the named branch from origin/main and begin work. Move the register to IN_PROGRESS.
5. If rejected, fetch and compare both versions. Preserve the other changes. Reapply your register change on latest main only if still available, then push and verify again. Never force-push. If protected, request coordination or a register PR and wait for the verified merge. Stop if ownership changed.

## During work

Keep register updates on latest main using the same fetch, check, commit, push and verify sequence. Keep implementation on one branch per task or closely related claimed group. Fetch regularly and merge main into the feature as needed. Avoid unrelated changes. Coordinate Rounds/Signal, Damage/Scoring, shared configuration, camera/HUD and yard/plot interfaces before concurrent edits.

Only the owner can release a task to Unclaimed / UNCLAIMED. Record the reason and any saved branch. For handover record explicit consent, release, then have the recipient claim remotely. Never assign for someone else. BLOCKED needs a reason and next action.

## Concurrent Team Create

Ben and Haz may edit Drop Anything! (133893526452208, universe 10797496419) concurrently in Team Create. Verify the Studio target, Edit mode, connection, GitHub claim and exact owned script, module and asset paths. Coordinate shared interfaces on GitHub. Compare owned sources and editor buffers before editing. Preserve concurrent work and never edit another developer’s claimed paths. Sync only task changes, commit your Studio drafts for collaborators, verify owned source parity and test. Never publish without approval. Another developer working elsewhere is no blocker.

Reserve an exclusive lock only for full-place restoration or replacement, major architectural migration, destructive global changes, release or rollback. Record operation, owner, scope and date in TASKS on main, push and verify before starting, then explicitly release after handoff. Honor existing exceptional locks. Record migration approval in DECISIONS and TASKS first.

## Delivery

Save work, run [targeted tests](TESTING.md), document actual results, blockers, breaking changes and dependencies. Push the branch with upstream tracking. Update main's register to NEEDS_TESTING. Prefer cross-testing. Integrate by reviewed merge or PR after acceptance checks. Verify the integrated commit on origin/main, then update the row with evidence, date and COMPLETE. Preserve open issues for the next session. No force pushes, silent redesigns or unreviewed feature merges.
