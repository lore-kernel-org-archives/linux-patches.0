Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873468;
	b=t432/Hf+fwYz4yEoC+QWB34lyb/baNUzWjibAGD9MnTUsRGXrLDoH7RtDBJCW61liQvk
	 Ff+FnPetpdrg6uEZo6l9yikNvtjOK1QL6wOADfpxQQzd+nMDz8RB8y4B1OqAquoMdv2vQ
	 NX7LgPfMXdz6NhrdOfxt+/P0ySt2DKbvw01JAQTMFVc2oZdpE/ssxxYI7wtewa83w20U3
	 n1AZJpIX1ow3u4MxY6VYPOqh9x5c/qqx6DRFmjZGXNuElQGr9VL0kFLKu11HJd2nFpIRn
	 wFcdH0wm4rnlTzDmk/zMXH+e4xsCa8NTScbL8DA6p4ni5qqp8ULn6BmtebbPqLR5VwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873468;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=c6zPrOCSFH7TcTMLpw4SxQXCUbz9A3B9RdcJ9r5wCEw=;
	b=ZoCOqKI61YbIkrcaW8h7023KTx7ShYpcAAMG+E0ahkLz5VBCL9OhmXnoNBnJnqXs6FwN
	 UvtxoM9c6eRDh8y65ygY+HFiD98MEDqeQtWwklibSvLhA40xT+iR4p6KA5dN9Zucq8A1f
	 sL1jgrEl4GXjT6+Xg+0S7IcfusEEgbq8xy34C18V1rU93uLqSKBmWNdQMx8lDnO8qdv+m
	 RN1f3cE5sfGxQmI3JMITjRLUXgWGKeELiUHpybfwz1MGvqLc8JY+WzSemp/xomeE+8yN9
	 xzAH3rzGBIbUOoxRFlHxySQe7guWugN4ZPn13ZKXhKqojEodtsQJszWEPeBCdaW50jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8jPkqfz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B43C46072069;
	Mon, 21 Dec 2026 17:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8jPkqfz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F4351F000E7;
	Mon, 21 Dec 2026 17:17:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873468;
	bh=c6zPrOCSFH7TcTMLpw4SxQXCUbz9A3B9RdcJ9r5wCEw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l8jPkqfzGZeGpry8IGjDe2ao3ObPz4TiM1jYxZwbsiDFx53+5RsRpNYnqtt3fDQsr
	 /TGvsKt7seR/lb/XPZpFg20m8wJVtMjeEnHLGR1qrZeJolbxINfdkHKF4ILSX6srJS
	 2uNQy2985DtkglhwcOsPShwGqE1JbBYjUCPiVgTYYA76Wb8X8XcUM7H8Q81TEgrKIV
	 BBr2XDt/GPQlVKSpudEmoXrxqazICxsTHoaLXgC7tvcspjPY5WffoEj14sMAiX4WhY
	 b87zqwXucHGisPHMP8ceGwMfsGyknMrzoqoreUF2vAhamQrb3HrnJHAywaNVKsFrvx
	 /KVXtGudpaBUg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	gregory.greenman@intel.com,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] wifi: iwlwifi: mvm: uninline iwl_mvm_ftm_start versions
Date: Mon, 21 Dec 2026 11:51:00 -0500
Message-ID: <20261221171316.1184659-145-sashal@kernel.org>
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

From: Johannes Berg <johannes.berg@intel.com>

[ Upstream commit 9811953945bceebf3e3362ee55227df0617d8ae0 ]

This is not a performance-critical path, and with clang
and KASAN it can use a lot of stack space. Uninline the
various versions to avoid that.

Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Link: https://patch.msgid.link/20261011140453.97f5c8503204.Ib88f908b0638889e84753ae334525c4c52064838@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# wifi: iwlwifi: mvm: uninline iwl_mvm_ftm_start versions (upstream
9811953945bce): backport decision for 7.3.6

**Verdict: YES.** This is a build fix. I built the file on this tree:
unpatched, 7.3.6 fails to compile `ftm-initiator.o` with clang 21 +
KASAN_STACK + WERROR. With the patch it compiles cleanly. The patch
applies cleanly and does not change runtime behaviour.

## Phase 1: Commit message

- **1.1 Subject.** Prefix `wifi: iwlwifi: mvm:`, verb "uninline". It
  keeps the per-version FTM start helpers out of line so they don't use
  too much stack.
- **1.2 Tags.**
  - Author: Johannes Berg (iwlwifi/mac80211 maintainer).
  - Two SoBs from Miri Korenblit (iwlwifi maintainer).
  - `Link:` to patch.msgid.link.
  - No Fixes:, Reported-by:, Tested-by:, Reviewed-by: or Cc: stable.
- **1.3 Body.** The path is not performance-critical, and under clang +
  KASAN the inlined versions use a lot of stack. The commit message
  names no error and no versions.
- **1.4 Hidden fix?** Yes. "A lot of stack space" means a `-Wframe-
  larger-than` failure, and the build test below confirms it.

## Phase 2: Diff

- **2.1 Inventory.** One file, `mvm/ftm-initiator.c`, +29/−20. The eight
  functions `iwl_mvm_ftm_start_v5/v7/v8/v9/v11/v12/v13/v14` each gain
  `noinline_for_stack`, their parameters are re-wrapped, and one blank
  line is added.
- **2.2 Before → after.**
  - Before: all eight static helpers are inlined by clang into the one
    caller, `iwl_mvm_ftm_start()`. Each helper has its own on-stack
    command struct (5 AP entries each). Under KASAN_STACK every stack
    slot gets redzones and slots are not merged, so the caller's frame
    grows to 5592 bytes.
  - After: each helper keeps its own frame, and only one runs per call.
    Logic is identical.
- **2.3 Category.** Build fix (stack frame size / `-Werror=frame-larger-
  than`).
- **2.4 Quality.** Only a function attribute changes, so the regression
  risk is essentially zero.

## Phase 3: Git history

- **3.1 Blame.** The helpers date from v6.11 (`d29fc6af1ab84`, v14
  support) and earlier; the v14 struct was touched by `180d52d224cca`
  (v6.15 era). All of it is present in 7.3.6.
- **3.2 Fixes: target.** None given. I did not determine when the frame
  crossed 2048 bytes (growth of the command structs, or newer clang).
- **3.3 File history.** Recent changes in 7.3.6 (`8cb6c719fa3c0`,
  `33f6b403ec081`) do not conflict. The patch is patch 11/13 of an
  iwlwifi-next batch. Patch 10/13, "fix beacon flags compiler warning",
  is a separate clang fix in `mac-ctxt.c` and is not a dependency.
- **3.4 Author.** Johannes Berg is the subsystem maintainer.
- **3.5 Prerequisites.** None. `git apply --check` passes against 7.3.6.

## Phase 4: Mailing list

- **4.1 Submission.** `b4 dig`: a single revision, v1, `[PATCH iwlwifi-
  next 11/13]`, 2026-10-11. The saved 14-message thread is the cover
  letter plus 13 patches, with no replies, NAKs or stable discussion.
- **4.2 Reviewers.** Sent by the iwlwifi maintainer to linux-wireless.
- **4.3 Bug report.** None linked.
- **4.4 Series.** The other 12 patches are unrelated. This one stands
  alone.
- **4.5 Stable list.** `lei` found no other posting touching `ftm-
  initiator.c` since 2026-10-01, so no prior stable request.

## Phase 5: Code semantics

- **5.1 Functions changed:** the eight `iwl_mvm_ftm_start_vN()` helpers.
- **5.2 Callers.** Only `iwl_mvm_ftm_start()`, which is called from the
  mac80211 `start_pmsr` op (`mvm/mac80211.c:6294`). That op is reached
  from `nl80211_pmsr_start`, flagged `GENL_UNS_ADMIN_PERM`.
- **5.3 Callees.** `iwl_mvm_ftm_cmd_*`, `iwl_mvm_ftm_put_target*`,
  `iwl_mvm_ftm_send_cmd`. Unchanged.
- **5.4 Reachability.** The bug is a compile failure, so it hits anyone
  building this config, regardless of runtime path.
- **5.5 Similar patterns.** `noinline_for_stack` is the standard tool
  for clang/KASAN frame-size fixes.

## Phase 6: Local tree (v7.3.6)

- **6.1** All eight helpers exist at the same locations (lines 522–954).
- **6.2** The patch applies cleanly.
- **6.3** No equivalent fix is present.

Build tests (detached scratch worktree on nvme, removed afterwards):

| Configuration | Unpatched 7.3.6 | Patched 7.3.6 |
|---|---|---|
| clang 21, KASAN_STACK=y, WERROR=y, FRAME_WARN=2048 | **build error**,
`iwl_mvm_ftm_start` frame is 5592 bytes | builds clean; largest frame is
`iwl_mvm_ftm_start_v14` at 1048 bytes |
| clang, KASAN_STACK=n | caller frame 832 bytes, no failure | not tested
|
| gcc, KASAN_STACK=y | not inlined, largest frame 976 bytes, no failure
| not tested |

So the failure is specific to clang with KASAN_STACK. Clang only offers
KASAN_STACK when `!COMPILE_TEST`, which means clang allmodconfig misses
it. Clang KASAN debug or fuzzing builds hit it, as do randconfigs.

## Phase 7: Subsystem

- iwlwifi is a widely used Intel WiFi driver (IMPORTANT tier). It is
  actively maintained, and the FTM initiator code is mature.

## Phase 8: Impact and risk

- **8.1 Who is affected:** people building with clang + KASAN_STACK and
  iwlmvm enabled.
- **8.2 Trigger:** deterministic at compile time.
- **8.3 Severity:**
  - With CONFIG_WERROR: build failure (HIGH for those builders).
  - Without WERROR: a warning, plus a 5.5 KB stack frame on a netlink-
    reachable path in debug kernels (MEDIUM).
- **8.4 Risk vs benefit:** a small benefit for an affected group (clang
  KASAN builders) at near-zero risk, since only a function attribute
  changes. Favourable.

## Phase 9: Decision

**For:**
- Verified build break on this exact tree with a realistic debug config.
- Build fixes are an explicit stable exception, and frame-size fixes
  like this are routinely taken.
- Tiny change, no behaviour change, applies cleanly, written by the
  subsystem maintainer.

**Against:**
- Narrow config (clang + KASAN_STACK).
- No external reporter.
- No review replies on the list.

**Unresolved:**
- Which earlier change pushed the frame over 2048 bytes.

**Stable rules checklist:**
1. Obviously correct and tested: PASS (attribute-only change; I built
   it).
2. Fixes a real bug: PASS (reproduced build failure).
3. Important issue: PASS as a build fix (exception category).
4. Small and contained: PASS (+29/−20, one file).
5. No new features or APIs: PASS.
6. Applies to the local tree: PASS (clean).

**Exception category:** build fix.

## Verification

- [Phase 1] Read the upstream commit `9811953945bce` (in
  `origin/master`, contained in v7.4-rc1): tags as listed above.
- [Phase 2] Diff read: only `noinline_for_stack` plus re-wrapping on 8
  static functions.
- [Phase 3] `git describe HEAD` = v7.3.6. Blame on lines 954–960 points
  to `d29fc6af1ab84` (2024) and `180d52d224cca` (2025).
- [Phase 3] The neighbouring series commits were inspected;
  `b750e75cb9267` is not a prerequisite.
- [Phase 4] `b4 dig -a`: only v1. Mbox: 14 messages, no replies. The
  `lei` search found only the series itself.
- [Phase 5] `git grep`: one caller of `iwl_mvm_ftm_start()`, from
  mac80211 `start_pmsr`. nl80211 `PEER_MEASUREMENT_START` uses
  `GENL_UNS_ADMIN_PERM`.
- [Phase 6] `git apply --check` on v7.3.6: clean.
- [Phase 6] clang 21 + KASAN_STACK + WERROR, unpatched: `error: stack
  frame size (5592) exceeds limit (2048) in 'iwl_mvm_ftm_start'`.
- [Phase 6] Patched, default limit: rc=0, object built. With `-Wframe-
  larger-than=1024` the largest frame is 1048 bytes (`_v14`).
- [Phase 6] clang without KASAN_STACK: caller frame 832 bytes. gcc with
  KASAN_STACK: largest frame 976 bytes, helpers not inlined.
- [Phase 6] The FRAME_WARN default for 64-bit in this tree is 2048
  (`lib/Kconfig.debug`).
- UNVERIFIED: which change first pushed the frame past 2048 bytes;
  whether common CI or fuzzing setups (e.g. syzbot) set KASAN_STACK with
  clang.

**YES**

 .../intel/iwlwifi/mvm/ftm-initiator.c         | 49 +++++++++++--------
 1 file changed, 29 insertions(+), 20 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/ftm-initiator.c b/drivers/net/wireless/intel/iwlwifi/mvm/ftm-initiator.c
index 8d7f60dcd0270..f40e9e6131fe0 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/ftm-initiator.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/ftm-initiator.c
@@ -519,8 +519,9 @@ static int iwl_mvm_ftm_send_cmd(struct iwl_mvm *mvm, struct iwl_host_cmd *hcmd)
 	return err;
 }
 
-static int iwl_mvm_ftm_start_v5(struct iwl_mvm *mvm, struct ieee80211_vif *vif,
-				struct cfg80211_pmsr_request *req)
+static int noinline_for_stack
+iwl_mvm_ftm_start_v5(struct iwl_mvm *mvm, struct ieee80211_vif *vif,
+		     struct cfg80211_pmsr_request *req)
 {
 	struct iwl_tof_range_req_cmd_v5 cmd_v5;
 	struct iwl_host_cmd hcmd = {
@@ -545,8 +546,9 @@ static int iwl_mvm_ftm_start_v5(struct iwl_mvm *mvm, struct ieee80211_vif *vif,
 	return iwl_mvm_ftm_send_cmd(mvm, &hcmd);
 }
 
-static int iwl_mvm_ftm_start_v7(struct iwl_mvm *mvm, struct ieee80211_vif *vif,
-				struct cfg80211_pmsr_request *req)
+static int noinline_for_stack
+iwl_mvm_ftm_start_v7(struct iwl_mvm *mvm, struct ieee80211_vif *vif,
+		     struct cfg80211_pmsr_request *req)
 {
 	struct iwl_tof_range_req_cmd_v7 cmd_v7;
 	struct iwl_host_cmd hcmd = {
@@ -575,8 +577,9 @@ static int iwl_mvm_ftm_start_v7(struct iwl_mvm *mvm, struct ieee80211_vif *vif,
 	return iwl_mvm_ftm_send_cmd(mvm, &hcmd);
 }
 
-static int iwl_mvm_ftm_start_v8(struct iwl_mvm *mvm, struct ieee80211_vif *vif,
-				struct cfg80211_pmsr_request *req)
+static int noinline_for_stack
+iwl_mvm_ftm_start_v8(struct iwl_mvm *mvm, struct ieee80211_vif *vif,
+		     struct cfg80211_pmsr_request *req)
 {
 	struct iwl_tof_range_req_cmd_v8 cmd;
 	struct iwl_host_cmd hcmd = {
@@ -601,8 +604,10 @@ static int iwl_mvm_ftm_start_v8(struct iwl_mvm *mvm, struct ieee80211_vif *vif,
 	return iwl_mvm_ftm_send_cmd(mvm, &hcmd);
 }
 
-static int iwl_mvm_ftm_start_v9(struct iwl_mvm *mvm, struct ieee80211_vif *vif,
-				struct cfg80211_pmsr_request *req)
+
+static int noinline_for_stack
+iwl_mvm_ftm_start_v9(struct iwl_mvm *mvm, struct ieee80211_vif *vif,
+		     struct cfg80211_pmsr_request *req)
 {
 	struct iwl_tof_range_req_cmd_v9 cmd;
 	struct iwl_host_cmd hcmd = {
@@ -735,9 +740,10 @@ iwl_mvm_ftm_put_target_v7(struct iwl_mvm *mvm, struct ieee80211_vif *vif,
 					      &target->initiator_ap_flags);
 }
 
-static int iwl_mvm_ftm_start_v11(struct iwl_mvm *mvm,
-				 struct ieee80211_vif *vif,
-				 struct cfg80211_pmsr_request *req)
+static int noinline_for_stack
+iwl_mvm_ftm_start_v11(struct iwl_mvm *mvm,
+		      struct ieee80211_vif *vif,
+		      struct cfg80211_pmsr_request *req)
 {
 	struct iwl_tof_range_req_cmd_v11 cmd;
 	struct iwl_host_cmd hcmd = {
@@ -807,9 +813,10 @@ iwl_mvm_ftm_put_target_v8(struct iwl_mvm *mvm, struct ieee80211_vif *vif,
 	return 0;
 }
 
-static int iwl_mvm_ftm_start_v12(struct iwl_mvm *mvm,
-				 struct ieee80211_vif *vif,
-				 struct cfg80211_pmsr_request *req)
+static int noinline_for_stack
+iwl_mvm_ftm_start_v12(struct iwl_mvm *mvm,
+		      struct ieee80211_vif *vif,
+		      struct cfg80211_pmsr_request *req)
 {
 	struct iwl_tof_range_req_cmd_v12 cmd;
 	struct iwl_host_cmd hcmd = {
@@ -835,9 +842,10 @@ static int iwl_mvm_ftm_start_v12(struct iwl_mvm *mvm,
 	return iwl_mvm_ftm_send_cmd(mvm, &hcmd);
 }
 
-static int iwl_mvm_ftm_start_v13(struct iwl_mvm *mvm,
-				 struct ieee80211_vif *vif,
-				 struct cfg80211_pmsr_request *req)
+static int noinline_for_stack
+iwl_mvm_ftm_start_v13(struct iwl_mvm *mvm,
+		      struct ieee80211_vif *vif,
+		      struct cfg80211_pmsr_request *req)
 {
 	struct iwl_tof_range_req_cmd_v13 cmd;
 	struct iwl_host_cmd hcmd = {
@@ -951,9 +959,10 @@ iwl_mvm_ftm_put_target_v10(struct iwl_mvm *mvm, struct ieee80211_vif *vif,
 	return 0;
 }
 
-static int iwl_mvm_ftm_start_v14(struct iwl_mvm *mvm,
-				 struct ieee80211_vif *vif,
-				 struct cfg80211_pmsr_request *req)
+static int noinline_for_stack
+iwl_mvm_ftm_start_v14(struct iwl_mvm *mvm,
+		      struct ieee80211_vif *vif,
+		      struct cfg80211_pmsr_request *req)
 {
 	struct iwl_tof_range_req_cmd cmd;
 	struct iwl_host_cmd hcmd = {
-- 
2.53.0

