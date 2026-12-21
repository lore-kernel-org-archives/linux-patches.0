Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874829;
	b=W8AMWlJ1xI7I9njSzD9GzQwXK6F17tc0JW6ywjj+JOp1DA4LYqWblMl1oWDrL2XZ3q2j
	 CjZmKyqE7E+rikqGsU3KEamL7NuzuSfeFW6mVvFi0PvF0af2Sjxx+wzyxIlyczj0bosvZ
	 ZWMoo1o9D0wmvpj1mUaUE8yMLsKBCRZYN2KIxvOORplVvjfuPThGphhGMQm3KgxPVgDQ8
	 sbasZtdD7VtKl9Y7maI7BxUUmDDVVfK7gWhJYcTHOGvc04r9QnFYRACPLyqdiidE/xhmu
	 soLdSuklc4jZ5YxjSG8URoN+cXeleWrt26tzoWtUayBhbah4P1YdW1fayhvFzDNUMzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874829;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=NTQXfbjvIwWbB+Jpajt+M6yHoQYj5xFOE4v3ohAwy1k=;
	b=3Hu+YWtg1AoZBKKR5t2V/eO8fwTIn+0gE+4OxqkuaEyc5NnFWOOvPqUETgGwpgGAEb24
	 tQuCXy8hrpQa01fxpdPzynE9w0ix8tn//xDi0JVJAO8lvzV9eVH2nh46lrmqlnsppgUPp
	 nbrzdOjXq7LUt6mQF4QEPzsrX+uUk2862zm5FVKqhhvJmfD06VSGy0iapkT5NQ0n4H1Db
	 bGo9TAlmYNRI/MJIPuGe7K8LOkksbSpMRIqB8j+Ynh0xPBnvpleJhO4dx93dN8uz31rlu
	 miNiJGd+u9DiS7ZaN0qEosSTXwhVgUzi6F8x56wR3ncwHXriJcIowVEitz6shtvhfXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQLM9l0g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7E5608427D;
	Mon, 21 Dec 2026 17:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQLM9l0g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26E621F000DD;
	Mon, 21 Dec 2026 17:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874829;
	bh=NTQXfbjvIwWbB+Jpajt+M6yHoQYj5xFOE4v3ohAwy1k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PQLM9l0gl/Bx7Rcam1p4K60MSW3Fv8EdcpuJgmM4jQBPtuQafYx6S/wh3ZgUwsteS
	 /ZBckT3sYZe9Iq3zAUzGMQiLH6Q16Ba65JEb6lc6p6xHHVtSuur+MCNqAHSqEW9JoT
	 Kk0oMZ6djaOo3aFi44ZVV7ReT98TiNz610Y7B0BBUAuny7ieuvpUATdrdOZCahr3c3
	 9WHyDTmMW7DT3pPflqkREsI3Y3IUfRjGjQ1yvHoHGE9YnZfOsBxZm0BQFOZPwIjyuB
	 5/kxQbVkf1uGQ3q2XXcr12MqYNBPLjxxN33XVxk8gOO5POyh2uv4Mj7GwnHl1eQ3oa
	 dORfR6UVgkT8g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	ulf.hansson@linaro.org,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] mmc: sdhci-pxav3: disable clock inversion for SD HS cards
Date: Mon, 21 Dec 2026 12:03:19 -0500
Message-ID: <20261221171316.1184659-884-sashal@kernel.org>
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

From: Rosen Penev <rosenp@gmail.com>

[ Upstream commit e2ecc51b2756efb5b6ef46e52281e5b89a632f1b ]

The SDIO3 Configuration register branch of pxav3_set_uhs_signaling()
only clears the clock-inversion and feedback-clock bits for
MMC_TIMING_MMC_HS.  As a result, MMC_TIMING_SD_HS (ordinary SD High
Speed) falls through to the default case, which sets SDIO3_CONF_CLK_INV
and leaves the feedback clock cleared.

According to erratum FE-2946959, clock inversion is only needed for
slow frequencies when the card hold-time requirement is high and is not
required nor desirable for high-speed modes.  SD High Speed runs at 50
MHz, so the same timing argument that applies to MMC High Speed holds.
Treat MMC_TIMING_SD_HS the same as MMC_TIMING_MMC_HS and clear the
clock-inversion and feedback-clock bits for both.

Assisted-by: opencode:big-pickle
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Acked-by: Adrian Hunter <adrian.hunter@intel.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `e2ecc51b2756e` to the checked-out v7.3.6 tree.** On Armada
38x, this tree enables clock inversion when a card switches to ordinary
SD High Speed. The patch corrects that register setting with a one-
condition change. It applies cleanly, the patched driver object builds,
and 8,704 before-and-after software comparisons found exactly the
intended behavior change. Physical-card testing and the frequency of
field failures remain unverified.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `mmc: sdhci-pxav3`. Action `disable`. The
intent is to disable clock inversion for SD High Speed. |
| 1.2 Tags | `Assisted-by: opencode:big-pickle` · `Signed-off-by: Rosen
Penev <rosenp@gmail.com>` · `Acked-by: Adrian Hunter
<adrian.hunter@intel.com>` · `Signed-off-by: Ulf Hansson
<ulfh@kernel.org>`. These are all four trailers. |
| 1.3 Body | The author explains that erratum FE-2946959 calls for
inversion at slow frequencies when the card needs additional hold time.
SD High Speed falls into the driver's default inversion branch despite
its nominal 50 MHz rate. The message identifies the incorrect register
value. It gives no affected kernel version, failing card, error log, or
reproducer. [Original submission](https://lore.kernel.org/linux-
mmc/20260901003816.48460-1-rosenp@gmail.com/) |
| 1.4 Hidden fix | This is an explicit hardware-timing correction. The
subject names the setting, and the body identifies the mode the existing
condition missed. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, one function, one hunk, **2 insertions and 1
deletion** in `pxav3_set_uhs_signaling()`. [Local driver](
/home/sasha/linux-cve/drivers/mmc/host/sdhci-pxav3.c:280) |
| 2.2 Before and after | With `sdio3_conf_reg` mapped and `uhs ==
MMC_TIMING_SD_HS`, the old code writes clock inversion **1** and
feedback clock **0**. The patch writes **0** and **0**. It adds SD High
Speed to the existing MMC High Speed branch during normal timing
configuration. |
| 2.3 Mechanism | A missing timing-mode comparison selects the wrong
clock polarity. Only bit 0 changes in the resulting register byte. Bit
2, the feedback-clock bit, was already cleared for SD High Speed. |
| 2.4 Quality | The patch reuses the existing masks and register access
sequence. The comparison test confirmed identical results for every
other defined timing mode and for hosts without the register. Residual
risk is the electrical behavior of real cards and boards. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `1140011ee9d9` introduced the default that enables
inversion, first in mainline **v4.0**. `fa7964147da5`, first in mainline
**v4.3**, corrected MMC High Speed alone. Both are ancestors of local
`HEAD`. [Original workaround](https://git.kernel.org/linus/1140011ee9d9c
a34a2d3e4950c2e6c388188c5e6) · [MMC High Speed correction](https://git.k
ernel.org/linus/fa7964147da57b2d40c2db2b6ed98fb7dc934bff) |
| 3.2 `Fixes:` target | The candidate has no `Fixes:` trailer. Reading
the two blamed commits established the origin independently. The MMC
correction specifically documents the risk of a high-speed timing
violation. |
| 3.3 File history | Recent local changes include PM macro conversion
(`4129dbbb53d7`) and pinctrl support (`9674f9e325e4`). An earlier fix,
`0ca33b4ad9cf`, corrected SDR50/DDR50 capability discovery. The SD High
Speed comparison is independent of those changes. |
| 3.4 Author | Rosen Penev has other MMC contributions, including an
`mtk-sd` clock-handling fix. `MAINTAINERS` lists Adrian Hunter for SDHCI
and Ulf Hansson for MMC. Hunter acknowledged this patch and Hansson
committed it. |
| 3.5 Prerequisites | The local driver already has both register masks,
the register mapping, and the MMC High Speed branch. The timing constant
also exists. No prerequisite backport is needed. |

### Phase 4 — Mailing list and external evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID and
found one standalone v1. The three-message thread contains Rosen Penev's
submission, Adrian Hunter's acknowledgment, and Ulf Hansson's acceptance
for his next tree. Neither reply raised an objection, requested changes,
or nominated it for stable. [Review
thread](https://lore.kernel.org/linux-
mmc/20260901003816.48460-1-rosenp@gmail.com/T/#u) |
| 4.2 Recipients | `b4 dig -w` identified `linux-mmc`, `linux-kernel`,
Hunter, Hansson, and Penev. Both responsible maintainers were included.
[Original submission headers](https://lists.openwall.net/linux-
kernel/2026/09/01/109) |
| 4.3 Bug report | There is no `Reported-by:` or `Link:` trailer.
Searches for the erratum and SD High Speed found the patch discussion. I
found no separate SD-card failure report, affected-user count, or
hardware test result. |
| 4.4 Series | The author separately submitted a PXAv3 managed-clock
enablement change. It has a different message ID and subject. The
candidate was submitted on its own and applies on its own. [Separate
clock-management submission](https://lore.kernel.org/linux-
mmc/20260901004243.50052-1-rosenp@gmail.com/) |
| 4.5 Stable discussion | Stable-archive searches for the candidate
subject and for the erratum in 2026 returned no matches. A control
search found the historical MMC-only discussion. I found no stable-
specific objection to the SD correction. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Function | `pxav3_set_uhs_signaling()` is the only modified
function. |
| 5.2 Caller | `pxav3_sdhci_ops.set_uhs_signaling` registers the
callback. `sdhci_set_ios()` invokes it with `ios->timing` in its SDHCI
v3-or-later branch. [SDHCI dispatch]( /home/sasha/linux-
cve/drivers/mmc/host/sdhci.c:2493) |
| 5.3 Callees | `readb()` and `writeb()` access the optional SDIO3
configuration byte. `sdhci_readw()` and `sdhci_writew()` access
`SDHCI_HOST_CONTROL2`. The patch changes only the value calculated for
the former register. |
| 5.4 Reachability | Card-detection work runs `mmc_rescan()` →
`mmc_rescan_try_freq()` → `mmc_attach_sd()` → `mmc_sd_init_card()`. A
successful `mmc_sd_switch_hs()` selects `MMC_TIMING_SD_HS` via
`mmc_set_timing()` → `mmc_set_ios()` → `sdhci_set_ios()` → the PXAv3
callback. SDIO High Speed initialization also uses this timing value.
[SD initialization]( /home/sasha/linux-cve/drivers/mmc/core/sd.c:1525) ·
[SDIO initialization]( /home/sasha/linux-
cve/drivers/mmc/core/sdio.c:876) |
| 5.5 Similar patterns | Generic SDHCI code already groups SD and MMC
High Speed when setting `SDHCI_CTRL_HISPD`. The two Armada-specific
register masks occur only in this host driver. [Generic high-speed
handling]( /home/sasha/linux-cve/drivers/mmc/host/sdhci.c:2436) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The local condition at line 287 matches only
`MMC_TIMING_MMC_HS`, so SD High Speed still takes the inversion branch.
[Local condition](/home/sasha/linux-cve/drivers/mmc/host/sdhci-
pxav3.c:287) |
| 6.2 Backport difficulty | **Clean apply.** The local driver blob and
the upstream patch's parent blob are identical (`d082c4e21aa9`). `git
apply --check --index` succeeded. No adjustments are needed. |
| 6.3 Existing fixes | The local tree contains the earlier MMC-only
correction. Inspection of the current code and file history found no
equivalent correction for SD High Speed. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** by scope. This is a platform-specific
MMC host-driver quirk. The driver maps `conf-sdio3` in the Armada 38x
setup path for `marvell,armada-380-sdhci`. [Resource
mapping](/home/sasha/linux-cve/drivers/mmc/host/sdhci-pxav3.c:135) |
| 7.2 Activity | The last 20 local MMC host commits include active
driver fixes in 2026. The most recent local PXAv3 file changes date to
2025, and blame dates the affected logic to 2015. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Armada 38x systems using `CONFIG_MMC_SDHCI_PXAV3`, a
mapped `conf-sdio3` resource, and a card operating in
`MMC_TIMING_SD_HS`. The local Armada 38x device tree defines the
resource, and the ClearFog board description enables the slot.
[Controller resource](/home/sasha/linux-
cve/arch/arm/boot/dts/marvell/armada-38x.dtsi:622) · [ClearFog
slot](/home/sasha/linux-
cve/arch/arm/boot/dts/marvell/armada-388-clearfog.dtsi:43) |
| 8.2 Trigger | Selecting SD High Speed during ordinary card
initialization deterministically reaches the affected setting on a
qualifying host. The default SD High Speed maximum is 50 MHz, subject to
host limits. Physical insertion can initiate detection without a
privileged userspace operation. A software-only unprivileged trigger was
not established. |
| 8.3 Severity | **MEDIUM.** The verified failure is incorrect clock
polarity during normal high-speed operation. The historical Marvell-
authored fix explains the timing concern. An SD-card I/O failure, data
corruption, or system crash was not demonstrated in the evidence
reviewed. |
| 8.4 Trade-off | **Moderate benefit on affected hardware, low
regression risk.** The benefit is correcting the timing configuration
every time this mode is selected. The limited register change, existing
MMC precedent, and unchanged results for the other modes favor
backporting. |

### Phase 9 — Stable rules and decision

**9.1 Record:** Evidence for backporting includes the reachable local
defect, the documented high-speed timing rationale, the SDHCI
maintainer's acknowledgment, the exact source match, and the software
test. The principal limitation is the lack of a reported physical-card
test. The original vendor erratum text, failure frequency, and specific
affected card models remain unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The branch implements the stated
register setting. The patched object compiled and the callback
comparison passed. Testing covered software behavior only. |
| Fixes a real bug | PASS | Normal SD High Speed negotiation selects the
incorrect inversion setting in this checkout. |
| Important issue | PASS | The local stable rules explicitly include
hardware quirks. Correct clock polarity on an active storage interface
qualifies. |
| Small and contained | PASS | One condition in one driver function,
+2/−1. |
| No new features or APIs | PASS | The change uses an existing timing
mode and register operation. |
| Applies to the local tree | PASS | Identical preimage and successful
indexed apply check. |

**9.3 Record:** The applicable exception is a **hardware erratum
workaround**. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15)

**9.4 Record:** Include the candidate in the checked-out tree. The
verified register correction and narrow scope justify the backport
without relying on a claim of observed data loss.

### Verification

- **Phase 1:** Located the candidate with a file-limited `git log` on
  `origin/master`. `git show` confirmed the subject, author, body, and
  four trailers.
- **Phase 2:** Compared the upstream diff with the local function and
  mask definitions. Bit 0 controls inversion and bit 2 controls
  feedback. The hunk changes one comparison.
- **Phase 3:** Ran line-limited `git blame`, read the originating and
  MMC-only commits, and checked release boundaries and local ancestry
  with `git merge-base --is-ancestor`. Path-limited file, subject, and
  author histories identified the related changes. Checked maintainer
  roles in `MAINTAINERS`.
- **Phase 4:** Ran `b4 dig -c e2ecc51b2756e`, `-a`, `-w`, and `-m`, and
  read all three archived messages. Direct archive GETs failed, but
  public-inbox POST searches returned the MMC thread and author results.
  Stable queries returned no matches, and the historical MMC control
  query succeeded. The public functional specification search did not
  verify the original erratum text.
- **Phase 5:** Semcode was unavailable. Used `git grep`, `rg`, and
  source inspection to verify callback registration, SDHCI dispatch, SD
  and SDIO timing selection, delayed rescan work, register accessors,
  and sibling high-speed handling.
- **Phase 6:** Checked `git describe HEAD`, Makefile version fields,
  generated release, driver blob hashes, recent file history, and `git
  apply --check --index`. The working driver file remained clean.
- **Phase 7:** Read the Kconfig entry, Armada probe and mapping code,
  device trees, and the last 20 local MMC host changes.
- **Phase 8:** Traced the mode switch and clock limits. Compiled the
  original and patched callback bodies with mocked register access, then
  compared **17 timing modes × 256 starting register bytes × 2 mapping
  states**. All 8,704 comparisons passed. Exactly the 256 mapped SD High
  Speed cases changed, each by the inversion bit alone.
- **Phase 9:** Built the complete patched driver object with the
  checkout's v7.3.6 x86-64 Kbuild configuration, verified its source
  hash against the candidate, confirmed mainline ancestry, and checked
  the local stable rules. Armada electrical behavior and field failure
  rates remain unverified.

**YES**

 drivers/mmc/host/sdhci-pxav3.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/sdhci-pxav3.c b/drivers/mmc/host/sdhci-pxav3.c
index d082c4e21aa9e..181b4989c74d6 100644
--- a/drivers/mmc/host/sdhci-pxav3.c
+++ b/drivers/mmc/host/sdhci-pxav3.c
@@ -284,7 +284,8 @@ static void pxav3_set_uhs_signaling(struct sdhci_host *host, unsigned int uhs)
 		    uhs == MMC_TIMING_UHS_DDR50) {
 			reg_val &= ~SDIO3_CONF_CLK_INV;
 			reg_val |= SDIO3_CONF_SD_FB_CLK;
-		} else if (uhs == MMC_TIMING_MMC_HS) {
+		} else if (uhs == MMC_TIMING_MMC_HS ||
+			   uhs == MMC_TIMING_SD_HS) {
 			reg_val &= ~SDIO3_CONF_CLK_INV;
 			reg_val &= ~SDIO3_CONF_SD_FB_CLK;
 		} else {
-- 
2.53.0

