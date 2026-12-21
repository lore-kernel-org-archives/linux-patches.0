Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874332;
	b=Pz/4uOSCgb7ixHKTmZ/HCEgMBjfFlZfBSUrdbe/SAVh9ibbtK1T/6FL72STZA7nA7Mvv
	 ClkBi01mPoeUu9rc61mghh/DO486ANRxOz36xhvgnlO70nUH/Es9XB0pM0cZOarVh+WJy
	 v0BwkvnAq+iegrBSTpstPHPqnz6PBsuxYQRZqh+XIVPqwHCg+Cw3JJoKOLr4lVIBfvq4q
	 akPxBxZG6hYtaGF4GsRpoCMznd3npguXWhvyYW4vF0vABmhvkVpfp/m1UVpK4ex66VwRK
	 TtIQ/x/nNh6DddldEwDrBLRw4DIr/gKStWla2XHOFoE4PxbcIHoJDvpug4QgMjS7iCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874332;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=EORhG+A1UHV1eQ3R9QGLlwb1hKFIB8XeO3vyIATT7g4=;
	b=pDyc3ffewDHTiKRqo/ye83FnsNGsY4WffgHw5BaweouIuFO5j1tj8vm0uW36KHBWFOO4
	 zLXAPqQgy9qN6oKcGoP+5TlysGs5946SGS5lHUK5ysuHEX/ZMC5XqOOh9dKi8S/Ocr+HJ
	 mqnonP2rTDrpmSNarppk39unbElKQk/6YQR9oS9HX/cBkomSGMw0C+H1Hul/T+lVcfWm5
	 uq9zhgyhjd8SSBuC9OPR0saNOlf7GRc1xKBBd9ZJqxjqiJYP4wZg4Yr9f5fsdbZYJ2zP5
	 r+oQyVcm4lePHFBVqhXjCWRTNYiZn1HaWVOHi/bLtk2NeQGj7ofqQY7FLVDrEaLeIXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVEJLIYM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799C8609BFCB;
	Mon, 21 Dec 2026 17:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BVEJLIYM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E01911F000DB;
	Mon, 21 Dec 2026 17:32:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874332;
	bh=EORhG+A1UHV1eQ3R9QGLlwb1hKFIB8XeO3vyIATT7g4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BVEJLIYMuiuJtomdw3AizR7rF2b64p36u3tUsdDw0+sfmvR3ZAvVZ44Yc1yu17ueB
	 oF/5A/SPhN73J7r9gj6HUUWKDH31YZ/HzJJYYvGeqC0eyW6Jqz6mSt+5Dqthr1KZpK
	 iwcUsVlrwWZ+hJkf8yZMIJ/UDDNrJyd5nLe4kf325beMWpu5zNzaB2Z+e8GkZzb8oX
	 Mg8d2emas/ub6dFdo282WSMSvVuaoxWNXBbPKYN+TFv4gBjiNrPTTJptGmYKMD8gcu
	 odSCHIaRrLKKr6AQNd8DNEsNLzyoqiP09hLEgX84GHI0qrC3yyV4pB0HVN779hNCo7
	 hsJEQtN+IMJLw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Sasha Levin <sashal@kernel.org>,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] wifi: ath9k: uninline ar9003_paprd_create_curve() helpers
Date: Mon, 21 Dec 2026 11:58:39 -0500
Message-ID: <20261221171316.1184659-604-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Johannes Berg <johannes.berg@intel.com>

[ Upstream commit 763b13f622e2758726e8e3ecaef819db8fa0430a ]

ar9003_paprd_create_curve() calls the two helpers, but
if they get inlined the stack can exceed 1k with clang,
causing warnings/errors. Mark the two helpers to not be
inlined due to stack ("noinline_for_stack") to fix that.

Acked-by: Toke Høiland-Jørgensen <toke@toke.dk>
Link: https://patch.msgid.link/20261103164331.d661e4447139.I759358de0d74f858b9410a5db6918cd7e12dd877@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The checked-out **Linux v7.3.6** tree has a reproducible Clang build
failure that commit `763b13f622e2` fixes. With ath9k enabled, generic
KASAN enabled, KASAN stack instrumentation disabled, and a 1,024-byte
frame limit treated as an error, Clang 21.1.8 rejected
`ar9003_paprd_create_curve()` with a **1,032-byte frame**. After
applying the patch, the caller used **112 bytes**, the larger helper
used **984 bytes**, and the object compiled. [Compiler
error](/tmp/ath9k-stack-uvQo5C/strict.before.log:1) · [Patched frame
measurements](/tmp/ath9k-stack-uvQo5C/kasan_nostack.after.su)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `wifi: ath9k`. The action is “uninline” two
  power-amplifier predistortion (PAPRD) calibration helpers to keep
  Clang’s caller frame within its configured limit.
- **1.2 Record:** The complete trailers are `Acked-by: Toke Høiland-
  Jørgensen <toke@toke.dk>`, `Link:` to the November 3 submission, and
  `Signed-off-by: Johannes Berg <johannes.berg@intel.com>`. There is no
  `Fixes:`, `Reported-by:`, `Tested-by:`, `Reviewed-by:`, or stable
  `Cc:` trailer. [Commit and exact trailer values](https://kernel.google
  source.com/pub/scm/linux/kernel/git/ath/ath/%2B/763b13f622e2758726e8e3
  ecaef819db8fa0430a) · [Submission](https://patch.msgid.link/2026110316
  4331.d661e4447139.I759358de0d74f858b9410a5db6918cd7e12dd877@changeid)
- **1.3 Record:** Berg attributes the diagnostic to Clang inlining the
  two helpers. The message describes a compile warning or error above 1
  KiB. It gives no affected release, exact configuration, stack trace,
  or runtime failure.
- **1.4 Record:** This is an explicit build fix. The local before-and-
  after compilation confirms the failure behind the subject line.

### Phase 2 — Diff analysis

- **2.1 Record:** One file,
  `drivers/net/wireless/ath/ath9k/ar9003_paprd.c`, changes by **+6/−4**.
  Both hunks change private function declarations. [Local
  source](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath9k/ar9003_paprd.c:419)
- **2.2 Record:** Hunk 1 marks `create_pa_curve()` `noinline_for_stack`.
  Its eight 24-element `int` arrays and its curve calculation stay in
  the helper body. Hunk 2 applies the same annotation to
  `ar9003_paprd_retrain_pa_in()`, which checks whether the hardware
  needs retraining. The caller still invokes both helpers in the same
  order and handles their results the same way.
  [Caller](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath9k/ar9003_paprd.c:948)
- **2.3 Record:** This is a compiler stack-frame sizing issue. The
  annotation expands to `noinline`, giving each helper a separate frame.
  The compiler enforces `CONFIG_FRAME_WARN` per function. A smaller
  caller frame alone does not establish a lower peak across the whole
  call chain. [Annotation](/home/sasha/linux-
  cve/include/linux/compiler_types.h:264) · [Build
  flag](/home/sasha/linux-cve/scripts/Makefile.warn:24)
- **2.4 Record:** The fix is surgical. It introduces out-of-line calls
  on the calibration path while preserving function bodies, register
  operations, allocation, and interfaces. The measured limitation is
  that sufficiently heavy instrumentation can still push the curve
  helper over 1 KiB.

### Phase 3 — Git history

- **3.1 Record:** Blame traces the curve helper, its arrays, and its
  call to Felix Fietkau’s `717f6bedcd2d3`, first released in v2.6.36.
  The retraining helper and its call came from his `381c726c09bb4`,
  first released in v3.6. Both are ancestors of this checkout. These
  dates establish source provenance. The first compiler or kernel
  release to emit the diagnostic is unverified.
- **3.2 Record:** There is no `Fixes:` target to follow. Blame and
  release-tag ancestry establish when the affected code arrived.
- **3.3 Record:** The local file history includes earlier calibration
  and retraining fixes. Its most recent change was `b3a663f0037d2`, a
  register-macro change. Upstream also has `0af298e62e5cf`, an
  allocation-helper conversion in the caller. Neither annotation depends
  on that conversion.
- **3.4 Record:** `MAINTAINERS` lists Berg for wireless networking
  drivers and mac80211, and Høiland-Jørgensen for ath9k. Berg’s path-
  limited history shows prior wireless driver work. The nearby author
  history revealed no companion ath9k stack patch. [Wireless
  maintainers](/home/sasha/linux-cve/MAINTAINERS:18935) · [ath9k
  maintainer](/home/sasha/linux-cve/MAINTAINERS:22328)
- **3.5 Record:** The annotation already exists locally. The function-
  name history search found an older PAPRD change, `36d2943ba738a`,
  which changed the caller’s allocation flags. The candidate applied and
  compiled without a prerequisite.

### Phase 4 — Mailing lists and external evidence

- **4.1 Record:** `b4 dig` matched the patch by patch ID. Two November 3
  postings had identical diffs. The earlier subject began `ath: ath9k:`
  and the later one `wifi: ath9k:`. The later posting matches the commit
  and received the maintainer’s acknowledgment on November 4. The
  retrieved thread had one reply, with no objection, requested change,
  or stable nomination. [Earlier posting](https://lore-
  kernel.gnuweeb.org/linux-wireless/20261103162555.9462d171c397.I759358d
  e0d74f858b9410a5db6918cd7e12dd877%40changeid/) · [Later posting and
  reply](https://lore-kernel.gnuweeb.org/linux-
  wireless/87pkwkpzup.fsf%40toke.dk/T/)
- **4.2 Record:** Both postings went to `linux-wireless`. The later one
  explicitly copied Høiland-Jørgensen. His reply supplies the `Acked-
  by:` trailer. It makes no testing claim. [Maintainer
  reply](https://lore-kernel.gnuweeb.org/linux-
  wireless/87pkwkpzup.fsf%40toke.dk/)
- **4.3 Record:** The commit’s link leads to the patch submission. The
  archive search found no separate report of this frame warning with a
  configuration, affected-user count, or runtime incident.
- **4.4 Record:** Both submissions were standalone, unnumbered patches.
  Their patch IDs match. The searched wireless archive yielded no later
  technical revision or required sibling patch.
- **4.5 Record:** A stable-archive search for
  `ar9003_paprd_create_curve` returned older chain-mask calibration
  discussions. I found no stable-specific nomination or objection
  concerning this frame warning. [Stable archive search](https://lore-
  kernel.gnuweeb.org/stable/?q=%22ar9003_paprd_create_curve%22)

### Phase 5 — Code semantics and reachability

- **5.1 Record:** The two modified functions are `create_pa_curve()` and
  `ar9003_paprd_retrain_pa_in()`.
- **5.2 Record:** Each has one call site, in
  `ar9003_paprd_create_curve()`. Its in-tree caller is
  `ath_paprd_calibrate()`, registered as the `paprd_work` workqueue
  callback. [Call sites](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath9k/ar9003_paprd.c:948) · [Work
  registration](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath9k/init.c:741)
- **5.3 Record:** `create_pa_curve()` uses `find_expn()` and
  `find_proper_scale()` during its fixed-point calculation and writes
  the PA table and gain. The retraining helper reads and updates PHY
  register fields for AR9485 and AR9330. The caller allocates the input
  buffer and frees it after both calls. [Curve
  calculation](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath9k/ar9003_paprd.c:419) ·
  [Retraining](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath9k/ar9003_paprd.c:820)
- **5.4 Record:** `ath_ani_calibrate()` queues PAPRD work when
  calibration is enabled, calibration data exists, and PAPRD is pending.
  The worker calls curve creation after training completes for an active
  transmit chain. The build failure requires neither hardware nor a
  userspace operation. [Work scheduling](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath9k/link.c:439) · [Worker
  call](/home/sasha/linux-cve/drivers/net/wireless/ath/ath9k/link.c:300)
- **5.5 Record:** Nearby ath11k and ath12k code already uses
  `noinline_for_stack`. The search found no pre-existing use in ath9k.
  [ath11k example](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath11k/dp_rx.c:4699)

### Phase 6 — Applicability to the local tree

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. Both unannotated declarations and their caller are
  present. The checkout’s `.config` disables both ath9k drivers and sets
  `CONFIG_FRAME_WARN=2048`. I used separate ath9k-enabled configurations
  to test the supported build path. [Checkout
  configuration](/home/sasha/linux-cve/.config:2532)
- **6.2 Record:** `git apply --check` passed against the checkout. The
  only difference in this file between the candidate’s parent and local
  `HEAD` is the caller’s allocation-helper spelling. The patch applies
  without adjustment.
- **6.3 Record:** The file-scoped history search found no equivalent
  stack-frame fix. The unmodified source produced the reported error
  locally.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL, driver-specific.** The object belongs to
  `ath9k_hw`. Both `ATH9K` and `ATH9K_HTC` select `ATH9K_HW`, so the
  compile-time scope includes builds of the shared hardware code.
  [Object selection](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath9k/Makefile:52) · [Driver
  configuration](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath9k/Kconfig:21)
- **7.2 Record:** ath9k remains actively maintained. The latest 20 local
  subsystem commits include November 2026 timer and RCU fixes, while the
  PAPRD source file itself last changed locally in December 2022.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is builders compiling
  `ath9k_hw` with a compiler and configuration that produce an oversized
  frame. A running adapter is unnecessary to encounter the error.
- **8.2 Record:** The trigger is deterministic in the reproduced
  configuration. `CONFIG_FRAME_WARN=1024` requests the diagnostic, and
  `CONFIG_WERROR=y` makes it fatal. How frequently deployed
  configurations encounter it is unverified.
- **8.3 Record:** **HIGH for an affected build** because the required
  object fails to compile. The evidence establishes a build failure. No
  runtime stack overflow, crash, or security impact was verified.
- **8.4 Record:** **High benefit for affected builders, low regression
  risk.** The patch restores the object build using two private
  annotations. Hardware behavior and total runtime stack depth were not
  measured.

The following are individual frame sizes in bytes from Clang 21.1.8
building the v7.3.6 object with warnings treated as errors.

| Tested configuration | Frame limit | Caller before | Caller / curve
helper / retraining helper after | Object before → after |
|---|---:|---:|---:|---|
| x86-64, generic KASAN, stack instrumentation off | 1,024 | 1,032 | 112
/ 984 / 80 | Failed → passed |
| x86-64, generic KASAN, stack instrumentation on | 1,024 | 1,336 | 112
/ 1,272 / 80 | Failed → failed |
| Same KASAN stack instrumentation | 1,280 | 1,336 | 112 / 1,272 / 80 |
Failed → passed |
| x86-64, unsanitized | 1,024 | 952 | 64 / 904 / 40 | Passed → passed |
| i386, unsanitized | 1,024 | 920 | 36 / 896 / 28 | Passed → passed |
| x86-64, UBSAN bounds, tested with and without KCOV | 1,024 | 984 | 64
/ 952 / 40 | Passed → passed |

### Phase 9 — Stable rules and decision

- **9.1 Record:** Evidence for backporting is the reproduced build
  recovery, clean application, small diff, and ath9k maintainer
  acknowledgment. The principal limitation is the verified 1,272-byte
  helper frame with KASAN stack instrumentation enabled. The original
  reporter configuration, prevalence, and runtime stack high-water mark
  remain unknown.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable-kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Before-and-after object builds
and emitted helper symbols verify the intended compiler behavior. |
| Fixes a real bug affecting users | PASS | An ath9k-enabled strict
Clang build fails before and succeeds after. |
| Important issue | PASS | A reproducible build error is explicitly
eligible under the local rules. |
| Small and contained | PASS | Two declarations, one file, +6/−4 lines.
|
| No new features or APIs | PASS | Both helpers remain private with the
same parameters, return types, and bodies. |
| Applies to this tree | PASS | Clean apply and successful compilation
on v7.3.6. |

- **9.3 Record:** The applicable exception is a **build fix**.
- **9.4 Record:** Backport `763b13f622e2` to the checked-out v7.3.6
  tree. The demonstrated build recovery justifies the change even though
  a more heavily instrumented configuration can still exceed 1 KiB.

### Verification

- **Phase 1:** Identified the tree from `git describe HEAD`, `git rev-
  parse HEAD`, and the Makefile version. Located the candidate by file-
  scoped subject search and checked its complete message with `git show
  -s --format=fuller`.
- **Phase 2:** Checked `git show --numstat`, both diff hunks, the local
  function bodies, the compiler attribute definition, and Kbuild’s
  warning flags. `git diff --check` passed.
- **Phase 3:** Blamed both declarations, the arrays, and both call
  sites. Checked the introducing commits against local `HEAD` and
  release tags with `git merge-base --is-ancestor`. Inspected the last
  20 file changes, function-name searches, Berg’s path-limited history,
  the allocation conversion, and both maintainer entries.
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the saved
  thread and compared both raw postings with `git patch-id --stable`.
  Direct Lore web fetches failed, but `b4` and the archive mirror
  supplied the messages. Searched the mirror’s wireless and stable
  indexes for related reports and revisions. [Saved
  thread](/tmp/ath9k-stack-uvQo5C/thread.mbox)
- **Phase 5:** Semcode was unavailable. Used `git grep` and source
  inspection to trace callers, the workqueue registration, scheduling
  conditions, helper operations, and neighboring uses of the annotation.
- **Phase 6:** Compared the candidate parent’s file to local `HEAD`,
  searched local file history for equivalent changes, and ran `git apply
  --check`. Applied the patch in a temporary build tree and confirmed
  the checkout’s driver file was unchanged.
- **Phase 7:** Read ath9k Kconfig and Kbuild object selection. Compared
  the last 20 subsystem commits with the last change to the affected
  file.
- **Phase 8:** Built the object before and after with `-fstack-usage` in
  the configurations tabulated above. Repeated the decisive 1,024-byte
  build without the measurement flag and confirmed the same failure
  followed by success. `llvm-nm` confirmed both private helper symbols
  in the patched object. [1,024-byte failure](/tmp/ath9k-stack-
  uvQo5C/strict.before.log:1) · [Residual KASAN-stack
  failure](/tmp/ath9k-stack-uvQo5C/kasan.after.log:1) · [1,280-byte
  build result](/tmp/ath9k-stack-uvQo5C/kasan1280.after.log:1)
- **Phase 9:** Read the checked-out stable rules and verified the
  candidate is an ancestor of the Torvalds `origin/master` ref. Testing
  covered the affected object. A full kernel build, hardware
  calibration, and runtime stack-depth measurements were outside the
  verified results.

**YES**

 drivers/net/wireless/ath/ath9k/ar9003_paprd.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/ar9003_paprd.c b/drivers/net/wireless/ath/ath9k/ar9003_paprd.c
index 83d993fff695e..15945689c0899 100644
--- a/drivers/net/wireless/ath/ath9k/ar9003_paprd.c
+++ b/drivers/net/wireless/ath/ath9k/ar9003_paprd.c
@@ -416,7 +416,8 @@ static inline int find_proper_scale(int expn, int N)
 
 #define NUM_BIN 23
 
-static bool create_pa_curve(u32 *data_L, u32 *data_U, u32 *pa_table, u16 *gain)
+static noinline_for_stack bool
+create_pa_curve(u32 *data_L, u32 *data_U, u32 *pa_table, u16 *gain)
 {
 	unsigned int thresh_accum_cnt;
 	int x_est[NUM_BIN + 1], Y[NUM_BIN + 1], theta[NUM_BIN + 1];
@@ -817,9 +818,10 @@ void ar9003_paprd_setup_gain_table(struct ath_hw *ah, int chain)
 }
 EXPORT_SYMBOL(ar9003_paprd_setup_gain_table);
 
-static bool ar9003_paprd_retrain_pa_in(struct ath_hw *ah,
-				       struct ath9k_hw_cal_data *caldata,
-				       int chain)
+static noinline_for_stack bool
+ar9003_paprd_retrain_pa_in(struct ath_hw *ah,
+			   struct ath9k_hw_cal_data *caldata,
+			   int chain)
 {
 	u32 *pa_in = caldata->pa_table[chain];
 	int capdiv_offset, quick_drop_offset;
-- 
2.53.0

