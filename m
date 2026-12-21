Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875020;
	b=bQhaD8Xv/nIncyNydxiF/vENKCQOrbggQ3bpWc/Y6AbzQQS450l1ese0kNorYyF8BPlw
	 bCaLO1UwFiHOvLRRJPzGuXpetZBjrOhaqOXgUKs8IDq4DuPSsljW/zL8l+i0dUY+Xz2wL
	 jKP7kAutZvXAf4RRKnKsbzN8ssPRWOGnhtrMHKgS469GPAB0og3Uyv+r5WJqw+SqiStgv
	 JBTwHqUKzyYIl7XfefLqsn4wjiyxOI+VfvHhR/aANY865xSJ/wpYswuHAWdR4WLYH9JPv
	 CBEV7mAD8qx2f9MI8BBHNC6pDTp2xPt4rrI00w8y649/BimO0Rx4dbDZAcvT7VzDdvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875020;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=tdKIErGMjY2V6Y+PwyegABxjj9ztNWlzcvqE0kAdxL0=;
	b=oC6wvlqRxqb6W62HnO9FdLZqI8W5e5xo07iukn4lVAFXsp0dHtxrFzAtk46rvZhs3hTw
	 WZpdHYXlCLiapgi/hecBCNhnl5mhl9p/pdYARffJMDS+oLLf6DKW+EIym2/7LH5geYwvQ
	 obsGXqCnOWT3KHYj2/zg4IgU+8uLvHbpll5sDo7PZjJIN0kpEEnzRcLXw54Yut+60m6Kr
	 qI3b4Xxvc/dfO6y2tw787QYPUnCr5kNQLKrs/gVHWTUgy0FoSDsdRg5HSYvBhDE3u+9Rf
	 dbCjGhEa1rrhnZ3pd2AIsZnYBtMMjY8fqvttIJ4g5pfhPxaCdCG6yW1XfOc9UQCOFeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXgaEnJj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E34F608792C;
	Mon, 21 Dec 2026 17:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXgaEnJj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 330A11F008B5;
	Mon, 21 Dec 2026 17:43:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875020;
	bh=tdKIErGMjY2V6Y+PwyegABxjj9ztNWlzcvqE0kAdxL0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BXgaEnJjBARRSlxAII3brhBCdrZTVT9pcus4x7pve9O8MsURrBJtN4QILsI/8misE
	 Osu3x36BGzTtiRXLd+mLEqTF3HTw7ZE5XZeBbDsZ2PS4kbfsMyYjM07RqQJO+uIP6o
	 k3iACQAiLQLb4nE7CytFnSr9S61dD6CO/JeYEOTyDvfJ5SdVh3Q8HAxN9tjDwsG+Pe
	 Fp3+HENt1Kt84TWMLg2BtEDIfbq5e9VGmGkhSKIOmFS8gb+w+Skv2g8NsEUJlRnUZz
	 mTs6pSCPol+k495qdao6rK0ZcdGJhed1O4jlJNfIwM9hFsT7WDubeEoNYBCUN/i+EL
	 cuGH2NC623JqA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Mark Brown <broonie@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] selftests: lib.mk: Don't fail install if no modules were built
Date: Mon, 21 Dec 2026 12:05:11 -0500
Message-ID: <20261221171316.1184659-996-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Mark Brown <broonie@kernel.org>

[ Upstream commit 62d432038329456b71643f77ae586165fb1c2c35 ]

The install rule for TEST_GEN_MODS_DIR copies *.ko from the directory
with rsync which fails if there are no modules, for example because the
directory's Makefile skipped building them. Only run rsync if there is
something to install. This currently affects the livepatch suite but it
seems sensible to fix here for added robstness.

Link: https://lore.kernel.org/r/20261014-kselftest-lib-no-modules-v1-1-e4f7208dcb56@kernel.org
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Shuah Khan <skhan@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.6 (YES). It is a one-line fix to the
selftests install rule; it makes no kernel runtime change and applies
cleanly to this tree.

**The bug, confirmed in this tree.** The module install rule in
`tools/testing/selftests/lib.mk:158` runs `rsync test_modules/*.ko`
unconditionally. In this tree the livepatch `test_modules/Makefile`
deliberately skips building when `KDIR` (`/lib/modules/$(uname
-r)/build`) is missing. That skip arrived with 54ee3526796f5 in v6.9. In
that case the glob matches nothing and rsync exits with code 23. That
aborts the livepatch install partway: `config` and the include headers
are never installed. With `FORCE_TARGETS=1` the whole `kselftest-
install` fails. I reproduced the old and new rules with a small makefile
and the results matched.

**Verdict: YES**

## Phase 1: Commit message
- **1.1 Subject:** `selftests: lib.mk:`, verb "Don't fail". It fixes a
  failing install when no modules were built.
- **1.2 Tags:**
  - `Link:` points to the lore submission.
  - Author SoB: Mark Brown (broonie@kernel.org).
  - Committer SoB: Shuah Khan, the kselftest maintainer.
  - There is no Fixes:, Reported-by:, Tested-by: or Reviewed-by: tag.
- **1.3 Body:**
  - Root cause: the `TEST_GEN_MODS_DIR` install rule copies `*.ko` with
    rsync, and rsync fails when no modules exist, for example when the
    directory's Makefile skipped building them.
  - Symptom: `make install` fails.
  - Currently affected suite: livepatch.
  - The fix only runs rsync if there is something to install.
- **1.4 Hidden fix?** No, it is an explicit build/install fix.

## Phase 2: Diff
- **2.1 Scope:** one file, +1/−1, in the `INSTALL_MODS_RULE` macro.
  Surgical.
- **2.2 Before and after:**
  - Before: rsync ran whenever `INSTALL_LIST` (the module dir name) was
    non-empty.
  - After: rsync runs only if `$(wildcard $(INSTALL_LIST)/*.ko)` is non-
    empty.
  - The `mkdir` of the destination directory is unchanged.
- **2.3 Category:** build fix (selftests install), a logic fix for an
  empty-glob case.
- **2.4 Quality:**
  - The wildcard is evaluated relative to the same working directory as
    the rsync glob. The install rule depends on `all`, which depends on
    `gen_mods_dir` (lib.mk:100-101), so modules are built before the
    check runs.
  - When modules exist, behaviour is identical; I verified this.
  - No kernel code is touched.

## Phase 3: Git history
- **3.1 Blame:** the rsync line comes from 6727980b67852d (Marcos Paulo
  de Souza, 2024-01). The livepatch KDIR skip comes from 54ee3526796f5.
  `git describe --contains` puts both in the v6.9 merge window, so the
  bug has existed since v6.9.
- **3.2 Fixes: tag:** none. The effective culprits above are both in
  this tree.
- **3.3 File history:** recent lib.mk changes are unrelated (header
  centralisation, clang warnings). The commit is standalone, not part of
  a series.
- **3.4 Author:** Mark Brown is a frequent kselftest contributor and
  runs CI-facing selftest fixes. It was picked up by the kselftest
  maintainer.
- **3.5 Dependencies:** none. It uses only GNU make `$(wildcard)`.

## Phase 4: Mailing list
- **4.1** `b4 dig -c 62d4320383294 -a` finds a single revision, v1
  (2026-10-14). The only reply is Shuah: "Thanks. I picked this up for
  7.4-rc1". There were no NAKs or concerns.
- **4.2** It was sent To Shuah Khan, Cc linux-kselftest and LKML, so the
  maintainer reviewed and applied it.
- **4.3** No bug report link; the trigger is described in the commit
  message.
- **4.4** Standalone patch.
- **4.5** The lore subject search for stable discussion timed out, so
  stable-list discussion is unverified.

## Phase 5: Semantic analysis
- **5.1** The only change is in the `INSTALL_MODS_RULE` macro.
- **5.2 Users:** the macro is used by `INSTALL_RULE`, which runs from
  `install:` in every selftest that sets `TEST_GEN_MODS_DIR`:
  - livepatch (`test_modules`)
  - mm (`page_frag`)
  - net/bench (`page_pool`)
- **5.3** The callees are `mkdir` and `rsync` only.
- **5.4 Reachability:** `make kselftest-install` or `make -C
  tools/testing/selftests install` on a build host without
  `/lib/modules/$(uname -r)/build`, which is typical for CI and cross
  builds. The top-level loop (Makefile:293-303) hides a per-target
  failure unless `FORCE_TARGETS` is set; with it, the whole install
  exits.
- **5.5 Similar patterns:** the mm/page_frag and net/bench Makefiles
  have no skip logic, so they fail at build time rather than install
  time. Livepatch is the one currently hit, as the commit says.

## Phase 6: Local tree
- **6.1** v7.3.6. The buggy line is present at lib.mk:158, and the
  livepatch skip logic is present.
- **6.2** `git apply --check` succeeds with "Hunk #1 succeeded at 155
  (offset -1 lines)".
- **6.3** No earlier or alternative fix is in the tree.

## Phase 7: Subsystem
- **7.1** `tools/testing/selftests`. This is test infrastructure:
  peripheral for kernel runtime, but important for stable validation CI.
- **7.2** Active; lib.mk changes regularly.

## Phase 8: Impact and risk
- **8.1 Who is affected:** anyone installing kselftests (livepatch
  target) without kernel-devel headers, mainly CI farms and distro test
  packaging.
- **8.2 Trigger:** deterministic whenever `KDIR` is absent. This is not
  a security issue.
- **8.3 Severity:**
  - The selftest install fails and the livepatch install is left
    incomplete (`config` and includes are missing).
  - With `FORCE_TARGETS`, the entire install aborts.
  - Kernel runtime is unaffected, so this is MEDIUM for test
    infrastructure.
- **8.4 Benefit vs risk:** moderate benefit (stable trees are validated
  with kselftests, and this removes a spurious install failure). Risk is
  essentially zero: one makefile line, identical behaviour when modules
  exist, no kernel code.

## Phase 9: Synthesis
- **For:**
  - It fixes a real, deterministic install failure present since v6.9
    and in this tree.
  - It is a one-line build/install fix in an exception category stable
    routinely takes.
  - The maintainer applied it with no objections.
  - It applies cleanly, and I checked its behaviour directly.
- **Against:** it affects only selftests and has no kernel runtime
  impact.
- **Unresolved:** whether it was discussed on the stable list (the
  search timed out).
- **Stable rules checklist:**
  1. Obviously correct: PASS (verified by a standalone make
     reproduction).
  2. Real bug: PASS (rsync error 23 when no `.ko` exists).
  3. Important: PASS under the build-fix exception (the selftest install
     breaks).
  4. Small: PASS (+1/−1).
  5. No new features: PASS.
  6. Applies: PASS (clean, offset −1).
- **Exception category:** build fix (selftests install).

## Verification
- [Phase 1] Read the commit message and tags; there are no Fixes:,
  Reported-by: or Tested-by: tags.
- [Phase 2] Read the diff: one line in `INSTALL_MODS_RULE`, rsync now
  guarded by `$(wildcard ...)`.
- [Phase 2] Reproduction with a standalone makefile:
  - Old rule on an empty module dir gives `rsync ... link_stat ...
    failed`, code 23, and `make` fails, so later recipe lines never run.
  - New rule returns 0 and continues.
  - New rule with an `a.ko` present still copies it.
- [Phase 2] lib.mk:100-101 confirms `all` depends on `gen_mods_dir`, so
  modules are built before install runs.
- [Phase 3] `git blame` shows the line came from 6727980b67852d. `git
  describe --contains` puts it and 54ee3526796f5 (livepatch KDIR skip)
  in the v6.9 merge window, and both are in this tree.
- [Phase 3] Located upstream as 62d4320383294 (next-20261016); no
  follow-up commits referencing it in master for selftests.
- [Phase 4] `b4 dig -a` found v1 only. A lei fetch of the thread shows
  Shuah's "picked this up for 7.4-rc1" and no objections.
- [Phase 4] The lore stable-discussion search timed out: UNVERIFIED.
- [Phase 5] `git grep TEST_GEN_MODS_DIR` found livepatch, mm/page_frag
  and net/bench. Only livepatch's Makefile has a skip-build path.
- [Phase 5] The top-level selftests Makefile install loop (lines
  293-303) ignores per-target failure unless `FORCE_TARGETS` is set.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check` of the
  upstream patch succeeds with offset −1.
- UNVERIFIED: how often CI hits this in practice, since there is no
  external report.

Cleanup: I couldn't delete the scratch makefile test dir `/tmp/mk-62d43`
because it had become my working directory and the safety check blocked
removing it. It's small and safe to remove: `rm -rf /tmp/mk-62d43`. The
lore scratch dir `/tmp/lei-62d43` was removed.

**YES**

 tools/testing/selftests/lib.mk | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/lib.mk b/tools/testing/selftests/lib.mk
index 79f3a509da494..87733beedf587 100644
--- a/tools/testing/selftests/lib.mk
+++ b/tools/testing/selftests/lib.mk
@@ -155,7 +155,7 @@ endef
 
 define INSTALL_MODS_RULE
 	$(if $(INSTALL_LIST),@mkdir -p $(INSTALL_PATH)/$(INSTALL_LIST))
-	$(if $(INSTALL_LIST),rsync -a --copy-unsafe-links $(INSTALL_LIST)/*.ko $(INSTALL_PATH)/$(INSTALL_LIST))
+	$(if $(wildcard $(INSTALL_LIST)/*.ko),rsync -a --copy-unsafe-links $(INSTALL_LIST)/*.ko $(INSTALL_PATH)/$(INSTALL_LIST))
 endef
 
 define INSTALL_RULE
-- 
2.53.0

