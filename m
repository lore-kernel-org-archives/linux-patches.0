Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874350;
	b=Iq8uKjY4I0zuhBf59EBSc7PYDOd6xEs66xYZDz4Ei5FxThRVo+l0ckaPtLW+26dtQKCX
	 8XHvCW6oDa/klHQVU1+1QgI98nXWjjE8Y1rJrJiGeQQUTsePp23e782Ilzuwv7Tl97xFU
	 pdb6+84WtGaFUdJ79d/3CU2mi207rJKkRxx1sKFWRgnBmaJIVH5+ZYUdf3ix1hXoJAbMa
	 Q0xNFMvaGbeA8TPAB9sCoLoF89p7Ea0FUL1DPu9AV+46cAs/RxShuRoi6Wzzc937N9vKr
	 41b2NVgMK7RoXqlnejrM5IWJcwVNsaEDSXO3QAnUlz2V+pFJNyrHNUuNLSum1eS8EEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874350;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=UOjYOx3k/kSB3H+mHIzBrr0eHNIywnubDb7soqKOvZs=;
	b=QwAP2fLy7ZKE3iSCW46G1FtJfLmYhoVAro3uSBwjEAx7ePrj7N1ocYOwfr4RfjPbxF6E
	 rWsN1Z08rscPUkaUtiKsXjBWgogmXJ0AGewIAskr7WVq7+CTx2xA6FK9/MS6qxSjkxz+U
	 eu5M1GZ/HP9GCo4Ai/hDsKgDI1J9OnqMpbKFNUC8Aug7A7iLydvy3UKzyt5cKsdQncmWp
	 RDa0TFVrmFkDy/3NqYi0+cGqYq/v9WIuCmZ5WV6hg00l7eSNw2NH7iy8HMApM+2gwUcaP
	 49bo4ClLK99+uGfkRIWAr77wL6wyf5NGDQSs2kZY+9HZap6JDf7AhYDifO/Nipz0+wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+SeJbGE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6F3609BFDB;
	Mon, 21 Dec 2026 17:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+SeJbGE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EC981F000DA;
	Mon, 21 Dec 2026 17:32:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874350;
	bh=UOjYOx3k/kSB3H+mHIzBrr0eHNIywnubDb7soqKOvZs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L+SeJbGELXCcQ2heTrkOiXQxQis+Dna2timyLRbSiNXbuppWbCl4TIOV3kRty6+v1
	 1ConfK/1j/HFvYnrnb8/4DrIsr8j0foRfCPqS20FKmzBIw5ke8xTd/WP9bAxSchkmE
	 /W0uisRxtfDHqhptZtRWngST4sfjJ4VcCrgc12vZ5mBMG7KQ4THiiksyyKPKTclFf3
	 flRl/mjFa5z7SQUiLAzHbspWcZcczCCD7eTc020OSXqhg/cJU+Sf4PguUfcETpDiv5
	 xqqfdhIIcQoo3WspVRrJrNcd1iS7ebMhdUTTXn8RT9HJ8C0SYNN0gV7yQLehLHNcVJ
	 fb/bK8rRPaKGg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Javen Xu <javen_xu@realsil.com.cn>,
	Andrew Lunn <andrew@lunn.ch>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	hkallweit1@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] net: phy: realtek: add support for RTL8261CE_CG
Date: Mon, 21 Dec 2026 11:58:48 -0500
Message-ID: <20261221171316.1184659-613-sashal@kernel.org>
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

From: Javen Xu <javen_xu@realsil.com.cn>

[ Upstream commit ca44c21fc117215fdd65c087a19c048ccd52a26e ]

Add support for RTL8261CE_CG, its phy id is 0x001cc899. RTL8261CE_CG
share the same sub_phy_id and firmware with RTL8261C_CG.

Signed-off-by: Javen Xu <javen_xu@realsil.com.cn>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
Link: https://patch.msgid.link/20260916081444.497-2-javen_xu@realsil.com.cn
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `ca44c21fc117` to the checked-out Linux `v7.3.6` tree.** The
tree already has the RTL8261x driver and the firmware loader that the
RTL8261CE needs. Its existing entry matches `0x001cc898` exactly, so it
misses the CE’s `0x001cc899`. The candidate adds that one ID, applies
cleanly, and builds against the local kernel. This is the device-ID
addition expressly allowed by the [local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:16).

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `net: phy: realtek`. Action `add`. The
  stated intent is to bind the RTL8261CE_CG to the Realtek 10 Gb/s PHY
  driver.
- **1.2 Record:** `Signed-off-by: Javen Xu <javen_xu@realsil.com.cn>`,
  `Reviewed-by: Andrew Lunn <andrew@lunn.ch>`, `Reviewed-by: Nicolai
  Buchwitz <nb@tipi-net.de>`, `Link: https://patch.msgid.link/2026091608
  1444.497-2-javen_xu@realsil.com.cn`, and `Signed-off-by: Jakub
  Kicinski <kuba@kernel.org>`. There are no `Fixes`, `Reported-by`,
  `Tested-by`, `Acked-by`, or `Cc` trailers.
- **1.3 Record:** The author identifies the distinct PHY ID and states
  that the CE shares the RTL8261C_CG sub-ID and firmware. The message
  identifies no affected release, crash, or reproducer. [Original
  submission](https://lists.openwall.net/netdev/2026/09/16/238)
- **1.4 Record:** The subject describes the change accurately. Its
  stable value comes from a missing hardware match. The diff contains no
  hidden error-handling or memory-safety fix.

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/net/phy/realtek/realtek_main.c`,
  with **14 additions and zero deletions**. The two hunks change an ID
  definition and the `realtek_drvs[]` initializer. No function body
  changes.
- **2.2 Record:** Hunk 1 defines `RTL_8261CE_CG` as `0x001cc899`. Hunk 2
  adds an exact-match entry and assigns the same ten callbacks as the
  adjacent RTL8261C_CG entry. This affects normal PHY discovery and
  attachment. [Driver table](/home/sasha/linux-
  cve/drivers/net/phy/realtek/realtek_main.c:3404)
- **2.3 Record:** The existing RTL8261C_CG match compares all 32 bits.
  The vendor-wide MDIO module alias already covers the CE, but loading
  the module still leaves phylib needing a matching driver entry. The
  patch supplies that entry. [Match masks](/home/sasha/linux-
  cve/include/linux/phy.h:1583) · [MDIO module table](/home/sasha/linux-
  cve/drivers/net/phy/realtek/realtek_main.c:3421)
- **2.4 Record:** Regression risk is low. The exact match selects only
  the new ID. The material behavior change for CE hardware is that
  attachment now uses the Realtek initialization path, which returns an
  error if its existing firmware file cannot be loaded. [Firmware
  loader](/home/sasha/linux-
  cve/drivers/net/phy/realtek/realtek_main.c:581)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the `0x001cc898` definition and
  exact-match entry to Javen Xu’s `b772b5ae4537`. It entered mainline in
  the `v7.3` cycle and is an ancestor of local `HEAD`. That commit
  introduced C support with a narrower match, establishing when this
  coverage gap arose.
- **3.2 Record:** There is no `Fixes` target to follow. Blame and
  ancestry independently establish the relevant driver history.
- **3.3 Record:** `a04171a1cf32` added C firmware loading, and
  `f0667918d5fc` added D recognition. Both are in this tree. The
  candidate is patch 1 of 3, and the two later patches concern D
  variants.
- **3.4 Record:** Xu authored the original C driver support, its
  firmware loader, and the D support. Andrew Lunn, one of the
  candidate’s two reviewers, is a listed Ethernet PHY Library
  maintainer. [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:9760)
- **3.5 Record:** All ten callback implementations are available
  locally. The preceding upstream commit `3d989d1f40a0` optimizes
  firmware writes. The candidate applies and compiles without it or
  either later series patch.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched `[PATCH net-next v1 1/3]` by patch
  ID. `-a` returned v1 as the only matching revision. Lunn and Buchwitz
  each replied with a review endorsement. The retrieved replies to patch
  1 contain no objection, requested change, or stable nomination.
  [Original thread](https://lore.kernel.org/netdev/20260916081444.497-2-
  javen_xu@realsil.com.cn/)
- **4.2 Record:** `b4 dig -w` confirmed recipients included PHY
  maintainers Andrew Lunn and Heiner Kallweit, PHY reviewer Russell
  King, networking maintainer Jakub Kicinski, Nicolai Buchwitz,
  `netdev`, and `linux-kernel`. [Archived recipient
  list](https://lists.openwall.net/netdev/2026/09/16/238)
- **4.3 Record:** The commit links to the submission. Independent
  hardware evidence comes from Simon Polack, who reported that the
  RTL8261CE bound on a Gemtek W1700K and identified its PHY ID as
  `0x001cc899`, sub-model `0x00`. That board also needed separate SerDes
  polarity handling for traffic. This verifies the identity and binding
  on one board. A wider affected-user count is unknown. [Hardware
  report](https://lists.openwall.net/linux-kernel/2026/09/21/2332) · [ID
  and sub-model confirmation](https://lists.openwall.net/linux-
  kernel/2026/09/28/1074)
- **4.4 Record:** Patch 2 adds RTL8261D firmware and patch 3 adds the
  RTL8261D_VM ID. Neither supplies anything used by the CE entry. The
  automated firmware-dependency concern in the thread was addressed to
  patch 2. [Series cover
  letter](https://lists.openwall.net/netdev/2026/09/16/237)
- **4.5 Record:** A separate stable-list discussion is **unverified**.
  Direct archive searches returned HTTP 403, and the indexed search did
  not identify a stable-specific discussion. This carries no weight in
  the verdict.

### Phase 5 — Code semantics

- **5.1 Record:** The only changed runtime object is `realtek_drvs[]`.
  No functions are added or modified.
- **5.2 Record:** `module_phy_driver()` registers the array. Phylib
  dispatches probe and feature discovery during device binding,
  initialization during attach, and the remaining callbacks during link
  management, threaded interrupt handling, reset, suspend, and resume.
  [Driver registration](/home/sasha/linux-
  cve/drivers/net/phy/phy_device.c:3864) · [PHY
  probe](/home/sasha/linux-cve/drivers/net/phy/phy_device.c:3685)
- **5.3 Record:** `rtl8261x_probe()` reads the hardware sub-ID. For
  `0x00` it selects `rtl_nic/rtl8261c.bin`. `rtl8261x_config_init()`
  invokes the existing firmware loader when needed. The reported CE sub-
  ID therefore reaches the intended firmware path without another
  change. [Probe](/home/sasha/linux-
  cve/drivers/net/phy/realtek/realtek_main.c:388) ·
  [Initialization](/home/sasha/linux-
  cve/drivers/net/phy/realtek/realtek_main.c:697)
- **5.4 Record:** PHY registration leads to `phy_bus_match()` and
  `genphy_match_phy_device()`. For Clause 45, phylib compares the
  reported device IDs with the driver’s mask. A match enables the
  Realtek probe. If no driver has bound, `phy_attach_direct()` has a
  generic fallback. The verified pre-patch symptom is the missing
  Realtek binding. Reachability is through hardware discovery, with no
  unprivileged syscall trigger identified. [Bus
  match](/home/sasha/linux-cve/drivers/net/phy/phy_device.c:526) ·
  [Generic fallback](/home/sasha/linux-
  cve/drivers/net/phy/phy_device.c:1775)
- **5.5 Record:** Nearby RTL8226 variants also have individual exact-ID
  entries. I checked the Realtek table and its custom matchers for
  another path covering `0x001cc899` and found none. [Sibling
  entries](/home/sasha/linux-
  cve/drivers/net/phy/realtek/realtek_main.c:3234)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, at
  `1a0388846138`. The local table contains the RTL8261C_CG callbacks and
  lacks the CE entry. [Local driver](/home/sasha/linux-
  cve/drivers/net/phy/realtek/realtek_main.c:3404)
- **6.2 Record:** `git apply --check --verbose` succeeded. The hunks
  moved by 1 and 50 lines and required no edits. I applied the candidate
  to a temporary copy of the `HEAD` sources and compiled
  `realtek_main.o` against the configured checkout. The object contains
  the new CE driver name and the existing C firmware filename.
- **6.3 Record:** Local code and path-limited history showed no
  equivalent CE match. The candidate itself is not an ancestor of
  `HEAD`.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** for this change. It affects one Realtek
  Ethernet PHY ID. The shared networking and phylib code is untouched.
- **7.2 Record:** The PHY subsystem is active. The 20 most recent local
  commits under `drivers/net/phy/` include fixes across multiple
  vendors. Recent changes to this Realtek file include an RTL8211F
  resume fix and an internal-PHY EEE fix. Neither supplies the missing
  CE match.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is systems with this PHY and
  `CONFIG_REALTEK_PHY` enabled. The local build configuration enables
  it.
- **8.2 Record:** The trigger is routine MDIO discovery of the CE ID.
  The mismatch is deterministic and requires neither a race nor an error
  condition.
- **8.3 Record:** **MEDIUM** for affected hardware. The missing match
  deprives the device of its vendor-specific initialization, including
  firmware loading. The evidence establishes a binding gap. It does not
  establish a crash, data loss, or universal loss of connectivity.
- **8.4 Record:** The benefit is concrete for CE owners and the
  regression risk is low. The new entry reuses ten existing callbacks
  and matches a single ID. Availability of `rtl_nic/rtl8261c.bin`
  matters on affected installations, and the W1700K report limits what
  can be claimed about link bring-up from this patch alone.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the missing exact
  match in `v7.3.6`, hardware confirmation of the ID and sub-ID, two
  reviews, existing prerequisites, clean application, and a successful
  object build. The limitations are the firmware requirement and the
  separate board-specific polarity issue. I did not run a physical PHY
  test on the patched `v7.3.6` checkout.
- **9.2 Record:** The six requested stable criteria evaluate as follows.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

  | Criterion | Result | Basis |
  |---|---|---|
  | Obviously correct and tested | PASS | Exact match and callback
  equivalence verified, patched object compiled, CE binding
  independently observed on hardware. |
  | Real user-facing issue or permitted device ID | PASS | A documented
  hardware ID lacks its vendor-driver entry. |
  | Serious crash, security, corruption, or deadlock | FAIL | The
  demonstrated issue is hardware recognition. The stable rules expressly
  allow device IDs independently. |
  | Small and contained | PASS | 14 additions in one driver file. |
  | No new feature or API beyond the device ID | PASS | All operations
  and the firmware path already exist. |
  | Applies to the local tree | PASS | Both hunks apply without edits
  and the resulting driver object builds. |

- **9.3 Record:** The applicable exception is **a new device ID for an
  existing driver**.
- **9.4 Record:** Backport the candidate on its own to `v7.3.6`. No
  prerequisite commit or backport adjustment is needed.

### Verification

| Phase | Actions performed and results |
|---|---|
| 1 | Checked repository root, `HEAD`, release tag, and Makefile
version. Located the exact subject with a path-limited Git search and
read the commit body and trailers. The matching project directory had no
memory index. |
| 2 | Read `git show --numstat --patch`, both hunks, and the adjacent
driver entry. `git diff --check` passed. Compared the ten callback
fields programmatically and evaluated the exact and vendor masks for IDs
ending in `898`, `899`, and `89a`. Only `899` matched the new entry. |
| 3 | Blamed the ID and table lines, read the originating commits, and
checked their ancestry with `git merge-base --is-ancestor`. Checked the
first release cycle, recent file history, Xu’s path-limited contribution
history, the preceding optimization, and `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Initial requests
encountered HTTP 503. Retries recovered the patch-ID match, recipients,
and ten-message thread. Read the replies, series cover, and independent
hardware reports. Direct stable-list queries still returned HTTP 403 on
retry. |
| 5 | Semcode was unavailable. Traced registration, matching, probe,
generic fallback, initialization, firmware loading, and callback
dispatch in the local source. Inspected sibling entries and custom
matchers. |
| 6 | Searched local PHY source and file history for the CE name and
numeric ID, checked candidate ancestry, and ran the clean-apply check.
Built the patched object in a temporary directory and verified its
strings. The reviewed driver source in the checkout remained clean. |
| 7 | Read the PHY maintainer entry, driver Kconfig and Makefile, and
the 20 most recent path-limited subsystem commits. |
| 8 | Checked the configured driver, exact-match behavior, firmware-
error return, generic fallback, and the reported W1700K result. Physical
operation on this exact local build and the total installed population
remain unverified. |
| 9 | Compared the evidence with the checked-out stable rules, including
their explicit device-ID exception. |

**YES**

 drivers/net/phy/realtek/realtek_main.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/net/phy/realtek/realtek_main.c b/drivers/net/phy/realtek/realtek_main.c
index 07d38451a397e..b30847226c07d 100644
--- a/drivers/net/phy/realtek/realtek_main.c
+++ b/drivers/net/phy/realtek/realtek_main.c
@@ -258,6 +258,7 @@
 #define RTL_8251B				0x001cc862
 #define RTL_8261C				0x001cc890
 #define RTL_8261C_CG				0x001cc898
+#define RTL_8261CE_CG				0x001cc899
 
 #define RTL8261C_CE_MODEL		0x00
 #define RTL8261D_MODEL			0x81
@@ -3413,6 +3414,19 @@ static struct phy_driver realtek_drvs[] = {
 		.soft_reset		= genphy_c45_pma_soft_reset,
 		.suspend		= genphy_c45_pma_suspend,
 		.resume			= genphy_c45_pma_resume,
+	}, {
+		PHY_ID_MATCH_EXACT(RTL_8261CE_CG),
+		.name			= "Realtek RTL8261CE 10Gbps PHY",
+		.probe			= rtl8261x_probe,
+		.config_init		= rtl8261x_config_init,
+		.get_features		= rtl8261x_get_features,
+		.config_aneg		= rtl8261x_config_aneg,
+		.read_status		= rtl8261x_read_status,
+		.config_intr		= rtl8261x_config_intr,
+		.handle_interrupt	= rtl8261x_handle_interrupt,
+		.soft_reset		= genphy_c45_pma_soft_reset,
+		.suspend		= genphy_c45_pma_suspend,
+		.resume			= genphy_c45_pma_resume,
 	},
 };
 
-- 
2.53.0

