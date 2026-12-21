Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874567;
	b=P3mM0taGGmY1LDd5WuTlkCyr/Q9hqZwv5W5yWAx5lw6oLKwDYYyMxuCGUpq9FpRpODzx
	 44LVll7rbCoP3a8bsp5aOlzCk+iU4oegjbHa29GnxI5dUnfxSsaRKABVlWNR3g7NvpH0H
	 lSr0CgThF7OLUNhUecjJ1oGxL3lJC56tL7Rih7nuvTxqa0y4hdGYuJcHi1t4Stv/B/LMM
	 zMnDp0YLC+97Ie4oQgxkCF21xByr8Q518MmpQP79+DzEn6y8Z4A7hsSUOObTsQpa40zor
	 wAIG/TUzWYDwWvB1dDbHDi8K2gdQRkEDy6NKBRJH+yV2G5+DJjfTTFzYY6TRlLyVQGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874567;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=QCD48/0xle3+ZFjnFSl7Uzmdr/5zGj8JvKKz/pc3c6w=;
	b=oRWlL3EAJn19VIkeWmrsnlfGigqOsJYLXBiQGdo/maAmwpSMtmoV6jbyTEc1v6GcocFD
	 Sxi44JHXaduGRYG/nzJq2J00kozcQoN9j9ih+EF6Sq5X5WOO/iqf/3C1/2P3oTALqOHXO
	 49hVyXNUXSdsEJPTXfy2vteDJfZ+7NioURto7eQl6cIMZVUxkklpwxljsunUD7GFbV8Xe
	 mUnsv70/UMYnVq7LbOsgxDWe4y3AKsXOMj9MBcRUpXwVGbSXKNNPf29Mx4fxShDP3IzCQ
	 oEj1QPnpTiyIgznoheAs0xXUIsd4TuhtxEFiQ18xgUOdrSnQ/RHiEt2nMOLs/+Y83yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BhUoA6d/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 046BE60AC570;
	Mon, 21 Dec 2026 17:36:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BhUoA6d/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D6651F000DA;
	Mon, 21 Dec 2026 17:36:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874566;
	bh=QCD48/0xle3+ZFjnFSl7Uzmdr/5zGj8JvKKz/pc3c6w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BhUoA6d/C7Y/l8H0fXyHmk3QShSRTLxHEo87oVM/xanWbWhiLLTqpCaTfy9m545Jy
	 q6dsu4lwzMvzILPxaDRefRgFmmCt9fljrRpnlOSL1eW8IsCNTwHRQgrJ0hZjlQB8jh
	 tl1l7bXNhJsjHqIST0igYI1rV5KwMuxZdM6RepLPgANSULv3dGvimK80ff0eIBlJXL
	 qAa2gZBxjhNeF32M7tDPL80U26dL0Sq2PI7IGcgjaEW7pPXbOiTrs+EmsDYu9hfWN0
	 g38R77LkP0XUe1aZUcpx0c3paq7QK3TKl/aZZGiuIoDVzFVw/xN+pDN8rWxIyemQ/8
	 m/6pLxRpbleYQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Miri Korenblit <miriam.rachel.korenblit@intel.com>,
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
Subject: [PATCH AUTOSEL 7.3-6.18] wifi: iwlwifi: mld: don't enable RSS if there is one queue.
Date: Mon, 21 Dec 2026 12:00:54 -0500
Message-ID: <20261221171316.1184659-739-sashal@kernel.org>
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

[ Upstream commit 96c80e5f1a7e77ac1e6d2fd044185fadb0f25292 ]

There is no point in RSS when we have only one rxq.
Don't send the command in this case - RSS will be disabled by default.

Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Link: https://patch.msgid.link/20261011140453.dbeea799293f.I1c37945a248f101e0bca2cd723ce6551871926ab@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Summary:** The commit message calls this a "no point in RSS" tidy-up,
but it actually prevents a divide by zero. When the device has only one
RX queue, `iwl_mld_send_rss_cfg_cmd()` computes `i % (num_rxqs - 1)`,
which is `i % 0`. On x86 that traps and oopses every time the interface
is brought up. The iwlmld code is in 7.3.6, the patch is 3 lines, and it
applies cleanly. The older mvm driver has carried the same guard since
v4.8 (commit f43495fd5e37b, "iwlwifi: mvm: fix possible division by
zero"). My verdict is YES.

## Phase 1: Commit message

- **1.1 Subject:** `wifi: iwlwifi: mld:`, verb "don't enable", meaning
  "skip the RSS config command when there is only one RX queue."
- **1.2 Tags:** The only tags are the author's Signed-off-by (twice, as
  author and as iwlwifi maintainer) and `Link:
  patch.msgid.link/20261011140453.dbeea799293f...`. There is no
  Reported-by, Tested-by, Reviewed-by, Fixes: or Cc: stable.
- **1.3 Body:** "There is no point in RSS when we have only one rxq.
  Don't send the command in this case — RSS will be disabled by
  default." It gives no symptom and no stack trace.
- **1.4 Hidden fix:** Yes. The message talks about pointlessness, but
  the code it guards divides by `num_rxqs - 1`. With one queue that is a
  modulo by zero (see Phase 2).

## Phase 2: Diff analysis

- **2.1:** One file, `mld/fw.c`, +3 lines, all in
  `iwl_mld_send_rss_cfg_cmd()`. It is a surgical change.
- **2.2:**
  - Before: the function always filled `cmd.indirection_table[i] = 1 +
    (i % (num_rxqs - 1))` and sent `RSS_CONFIG_CMD`.
  - After: if `num_rxqs == 1` it returns 0 before the loop.
- **2.3:** This is a logic fix in the integer-arithmetic class: a
  division by zero. `num_rxqs` is a u8 that promotes to int, so
  `num_rxqs - 1 == 0` and the expression is `i % 0`. That is undefined
  behaviour. On x86 the `div`/`idiv` instruction raises #DE, which
  becomes a "divide error" oops. On arm64 the division returns 0
  instead, so the table would point at queue 1, which does not exist.
- **2.4:** The fix is obviously correct and identical to the guard in
  mvm (`mvm/fw.c:60`) and in `iwl_configure_rxq()` (`fw/init.c:119`). It
  does not change any locking or API. The risk is minimal: with one
  queue, everything already goes to queue 0.

## Phase 3: Git history

- **3.1:** `git blame` puts the function in d1e879ec600f9 ("wifi:
  iwlwifi: add iwlmld sub-driver", v6.15 cycle). The divisor line was
  last touched by d586137848e32, a rename to `trans->info.num_rxqs`. The
  bug has existed since iwlmld was added.
- **3.2:** There is no Fixes: tag. The effective origin is
  d1e879ec600f9, which is in this tree.
- **3.3:** In linux-next the upstream commit is 96c80e5f1a7e7. It is
  patch 05/13 of an iwlwifi-next batch, and the other 12 patches are
  unrelated (version bumps, const and warning fixes, API moves). It
  stands alone with no prerequisites.
- **3.4:** Miri Korenblit is the iwlwifi maintainer and the original
  iwlmld author.
- **3.5:** No dependencies. The fix only uses
  `mld->trans->info.num_rxqs`, which exists in 7.3.6.

## Phase 4: Mailing list

- **4.1:** `b4 dig -a` finds a single v1, "[PATCH iwlwifi-next 05/13]".
  The saved thread has 14 messages (cover letter plus 13 patches) and no
  replies, so there were no NAKs and no stable discussion.
- **4.2:** It was sent by the maintainer and went through the iwlwifi-
  next tree.
- **4.3:** A lei search of lore turned up no user report of an iwlmld
  divide error.
- **4.4:** The sibling patches are unrelated.
- **4.5:** I found no stable-list discussion. My lei subject search
  parsed badly, so treat this as unverified.

## Phase 5: Semantic analysis

- **5.1:** The only function modified is `iwl_mld_send_rss_cfg_cmd()`.
- **5.2:** Its only caller is `iwl_mld_config_fw()` (`fw.c:484`), which
  `iwl_mld_start_fw()` calls (`fw.c:535`). That path runs on every
  firmware start: interface up (mac80211 start) and HW restart. The
  divide therefore runs on every `ip link set wlan0 up` on an affected
  system.
- **5.3:** The callees are `netdev_rss_key_fill()` and
  `iwl_mld_send_cmd_pdu()`.
- **5.4:** `num_rxqs == 1` comes from `iwl_pcie_set_interrupt_capa()`
  (`pcie/gen1_2/trans.c:1657`), in the `enable_msi:` fallback. That
  fallback runs when `pci_enable_msix_range()` fails. The MSI-X branch
  itself always gives at least 2 queues, because
  `MSIX_MIN_INTERRUPT_VECTORS` is 2 (`trans.c:1635-1643`). In practice
  the trigger is MSI-X being unavailable: `pci=nomsi`, VM passthrough
  without MSI-X, or a platform where MSI-X enable fails.
- **5.5:** The same pattern is already guarded in mvm (f43495fd5e37b,
  "fix possible division by zero", v4.8) and in `fw/init.c`. iwlmld was
  the only unguarded copy.

## Phase 6: Local tree (v7.3.6)

- **6.1:** The buggy code is present at
  `drivers/net/wireless/intel/iwlwifi/mld/fw.c:50-52` with no guard.
- **6.2:** `git apply --check` of the upstream patch succeeds, with the
  hunk applying at offset -1.
- **6.3:** No related fix is in the tree.

## Phase 7: Subsystem

- **7.1:** WiFi driver for current Intel hardware (BZ/SC/DR families run
  on iwlmld). Criticality is IMPORTANT: these are very common laptop
  chips.
- **7.2:** The driver is very actively developed.

## Phase 8: Impact and risk

- **8.1:** Affected: iwlmld hardware on systems where MSI-X can't be
  enabled.
- **8.2:** Rare, but deterministic once the condition holds: it fires on
  every interface up. It needs a boot parameter or that kind of
  platform, so an unprivileged user cannot trigger it from scratch.
- **8.3:** On x86, divide error leading to an oops: HIGH. Elsewhere, an
  RSS table pointing at a queue that doesn't exist.
- **8.4:** The benefit is moderate (it turns a crash into a working
  single-queue setup). The risk is very low: 3 lines, the same check mvm
  has run since 2016.

## Phase 9: Synthesis

**For backporting:**
- It prevents a real divide by zero in the firmware-start path.
- The buggy code is in 7.3.6.
- It exactly mirrors the long-standing fix in mvm.
- It applies cleanly and comes from the maintainer.

**Against:**
- The commit message doesn't call it a bug.
- There is no report showing users hit it.
- The trigger condition (no MSI-X) is uncommon.

**Unresolved:** whether real users run iwlmld hardware without MSI-X.

**Stable rules checklist:**

| Rule | Result |
|---|---|
| 1. Obviously correct and tested | PASS (trivial guard, identical to
mvm) |
| 2. Fixes a real bug | PASS (modulo by zero is reachable when MSI-X
fails) |
| 3. Important issue | PASS (oops on x86) |
| 4. Small and contained | PASS (3 lines) |
| 5. No new features or APIs | PASS |
| 6. Applies to this tree | PASS (clean) |

No exception category applies.

**Decision:** The benefit is moderate, the risk is close to zero, and
the fix closes a crash in a widely used driver that exists in this tree.
YES.

## Verification
- [Phase 1] Read the commit message of 96c80e5f1a7e7 in linux-
  next/master. Tags are only SoB and Link.
- [Phase 2] Read `mld/fw.c:35-56` in v7.3.6. The divisor is `num_rxqs -
  1` with no guard.
- [Phase 3] `git blame`: lines from d1e879ec600f9 (iwlmld added), line
  52 touched by d586137848e32 (rename).
- [Phase 3] `git show f43495fd5e37b`: mvm's "fix possible division by
  zero" (v4.8) has the identical guard.
- [Phase 3] `git log -5 linux-next/master -- mld/`: the batch neighbours
  are unrelated.
- [Phase 4] `b4 dig -a`: single v1, patch 05/13 of an iwlwifi-next
  batch.
- [Phase 4] `b4 dig -m`: 14-message thread, no replies.
- [Phase 4] lei lore search: no divide-error report found. The stable-
  list check was inconclusive (UNVERIFIED).
- [Phase 5] `git grep`: the only caller is `iwl_mld_config_fw()`, which
  `iwl_mld_start_fw()` calls.
- [Phase 5] Read `iwl_pcie_set_interrupt_capa()`: `num_rxqs = 1` only on
  the MSI fallback; the MSI-X branch gives at least 2.
- [Phase 5] Same guard confirmed in `mvm/fw.c:60` and `fw/init.c:119`.
- [Phase 6] `git describe` gives v7.3.6. `git apply --check` succeeds at
  offset -1.
- UNVERIFIED: how often iwlmld systems actually run without MSI-X.
- UNVERIFIED: that x86 code generation emits a trapping `div` here. This
  rests on standard behaviour for a runtime divisor and was not checked
  in disassembly.

**YES**

 drivers/net/wireless/intel/iwlwifi/mld/fw.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/mld/fw.c b/drivers/net/wireless/intel/iwlwifi/mld/fw.c
index 7b1fb84a641c7..acbb9bffe7f30 100644
--- a/drivers/net/wireless/intel/iwlwifi/mld/fw.c
+++ b/drivers/net/wireless/intel/iwlwifi/mld/fw.c
@@ -46,6 +46,9 @@ static int iwl_mld_send_rss_cfg_cmd(struct iwl_mld *mld)
 
 	lockdep_assert_wiphy(mld->wiphy);
 
+	if (mld->trans->info.num_rxqs == 1)
+		return 0;
+
 	/* Do not direct RSS traffic to Q 0 which is our fallback queue */
 	for (int i = 0; i < ARRAY_SIZE(cmd.indirection_table); i++)
 		cmd.indirection_table[i] =
-- 
2.53.0

