Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874442;
	b=CNtodepJ/jVPIBj8VH4v6gUm0Xo3ksFXca4A6UK7aWwRhnTAh8MqTjiNfJb2/fVgx8r+
	 53AcpxH4+sv/v+lzAlEWB/SpC7uLXJnC1Z4GRyPXAIrga/rgAWlFuofXllCGYjVgB6Jux
	 vyB4SkfpqIKbhQuyivSflkwF+PKH2HNNLDBEvKzlF2sTiyLeD5XKYydo6YQvkk4W21JYG
	 1AkHvZTu7VU3CNpyYkOo3T4vhw7XLGYVpNo1mdn/bqW3R1Zw0zssY3bfc5BCtr9OAObpA
	 /Xg9JFhA0KxflRh7e3+V/53P3cgoAmu9twJfkdOUc7DacPwHvCS6nDwDjZTie28s09A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874442;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=GE7IsfIi1VrQqjtI++MBwpISK0/UlzqNGji5OdzmbN8=;
	b=idbuID4fzg0TLSt+IPkvjiljO1/RcQK8oE5UbdNXjGHcJ36+ExLDqz8ARROAKRVmfiFk
	 b9PSz7ahaMn+jWBT8jh8fs3EnvDlUdZcfTaCu83rOvT4q9Hh0GPTnd2zYML0ai50vK1WX
	 tUTEmInnmKDBAK/FA6sk39ZDMLj1so8nZkeTiq1kxz9Rox9xOKFbWse7/zX8OTqDa8o77
	 m7WVj9zTeVsYfA5qSJ2w+hHQt9RsKhN44tVsGljyuOnU9aFo+DxBKHZ/5C5ctzmZjw+GA
	 Ob4BYjDyHW+QqmF5oATZjRTSGdA0NSfDrb6tGRL54cUQwVVCPLIdFE057P82w03wX8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ef0nuHPh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9EF160A59A2;
	Mon, 21 Dec 2026 17:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ef0nuHPh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 607B61F000DB;
	Mon, 21 Dec 2026 17:34:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874442;
	bh=GE7IsfIi1VrQqjtI++MBwpISK0/UlzqNGji5OdzmbN8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ef0nuHPhq8dq3pZohf4HyPRSHDAJw6FnSPrvSj+KR/Xb9f1k94a/ULRJgPaFCg1ts
	 SXCCvfws+CTaUwFe19rWE/TZ0M3kXhoCapQ+SgEgp6ccQNDyUyRFjcDnBNCihQT2vM
	 9HfZJHkj1gu5TxNocH7TjjQJw3e4+LfcG0yXvxH3y2TPV4EzFsrEHT5kaB/AQSxIrZ
	 yFU8vXEdZWo59iVmlYXXHTCMrnKBhEggi76PgqGbIOhdCmS7tKQaedDylcu1TyWatx
	 X+r/YRF0WkPdr6GAjQY1zZuA6m/7a+bMs8d5ppK50Xpc+60XXeOaRl+KKJziHKLs81
	 Y8RcLEo5if49w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Andy Chang <Andy.Chang@synaptics.com>,
	Paul Menzel <pmenzel@molgen.mpg.de>,
	Linus Walleij <linusw@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	marcel@holtmann.org,
	johan.hedberg@gmail.com,
	luiz.dentz@gmail.com,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] Bluetooth: btbcm: Add Synaptics 4384 chip support
Date: Mon, 21 Dec 2026 11:59:40 -0500
Message-ID: <20261221171316.1184659-665-sashal@kernel.org>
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

From: Andy Chang <Andy.Chang@synaptics.com>

[ Upstream commit c5b9532d041b0de8e1b6006d21af977e33e7023a ]

Add support for the Synaptics 4384 Bluetooth controller
by adding the corresponding chip IDs.

Tested on the VIM3 platform. Verified that the controller initializes
successfully and that firmware loading and basic Bluetooth operation
work as expected.

The VIM3 is a Khadas single-board computer that I used as the host
platform for testing the BCM4384 Bluetooth controller.

Test log:

  Bluetooth: hci0: BCM: chip id 206
  Bluetooth: hci0: BCM: features 0x0f
  Bluetooth: hci0: BCM4384B0
  Bluetooth: hci0: BCM4384B0 (002.001.025) build 0000
  Bluetooth: hci0: BCM4384B0 'brcm/BCM4384B0.hcd' Patch
  Bluetooth: hci0: BCM: features 0x0f
  Bluetooth: hci0: BCM4384B0 AP6684P CN iPA [Version: 1030.1021]
  Bluetooth: hci0: BCM4384B0 (002.001.025) build 1021
  Bluetooth: hci0: BCM: Using default device address (43:84:b0:00:76:93)

Signed-off-by: Andy Chang <Andy.Chang@synaptics.com>
Reviewed-by: Paul Menzel <pmenzel@molgen.mpg.de>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should c5b9532d041b0 ("Bluetooth: btbcm: Add Synaptics 4384 chip
support") go to the local 7.3.6 tree?

**Recommendation: YES.** It only adds chip IDs to an existing driver,
which the stable rules allow. It applies cleanly here.

## Phase 1: Commit message

- **1.1 Subject.** Record: [Bluetooth: btbcm] ["Add"] [teach the
  existing Broadcom/Synaptics UART Bluetooth driver to recognise the
  BCM4384 chip].
- **1.2 Tags.** Record:
  - Signed-off-by: Andy Chang (Synaptics), the author.
  - Reviewed-by: Paul Menzel and Linus Walleij.
  - Signed-off-by: Luiz Augusto von Dentz, the Bluetooth maintainer who
    applied it.
  - There is no Fixes:, Reported-by:, Tested-by:, Link: or Cc: stable.
- **1.3 Body.** Record: it adds chip IDs. The author tested it on a
  Khadas VIM3 with an AP6684P module. The boot log shows chip id 206,
  subver 002.001.025, firmware `brcm/BCM4384B0.hcd`, and "Using default
  device address (43:84:b0:00:76:93)". It names no bug and no affected
  versions.
- **1.4 Hidden fix?** Record: not a bug fix. It enables new hardware. It
  also flags the chip's factory-default address as invalid, which is a
  correctness fix for that chip only.

## Phase 2: The diff

- **2.1 Inventory.** Record: btbcm.c +5/−1 and hci_bcm.c +1. It touches
  three data tables plus one condition in `btbcm_check_bdaddr()`. Small,
  surgical, two files.
- **2.2 What each hunk does.** Record:
  - A new `BDADDR_BCM4384B0` define, added to the default-address check
    in `btbcm_check_bdaddr()`. Before: a BCM4384B0 ran with the default
    address that every unit shares. After: the driver tries the EFI
    address, then sets `HCI_QUIRK_INVALID_BDADDR`. hci_bcm.c:646-647
    then sets `HCI_QUIRK_USE_BDADDR_PROPERTY`, so a DT `local-bd-
    address` is used.
  - Two UART subver entries: 0x2128 is BCM4384A0 and 0x4119 is
    BCM4384B0. Before: `hw_name` was NULL, so the driver only tried the
    generic `brcm/BCM.hcd`. After: it first tries `brcm/BCM4384B0.hcd`
    and still falls back to the generic name.
  - A new OF compatible, `brcm,bcm4384-bt`. Before: a DT node with this
    compatible did not bind to hci_bcm, so the board had no Bluetooth.
    After: it binds.
- **2.3 Category.** Record: (h) hardware enablement, i.e. new
  device/chip IDs plus a default-address entry for that chip.
- **2.4 Quality.** Record: obviously correct table additions. Neither
  0x4119 nor 0x2128 appears in this tree's UART table, so there are no
  collisions. The new address match only hits that exact address.
  Regression risk is very low.

## Phase 3: Git history

- **3.1 Blame.** Record: the tables and `btbcm_check_bdaddr()` are long-
  standing in this tree. The surrounding context (BDADDR_BCM43341B, the
  0x2119 BCM4373A0 entry, the cyw55572 OF entry) is all present.
- **3.2 Fixes: tag.** Record: none, so there is nothing to follow.
- **3.3 File history.** Record: mainline after v7.3 has 371d16580886b
  (BCM4356A3 entry) and a treewide devm change in these files. Neither
  is needed here, and the patch applies without them. This commit is
  patch 2/2. Patch 1/2 is 4f532f7276269, the DT binding yaml
  (documentation only). The driver change works without it.
- **3.4 Author.** Record: a Synaptics engineer (the chip vendor), not a
  maintainer. The maintainer applied it.
- **3.5 Dependencies.** Record: none. `git apply --check` succeeds on
  7.3.6.

## Phase 4: Mailing list

- **4.1 Original thread.** Record: `b4 dig` matched it by patch-id to
  "[PATCH 0/2] Bluetooth: add Synaptics BCM4384 support". The series
  went through a long revision history, v1–v9 and then a fresh v1 in
  Aug/Sep 2026. In the final thread, Paul Menzel asked for commit-
  message fixes and Rob/Krzysztof/Conor commented on the DT binding.
  patchwork-bot then confirmed both patches were applied to bluetooth-
  next.
- **4.2 Reviewers.** Record: the Bluetooth maintainers (Marcel, Luiz)
  and the DT maintainers were on Cc.
- **4.3 Bug report.** Record: none; this is hardware enablement.
- **4.4 Series.** Record: 1/2 is the DT binding, 2/2 is this commit. 2/2
  stands alone functionally.
- **4.5 Stable discussion.** Record: nobody requested stable or objected
  to it.

## Phase 5: Code reach

- **5.1–5.3 Functions and callers.** Record:
  - `btbcm_check_bdaddr()` runs from the btbcm setup path.
  - The subver tables are used by `btbcm_initialize()` to build firmware
    names (around line 614).
  - The OF table is used by the hci_bcm serdev driver.
- **5.4 Reach.** Record: only on systems with BCM4384 hardware.
- **5.5 Similar patterns.** Record: same shape as earlier chip-entry
  commits such as BCM4343A2 and BCM4373A0.

## Phase 6: Local tree

- **6.1 Code present?** Record: the local tree is v7.3.6. btbcm.c and
  hci_bcm.c (under `CONFIG_OF`) are present, and the BCM4384 entries are
  absent.
- **6.2 Apply.** Record: clean apply, checked with `git apply --check`.
- **6.3 Already here?** Record: no earlier version of this change is in
  the tree.

## Phase 7: Subsystem

- **7.1 Criticality.** Record: drivers/bluetooth, PERIPHERAL (driver-
  specific).
- **7.2 Activity.** Record: moderately active, with routine chip-ID
  additions.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Record: owners of BCM4384 / AP6684P modules,
  e.g. SBCs and embedded boards.
- **8.2 Trigger.** Record: without the patch, a DT with
  `brcm,bcm4384-bt` gets no Bluetooth. Other attach paths miss the chip-
  specific firmware name and keep the shared default address.
- **8.3 Severity.** Record: the hardware does not work (or works with an
  invalid shared address). This is enablement, not a crash: MEDIUM.
- **8.4 Risk/benefit.** Record: the benefit is real for that hardware.
  Risk is very low: 6 lines of table data that cannot affect other
  chips.

## Phase 9: Synthesis

**9.1 Evidence.**
- For: it fits the new device-ID exception. It is tiny, reviewed by two
  people and tested on real hardware. It applies cleanly with no
  dependencies.
- Against: it is not a bug fix, and the DT binding yaml is not in this
  tree (that only matters for documentation and schema checks).
- Unresolved: whether any USB-attached BCM4384 reporting the same
  default address exists. If one does, it would now be marked
  unconfigured until an address is set. This is the intended behaviour
  for a shared default address.

**9.2 Stable rules checklist.**

1. Obviously correct and tested: PASS. Table entries only, and the
   author tested it on a VIM3.
2. Real issue for users: PASS. The hardware does not work without it.
3. Important: PASS under the device-ID exception.
4. Small: PASS, 7 lines.
5. No new features or APIs: PASS. Chip and OF IDs fall under the
   exception.
6. Applies to this tree: PASS.

**9.3 Exception category.** Record: device ID addition to an existing
driver.

**9.4 Decision.** YES for this tree.

## Verification

- [Phase 1] Read the full message with `git show c5b9532d041b0`: tags as
  listed, no Fixes: or Reported-by:.
- [Phase 2] Read the diff: 3 tables and 1 condition. Grep found no
  existing 0x4119 or 0x2128 subver entries locally.
- [Phase 2] Confirmed that hci_bcm.c:646-647 turns an invalid address
  into `USE_BDADDR_PROPERTY`.
- [Phase 3] `git describe --contains` put this commit at next-20261015,
  so it landed in mainline after v7.3.
- [Phase 3] The binding commit 4f532f7276269 changes only the yaml.
- [Phase 4] `b4 dig -a` and the saved mbox showed the review replies and
  the patchwork-bot "applied to bluetooth-next" notice. Grepping the
  mbox found no stable mention and no NAK.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check`
  succeeded, and `git log v7.3..HEAD` on both files shows no related
  change.
- UNVERIFIED: whether any USB-attached BCM4384 exists in the field.

**YES**

 drivers/bluetooth/btbcm.c   | 6 +++++-
 drivers/bluetooth/hci_bcm.c | 1 +
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/bluetooth/btbcm.c b/drivers/bluetooth/btbcm.c
index 463d59890befe..63c4c788d9c48 100644
--- a/drivers/bluetooth/btbcm.c
+++ b/drivers/bluetooth/btbcm.c
@@ -31,6 +31,7 @@
 #define BDADDR_BCM4334B0 (&(bdaddr_t) {{0x00, 0x00, 0x00, 0xb0, 0x34, 0x43}})
 #define BDADDR_BCM4345C5 (&(bdaddr_t) {{0xac, 0x1f, 0x00, 0xc5, 0x45, 0x43}})
 #define BDADDR_BCM43341B (&(bdaddr_t) {{0xac, 0x1f, 0x00, 0x1b, 0x34, 0x43}})
+#define BDADDR_BCM4384B0 (&(bdaddr_t) {{0x93, 0x76, 0x00, 0xb0, 0x84, 0x43}})
 
 #define BCM_FW_NAME_LEN			64
 #define BCM_FW_NAME_COUNT_MAX		4
@@ -130,7 +131,8 @@ int btbcm_check_bdaddr(struct hci_dev *hdev)
 	    !bacmp(&bda->bdaddr, BDADDR_BCM4345C5) ||
 	    !bacmp(&bda->bdaddr, BDADDR_BCM43430A0) ||
 	    !bacmp(&bda->bdaddr, BDADDR_BCM43430A1) ||
-	    !bacmp(&bda->bdaddr, BDADDR_BCM43341B)) {
+	    !bacmp(&bda->bdaddr, BDADDR_BCM43341B) ||
+	    !bacmp(&bda->bdaddr, BDADDR_BCM4384B0)) {
 		/* Try falling back to BDADDR EFI variable */
 		if (btbcm_set_bdaddr_from_efi(hdev) != 0) {
 			bt_dev_info(hdev, "BCM: Using default device address (%pMR)",
@@ -514,6 +516,8 @@ static const struct bcm_subver_table bcm_uart_subver_table[] = {
 	{ 0x4106, "BCM4335A0"	},	/* 002.001.006 */
 	{ 0x410c, "BCM43430B0"	},	/* 002.001.012 */
 	{ 0x2119, "BCM4373A0"	},	/* 001.001.025 */
+	{ 0x2128, "BCM4384A0"	},	/* 001.001.040 */
+	{ 0x4119, "BCM4384B0"	},	/* 002.001.025 */
 	{ }
 };
 
diff --git a/drivers/bluetooth/hci_bcm.c b/drivers/bluetooth/hci_bcm.c
index 9a103db7e3558..e70b9f3fd9685 100644
--- a/drivers/bluetooth/hci_bcm.c
+++ b/drivers/bluetooth/hci_bcm.c
@@ -1593,6 +1593,7 @@ static const struct of_device_id bcm_bluetooth_of_match[] = {
 	{ .compatible = "brcm,bcm4349-bt", .data = &bcm43438_device_data },
 	{ .compatible = "brcm,bcm43540-bt", .data = &bcm4354_device_data },
 	{ .compatible = "brcm,bcm4335a0" },
+	{ .compatible = "brcm,bcm4384-bt" },
 	{ .compatible = "cypress,cyw4373a0-bt", .data = &cyw4373a0_device_data },
 	{ .compatible = "infineon,cyw55572-bt", .data = &cyw55572_device_data },
 	{ },
-- 
2.53.0

