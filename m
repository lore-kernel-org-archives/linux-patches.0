Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875093;
	b=vc4/f2tbFu5C8NqOvKKRE7kpmCEWfP7DrWPS55pXlR/xBm5r/oZBYfeSrT92P0dhrtqN
	 uAbP/5A8iezVL/ADYqDNGyMpWaFUG7kNIRW7bVgyjst5PaKG0B4Ap/N4KyhDfNUuz0npw
	 3U9tczfN4tfR8iHhTd38+D3CZjFIVs3FtxKvzTiTZQGwW2leOotk6TWJ71mYHPl7SNr7q
	 D3BnJOksxeEDoGiEUcG0Xqr79ORcsxRjCxzh4laxujRh4UyQmdPqu33pt+x/KZZxWJFJT
	 0fJvoLptA0fk7ZRAlKsy9OSGxjGOwaCXUZlec7dku6byUvg4MJrbgCRz59pLix+uP2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875093;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=H+tsMVXRCSTffUKQ5/AvHogUYcyUuwyBJu+m29lenZM=;
	b=40QZnuSvzieiDOY+ZCVeLA/w5xYaskcHDoaUeQd8/EUVLMnV4VxVdGWWJ2e9V/d1BwGP
	 7oow5OccSk9loufofOPq4VKWI6SZuGSHJ6AURceaZYZcN0pudNUWnNYA/AdUEbERt6JpX
	 uU2iyOCtTI2rSv8SBGDdsS0cSkPlEIL86Y8Hy3RYzuUuKFr/tDNIjuBw6nWSaqDLwUZYz
	 yo0mZ8i4hk1UTndhZ16hbKWX8T1mOSHWlZV4WcxLXHVQVRWacV8BA0vnydgZnjJyDgF06
	 18uWEUS1yYTl+RltBXEW7+Co3PUVp9fzc2Ex7U/7F2pT1GKfAxHvvuGgF42hYMA84Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Zi/k97ry";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF73C60726F3;
	Mon, 21 Dec 2026 17:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zi/k97ry
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F53D1F000DB;
	Mon, 21 Dec 2026 17:44:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875092;
	bh=H+tsMVXRCSTffUKQ5/AvHogUYcyUuwyBJu+m29lenZM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zi/k97ry0nXH0xuyhtqA6xKisb0b/2c9VjZ2d/u50ObSM22lxW0u2QU4pThzqzjZD
	 dE2O9tgIavNdjCpdyoAPlHXi3VpPN5GfYHhIVmJvns9oAwDdDwHqSGkgNjJ8zykWMz
	 VPfOlcWwBGKnpxOoUJokcPZurSSn/XoVh9nC5r6fJIaEh1X+oqKzKrfPG5+GLM7U8c
	 vxSGSMGBbD/CNvly/G/Xg+hZ7nywhZUaeZJOAgoKSuPWnQfu4hp8mDOHGLYz3WPSh3
	 550QAWDbaNqhsSBcmeY+LmGJSkhxjrDTehSQgE/1aAwQghLRG60unc0I0eIr8hRMFT
	 XVxRlmHUlt9ig==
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
Subject: [PATCH AUTOSEL 7.3-6.18] wifi: iwlwifi: poke the config space in case of command timeout
Date: Mon, 21 Dec 2026 12:05:52 -0500
Message-ID: <20261221171316.1184659-1037-sashal@kernel.org>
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

[ Upstream commit a552da3e4fd01672c4f72754f0d2ca21d943302b ]

There is a race between the PCI link power save flow and the
notification flow from the firmware. The firmware prepares the
notification in DRAM and then sends an MSI-X message to interrupt the
CPU and let it know it can handle the notification. In case the PCI
link goes L1.2 between the access to the DRAM to copy the notification
and the MSI-X interrupt, the host won't be interrupted.

Add a work-around to cope with this situation. If the command response
was not received after 200ms, read the config space of the device just
to wake up the link. This will allow the MSI-X interrupt to go through
and the CPU will get the interrupt.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=221501
Signed-off-by: Emmanuel Grumbach <emmanuel.grumbach@intel.com>
Link: https://patch.msgid.link/20260922144819.ef433f3da32b.I017c1c7a1dd3ac6f111d4640966968b82f37e291@changeid
Signed-off-by: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The code this patch touches is unchanged in 7.3.6 and the patch applies
cleanly. It works around a hardware race, reported by users, that ends
in command timeouts and forced firmware restarts. I recommend YES.

**Phase 1: Commit message**
- **1.1 Subject.** Record: `wifi: iwlwifi:` / "poke" / adds a
  workaround: if a host command gets no response, read PCI config space
  to wake the link.
- **1.2 Tags.** Record: `Closes:` bugzilla 221501, `Link:` patch.msgid
  (iwlwifi-next 02/15, 2026-09-22), SoB from the author (Emmanuel
  Grumbach) and from Miri Korenblit, the iwlwifi maintainer. There is no
  Reported-by, Tested-by, Reviewed-by or Fixes.
- **1.3 Body.** Record: the firmware writes a notification to DRAM and
  then sends an MSI-X. If the PCIe link drops into L1.2 between those
  two steps, the interrupt never reaches the host. The command response
  is lost and the 2s sync-command timeout fires.
- **1.4 Hidden fix?** Record: yes. It is called a "work-around", but it
  fixes a real hang/timeout. It belongs with the hardware workarounds.

**Phase 2: Diff**
- **2.1 Scope.** Record: one file (`pcie/gen1_2/tx.c`), +27/−4, one
  function (`iwl_trans_pcie_send_hcmd_sync()`).
- **2.2 Before and after.** Record: before, a single
  `wait_event_timeout()` of 2s. After, a 200ms wait; if no response
  arrives, one `pci_read_config_dword(PCI_VENDOR_ID)` plus a debug
  print, then a 2s wait. The error path after a timeout is unchanged.
- **2.3 Category.** Record: (h) hardware workaround for a link power
  state race that drops an interrupt.
- **2.4 Quality.** Record: obviously correct. The normal case still
  returns as soon as the response arrives. The worst case only gets
  200ms longer (2.2s instead of 2s). A config read is harmless in this
  sleepable context. Regression risk is very low.

**Phase 3: Git history**
- **3.1 Blame.** Record: the wait/timeout code is long-standing (most
  lines from 49101078be769e, which is well before 7.3).
- **3.2 Fixes tag.** Record: none, so nothing to follow.
- **3.3 Related changes.** Record: mainline's later changes to this file
  are a folder-move revert (fb15d5e114151) and a TSO leak fix. Neither
  is needed here. There is no follow-up fix to a552da3e4fd01 in
  mainline: no "Fixes: a552da3e4fd0" commits, and the code is unchanged
  in v7.4-rc5.
- **3.4 Author.** Record: Emmanuel Grumbach is a long-time Intel iwlwifi
  developer; the maintainer applied the patch.
- **3.5 Dependencies.** Record: standalone. `IWL_DEBUG_HC` (iwl-
  debug.h:185) and `trans_pcie->pci_dev` (internal.h:552) exist in this
  tree.

**Phase 4: Mailing list**
- **4.1 Thread.** Record: `b4 dig` found it as patch 02/15 of the
  "iwlwifi updates 2026-09-22" pull for iwlwifi-next. Only one version
  was posted, and the thread has no replies (16 messages: the cover
  letter plus 15 patches).
- **4.2 Reviewers.** Record: none on the list; the maintainer took it.
- **4.3 Bug report.** Record: bugzilla 221501 could not be read: a web
  fetch returned 403 and a curl request was denied by the permission
  checker. A lore search found that the same bug is closed by an earlier
  fix, 093305d801fae ("pcie: simplify the resume flow if fast resume is
  not used"). That fix was tagged Cc: stable, went out in 6.18 and 7.0
  stable reviews, and is already in this tree (v7.1-rc7). So the bug was
  a real user report, and this patch is the second workaround for it.
- **4.4 Series.** Record: the other 14 patches in the pull are
  unrelated.
- **4.5 Stable discussion.** Record: none found for this patch.

**Phase 5: Code reach**
- Record: the path is `iwl_trans_send_cmd()` →
  `iwl_trans_pcie_send_hcmd()` (iwl-trans.c:322) →
  `iwl_trans_pcie_send_hcmd_sync()`. Every synchronous firmware command
  on PCIe iwlwifi devices goes through it, so it runs constantly in
  normal operation.
- Record: on timeout the driver calls `iwl_trans_pcie_sync_nmi()`, which
  forces a firmware NMI (`iwl_force_nmi`). The user gets a firmware
  error dump and a restart, and WiFi drops.

**Phase 6: This tree (v7.3.6)**
- Record: the code is identical to the mainline pre-image.
- Record: `git apply --check` succeeds, with both hunks at offset −8.
- Record: 093305d801fae, the earlier fix for the same bug, is already
  here. It did not fully fix the problem, which is why this patch
  exists.

**Phase 7: Subsystem**
- Record: an IMPORTANT driver, used on very many laptops. The subsystem
  is actively developed.

**Phase 8: Impact and risk**
- **Who:** Intel PCIe WiFi users whose links use L1.2 power saving.
- **Trigger:** a timing race in normal operation.
- **Failure:** "Error sending X: time out", then a forced firmware error
  and restart (MEDIUM-HIGH).
- **Benefit vs risk:** moderate-high benefit for very low risk.

**Phase 9: Synthesis**
- **For:** a real, user-reported bug in a widely used driver; small and
  self-contained; applies cleanly; only touches the timeout path; same
  bugzilla as a fix already shipped to stable.
- **Against:** sent through -next without a stable tag; no review on the
  list; the bugzilla details could not be checked.
- **Stable rules:**
  1. Obviously correct: PASS.
  2. Real bug: PASS.
  3. Important: PASS (firmware restart and connection loss).
  4. Small: PASS (27/−4).
  5. No new features: PASS.
  6. Applies: PASS.
- **Exception category:** hardware workaround.

**Verification:**
- [Phase 1] `git show a552da3e4fd01`: the tags are as listed above; the
  commit is in v7.4-rc1.
- [Phase 2] Read the function in the local tree; the pre-image matches.
- [Phase 3] `git blame`: the code is long-standing. A mainline log
  search found no follow-up fix.
- [Phase 4] `b4 dig -a` and `-m`: a single version with no replies.
- [Phase 4] `lei` lore search: bug 221501 is also closed by
  093305d801fae, which is in this tree.
- [Phase 5] Checked the `send_hcmd` dispatch and the `sync_nmi` timeout
  handling in this tree.
- [Phase 6] `git describe` = v7.3.6; `git apply --check` is clean; the
  helpers it uses exist here.
- UNVERIFIED: the bugzilla contents (hardware, frequency, whether this
  patch was tested there). The web fetch got 403 and the REST request
  was denied.

**YES**

 .../wireless/intel/iwlwifi/pcie/gen1_2/tx.c   | 31 ++++++++++++++++---
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/pcie/gen1_2/tx.c b/drivers/net/wireless/intel/iwlwifi/pcie/gen1_2/tx.c
index dc2fe0c4f68c8..ac6c82ba6f78b 100644
--- a/drivers/net/wireless/intel/iwlwifi/pcie/gen1_2/tx.c
+++ b/drivers/net/wireless/intel/iwlwifi/pcie/gen1_2/tx.c
@@ -2552,6 +2552,7 @@ void iwl_pcie_freeze_txq_timer(struct iwl_trans *trans,
 	}
 }
 
+#define HOST_COMPLETE_QUICK_TIMEOUT	msecs_to_jiffies(200)
 #define HOST_COMPLETE_TIMEOUT	(2 * HZ)
 
 static int iwl_trans_pcie_send_hcmd_sync(struct iwl_trans *trans,
@@ -2585,10 +2586,32 @@ static int iwl_trans_pcie_send_hcmd_sync(struct iwl_trans *trans,
 		return ret;
 	}
 
-	ret = wait_event_timeout(trans_pcie->wait_command_queue,
-				 !test_bit(STATUS_SYNC_HCMD_ACTIVE,
-					   &trans->status),
-				 HOST_COMPLETE_TIMEOUT);
+	/*
+	 * There is a race between the PCI link power save flows and the
+	 * notification / MSI-X interrupt in the firmware.
+	 * If we didn't get a response after 200ms, poke the config space
+	 * to force a wake-up of the PCI link.
+	 */
+	for (int i = 0; i < 2; i++) {
+		ret = wait_event_timeout(trans_pcie->wait_command_queue,
+					 !test_bit(STATUS_SYNC_HCMD_ACTIVE,
+						   &trans->status),
+					 i == 0 ? HOST_COMPLETE_QUICK_TIMEOUT :
+						  HOST_COMPLETE_TIMEOUT);
+		if (ret)
+			break;
+
+		if (i == 0) {
+			u32 val;
+
+			pci_read_config_dword(trans_pcie->pci_dev,
+					      PCI_VENDOR_ID, &val);
+			IWL_DEBUG_HC(trans,
+				     "write_ptr: %d: no response after %ums poking config space\n",
+				     txq->write_ptr,
+				     jiffies_to_msecs(HOST_COMPLETE_QUICK_TIMEOUT));
+		}
+	}
 	if (!ret) {
 		IWL_ERR(trans, "Error sending %s: time out after %dms.\n",
 			cmd_str, jiffies_to_msecs(HOST_COMPLETE_TIMEOUT));
-- 
2.53.0

