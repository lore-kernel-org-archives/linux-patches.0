Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874499;
	b=niE+wxvVqbp97aHK3aapn5CR8lLttsffmVHgGB6WgIDDmF2qGCVINHEHxsC92ukDeiaa
	 r/XpVJ56Hil+hp/fp7TzqmTIux40y86B759hZOR3/5EH8K/chmWkNqsWa57KUtpztulXQ
	 p84IVRmARRPYjNzJWOTOFyY9BCoUug+bEAJxu8PqPPibs/innFPM/kegGZQsD/neaa80+
	 pFAYf1m0Levj0/BwQKEV4o0CmzjBmdEs0qO9WjHSB3C/W62TLEHxZYrJlLUzosgIVt40f
	 yibNMjKnvsilnXX8yHQRFSQ1zMhLefjpPpK5AgnTZl8107eQcCgZhswq9cY7IDcPMPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874499;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=hNw/lpGX82ZZBESwbXJkTSPR7rDxli56QwAe0ypjNLs=;
	b=q44db9SIV1Wrg1+aLUdB45s8qOm4wx8mO85ZNORpmUKn9ETjrEARCLIaSVu7brLgshQy
	 K/aiiBiQiuQbaJFVcn9dBJKAe3NO+2Op5UgLE3/vu1Oble+f3/sHIsXmuMCmXplJwWqaB
	 +iPTKZKYCL47Wzj1zWim+sRniwMOQfaC7wDbSICKrEbPKk8imGJFvO7TLs2nRjgWfY03g
	 T6ubPnnTavcuP6P3DQYayMZRcRlm+McvgQlf/mV1Pg+weI9L6CCpO/PNj4j1gZl1/VbbC
	 gwtePdJFnQY5YByADjMH7LHDStJMiPNRKvvH+CddgTivY2v6eCogG+PSfluN9KalycQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+clIbFs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8435D60AA817;
	Mon, 21 Dec 2026 17:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+clIbFs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C2521F000DA;
	Mon, 21 Dec 2026 17:34:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874499;
	bh=hNw/lpGX82ZZBESwbXJkTSPR7rDxli56QwAe0ypjNLs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P+clIbFszKzy8vF8TJ9KRhwj18cvEbDUFKcTQ9RhwAJh//DZFXKoUmslsfRUOXTb8
	 FhQiR542FU3vR3tmICxyRDRgN8QsBEVHpmFQAsqNfj6X3lz79aWrs5MXYMx/5Z6sX4
	 27P7ZXNz+csuHRfyZaV726RPOQnUye1BPMiM9/CbPo6jUil3Gwm8VUmpijEhfh+7Cx
	 KOhvb2m2i8UD+n1mlCKhvmAQlmwLEh5+1etCq4JhMyD3yuobxL5R4ARJDz81olwOiM
	 lHa3MT3ZWcDLIW3FLUcBsg68C3jpI+0BXhU4ttBI88CtQggGCKHc42RVqv095w1oDX
	 cfneEYwaTEDJQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Vin=C3=ADcius=20Ramon=20Fontanela?= <vfontanela@gmail.com>,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	aspriel@gmail.com,
	franky.lin@broadcom.com,
	hante.meuleman@broadcom.com,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	brcm80211-dev-list.pdl@broadcom.com,
	SHA-cyfmac-dev-list@infineon.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] wifi: brcmfmac: allow ISO3166 fallback for BCM4350
Date: Mon, 21 Dec 2026 12:00:17 -0500
Message-ID: <20261221171316.1184659-702-sashal@kernel.org>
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

From: Vinícius Ramon Fontanela <vfontanela@gmail.com>

[ Upstream commit c56821fb3eeec2a8fbf30086b85fdb836cf4e781 ]

BCM4350 devices using brcmfmac on x86/PCIe may have no platform-provided
country code map. In that case brcmf_translate_country_code() falls back to
ISO3166 codes only for chips accepted by
brmcf_use_iso3166_ccode_fallback().

BCM4350 is currently missing from that list, despite the adjacent BCM4345
and BCM4356 being present. Add BCM4350 so these devices can use the ISO3166
country code with revision 0.

Signed-off-by: Vinícius Ramon Fontanela <vfontanela@gmail.com>
Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>
Link: https://patch.msgid.link/20260915174300.28363-1-vfontanela@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `c56821fb3eee` to the checked-out v7.3.6 tree
(`1a0388846138`).** Its brcmfmac driver drops a country update on a
BCM4350 with no platform map or fallback override. The author tested the
one-line fix on a MacBookPro14,1: a channel-116 access point missing
from scans became visible, and NetworkManager connected. The patch
applies cleanly to this checkout. [Hardware test and review
thread](https://lore-kernel.gnuweeb.org/linux-wireless/CAKuTqBQoU9sSN7Az
OQ5kBbBjt0CD%3DN0KBK8GwocBn1dOEVdVNA%40mail.gmail.com/T/)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `wifi: brcmfmac`. The verb is *allow*. The
  stated intent is to let BCM4350 use the existing ISO 3166 country-code
  fallback.
- **1.2 Record:** The four trailers, in order, are `Signed-off-by:
  Vinícius Ramon Fontanela <vfontanela@gmail.com>`, `Acked-by: Arend van
  Spriel <arend.vanspriel@broadcom.com>`, `Link:
  https://patch.msgid.link/20260915174300.28363-1-vfontanela@gmail.com`,
  and `Signed-off-by: Johannes Berg <johannes.berg@intel.com>`. There
  are no `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, or stable
  `Cc` trailers.
- **1.3 Record:** The body identifies the missing BCM4350 switch case
  and the x86/PCIe configuration in which a platform map may be absent.
  It specifies revision 0 for the fallback. The body gives no kernel
  version, scan symptom, or test result. Those details come from v1.
- **1.4 Record:** *Allow* describes a hardware fix. The original
  submission documents loss of connectivity to an existing network and a
  successful before-and-after test. [Original submission](https://lore.k
  ernel.org/r/CAKuTqBQoU9sSN7AzOQ5kBbBjt0CD=N0KBK8GwocBn1dOEVdVNA@mail.g
  mail.com)

### Phase 2 — Diff

- **2.1 Record:** One file, one hunk, **+1/−0**. The sole edit adds
  `case BRCM_CC_4350_CHIP_ID:` to `brmcf_use_iso3166_ccode_fallback()`.
  [Local switch](</home/sasha/linux-
  cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c:7973>)
- **2.2 Record:** For a changed country on an affected device, the
  current helper returns false, translation returns `-EINVAL`, and the
  notifier exits before writing to firmware. With the new case,
  translation zeroes the request, copies the two country letters into
  `country_abbrev` and `ccode`, and succeeds. Zeroing sets `rev` to 0.
  [Translation](</home/sasha/linux-
  cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c:8003>)
  · [Notifier](</home/sasha/linux-
  cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c:8293>)
- **2.3 Record:** The defect is chip-specific regulatory configuration.
  An explicit country table takes precedence. A device with
  `trivial_ccode_map` already takes the fallback.
- **2.4 Record:** The line selects an existing, tested translation path.
  The material risk is firmware variation: the switch matches the
  BCM4350 chip ID across revisions, while the published hardware test
  covers one machine. The notifier checks the firmware write result
  before refreshing the bands.

### Phase 3 — Git history

- **3.1 Record:** `73345fd21298` introduced the missing-map `-EINVAL`
  path in v4.6. `a21bf90e927f` introduced the current per-chip fallback
  in v5.18, initially for BCM4345. Blame attributes the switch and its
  default rejection to that commit. These dates establish the code
  history. The BCM4350 hardware report establishes the symptom.
- **3.2 Record:** There is no `Fixes` target to follow. The relevant
  earlier revert, `151a7c12c4fc`, records that a blanket fallback broke
  access-point mode on BCM4359/9. That history explains why the
  candidate names one chip.
- **3.3 Record:** Local file history shows the same mechanism extended
  individually to BCM43602 (`21947f3a74d6`), BCM43430 (`d173d0207bda`),
  and BCM4356 (`659fda7f35f0`). The last 20 file changes reveal no
  prerequisite for the proposed case.
- **3.4 Record:** Author-filtered brcmfmac history found only this patch
  through the candidate and no prior match at local `HEAD`. The listed
  Broadcom driver maintainer is Arend van Spriel, who acknowledged it.
  Johannes Berg is listed for wireless networking drivers. [Broadcom
  maintainership](</home/sasha/linux-cve/MAINTAINERS:5369>) · [Wireless
  maintainership](</home/sasha/linux-cve/MAINTAINERS:18935>)
- **3.5 Record:** The helper, chip constant, PCIe device match, and
  firmware entries all exist locally. The patch requires no companion
  commit. [Chip ID](</home/sasha/linux-
  cve/drivers/net/wireless/broadcom/brcm80211/include/brcm_hw_ids.h:37>)
  · [PCIe firmware entries](</home/sasha/linux-
  cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c:88>)

### Phase 4 — Mailing list and hardware report

- **4.1 Record:** `b4 dig` matched v2 by patch ID. It found v1 on
  September 1 and v2 on September 15, 2026. Arend said the change looked
  good and requested a resend because line wrapping prevented `git am`
  from applying v1. He acknowledged v2 on October 4. The four-message
  thread contains no technical objection or stable nomination.
  [Submission and replies](https://lore-kernel.gnuweeb.org/linux-wireles
  s/CAKuTqBQoU9sSN7AzOQ5kBbBjt0CD%3DN0KBK8GwocBn1dOEVdVNA%40mail.gmail.c
  om/T/)
- **4.2 Record:** `b4 dig -w` identified the author, Arend, `linux-
  wireless@vger.kernel.org`, `brcm80211@lists.linux.dev`, and
  `brcm80211-dev-list.pdl@broadcom.com`. Arend replied personally.
  [Maintainer acknowledgment](https://lore.kernel.org/r/20261004094519.1
  323940-1-arend.vanspriel@broadcom.com)
- **4.3 Record:** One reporter tested a 2017 13-inch MacBook Pro, PCI ID
  `14e4:43a3`, running Fedora 44 with kernel 7.1.12. The concrete test
  used an access point on channel 116 at 5580 MHz. The author observed
  it missing before the patch and connected afterward. [Author’s test re
  port](https://lore.kernel.org/r/CAKuTqBQoU9sSN7AzOQ5kBbBjt0CD=N0KBK8Gw
  ocBn1dOEVdVNA@mail.gmail.com)
- **4.4 Record:** Both submissions contain the same single case
  addition. The archive search by author and chip returned those two
  revisions. There is no companion patch in the thread.
- **4.5 Record:** Searches for `BCM4350 ISO3166` in the stable archive
  and with a stable-list filter found no matching discussion. This
  search result carries no weight in the technical verdict.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** `brmcf_use_iso3166_ccode_fallback()` is the only
  modified function.
- **5.2 Record:** Its sole caller is `brcmf_translate_country_code()`,
  whose sole caller is `brcmf_cfg80211_reg_notifier()`. The driver
  registers that function as `wiphy->reg_notifier`. [Callback
  registration](</home/sasha/linux-
  cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c:8403>)
- **5.3 Record:** The helper calls no functions. The notifier reads the
  firmware `country` value, translates the requested country, writes
  `country` on success, then calls `brcmf_setup_wiphybands()` if
  firmware accepts the write. [Notifier
  implementation](</home/sasha/linux-
  cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c:8268>)
- **5.4 Record:** A userspace `NL80211_CMD_REQ_SET_REG` request can
  queue a regulatory hint. When cfg80211 establishes the new domain, it
  updates registered radios and invokes their notifier. The explicit
  request requires `CAP_NET_ADMIN`. The user-visible consequence is a
  missing network during ordinary Wi-Fi use. [Netlink
  operation](</home/sasha/linux-cve/net/wireless/nl80211.c:20002>) ·
  [Capability check](</home/sasha/linux-
  cve/net/netlink/genetlink.c:1182>) · [Regulatory
  dispatch](</home/sasha/linux-cve/net/wireless/reg.c:2531>)
- **5.5 Record:** The four existing chip cases share the same fallback.
  The nearby code also supports a platform opt-in through `brcm,ccode-
  map-trivial`. [Platform handling](</home/sasha/linux-
  cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/of.c:25>)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**. The local
  switch omits BCM4350, and the no-map path returns `-EINVAL`. An
  isolated test of the local translation functions reproduced that
  return value.
- **6.2 Record:** `git apply --check --verbose` succeeded at local line
  7978. The 101-line offset required no edit to the patch.
- **6.3 Record:** The local code and path-limited history showed no
  equivalent BCM4350 fix. Applying the candidate to a temporary copy
  changed the observed translation result from `-EINVAL` to the
  requested two-letter code with revision 0.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL**, by affected population. The change is
  in Broadcom’s FullMAC Wi-Fi driver. The reported PCIe configuration
  uses `CONFIG_BRCMFMAC` and `CONFIG_BRCMFMAC_PCIE`. [Driver
  Kconfig](</home/sasha/linux-
  cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/Kconfig:40>)
- **7.2 Record:** The driver is active. Its last 20 local commits
  include fixes for receive DMA handling, P2P removal, and transmit
  completion. Blame shows that the specific fallback mechanism predates
  this recent work.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is BCM4350 users whose
  platform supplies neither an explicit country table nor the trivial-
  map override. The switch itself has no x86 or Mac model restriction.
- **8.2 Record:** The affected path runs when the driver receives a
  valid, different country and successfully reads the current firmware
  setting. It skips the boot default `00` and short-circuits an already-
  set country. The failure is deterministic under those conditions. Its
  population-wide frequency is unverified.
- **8.3 Record:** **MEDIUM severity.** The demonstrated failure prevents
  discovery of and connection to an affected access point. One machine
  and one channel have a documented before-and-after result. [Hardware r
  eport](https://lore.kernel.org/r/CAKuTqBQoU9sSN7AzOQ5kBbBjt0CD=N0KBK8G
  wocBn1dOEVdVNA@mail.gmail.com)
- **8.4 Record:** **High benefit for affected users, low regression
  risk.** The fix restores connectivity with one chip case. The
  historical BCM4359/9 regression makes firmware compatibility a real
  consideration. The candidate keeps that chip outside the fallback, and
  the BCM4350 reporter tested the behavior being enabled.

### Phase 9 — Stable-rule assessment

- **9.1 Record:** The evidence for backporting is the hardware result,
  maintainer acknowledgment, locally reproduced translation failure, and
  clean application. The limitation is test coverage across BCM4350
  firmware revisions and operating modes. I did not run a full kernel
  build or an on-device v7.3.6 test.
- **9.2 Record:** The six requested criteria are assessed against the
  [local stable-kernel rules](</home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:10>).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The author tested the one-line
change on hardware. Local before-and-after translation checks passed. |
| Real user-affecting bug | PASS | The reporter could see and join the
channel-116 network after applying the fix. |
| Important issue | PASS | Loss of connectivity to an affected network
is a functional hardware failure. The local rules explicitly include
hardware quirks. |
| Small and contained | PASS | One added line in one driver function. |
| No new feature or API | PASS | The patch selects an existing firmware
country-code format for an already-supported chip. |
| Applies to the local tree | PASS | The exact candidate diff passed
`git apply --check`. |

- **9.3 Record:** The applicable exception is a **hardware-specific
  workaround**. The PCI device ID and driver support already exist.
- **9.4 Record:** The demonstrated connectivity benefit and narrow scope
  justify backporting the candidate unchanged to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, Makefile, exact tag, and `HEAD`.
Located the candidate by a file-scoped subject search and read its full
Git message and trailers. The matching project directory had no memory
index. |
| 2 | Read `git show --numstat --patch`, the candidate’s parent switch,
and the local helper, translator, and notifier. Confirmed one insertion
and the error path before the firmware write. |
| 3 | Ran range-limited `git blame`, inspected the historical patches
and revert, and checked introduction-release boundaries with `git merge-
base --is-ancestor`. Searched file history, author history, related
function names, local chip definitions, and `MAINTAINERS`. |
| 4 | Ran `b4 dig` in default, revision, recipient, and mbox modes. Read
the four-message thread. Direct web access to lore search pages failed,
but the mbox and archive mirror supplied the discussion. Public-inbox
searches recovered both author submissions and returned no stable-list
match. |
| 5 | Semcode was unavailable. Scoped `git grep` and source reads
verified direct callers, firmware operations, notifier registration,
regulatory dispatch, netlink permissions, and sibling cases. |
| 6 | Confirmed inspected files matched `HEAD`. Dry-ran the exact patch
and applied it to a temporary source copy. Compiled the local helper and
translator before and after with a standalone harness. All seven cases
passed in both versions: BCM4350 without a map, already-set country,
explicit map hit and miss, excluded BCM4359, included BCM4356, and the
trivial-map override. |
| 7 | Read driver Kconfig and the last 20 brcmfmac commits to check
configuration scope and subsystem activity. |
| 8 | Cross-checked trigger conditions against local source and the
reported symptom against v1. Broader firmware coverage and prevalence
remain unverified. |
| 9 | Checked each criterion against the checkout’s stable rules, exact
diff, applicability result, and available test evidence. |

**YES**

 drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 62d072b6369ef..24f8c78e2671f 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -7978,6 +7978,7 @@ static bool brmcf_use_iso3166_ccode_fallback(struct brcmf_pub *drvr)
 	switch (drvr->bus_if->chip) {
 	case BRCM_CC_43430_CHIP_ID:
 	case BRCM_CC_4345_CHIP_ID:
+	case BRCM_CC_4350_CHIP_ID:
 	case BRCM_CC_4356_CHIP_ID:
 	case BRCM_CC_43602_CHIP_ID:
 		return true;
-- 
2.53.0

