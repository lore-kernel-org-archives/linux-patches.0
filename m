Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874630;
	b=IMQ1x+jL1s9nROUQR0qqvepC0WkvWR26yvYztLVAVMMbIrk3SinWf5tzNiXOgWnStaXI
	 8kPl9jtrz0OIzIQf5zGU2qKDm8pZOqzqNMfQxDHApnu3lFD6UnZEWXsTrsIp+NoZshN2G
	 cvietc0cVZy2TJiZVqDaejS3WLePlGgWXMeB5iDmBpC2vnqYbVCYxVFy4rfKTjIeNYfZS
	 Emgt9al6v3RUGbMfQ62d9eX+hYL3K3qXGPLq1OBoE1jwO7ms8JfDHzmsFe3OQLhHcTlK9
	 +MnjLVEVLEtuAtwb7Gcz3W324WSz33GZ26EIcgd7sDuZjOHIIqbEZcym+mzCupdvtLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874630;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=4Plg1JkJn98oM+2ddqgWbXP7yzVL7b3Dd0nFga6UzW8=;
	b=wGpRhCY26F4w/ZKiwfYxAiZfVC6qOhxg5MTX0Z5sLmc74CpQFC2RcqrFoD0Jvy4XXwXV
	 m35Bn2Bqs6UjHAIm4CioLcHX1n+BzC13rDPFsZAiDHzYJyovjrU7NcjPw5Dhr0C2W8Y8p
	 OBIYcKmrLSCDK9YdgC7LpJ6mfBcNuZoJUqNW18cGD4YF3Wi3IFjrqIuF/mpU2qkJRfRm5
	 XP2o61eaqOhs4ATetqH4f3/Vbqa7QFONumE8XF3zM/9UcwZYwsxw4srlVW4Efhviyxm3Q
	 tHsUJsQSY5AIvHQakIbwiqImU7K5gqumsukuL7olIg5JWKlWK5gSbyFPSF06lPp7yUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tyxg9rW9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 063756133DDD;
	Mon, 21 Dec 2026 17:37:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tyxg9rW9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74C9A1F000D9;
	Mon, 21 Dec 2026 17:37:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874629;
	bh=4Plg1JkJn98oM+2ddqgWbXP7yzVL7b3Dd0nFga6UzW8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tyxg9rW9zxkeDvqgUwHBUwgZsQKMeW4bxHeJz6hDEo5Ubz16d6apOaRSrmaOwChln
	 CuPCXW3so26VY2N8VbqYAEU7gCaFj3rcHYS1IKv0R9zyWGZT2kI95oBIMPdYrAbkEe
	 +cm3o/GWPckoD6IZaAr409BUo6fboJbg/6WK8/by1UojiyN4DH7b7Dy8ryrVumwo9o
	 irU6zH8g6H4lCoBiS8KtsfYsgl5hKGL6yQp8vuhg6Pwu7jat4Zz4YShJx4VkCbqmFU
	 gmddohZQMfbEtXad8ocsj71+QkkeFKKk7T9i/hiF9hulw2tXhadESdeeYEBc9GwTX4
	 Jf2Ac0LScLmdw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Johannes Berg <johannes.berg@intel.com>,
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
Subject: [PATCH AUTOSEL 7.3-6.18] wifi: iwlwifi: mld: avoid leaking error recovery buffer
Date: Mon, 21 Dec 2026 12:01:28 -0500
Message-ID: <20261221171316.1184659-773-sashal@kernel.org>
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

From: Miri Korenblit <miriam.rachel.korenblit@intel.com>

[ Upstream commit d9504926b43d721659db69c81eae534b09c63d32 ]

If we allocated a recovery buffer, but didn't eventually send the
recovery command (for example because we failed to load the FW),
We won't free the buffer until the module is unloaded.
If in between another FW error occured, we will override the pointer
with a new allocated buffer without freeing the previous one.

Fix this by freeing a previous buffer before allocating a new one.

Reviewed-by: Johannes Berg <johannes.berg@intel.com>
Link: https://patch.msgid.link/20260922144819.36e637b8162a.Ida6e834d7f5d1e69d46c47e2e46db1e87a57ac71@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# iwlwifi mld: free the old error recovery buffer before allocating a
new one (v7.3.6): backport YES

This is a 7-line, clearly correct fix for a memory leak on the firmware
error-recovery path. The leak happens when a recovery fails and a later
firmware error starts another one. The buggy code is in this tree and
the upstream commit applies cleanly here.

## Phase 1: Commit message

- **1.1 Subject.** Subsystem is `wifi: iwlwifi: mld`. The verb is "avoid
  leaking", and the claimed intent is to stop the error recovery buffer
  from leaking.
- **1.2 Tags.**
  - Reviewed-by: Johannes Berg (iwlwifi/wireless maintainer).
  - Link: patch.msgid.link/20260922144819.36e637b8162a…@changeid.
  - SoB: Miri Korenblit (iwlwifi maintainer, who wrote the driver).
  - No Reported-by, Tested-by or Fixes: tag. No syzbot.
- **1.3 Body.** The recovery buffer is allocated when a firmware error
  triggers a SW reset. If the recovery command is never sent (for
  example, firmware load fails), the buffer stays allocated. The next
  firmware error overwrites `mld->error_recovery_buf` with a new
  allocation and loses the old one. The symptom is a kernel memory leak.
  No affected versions are named.
- **1.4 Hidden fix?** No. It is plainly a leak fix.

## Phase 2: Diff

- **2.1 Scope.** One file (`mld/mld.c`), +7/-0, in one function:
  `iwl_mld_read_error_recovery_buffer()`.
- **2.2 Before and after.**
  - Before: it allocates with `kzalloc(src_size, GFP_ATOMIC)` and
    assigns `mld->error_recovery_buf` unconditionally on success, so any
    earlier buffer is lost.
  - After: it calls `kfree(mld->error_recovery_buf)` and sets the
    pointer to NULL before allocating.
- **2.3 Mechanism.** A resource leak: a pointer is overwritten without
  being freed. The buffer is normally freed in only two places:
  - `iwl_mld_send_recovery_cmd()` (fw.c:411). This runs from
    `iwl_mld_start_fw` only when `in_hw_restart` is set, and after the
    firmware load and several config commands have succeeded. Any
    earlier `return ret` skips it.
  - `iwl_op_mode_mld_stop()` (mld.c:530) on module unload.
- **2.4 Quality.** `kfree(NULL)` is safe, and the pointer is cleared
  right after the free. I checked whether the new kfree could free a
  buffer while it is being sent:
  - `sw_reset` runs from `iwl_trans_restart_wk`. That worker first calls
    `iwl_op_mode_dump_error` with `IWL_ERR_CONTEXT_WORKER` (iwl-
    trans.h:1012), which takes `wiphy_lock` in `iwl_mld_dump_error`. So
    it waits for any in-flight `start_fw`, which holds the wiphy lock
    and frees the buffer itself.
  - The restart path is single-threaded: one delayed work, and
    `ieee80211_restart_hw` is only called from `restart_nic`.
  - I found no new risk.

## Phase 3: Git history

- **3.1 Blame.** All of `iwl_mld_read_error_recovery_buffer` comes from
  d1e879ec600f9b (Miri Korenblit, 2025-02-16), the initial mld driver
  import, merged for v6.15. It is unchanged since then.
- **3.2 Fixes: tag.** Not applicable (none present). The effective
  origin is d1e879ec600f9b, which is in this tree.
- **3.3 File history.** The recent mld.c commits in v7.3.6 are unrelated
  (NAN, BIOS, hcmd names, recovery state reset). The same 15-patch
  series has patch 11/15, c5dda1236138b "log error when missing a
  recovery buffer" (fw.c, logging only). It is not a prerequisite.
- **3.4 Author.** Miri Korenblit is the iwlwifi maintainer and wrote
  this code.
- **3.5 Dependencies.** None. `git show d9504926b43d7 | git apply
  --check` passes on v7.3.6.

## Phase 4: Mailing list

- **4.1 Thread.** I fetched it with `b4 mbox` on the msgid. It is patch
  12/15 of "[PATCH iwlwifi-next 00/15] wifi: iwlwifi: updates -
  2026-09-22". The thread has 16 messages (cover letter plus 15 patches)
  and no replies: no NAKs, no stable nomination, no review comments.
- **4.2 Reviewers.** Johannes Berg's Reviewed-by is in the commit. It
  went through iwlwifi-next.
- **4.3 Bug report.** None. The bug was found internally.
- **4.4 Series.** It is self-contained. The other patches in the series
  are independent.
- **4.5 Stable list.** A `lei` search for the subject returned nothing.
  I found no stable discussion.

## Phase 5: Code semantics

- **5.1 Function.** `iwl_mld_read_error_recovery_buffer()`.
- **5.2 Callers.** Only `iwl_mld_restart_nic()` (mld.c:642), which is
  called from `iwl_mld_sw_reset()` (mld.c:729). That is called from
  `iwl_trans_opmode_sw_reset()` in the trans restart worker (iwl-
  trans.c:254) on every firmware error recovery while
  `fw_status.running` is set and `restart_required` is set.
- **5.3 Callees.** `kzalloc(GFP_ATOMIC)`, `iwl_trans_read_mem_bytes`,
  `kfree`.
- **5.4 Reachability.** The path runs when the device firmware asserts.
  Users cannot trigger it directly; it depends on firmware or hardware
  faults. The leak needs the recovery to fail before `send_recovery_cmd`
  runs (firmware load failure, or an early config command failing),
  followed by another firmware error.
- **5.5 Similar code.** mvm has the same pattern unfixed (mvm/ops.c:2046
  assigns without freeing first). That doesn't affect this decision.

## Phase 6: This tree

- **6.1 Code present?** Yes. v7.3.6 has the identical function at
  mld.c:613-638.
- **6.2 Backport difficulty.** It applies cleanly as-is.
- **6.3 Related fixes already here?** None.

## Phase 7: Subsystem

- **7.1** iwlwifi mld is the driver for Intel Wi-Fi 7 parts (BE200/BE201
  and later), common in current laptops. Criticality: IMPORTANT, driver-
  specific.
- **7.2** The driver is under very active development.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Users of Intel mld-driven Wi-Fi hardware.
- **8.2 Trigger.** Repeated firmware errors where a recovery fails
  partway. This is realistic on flaky firmware or hardware, where
  firmware assert loops are a known field pattern. It cannot be
  triggered by unprivileged users.
- **8.3 Severity.** Each failed recovery cycle leaks one buffer of
  `error_log_size` bytes, a size taken from the firmware TLV (iwl-
  drv.c:1295). Leaks accumulate until the module is unloaded. Severity
  is MEDIUM: a leak on an error path, not a crash.
- **8.4 Risk vs benefit.** Benefit is modest. Risk is very low: two
  statements, `kfree(NULL)` is safe, and the access is serialized as
  described in 2.4.

## Phase 9: Synthesis

- **For:**
  - It is a real leak in code that is in this tree.
  - The fix is trivially correct, written by the maintainer and reviewed
    by Johannes Berg.
  - It applies cleanly and has no dependencies.
- **Against:**
  - The trigger is limited to error recovery.
  - There is no user report.
  - The leak per event is bounded.
- **Unresolved:**
  - The typical `error_log_size` value. It is set by the firmware and I
    couldn't check it without firmware images.
  - How often failed recoveries happen in the field.

**Stable rules checklist:**
1. Obviously correct: PASS (two lines, `kfree` plus NULL).
2. Fixes a real bug: PASS (the leak is verified by reading both free
   sites).
3. Important issue: PASS, marginal (a leak that repeats with every
   failed recovery cycle).
4. Small and contained: PASS (+7 lines, one function).
5. No new features: PASS.
6. Applies to this tree: PASS (`git apply --check` passes).

No exception category applies.

## Verification
- [Phase 1] Read the upstream commit with `git show d9504926b43d7` (on
  origin/master, `describe --contains` gives next-20261014). Tags are
  Reviewed-by Johannes Berg and a Link; there is no Reported-by or
  Fixes.
- [Phase 2] Read mld.c:613-646 and fw.c:379-425. The only frees are
  fw.c:411 (inside `send_recovery_cmd`) and mld.c:530 (`op_mode_stop`).
  The `send_recovery_cmd` call at fw.c:497 sits after several early
  `return ret` paths.
- [Phase 2] Concurrency: the restart worker calls
  `iwl_op_mode_dump_error` before `sw_reset` (iwl-trans.c:220 and 254).
  The context is `WORKER` (iwl-trans.h:1012), so `iwl_mld_dump_error`
  takes `wiphy_lock` (mld.c:701-704).
- [Phase 3] `git blame` traces lines 613-646 to d1e879ec600f9b
  (2025-02-16, merged for v6.15).
- [Phase 3] `git log` on mld.c in v7.3.6 shows no related fix. `git
  apply --check` on v7.3.6 is clean.
- [Phase 4] `b4 mbox` on the msgid gives 16 messages and no replies. The
  patch is 12/15 of an iwlwifi-next batch; patch 11/15 only touches
  logging in fw.c.
- [Phase 4] The `lei` lore search for the subject returned no other
  postings.
- [Phase 5] grep: the only caller chain is `sw_reset` → `restart_nic` →
  `read_error_recovery_buffer`. `sw_reset` returns early unless
  `fw_status.running` and `restart_required` are set.
- [Phase 6] `git describe HEAD` is v7.3.6, and the identical buggy
  function is present.
- UNVERIFIED: the typical `error_log_size` value, and how often
  recoveries fail in the field.

**YES**

 drivers/net/wireless/intel/iwlwifi/mld/mld.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/mld.c b/drivers/net/wireless/intel/iwlwifi/mld/mld.c
index 6e991fb99ff39..b7b1e3686336c 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/mld.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/mld.c
@@ -621,6 +621,13 @@ static void iwl_mld_read_error_recovery_buffer(struct iwl_mld *mld)
 	if (!src_size)
 		return;
 
+	/*
+	 * If we have a the recovery buffer from a previous (failing) recovery -
+	 * free it here
+	 */
+	kfree(mld->error_recovery_buf);
+	mld->error_recovery_buf = NULL;
+
 	recovery_buf = kzalloc(src_size, GFP_ATOMIC);
 	if (!recovery_buf)
 		return;
-- 
2.53.0

