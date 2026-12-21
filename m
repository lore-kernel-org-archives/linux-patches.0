Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874181;
	b=Pi10zLQeiiELTYwR2WepnKYFWVNPmPzM3qXZN1hNLC/ocgUJTNQNf8oQerr6OUBMiKM1
	 +mFJ3C+IDO3tCMVPm/Qdh0uz4BsDlXzrIFn9v6+lcF9ECj9y32y5YFCBiM4f5sDMPkKoO
	 mymFdCBZmKt3OFLzNRcQRVvrKCOFQV2gMIY+oy01TfDQTcPZSpylL370RsR7ke+qKyGK1
	 jPkiPRcpatvpZs0vfRvsSija8eEQn9ZW4Qtl+5sgXy8PW9G3vdGRFC2LW7e/QmA8vXy9r
	 c60jrBptqmfdNS6idobzLUyuA/2gUGWNcDRPpBCAbJOVeMBAZRl8h2bZLgZRcSNqcnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874181;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=KqkH2lLCgt15UoDoJqGSwDgyE2O5QvbDWnJ4+xvyRQ8=;
	b=P+Mkvtal1mLcTZPRruaHvYDRin5Zs2mLEiyGZL8IzU00D5ob/4Bv9qhnXnHYzIS6cExG
	 6gQcxkM5gJNQr0azciPWs7NW9G3dGa2poq8XycmkGXzDJEepfiTf0SmmVZtL80r1dh0UX
	 mjY77I/7JsPifiCGt1MUU1YZ3B9pHQa7BgkJTq0ZsKxUvctPNEwWsTF4fKElwUsmKyrRK
	 RoC0IgBcCc4BozJdsTDYsBrEE4VUTBm3y/2icCwsSoiA+n6DsNH942kxwZ0/POi6GQu7X
	 HtmG2aacg6BRJdbgR8ioJMCibSHjsx2Xxrh2Bh9D5jpbvggkdjKLTVfL2fNhzDChlVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MI7Klc5l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 882046078BDE;
	Mon, 21 Dec 2026 17:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MI7Klc5l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 802841F000D9;
	Mon, 21 Dec 2026 17:29:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874181;
	bh=KqkH2lLCgt15UoDoJqGSwDgyE2O5QvbDWnJ4+xvyRQ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MI7Klc5llpCWG5n/S2jHljLthPlKbn5PkCap93noVt4r1JpG5xRp7lWp9/EngxIKa
	 aRh3t8Q3qlyz199jpisMOYnOZcT4cd4rZNXHsm6RwAMdjp9NgwIcWpAdXb/ImxcHLi
	 8MoM1n5aTOFNO+VHOhku+n7hgMCFpMKg7KZd1gaQq1muRX3RFEeJ58CC/8dVb+bGVh
	 9lJUbsLjQD1JnnkGRBLyt8r4eg+3ZKF4H19hTpMktLo/du/S8kqTnk7bH6IMksJlj9
	 NSS5LNzRS6sx5HRZzIUtuOwu4zhxTr3zQQmqS2YdkWrZz3ZQSdmzV1L06w+ApLgMQN
	 orgAFhYgv9eyA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Fran=C3=A7ois=20Roux?= <franzelfranzel@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Dale Whinham <daleyo@gmail.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] wifi: ath12k: skip hardware rfkill setup on Microsoft Surface devices
Date: Mon, 21 Dec 2026 11:57:18 -0500
Message-ID: <20261221171316.1184659-523-sashal@kernel.org>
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

From: François Roux <franzelfranzel@gmail.com>

[ Upstream commit 5949d1910f13c20f6ebcd26eec9e0c02cb4951aa ]

On the Microsoft Surface Pro 11 and Surface Laptop 7 (X1E80100), the
WCN7850 hardware rfkill input reads as "radio off" and the OS has no
way to control it. ath12k enables hardware rfkill handling, so Wi-Fi
stays hard-blocked:

  iwd: Error bringing interface 4 up: Operation not possible due to RF-kill

ACPI platforms can opt out through ath12k_acpi_get_disable_rfkill(),
but DT platforms cannot. A DT property was proposed for this and
rejected, because it describes what the OS should do rather than the
hardware. The suggested alternative was to handle these machines in
the driver until a connector binding can describe a broken rfkill line.

Add a table of board compatibles and hardware revisions on which
hardware rfkill is known to be unusable, and skip the rfkill setup
there. Other affected machines then only need a new table entry.

Tested on a Surface Pro 11 (microsoft,denali) with next-20260929,
booted with the unmodified mainline DTB: the interface is no longer
blocked and connects. The Surface Laptop 7 entries (microsoft,romulus13
and microsoft,romulus15) are based on reports from Jérôme de Bretagne
and Dale Whinham. I have not tested them.

Link: https://lore.kernel.org/all/2ixwny6hzumlqmok5cjwutvtk7nzmx4t3dhxc44ao4l2u755pj@n6m7jyxf2o62/
Suggested-by: Manivannan Sadhasivam <mani@kernel.org>
Assisted-by: LLM
Signed-off-by: François Roux <franzelfranzel@gmail.com>
Tested-by: Dale Whinham <daleyo@gmail.com>
Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Link: https://patch.msgid.link/20261006062728.45007-1-franzelfranzel@gmail.com
Signed-off-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend **YES** for v7.3.6. This is a hardware quirk: without it,
Wi-Fi never comes up on the Surface Pro 11 and Surface Laptop 7, and
both boards' device trees already ship in this tree. The patch applies
cleanly and only changes behaviour on those three boards.

## Phase 1: Commit message

- **1.1 Subject.** Record: `wifi: ath12k:`, verb "skip". It makes the
  driver ignore the hardware rfkill input on Microsoft Surface X1E
  machines.
- **1.2 Tags.** Record:
  - Link: the 2025-12 DT-property thread.
  - Suggested-by: Manivannan Sadhasivam.
  - Assisted-by: LLM.
  - Tested-by: Dale Whinham (Surface Pro 11 X1E/OLED).
  - Reviewed-by: Baochen Qiang (Qualcomm ath12k).
  - Signed-off-by: Jeff Johnson, the ath maintainer, who applied it.
  - No syzbot report and no Fixes: tag.
- **1.3 Body.** Record: on the Surface Pro 11 and Surface Laptop 7 the
  WCN7850 rfkill input always reads "radio off" and the OS can't change
  it. Wi-Fi is therefore permanently hard-blocked: `iwd: ... Operation
  not possible due to RF-kill`. ACPI platforms can already opt out; DT
  platforms had no way to.
- **1.4 Hidden fix?** Record: it's an openly described hardware
  workaround (a quirk), not a disguised fix.

## Phase 2: Diff

- **2.1 Scope.** Record: one file,
  `drivers/net/wireless/ath/ath12k/core.c`, +32/-0. It adds a static
  table and `ath12k_core_rfkill_is_broken()`, plus a 2-line early return
  in `ath12k_core_rfkill_config()`.
- **2.2 Before and after.** Record:
  - Before: on WCN7850 the driver configures the rfkill GPIO in firmware
    with `WMI_PDEV_PARAM_HW_RFKILL_CONFIG`. Firmware then reports "radio
    off", and `ath12k_rfkill_work()` calls
    `wiphy_rfkill_set_hw_state(..., true)`.
  - After: on boards matching `microsoft,denali`, `microsoft,romulus13`
    or `microsoft,romulus15` with hw_rev WCN7850_HW20, the function
    returns 0 before configuring rfkill. That is the same path the
    existing `ath12k_acpi_get_disable_rfkill()` opt-out already takes.
- **2.3 Category.** Record: (h) a hardware workaround in the form of a
  board-compatible quirk table.
- **2.4 Quality.** Record: obviously correct and minimal. On non-DT
  systems `of_machine_is_compatible()` returns false, so nothing changes
  there. The worst case on a matching board is that a real hardware
  rfkill line would be ignored, which is no worse than the ACPI opt-out.

## Phase 3: Git history

- **3.1 Blame.** Record: `ath12k_core_rfkill_config()` and WCN7850
  hardware rfkill support came from 004ccbc0dd49c (v6.7 cycle). The ACPI
  opt-out came from c6a7c0b09d5f4 (v6.15 cycle). The bug has existed
  since the Surface DTs landed: Surface Laptop 7 via 09d77be56093b
  (v6.12 cycle) and Surface Pro 11 via 0d72ccaa1e840 (2026 cycle).
- **3.2 Fixes: target.** Record: there isn't one. The trigger is the
  board wiring combined with the 6.7 rfkill support.
- **3.3 Related changes.** Record: standalone. The surrounding RXDMA
  ring commits (643f0bf936176, 15f7603b69a83) don't touch this code.
- **3.4 Author.** Record: this is the author's only commit in mainline.
  The fix was suggested by Mani and reviewed and applied by Qualcomm
  ath12k maintainers.
- **3.5 Dependencies.** Record: needs only `of_machine_is_compatible()`,
  `ATH12K_HW_WCN7850_HW20` and `ab->hw_rev`. All are present here, and
  `linux/of.h` is already included.

## Phase 4: Mailing list

- **4.1 Submission.** Record: `b4 dig` found v2 at
  20261006062728.45007-1-franzelfranzel@gmail.com, and v2 is the applied
  version. v1 was a single-board check; Jeff asked for a table.
- **4.2 Reviewers.** Record: Jeff Johnson, Mani, Krzysztof, Konrad,
  Bjorn, ath12k, linux-wireless and linux-arm-msm were all on Cc.
  Baochen Qiang gave a Reviewed-by and Dale Whinham a Tested-by.
- **4.3 Bug report.** Record: the linked thread is the rejected
  `disable-rfkill` DT property from the Surface Pro 11 v5 series (Dec
  2025).
  - Bryan O'Donoghue and Krzysztof said it should be handled in the
    driver.
  - Mani proposed this exact driver hack until the M.2 connector binding
    exists.
  - Jérôme cited linux-surface issue #1590 for the Laptop 7 and wrote
    that Wi-Fi had not worked "for 10 months" for SP11/SL7 users.
- **4.4 Later objection.** Record: on 2026-10-12, after the patch was
  applied, Konrad and Krzysztof said they don't like a board-compatible
  table and suggested a DT property such as `qcom,wl-disable-pin-
  grounded` instead. Jeff shared the concern. There was no NAK and no
  revert: the table is still in linux-next (630059a5a6323, 2026-11-09).
- **4.5 Stable discussion.** Record: a lore search of the stable list
  found nothing.

## Phase 5: Semantic analysis

- **5.1 Functions.** Record: `ath12k_core_rfkill_config()` and the new
  `ath12k_core_rfkill_is_broken()`.
- **5.2 Callers.** Record: `ath12k_core_device_setup()`, which runs once
  at every device bring-up and firmware recovery.
- **5.3 Callees.** Record: `ath12k_mac_rfkill_config()` returns
  -EOPNOTSUPP when `rfkill_pin == 0`. In `wifi7/hw.c` only WCN7850 HW20
  has `rfkill_pin = 48`, so the table's hw_rev match is the only chip
  this path can affect anyway.
- **5.4 Reachability.** Record: it runs on every boot of these laptops,
  with no user action needed.
- **5.5 Similar code.** Record: the same pattern as the existing ACPI
  `disable_rfkill` opt-out.

## Phase 6: This tree

- **6.1 Buggy code present?** Record: yes. The tree is v7.3.6, and
  `ath12k_core_rfkill_config()` here is identical to the pre-patch
  mainline version. Both Surface DTs are present: `x1-microsoft-
  denali.dtsi`, `x1e80100-microsoft-denali-oled.dts`,
  `x1p64100-microsoft-denali.dts` and `x1e80100-microsoft-
  romulus13/15.dts`. All of them carry the compatibles in the table.
- **6.2 Apply.** Record: `git apply --check` of 5949d1910f13c succeeds
  cleanly (exit 0).
- **6.3 Related fixes already here?** Record: none. There is no DT
  property or other workaround in this tree.

## Phase 7: Subsystem

- **7.1** Record: a wireless driver (ath12k, WCN7850), rated IMPORTANT.
  It is the standard Wi-Fi chip on Snapdragon X laptops.
- **7.2** Record: the driver is very actively developed.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Record: owners of the Surface Pro 11 and
  Surface Laptop 7 (13" and 15") running mainline DTs.
- **8.2 Trigger.** Record: every boot; the bug is deterministic.
- **8.3 Severity.** Record: Wi-Fi is completely unusable, and these
  machines have no Ethernet. HIGH for those users.
- **8.4 Ratio.** Record: high benefit for an affected population and
  very low risk. The change is 32 additive lines, inert on every other
  board, and reuses an existing opt-out path.

## Phase 9: Synthesis

**For backporting:**
- Hardware quirk with a real-world report and a Tested-by.
- Reviewed by Qualcomm and applied by the maintainer.
- All target boards are already supported in 7.3.
- Applies cleanly and has no dependencies.
- No new API or uAPI.

**Against backporting:**
- The Laptop 7 entries are untested by the author; both test reports are
  on the Surface Pro 11.
- Konrad and Krzysztof argued after merge for a DT-property approach.
  That may eventually replace the table, but nothing has been reverted
  and the table works as-is.

**Stable rules checklist:**
1. Obviously correct and tested: PASS (Surface Pro 11 tested by the
   author and Dale Whinham).
2. Fixes a real bug: PASS (Wi-Fi permanently hard-blocked).
3. Important issue: PASS (hardware is unusable).
4. Small and contained: PASS (+32 lines, one file).
5. No new features or APIs: PASS.
6. Applies to this tree: PASS (clean).

**Exception category:** hardware quirk or workaround.

## Verification

- [Phase 1] `git show 5949d1910f13c`: tags as listed; the commit is in
  origin/master (7.4 cycle, next-20261013).
- [Phase 2] Read the diff and the local `ath12k_core_rfkill_config()`
  (core.c:77-99), `ath12k_mac_rfkill_config()` (mac.c:9947) and
  `ath12k_rfkill_work()` (core.c:1405).
- [Phase 3] `git describe --contains`: 004ccbc0dd49c is in the 6.7
  cycle, c6a7c0b09d5f4 in 6.15, and the Surface DTs are 09d77be56093b
  and 0d72ccaa1e840.
- [Phase 3] No follow-up commit with Fixes: 5949d1910f13 in
  origin/master or linux-next.
- [Phase 4] `b4 dig -c`: found the v2 thread. Read the replies: Tested-
  by from Dale, Reviewed-by from Baochen, and Jeff's "Applied".
- [Phase 4] `lei q` on the Link: msgid returned 36 messages. I read
  Bryan, Krzysztof, Hans, Mani and Jérôme's 2025 replies and the
  2026-10-12/13 objections from Konrad, Krzysztof and Jeff.
- [Phase 4] linux-next/master (2026-11-09) still contains the table;
  there is no revert.
- [Phase 4] Stable-list lore search: 0 matches. A wider lore subject
  search timed out, so that part is UNVERIFIED.
- [Phase 5] `grep rfkill_pin`: only the WCN7850 entry (`wifi7/hw.c:508`)
  has a non-zero pin. `ATH12K_HW_WCN7850_HW20` is set in
  `wifi7/pci.c:149`.
- [Phase 6] `git describe HEAD` is v7.3.6. The Surface DTs and
  compatibles are present, and `git apply --check` exits 0.
- UNVERIFIED: whether the Surface Laptop 7 rfkill line behaves exactly
  like the Surface Pro 11's. This relies on user reports and linux-
  surface issue #1590.

**YES**

 drivers/net/wireless/ath/ath12k/core.c | 32 ++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index e83a194b334f3..f440a44144fe9 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -74,6 +74,35 @@ ath12k_mem_profile_based_param ath12k_mem_profile_based_param[] = {
 	},
 };
 
+/*
+ * On these machines the OS cannot control the WCN7850 hardware rfkill
+ * input, which reads as "radio off", so hardware rfkill must stay
+ * disabled. Ideally this would come from the connector node of the board
+ * DT, but that binding does not exist yet.
+ */
+static const struct ath12k_core_broken_rfkill_table {
+	enum ath12k_hw_rev hw_rev;
+	const char *compatible;
+} ath12k_core_broken_rfkill_table[] = {
+	{ ATH12K_HW_WCN7850_HW20, "microsoft,denali" },
+	{ ATH12K_HW_WCN7850_HW20, "microsoft,romulus13" },
+	{ ATH12K_HW_WCN7850_HW20, "microsoft,romulus15" },
+	{ /* Sentinel */ }
+};
+
+static bool ath12k_core_rfkill_is_broken(struct ath12k_base *ab)
+{
+	const struct ath12k_core_broken_rfkill_table *entry;
+
+	for (entry = ath12k_core_broken_rfkill_table; entry->compatible; entry++) {
+		if (ab->hw_rev == entry->hw_rev &&
+		    of_machine_is_compatible(entry->compatible))
+			return true;
+	}
+
+	return false;
+}
+
 static int ath12k_core_rfkill_config(struct ath12k_base *ab)
 {
 	struct ath12k *ar;
@@ -85,6 +114,9 @@ static int ath12k_core_rfkill_config(struct ath12k_base *ab)
 	if (ath12k_acpi_get_disable_rfkill(ab))
 		return 0;
 
+	if (ath12k_core_rfkill_is_broken(ab))
+		return 0;
+
 	for (i = 0; i < ab->num_radios; i++) {
 		ar = ab->pdevs[i].ar;
 
-- 
2.53.0

