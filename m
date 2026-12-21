Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874284;
	b=BEijM8b1pXugP8liG3P+w12EyeZpgAtzuUlVQMiL4kPDTg9L4TzpWblZh4fXpW/Xwu5x
	 qK8HgySB89lbqPJYuPCMmYO1/VwBQwbHDvk1PtPV0tM1SgM5CJt8vFjl1yEka9qfMgajA
	 bG/qiqRvsb+T7Jj37JA4uS3aXquZaUz2k3b/JJGmVRkC7onzcJoMHEJHgUrXxNTIpgkZJ
	 a4F3SFTIfgv/lL5A/5JApbN94Qy247294pu7HwVN4N9dh5GfhLkJlRgANM4klRPa7Pm+r
	 wNy6lI/vkUGDGBS7HKIdpHjsipLw8/vIXieSJ1SZu/tE6AxBTCAsDlBgRPa+IaOumdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874284;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=8UlUdeJNdHoCNNYLaRUZaEA63O2X6grTmQAaP/XbgJo=;
	b=1X1chrv56hGq4smfFDN1FNsqphcqpAC4ZPBpGD3y5rz+2BbRRDar6Cpu+uNLAa9XcTwF
	 hjXhndtXoYreynKDP+D6rHiqj5TP8FFBiGDjRDFw43YKEZP23KjoEHC1DqGTNDF9UuGXi
	 qz622FEfsUFh9kTbpzCczwfPxUkRtpJwXo6Thoz0ESFNZl2LKGf7h2XjwKu/gHiimwPc2
	 9dctDXssLNRtk03iEjenDibgXhOHLtKuVxq7tIWK0JlmFGlffJR4cFRHmv3thvipZmroG
	 0IUC7vFnIutt0AkdMoDIHODPS2vJEbwXrHulWnnl26HBkUng7n8AxouVgDgnIPv+wnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSAvRNUb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4463C606A665;
	Mon, 21 Dec 2026 17:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSAvRNUb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF94D1F008B5;
	Mon, 21 Dec 2026 17:31:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874284;
	bh=8UlUdeJNdHoCNNYLaRUZaEA63O2X6grTmQAaP/XbgJo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KSAvRNUb0zs/b2p9p52QKj5FNy1OC35nyX+F3L9pi/Y0g2PAKT89V0Sh5mHlMzM0L
	 qgiAAO9dcRDnPgHRvUNyzH+TJQ4zY5ZBVphYBEqSjCNtRMo1Ckvd4HQtYFMCGzM60W
	 ITRcirIy/LGIsnfXEKn+uu9x8FhH+pDdrrJU1fD8dPCxff/5oiRvtoc7dD1w3aub4e
	 IMCmkPyUw09NOPBuA8kGuJaWCuZCBl+9sYa9f/Jkez0BwSD/Zjvl1xYRi1IjDSu955
	 xk6UNg+vHeZmjYiKZjXGFfbnTCdE/vdFOPbu/GTu2Wz4JNBtiTjaYZuW/Cfmm+fseC
	 3AelfnPzp71bA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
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
Subject: [PATCH AUTOSEL 7.3-6.1] wifi: iwlwifi: mvm: remove indirection_tbl debugfs entry
Date: Mon, 21 Dec 2026 11:58:14 -0500
Message-ID: <20261221171316.1184659-579-sashal@kernel.org>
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

From: Emmanuel Grumbach <emmanuel.grumbach@intel.com>

[ Upstream commit b154c5bdb728491765f7b6cb24a3f989b962865a ]

The RSS indirection table debugfs knob is not used, and its pattern
repetition logic triggered a static analysis out-of-bounds report on
the trailing copy that forms a one-past-the-end pointer.  Rather than
reworking unused code, drop the entry entirely.

Assisted-by: GitHub-Copilot:claude-opus-5
Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Link: https://patch.msgid.link/20260923160318.bc19cf5a20b9.I04cbf6a929070775a7e0cb04c7330421e6777f4e@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.y. The commit message says it is
only cleaning up an unused knob, but in this tree (`v7.3.6`) the code it
removes crashes the kernel when root writes 0 or 1 bytes to the debugfs
file. Removing the file is how mainline fixed that crash.

## Phase 1: Commit message

- **1.1 Subject.** Record: "wifi: iwlwifi: mvm:" / "remove" / drop the
  RSS `indirection_tbl` debugfs write entry.
- **1.2 Tags.** Record: Author SoB Emmanuel Grumbach (Intel). Committer
  SoB Miri Korenblit, who sends the iwlwifi patches. One Link: to
  patch.msgid.link. `Assisted-by: GitHub-Copilot`. There is no Reported-
  by, Tested-by, Reviewed-by, Fixes: or Cc: stable.
- **1.3 Body.** Record: it says the knob is unused, and that a static
  analyser flagged the trailing `memcpy`, which forms a one-past-the-end
  pointer.
- **1.4 Hidden fix?** Record: yes, and a different one from the one
  described. The one-past-the-end report is harmless: it is a zero-
  length copy. The real bug is that `nbytes = count / 2` is 0 when the
  write is 0 or 1 bytes. The code then runs `ARRAY_SIZE(...) / nbytes`
  and `% nbytes`, which is an integer divide-by-zero.

## Phase 2: Diff

- **2.1 Scope.** Record: one file, `mvm/debugfs.c`. 50 lines are deleted
  and none added. It removes `iwl_dbgfs_indirection_tbl_write()`, its
  `MVM_DEBUGFS_WRITE_FILE_OPS` line and its `MVM_DEBUGFS_ADD_FILE`
  registration.
- **2.2 Flow.** Record: before, a root write parsed hex, repeated the
  pattern across the 128-entry table and sent `RSS_CONFIG_CMD` to the
  firmware. After, the file no longer exists.
- **2.3 Bug mechanism.** Record: logic/arithmetic bug.
  - The wrapper in `mvm/debugfs.h:20-26` passes `count = min(count,
    255)` straight to the handler.
  - `hex2bin(dst, src, 0)` returns 0, which I checked in
    `lib/hexdump.c:64-78`.
  - So `echo -n 1 > .../indirection_tbl` reaches `128 / 0`, which gives
    a #DE oops.
  - For `nbytes` from 1 to 127 the copies stay in bounds, so the
    analyser's report is a false positive.
- **2.4 Quality.** Record: deleting self-contained static debug code is
  obviously correct. The only regression risk is that debugfs users lose
  the knob, and the maintainer says nobody uses it.

## Phase 3: Git history

- **3.1 Blame.** Record: the pattern logic came in with 43413a975d06e
  ("iwlwifi: mvm: support rss queues configuration command", 2015-12-31,
  about v4.5), so the bug is roughly ten years old and present here.
- **3.2 Fixes: tag.** Record: none; the bug origin is 43413a975d06e
  above.
- **3.3 File history.** Record: the file has had unrelated churn (TAS,
  the `suppress_cmd_error` changes, the d3 test code removal). This is
  patch 01/15 of an iwlwifi-next batch, and it stands alone.
- **3.4 Author.** Record: Emmanuel Grumbach is a long-time iwlwifi
  developer at Intel. The patch went in through the iwlwifi maintainer
  flow.
- **3.5 Dependencies.** Record: none.

## Phase 4: Mailing list

- **4.1 Submission.** Record: `b4 dig -a` finds a single revision: v1,
  "[PATCH iwlwifi-next 01/15]", 2026-09-23. The thread has 16 messages
  (cover letter plus 15 patches) and no replies, NAKs or stable
  nominations.
- **4.2 Reviewers.** Record: no review replies on the thread; the
  committer is Miri Korenblit.
- **4.3 Bug report.** Record: a lore search turned up "[PATCH iwlwifi-
  fixes 1/5] wifi: iwlwifi: mvm: debugfs: avoid zero divisor in RSS
  writer" from the same author, sent 2026-09-30. It adds `if (!nbytes ||
  nbytes > sizeof(...)) return -EINVAL;`, which confirms the authors
  knew about the divide-by-zero.
- **4.4 Related series.** Record: patches 3/5, 4/5 and 5/5 of that fixes
  series reached mainline (01d682fdd6e3e, b1d515352b883, f77034f1f5b11).
  Patch 1/5 is not in mainline or in this tree. This removal
  (b154c5bdb7284, in `v7.4-rc1`) is mainline's only fix for the crash.
- **4.5 Stable list.** Record: no stable discussion found.

## Phase 5: Code reach

- **5.1–5.3 Functions and callees.** Record: the only function is the
  debugfs write handler. It is reached from the `vfs_write` →
  `_iwl_dbgfs_indirection_tbl_write` wrapper and calls `hex2bin`,
  `memcpy`, `netdev_rss_key_fill` and `iwl_mvm_send_cmd_pdu`.
- **5.4 Reachability.** Record: only a write by root to a `0200` debugfs
  file. That needs `CONFIG_IWLWIFI_DEBUGFS` and an MVM-driven device.
- **5.5 Similar patterns.** Record: none relevant. `hex2bin` and
  `netdev_rss_key_fill` are still used elsewhere (`inject_packet`,
  `inject_beacon_ie`, `fw.c:67`), so the removal leaves nothing unused.

## Phase 6: This tree

- **6.1 Buggy code present?** Record: yes. The identical function is at
  `debugfs.c:1213`, and the 128-entry table is defined at
  `fw/api/rx.h:902`.
- **6.2 Backport difficulty.** Record: `git apply --check` succeeds with
  offsets of 66–68 lines. After applying, no `indirection_tbl`
  references remain.
- **6.3 Related fixes already here?** Record: no `!nbytes` guard, so the
  zero-divisor fix is absent.

## Phase 7: Subsystem

- **7.1 Subsystem.** Record: an iwlwifi debug interface; IMPORTANT
  driver, but a PERIPHERAL code path.
- **7.2 Activity.** Record: the subsystem is very active.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Record: Intel Wi-Fi (MVM) users whose kernel
  is built with `CONFIG_IWLWIFI_DEBUGFS`.
- **8.2 Trigger.** Record: root writes 0 or 1 bytes to the file. It
  reproduces every time, but needs privilege.
- **8.3 Severity.** Record: kernel oops from a divide error. That is
  MEDIUM here, because only root can trigger it through debugfs.
- **8.4 Risk vs benefit.** Record: the benefit is low to medium and the
  risk is close to zero. The change only deletes code, touches no shared
  state, and nothing else references what it removes.

## Phase 9: Synthesis

- **9.1 Evidence.**
  - For: a real, reproducible oops present since about v4.5. Mainline's
    only fix for it is this removal, because the targeted fix was
    dropped. The patch applies cleanly and only deletes code.
  - Against: the trigger needs root and a debugfs-enabled build. The
    commit message misdescribes the bug. Users lose a debugfs file, but
    debugfs is not ABI.
- **9.2 Stable rules checklist.**
  1. Obviously correct and tested: PASS (pure removal, in mainline since
     `v7.4-rc1`).
  2. Fixes a real bug: PASS (the divide-by-zero).
  3. Important issue: PASS, at the low end (an oops, root only).
  4. Small and contained: PASS (−50 lines, one file).
  5. No new features or APIs: PASS.
  6. Applies to this tree: PASS.
- **9.3 Exception category.** Record: none applies.
- **9.4 Decision.** Record: backport. It is a harmless pick that removes
  a real crash and is the only upstream fix for it.

## Verification

- [Phase 1] Read the commit tags: no Reported-by, Fixes: or Cc: stable.
- [Phase 2] Read the wrapper in `debugfs.h:14-27`: it passes `min(count,
  255)` to the handler.
- [Phase 2] Read `hex2bin` in `lib/hexdump.c`: it returns 0 when the
  length is 0, so the divide by `nbytes` is reached.
- [Phase 3] `git log -S num_repeats`: the code was introduced by
  43413a975d06e in 2015.
- [Phase 3] Found the upstream commit as b154c5bdb7284 on
  `origin/master`; it is in `v7.4-rc1` and later.
- [Phase 4] `b4 dig -a`: only v1 of the patch exists. `b4 dig -m`: the
  thread has 16 messages and no replies.
- [Phase 4] `lei` found the iwlwifi-fixes 1/5 zero-divisor patch. Its
  subject is not in mainline, and there is no `!nbytes` guard in this
  tree.
- [Phase 6] `git describe` shows `v7.3.6`. The patch applies with
  offsets, and no `indirection_tbl` references remain afterwards.
- [Phase 5] `hex2bin` and `netdev_rss_key_fill` are still used
  elsewhere, so the removal leaves nothing unused.
- UNVERIFIED: why the iwlwifi-fixes 1/5 patch was dropped. The likeliest
  reason is that this removal superseded it, but I found no message
  saying so.
- UNVERIFIED: which distributions build with `CONFIG_IWLWIFI_DEBUGFS`,
  and whether arbitrary queue indices sent to the firmware cause further
  problems. Neither affects the verdict.
- NOT DONE: I did not build the change.

**YES**

 .../net/wireless/intel/iwlwifi/mvm/debugfs.c  | 50 -------------------
 1 file changed, 50 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/mvm/debugfs.c b/drivers/net/wireless/intel/iwlwifi/mvm/debugfs.c
index e6b9896dc4ac3..87060de48df7d 100644
--- a/drivers/net/wireless/intel/iwlwifi/mvm/debugfs.c
+++ b/drivers/net/wireless/intel/iwlwifi/mvm/debugfs.c
@@ -1211,53 +1211,6 @@ iwl_dbgfs_scan_ant_rxchain_write(struct iwl_mvm *mvm, char *buf,
 	return count;
 }
 
-static ssize_t iwl_dbgfs_indirection_tbl_write(struct iwl_mvm *mvm,
-					       char *buf, size_t count,
-					       loff_t *ppos)
-{
-	struct iwl_rss_config_cmd cmd = {
-		.flags = cpu_to_le32(IWL_RSS_ENABLE),
-		.hash_mask = IWL_RSS_HASH_TYPE_IPV4_TCP |
-			     IWL_RSS_HASH_TYPE_IPV4_UDP |
-			     IWL_RSS_HASH_TYPE_IPV4_PAYLOAD |
-			     IWL_RSS_HASH_TYPE_IPV6_TCP |
-			     IWL_RSS_HASH_TYPE_IPV6_UDP |
-			     IWL_RSS_HASH_TYPE_IPV6_PAYLOAD,
-	};
-	int ret, i, num_repeats, nbytes = count / 2;
-
-	ret = hex2bin(cmd.indirection_table, buf, nbytes);
-	if (ret)
-		return ret;
-
-	/*
-	 * The input is the redirection table, partial or full.
-	 * Repeat the pattern if needed.
-	 * For example, input of 01020F will be repeated 42 times,
-	 * indirecting RSS hash results to queues 1, 2, 15 (skipping
-	 * queues 3 - 14).
-	 */
-	num_repeats = ARRAY_SIZE(cmd.indirection_table) / nbytes;
-	for (i = 1; i < num_repeats; i++)
-		memcpy(&cmd.indirection_table[i * nbytes],
-		       cmd.indirection_table, nbytes);
-	/* handle cut in the middle pattern for the last places */
-	memcpy(&cmd.indirection_table[i * nbytes], cmd.indirection_table,
-	       ARRAY_SIZE(cmd.indirection_table) % nbytes);
-
-	netdev_rss_key_fill(cmd.secret_key, sizeof(cmd.secret_key));
-
-	mutex_lock(&mvm->mutex);
-	if (iwl_mvm_firmware_running(mvm))
-		ret = iwl_mvm_send_cmd_pdu(mvm, RSS_CONFIG_CMD, 0,
-					   sizeof(cmd), &cmd);
-	else
-		ret = 0;
-	mutex_unlock(&mvm->mutex);
-
-	return ret ?: count;
-}
-
 static ssize_t iwl_dbgfs_inject_packet_write(struct iwl_mvm *mvm,
 					     char *buf, size_t count,
 					     loff_t *ppos)
@@ -1933,8 +1886,6 @@ MVM_DEBUGFS_READ_WRITE_FILE_OPS(scan_ant_rxchain, 8);
 MVM_DEBUGFS_READ_WRITE_FILE_OPS(fw_dbg_conf, 8);
 MVM_DEBUGFS_WRITE_FILE_OPS(fw_dbg_clear, 64);
 MVM_DEBUGFS_WRITE_FILE_OPS(dbg_time_point, 64);
-MVM_DEBUGFS_WRITE_FILE_OPS(indirection_tbl,
-			   (IWL_RSS_INDIRECTION_TABLE_SIZE * 2));
 MVM_DEBUGFS_WRITE_FILE_OPS(inject_packet, 512);
 MVM_DEBUGFS_WRITE_FILE_OPS(inject_beacon_ie, 512);
 MVM_DEBUGFS_WRITE_FILE_OPS(inject_beacon_ie_restore, 512);
@@ -2134,7 +2085,6 @@ void iwl_mvm_dbgfs_register(struct iwl_mvm *mvm)
 	MVM_DEBUGFS_ADD_FILE(fw_dbg_clear, mvm->debugfs_dir, 0200);
 	MVM_DEBUGFS_ADD_FILE(dbg_time_point, mvm->debugfs_dir, 0200);
 	MVM_DEBUGFS_ADD_FILE(send_echo_cmd, mvm->debugfs_dir, 0200);
-	MVM_DEBUGFS_ADD_FILE(indirection_tbl, mvm->debugfs_dir, 0200);
 	MVM_DEBUGFS_ADD_FILE(inject_packet, mvm->debugfs_dir, 0200);
 	MVM_DEBUGFS_ADD_FILE(inject_beacon_ie, mvm->debugfs_dir, 0200);
 	MVM_DEBUGFS_ADD_FILE(inject_beacon_ie_restore, mvm->debugfs_dir, 0200);
-- 
2.53.0

