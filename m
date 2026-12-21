Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874760;
	b=0aYbRmQteYrW5wuWEvX6GenPrSIIMhYfOFKH3YCPqHSpOiM/wQpdH55uba2Ko6VAu2v1
	 IxiG//C0h81t0Sfm76dkFpMP6ItxZ9jUU7kkW60q960gD5ObD0llTNEC08R68IYhgcGbf
	 YWaHSknbKz/eyeDq94FIn8SI7htv67ekXlkSEmczBPS18UylOm9TEXZfjImjAtQt8VR/w
	 x900pFgbWJxwg7fuarBQ/RDN1edny2bC1/zjR0xwF3lnHSNtHZSXxzvWkcJTaWIDfYbmd
	 lHAC/qxx6iyk2J/VIKSnrByF3DVXqUj/ip7FXPjZcBZEEIOm3VOehKm39oedXAuc3FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874760;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=4SIe09Vhgd7ea0kwjiK0qX0fQrwi2u7gHgi6kv+h2Q0=;
	b=C2A9ykrz1vNk8oKuRgWFFa7BFgly7lUnbVg3RHoPhzDJho7Rygc6VcZ0OX7oDkYRjTzW
	 3/l+w83sg0xeeCkdOXWceNm7IyHn7ZxmS8RDkNrn+fjaIzyPA/u5FYTmCar1eXrteiQwm
	 268YNQVPaM3NHb/Z9SfuAvpeRoOKlAL1pAQyF0JEgLR8vl+v8OlaXu1eqnglp+bj3pLV3
	 YOOvaXAbSNuVGsdgHsO+LYRg7b2O2vXqUeqP7v92LKyQYF/pAQAZE4VuiZrycvf4MbAh9
	 1s6cpv6/44LIagEYh4uO0jv/uDh8/r5LnqBT+IL+1rRq//UW8i/13vTwlHBkzWsJ/FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgvpJxtI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B2BF606CB4D;
	Mon, 21 Dec 2026 17:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgvpJxtI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C3331F000DD;
	Mon, 21 Dec 2026 17:39:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874760;
	bh=4SIe09Vhgd7ea0kwjiK0qX0fQrwi2u7gHgi6kv+h2Q0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QgvpJxtIWJG7GzHZi6n7VBChEUftAts+OuhVBotBzPlRzy+RcE5xGMVDR/+kaR/M2
	 Xsw7YU9/sd7crNEfUhAHcJvmuE+3kEvpIcMLgcdiIYZFKZdj47Hd02tMsLgKrrQYw8
	 xqMWkKlp2n9WtRqUl6J0Ewr3EC5Fswm19iBgPGvx2ywcpZJPAgnuNx+xNeeVvs2wfD
	 k3pVTS9e7itVxDsNPSMktV/z582PqZldgOAHx47FB1yNtr/cBFVcyjT9HbCTdPNDjL
	 /lV3xdlamTVNa7jAJK5s5d2lypVS1r0BeR5JGE5Nu2kdTTzqjLHLCUfH0vfKC/fHOc
	 v9vZAVttvulxA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Hangbin Liu <liuhangbin@kylinos.cn>,
	Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] selftests: netdevsim: add TEST_INCLUDES to Makefile
Date: Mon, 21 Dec 2026 12:02:40 -0500
Message-ID: <20261221171316.1184659-845-sashal@kernel.org>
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

From: Hangbin Liu <liuhangbin@kylinos.cn>

[ Upstream commit 879e280b8486d4612ad1aa050d6fada2dd80cf1c ]

Some netdevsim selftests source forwarding/lib.sh and other files, but
the Makefile doesn't have TEST_INCLUDES targets, which makes

  make INSTALL_PATH=/tmp/kself TARGETS=drivers/net/netdevsim \
     -C tools/testing/selftests install

failed to install related lib files. Add TEST_INCLUDES to the Makefile
to install the dependencies.

Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
Reviewed-by: Simon Horman <horms@kernel.org>
Link: https://patch.msgid.link/20260910-nsim_lib-v1-1-0be0d49eaa42@kylinos.cn
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `879e280b8486` to the checked-out **v7.3.6** tree. I reproduced
the packaging bug. A fresh netdevsim-only install returned success and
listed 15 tests, but omitted five shell libraries that nine of those
tests use directly or indirectly. The patch applied cleanly and
installed all five at the paths the scripts expect. Every previously
installed file remained byte-identical.

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `selftests: netdevsim`, the verb is
  `add`, and the intent is to declare shared shell libraries for
  installation with the test collection.
- **1.2 Record:** The complete commit trailers are `Signed-off-by:
  Hangbin Liu <liuhangbin@kylinos.cn>`, `Reviewed-by: Simon Horman
  <horms@kernel.org>`, the linked `Link:` trailer, and `Signed-off-by:
  Jakub Kicinski <kuba@kernel.org>`. There is no `Fixes:`, `Reported-
  by:`, `Tested-by:`, `Acked-by:`, or `Cc:` trailer. [Commit’s Link targ
  et](https://patch.msgid.link/20260910-nsim_lib-v1-1-
  0be0d49eaa42@kylinos.cn)
- **1.3 Record:** The author gives a concrete trigger, `make -C
  tools/testing/selftests TARGETS=drivers/net/netdevsim
  INSTALL_PATH=/tmp/kself install`. The missing dependency declaration
  leaves the installation incomplete. The message names no affected
  version and contains no crash report. Locally, `make` exited zero. The
  visible error occurred when an installed script tried to load a
  library.
- **1.4 Record:** The additive subject describes a bug fix. Existing
  tests already require these files, and the install target promises a
  runnable test collection.

### Phase 2 — Diff

- **2.1 Record:** One hunk adds eight lines and removes zero in the
  [netdevsim Makefile](/home/sasha/linux-
  cve/tools/testing/selftests/drivers/net/netdevsim/Makefile:21). It
  changes no function.
- **2.2 Record:** Previously, the manifest listed the test programs and
  their local `ethtool-common.sh` helper. The new `TEST_INCLUDES` lists
  `net/forwarding/{devlink_lib.sh,fib_offload_lib.sh,lib.sh}`,
  `net/lib.sh`, and `net/lib/sh/*.sh`. The wildcard expands to
  `defer.sh` on this checkout.
- **2.3 Record:** This is an installation-manifest error. The existing
  `INSTALL_INCLUDES` rule preserves paths relative to the selftests
  root, so a script installed under `drivers/net/netdevsim` can resolve
  `../../../net` exactly as it does in the source tree. [Install
  rule](/home/sasha/linux-cve/tools/testing/selftests/lib.mk:112)
- **2.4 Record:** The fix uses the documented mechanism for dependencies
  shared across selftest directories. Comparing fresh installs showed
  exactly five added files, zero removals, and zero changes to existing
  files. Regression risk is very low. [Kselftest
  documentation](/home/sasha/linux-cve/Documentation/dev-
  tools/kselftest.rst:289)

### Phase 3 — Git history

- **3.1 Record:** `8ff25dac88f6` introduced the netdevsim Makefile and
  listed `fib.sh` without its shared libraries. Blame traces the
  forwarding-library imports in `fib.sh` back to `ffdc5149c5e2`, before
  the Makefile existed. The packaging omission dates to the v6.9
  development cycle and is present in this checkout.
- **3.2 Record:** There is no `Fixes:` target to follow. I verified the
  introducing Makefile commit independently by inspecting its diff and
  checking ancestry.
- **3.3 Record:** `d01f8136d46b` fixed an earlier install omission by
  adding the local `ethtool-common.sh`. It left the shared `net/`
  dependencies uncovered. The candidate stands alone.
- **3.4 Record:** Hangbin Liu is a recurring networking-selftest
  contributor. `d9d836bfa5e6` previously moved a helper into
  `net/lib.sh`. The candidate was Liu’s only change in the netdevsim
  selftest directory in the submission window checked. `MAINTAINERS`
  names Jakub Kicinski as netdevsim maintainer. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:18825)
- **3.5 Record:** `2a0683be5b4c` introduced shared-script
  `TEST_INCLUDES` support and is an ancestor of local `HEAD`. All five
  source files exist. No prerequisite backport is needed.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the upstream commit by patch ID. It
  found one revision, v1, submitted to `net-next` on September 10, 2026.
  Simon Horman supplied his review without requesting changes. The
  three-message thread contains no objection or stable nomination. [Subm
  ission](https://lore.kernel.org/netdev/20260910-nsim_lib-v1-1-
  0be0d49eaa42@kylinos.cn/) · [Review](https://lore.kernel.org/netdev/20
  260911103642.GB48209@horms.kernel.org/)
- **4.2 Record:** Original recipients included netdevsim maintainer
  Jakub Kicinski, selftest maintainer Shuah Khan, the networking
  maintainers, and the `netdev`, `linux-kselftest`, and `linux-kernel`
  lists. Horman’s reply establishes his review. [Thread](https://lore.ke
  rnel.org/netdev/20260910-nsim_lib-v1-1-0be0d49eaa42@kylinos.cn/)
- **4.3 Record:** The author said they knew of no prior installation
  error report. A separate lore search found the submission and review.
  The number of affected users is unverified. [Submission](https://lore.
  kernel.org/netdev/20260910-nsim_lib-v1-1-0be0d49eaa42@kylinos.cn/)
- **4.4 Record:** The archive and `b4 dig -a` identified a single patch.
  No companion patch or later revision surfaced. [Submission](https://lo
  re.kernel.org/netdev/20260910-nsim_lib-v1-1-0be0d49eaa42@kylinos.cn/)
- **4.5 Record:** Stable-list searches by subject and by the missing
  library returned `No results found`. I found no stable-specific
  technical objection or request.

### Phase 5 — Code semantics

- **5.1 Record:** The diff modifies a Make variable. The existing
  consumers are the `install` recipe and the out-of-source branch of
  `run_tests` in `lib.mk`. [Consumers](/home/sasha/linux-
  cve/tools/testing/selftests/lib.mk:130)
- **5.2 Record:** Eight installed programs directly source
  `net/forwarding/lib.sh` — `devlink.sh`, `devlink_in_netns.sh`,
  `devlink_trap.sh`, `fib.sh`, `fib_notifications.sh`, `hw_stats_l3.sh`,
  `nexthop.sh`, and `psample.sh`. A ninth, `peer.sh`, directly sources
  `net/lib.sh`. [Forwarding import](/home/sasha/linux-cve/tools/testing/
  selftests/drivers/net/netdevsim/devlink_in_netns.sh:8) · [Peer
  import](/home/sasha/linux-
  cve/tools/testing/selftests/drivers/net/netdevsim/peer.sh:5)
- **5.3 Record:** `fib.sh` also sources `fib_offload_lib.sh` and
  `devlink_lib.sh`. The forwarding library sources `net/lib.sh`, which
  in turn sources `lib/sh/defer.sh`. This accounts for every file the
  candidate installs. [FIB imports](/home/sasha/linux-
  cve/tools/testing/selftests/drivers/net/netdevsim/fib.sh:41) ·
  [Forwarding dependency](/home/sasha/linux-
  cve/tools/testing/selftests/net/forwarding/lib.sh:132) · [Defer
  dependency](/home/sasha/linux-
  cve/tools/testing/selftests/net/lib.sh:5)
- **5.4 Record:** The installed `run_kselftest.sh` reads the generated
  test list, enters the collection directory, and invokes the scripts.
  Their imports execute in userspace during startup. I verified this
  path with the installed runner. [Runner](/home/sasha/linux-
  cve/tools/testing/selftests/run_kselftest.sh:154)
- **5.5 Record:** The sibling `team` collection already uses
  `TEST_INCLUDES` for the same forwarding, network, and defer libraries.
  [Team Makefile](/home/sasha/linux-
  cve/tools/testing/selftests/drivers/net/team/Makefile:15)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. An install from this checkout reproduced the omission.
  Both the checked-out Makefile and the candidate’s preimage have blob
  ID `9808c2fbae9e8`.
- **6.2 Record:** `git apply --check` passed against the checkout. I
  then applied the exact upstream diff to a temporary export of the
  relevant `HEAD` files and repeated the top-level install. Both
  installs listed the same 15 tests. The patched install contained all
  five libraries, byte-identical to their sources.
- **6.3 Record:** The earlier `ethtool-common.sh` fix is present.
  Inspection of the manifest, path-limited history, and the unpatched
  install found no equivalent fix for the shared libraries.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** in runtime scope. The only changed file
  belongs to the netdevsim networking selftests. The patch changes test
  packaging and touches no kernel or driver code.
- **7.2 Record:** The directory is actively maintained. Its local
  history includes an August 2026 test-flakiness fix and April 2026
  devlink test additions.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is people packaging or running
  the standalone netdevsim kselftests, including systems testing a
  stable kernel from an installed test bundle.
- **8.2 Record:** A fresh install of this single target is sufficient. I
  reproduced the omission as UID 1000, without starting a simulated
  device. The failure is deterministic for that install layout.
- **8.3 Record:** **MEDIUM for test infrastructure.** Before the fix,
  `devlink_in_netns.sh` under `bash -e` exited 1 at its missing import.
  Afterward it reached its intended privilege check and exited with
  kselftest skip status 4. The installed runner reported a valid TAP
  skip. The `peer.sh` library-loading check also went from exit 1 to
  exit 0.
- **8.4 Record:** The benefit is restoring startup dependencies for nine
  of 15 listed programs. The risk is very low because the change uses an
  existing installer rule and the measured package difference consists
  solely of the five expected libraries.

### Phase 9 — Stable decision

- **9.1 Record:** The reproduced failure, successful install comparison,
  clean application, independent review, and existing prerequisite
  support the backport. The benefit is confined to selftest users. Full
  privileged networking assertions and the number of affected
  deployments remain unverified.
- **9.2 Record:** Applying the local [stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:10) gives the following results.

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Fresh installs, file
  comparisons, and two script-startup checks |
  | Fixes a real user-visible bug | PASS | A successful standalone
  install omitted required files |
  | Important issue | PASS | The omission breaks dependency loading for
  most of this installed collection |
  | Small and contained | PASS | Eight added lines in one selftest
  Makefile |
  | No new feature or API | PASS | Packages helpers already consumed by
  existing tests |
  | Applies to the local tree | PASS | Identical preimage and clean
  application of the upstream diff |

- **9.3 Record:** The applicable exception is a **build-system fix**,
  specifically a kselftest install-target fix.
- **9.4 Record:** Carry the upstream change unchanged into this
  checkout.

### Verification

- **Phase 1.** Located the exact subject using path-limited history.
  `git show` confirmed the upstream SHA, body, author, committer, and
  four trailers.
- **Phase 2.** `git show --patch --stat` and `git diff --numstat`
  confirmed one Makefile, `+8/−0`. Read `lib.mk` and the kselftest
  documentation to verify that the rule preserves dependency paths.
- **Phase 3.** Used line-limited blame, inspected the introducing
  commits, and ran path-limited file, author, and prerequisite searches.
  `git merge-base --is-ancestor` placed the original Makefile after
  v6.8, in v6.9-rc1 and local `HEAD`. It also confirmed the installer
  prerequisite in `HEAD` and the candidate in upstream mainline.
- **Phase 4.** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes. Read
  all three archived messages. Direct web and Atom requests failed, and
  one stable search retry returned HTTP 503. The archive’s mbox
  interface succeeded for the original discussion and explicitly
  returned `No results found` for the stable queries.
- **Phase 5.** Searched tracked shell imports and read the runner, both
  installer rules, the shared libraries, and sibling Makefiles. This
  identified nine direct consumers and the transitive dependency on
  `defer.sh`.
- **Phase 6.** Checked the version, Makefile blob IDs, related local
  history, and clean patch application. Ran the top-level install from
  the checkout and from temporary before-and-after source exports. The
  checkout matched the unpatched export apart from Git’s generated
  `VERSION` file. Compared the complete before-and-after file
  inventories and contents.
- **Phase 7.** Read the `NETDEVSIM` and `KERNEL SELFTEST FRAMEWORK`
  maintainer entries and the latest 20 commits scoped to the netdevsim
  test directory.
- **Phase 8.** Checked the UID, ran the `peer.sh` import sequence and
  `devlink_in_netns.sh` startup before and after patching, and invoked
  the installed runner for the latter. Privileged device assertions were
  skipped.
- **Phase 9.** Checked the six criteria against the local stable rules,
  using the observed packaging failure and installation results as the
  basis for the decision.

**YES**

 tools/testing/selftests/drivers/net/netdevsim/Makefile | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/testing/selftests/drivers/net/netdevsim/Makefile b/tools/testing/selftests/drivers/net/netdevsim/Makefile
index 9808c2fbae9e8..bb90fe89d9a18 100644
--- a/tools/testing/selftests/drivers/net/netdevsim/Makefile
+++ b/tools/testing/selftests/drivers/net/netdevsim/Makefile
@@ -22,4 +22,12 @@ TEST_FILES := \
 	ethtool-common.sh
 # end of TEST_FILES
 
+TEST_INCLUDES := \
+	$(wildcard ../../../net/lib/sh/*.sh) \
+	../../../net/forwarding/devlink_lib.sh \
+	../../../net/forwarding/fib_offload_lib.sh \
+	../../../net/forwarding/lib.sh \
+	../../../net/lib.sh \
+# end of TEST_INCLUDES
+
 include ../../../lib.mk
-- 
2.53.0

