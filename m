Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873682;
	b=v1g2GyOZ3iIXuLspgeOyq7BaT3j0XM0TDDwUmF9bawkrXR88EWNcS0ghLvH10HiSPGja
	 Czse8HNZei9Fnz4iWPqaA+tducDxJJj9OEJan4lXH4RdpAFap4zeHlilTQrEw+njPeN6F
	 EmJvx48Ab6Ys5fFbE3iLftnBGen32FzE9wyEjVmaBTN+ts3pchsPG5yYNLeFlpi+eC1Hc
	 nasse8UGDy49UGFCJDJRxLT3/rH6AFLHCma3ycqnrJycuN0qVEYM+Xtvoi79tfoivw3Qp
	 erdDBIGNLHkYaQeINVmisNma6ROebLjd/f1RV7x5H/IzZ8U2Ft/tvn6uyGtWXW+63Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873682;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=y0SoyA1Q6ANZP3BxCJXWBlFqL5R4eP0IsR1i2Pn+1Vg=;
	b=KVw5LYOJsBcJ+LwzRQdYNosU9VpuqM9qiAppUtM+Ean/EUBscFRKm9T4CO1bSiASNfcv
	 wHOfTTezLzW+IEn7Lf1ePUXqg99+pJMzAK8nttiYNha3gjgljwFJJBZHLxQ8iulAyFHxt
	 MIPKUXhPfozjI/VHktSx0UIUjmQjpZ9b1pJDXZzbg8FVFVKZLkTWCwbL3nJ+8jprEPhhe
	 pD0CdH23HFOQIoyuFKRimhXPlOOQsr9o3tGoTBOteoRdkckN/c8kT8pyEcht6eCkQ8m2W
	 /5Dtq1FFJYESStoBL0wYUPfxtuLKzrLuCAYDiz05Pwo9jeDdM7fkXDDPSqFHGLaWAKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5PmLgIi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EEFF60A2BFA;
	Mon, 21 Dec 2026 17:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5PmLgIi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED3C11F008B3;
	Mon, 21 Dec 2026 17:21:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873682;
	bh=y0SoyA1Q6ANZP3BxCJXWBlFqL5R4eP0IsR1i2Pn+1Vg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F5PmLgIiCf82MEan/zMh6WHw7I8iR1RDVO4JPkAAS3ZsTcOHSOe9IY6BHEDtqtnX4
	 VB0f9Irm7Ek3Xhxvfl6DMRRWMcjWS2AshMVEfuQvWZW8mVjc0r2dJSVKEs6lzCk1+6
	 iEOa+VmkiszeLz/FF/UZAyuOb6huJk8xmlM9UO8mL1VymYPk59v2+AbtLWwgQi6evq
	 kEgS/b7/o7MqmUScaLCY7XFB4a77BWBRzKacRwNDF2QdWoHOLpcqiVaPyy0mabzAk0
	 fnpVlbNMYDkkoxA1YrC1UoRQfqL/hZKrWtWmufGL+BWQ+WUZOqdyVW5KddLCQpTAlt
	 4HRQBUYtRRNFg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Haseeb Malik <haseebulhaq55@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] macsec: check the resolved SCI for duplicates
Date: Mon, 21 Dec 2026 11:52:58 -0500
Message-ID: <20261221171316.1184659-263-sashal@kernel.org>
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

From: Haseeb Malik <haseebulhaq55@gmail.com>

[ Upstream commit 2554c08e16aaeeaa7284bce64e16618f4b8cb0b7 ]

An all-ones IFLA_MACSEC_SCI selects the default SCI derived from the
MACsec device's MAC address and port 1. macsec_init_secy() resolves this
value and stores the result in secy.sci, but macsec_newlink() checks for
duplicates using the unchanged local sci argument.

Consequently, an all-ones request can create a second MACsec device with
the same transmit SCI on the same lower device, while requesting that
SCI explicitly returns -EBUSY.

Resolve an undefined SCI in macsec_newlink() before initializing the
SecY, so initialization and duplicate detection use the same value.
Preserve the all-ones fallback when the resulting SCI is available.

The duplicate acceptance was flagged by Sashiko, an LLM review bot,
during review of an earlier MACsec initialization fix. Source and history
inspection, followed by raw-netlink checks and selftests on the unfixed
kernel, confirmed the issue.

Link: https://lists.openwall.net/netdev/2026/09/16/11
Signed-off-by: Haseeb Malik <haseebulhaq55@gmail.com>
Link: https://patch.msgid.link/20261001-fix-macsec-duplicate-sci-v3-1-0f179fbe1f2d@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `2554c08e16aa` to the checked-out v7.3.6 tree.** This kernel
can accept two MACsec devices with the same transmit Secure Channel
Identifier (SCI) on one lower device. The patch makes initialization and
duplicate detection use the same resolved SCI, while preserving the
default when it is available. All three hunks apply cleanly, and the
patched driver object compiled against this checkout.

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `macsec`, action `check`. The intent is to
check uniqueness using the SCI the device will actually transmit. |
| 1.2 Tags | The commit has four trailers, in order. `Link` to the
[original report](https://lists.openwall.net/netdev/2026/09/16/11),
`Signed-off-by` Haseeb Malik `<haseebulhaq55@gmail.com>`, `Link` to the
[v3 submission](https://patch.msgid.link/20261001-fix-macsec-duplicate-
sci-v3-1-0f179fbe1f2d@gmail.com), and `Signed-off-by` Jakub Kicinski
`<kuba@kernel.org>`. The committed message has no `Fixes`, `Reported-
by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or stable `Cc` trailer. |
| 1.3 Body | An all-ones SCI requests the default derived from the
MACsec device’s MAC address and port 1. The initializer resolves its
private copy. The caller still checks all ones. Consequently, creation
can succeed where explicitly requesting the same effective SCI returns
`-EBUSY`. The author reports raw-netlink and selftest confirmation. The
message names no affected release and describes no crash. |
| 1.4 Hidden fix | This is a direct correctness fix. The observable
difference is whether the kernel accepts a duplicate link. |

## Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/net/macsec.c`, with 3 insertions
and 5 deletions across `macsec_init_secy()` and `macsec_newlink()`. |
| 2.2 Hunk behavior | Hunk 1 removes the private fallback from
`macsec_init_secy()`. Hunk 2 initializes the caller’s `sci` to
`MACSEC_UNDEF_SCI`. Hunk 3 resolves that sentinel after reading the SCI
or port attribute and after MAC-address inheritance. The resolved value
then reaches both consumers. |
| 2.3 Mechanism | A value passed by copy was normalized for storage but
compared in its original form. `sci_exists()` compares its argument
directly with the SCIs stored on the lower device. [Local duplicate
comparison](/home/sasha/linux-cve/drivers/net/macsec.c:4128) |
| 2.4 Quality | The fix preserves explicit SCIs, port-derived SCIs, and
an available default. Collisions take the existing `-EBUSY` cleanup
path. The diff changes no locking, allocation, packet-processing code,
or public interface. |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `c09440f7dcb3`, which introduced the MACsec driver,
contained both the raw duplicate check and the helper-local fallback. It
first appeared in v4.6. The original source and release-tag ancestry
confirm this independently of the submitted description. |
| 3.2 Introducing commit | The emailed v3 patch names `c09440f7dcb3` in
a `Fixes` trailer. That commit is an ancestor of local `HEAD`. The later
`c2de369c5c5b8` moved initialization before registration and retained
the mismatch. [Submitted
patch](https://lore.kernel.org/netdev/20261001-fix-macsec-duplicate-
sci-v3-1-0f179fbe1f2d@gmail.com/) |
| 3.3 Related changes | The local tree contains the initialization
change. A separate follow-up, `de3ef6921c00`, moves duplicate rejection
before registration to avoid link notifications for a rejected device.
It builds on this candidate. |
| 3.4 Author | Haseeb Malik also authored the earlier initialization fix
and the later registration-order change. `MAINTAINERS` names Sabrina
Dubroca as MACsec maintainer and Jakub Kicinski as a networking
maintainer. |
| 3.5 Dependencies | All required helpers and the expected
initialization order exist locally. The driver fix stands alone. The
companion selftest and later notification fix are independent of its
ability to reject duplicates. |

## Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched the exact patch ID and found v1, v2,
and v3. Sabrina suggested resolving the fallback in the caller. V2
adopted that design. Jakub requested a separate test patch, and v3 split
the series without changing the v2 driver code. I found no NAK or stable
nomination in those threads. [Maintainer
review](https://lore.kernel.org/netdev/ar2KmwhtCMbOKLsG@krikkit/) · [V3
submission](https://lore.kernel.org/netdev/20261001-fix-macsec-
duplicate-sci-v3-1-0f179fbe1f2d@gmail.com/) |
| 4.2 Recipients | `b4 dig -w` confirmed Sabrina Dubroca, Jakub
Kicinski, other networking maintainers, Shuah Khan, and the netdev,
linux-kselftest, and linux-kernel lists received the patch. Sabrina’s
design feedback is documented in her reply. |
| 4.3 Report | Sashiko flagged duplicate acceptance as a pre-existing,
medium-severity issue during review of the earlier fix. The author
subsequently confirmed it. Production incidence and the number of
affected users are unknown. [Original
report](https://lists.openwall.net/netdev/2026/09/16/11) |
| 4.4 Series and tests | Patch 2, `2dcf7c1af689`, covers duplicate
rejection, valid fallback, and SCI reuse after deletion. The author
reported **5 pass / 2 fail before and 7 pass / 0 fail after**, plus
**15/15** for the full MACsec selftest on arm64/virtme with KASAN and
lockdep. These are author-reported runtime results. [Test
submission](https://lore.kernel.org/netdev/20261001-fix-macsec-
duplicate-sci-v3-2-0f179fbe1f2d@gmail.com/) |
| 4.5 Stable discussion | A stable-list search from September 1 through
November 29 found discussion of the earlier initialization change. I
found no nomination, objection, or exclusion rationale specific to this
duplicate-SCI fix in the results. |

## Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `macsec_newlink()` chooses the transmit SCI.
`macsec_init_secy()` stores it in the MACsec security entity. |
| 5.2 Callers | `macsec_link_ops.newlink` points to `macsec_newlink()`,
the sole caller of `macsec_init_secy()`. The change runs during link
creation. [Driver link operations](/home/sasha/linux-
cve/drivers/net/macsec.c:4445) |
| 5.3 Callees | `dev_to_sci()` combines the device address and port.
`sci_exists()` scans the lower device’s registered security entities. On
successful creation, `register_macsec_dev()` adds the new entity to that
list. [Driver implementation](/home/sasha/linux-
cve/drivers/net/macsec.c:4101) |
| 5.4 Reachability | Userspace `RTM_NEWLINK` reaches `rtnl_newlink()`,
`__rtnl_newlink()`, `rtnl_newlink_create()`, and the driver callback.
Rtnetlink requires `CAP_NET_ADMIN` in the applicable namespace context.
[Callback dispatch](/home/sasha/linux-cve/net/core/rtnetlink.c:3977) ·
[Capability check](/home/sasha/linux-cve/net/core/rtnetlink.c:7068) |
| 5.5 Similar patterns | The receive-side `create_rx_sc()` also enforces
SCI uniqueness on the lower device, comparing the SCI it subsequently
stores. [Receive-side check](/home/sasha/linux-
cve/drivers/net/macsec.c:1465) |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The local initializer resolves its copy at line 4151.
The caller later checks its original value at line 4262.
[Fallback](/home/sasha/linux-cve/drivers/net/macsec.c:4151) · [Duplicate
check](/home/sasha/linux-cve/drivers/net/macsec.c:4262) |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check
--verbose` accepted all three hunks with a 27-line offset. I applied the
patch to a temporary copy and compiled `macsec.o` against the checkout’s
prepared x86-64 headers with MACsec enabled for the object build. |
| 6.3 Equivalent fixes | File history and direct inspection found no
equivalent fix in `HEAD`. The recent local packet-number-wrap fix,
`504eaccdb56f2`, changes `tx_sa_update_pn()` and leaves SCI selection
untouched. |

## Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** MACsec implements IEEE 802.1AE
Ethernet protection. The defect is specific to configuring this driver.
[Driver configuration](/home/sasha/linux-cve/drivers/net/Kconfig:318) |
| 7.2 Activity | The last 20 path-limited commits show active
maintenance, including fixes for SecY initialization, promiscuity
accounting, replay protection, and packet-number wrap. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Administrators configuring MACsec links with
`CONFIG_MACSEC` built in or loaded as a module. |
| 8.2 Trigger | An all-ones SCI request resolves to an SCI already used
on the same lower device. This is a deterministic configuration error
requiring network-administration capability. Field frequency is unknown.
|
| 8.3 Severity | **MEDIUM.** The kernel silently accepts two transmit
channels with the same identifier. That identity has a packet-level
purpose: the transmit path copies it into the MACsec tag when the SCI is
included. The evidence establishes duplicate identity; traffic loss,
compromise, and crashes were not demonstrated. [Transmit tag
construction](/home/sasha/linux-cve/drivers/net/macsec.c:306) |
| 8.4 Benefit and risk | **Moderate benefit, low regression risk.** The
patch restores an existing uniqueness rule for a confirmed failure.
Tests cover the important compatibility case where the default SCI is
free, as well as reuse after deletion. |

## Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** the local bug is present, the author
demonstrated it, the maintainer proposed the implemented design,
regression tests passed upstream, and the patch applies and compiles
locally. **Limits:** the trigger is narrow and privileged. Rejection
still occurs after registration, which the later follow-up addresses.
Production incidence and a runtime test on this exact checkout remain
unverified. |
| 9.2 Stable rules | **1. Correct and tested — PASS** (source trace and
upstream before/after tests). **2. Real user-visible bug — PASS**
(duplicate creation succeeds). **3. Important issue — PASS** (two
transmit channels can acquire the same identity, a medium-severity
configuration failure). **4. Small and contained — PASS** (+3/−5, one
driver). **5. No new feature or API — PASS. 6. Applies locally — PASS**
(clean application and object build). [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9) |
| 9.3 Exceptions | None needed. This qualifies as a functional bug fix.
|
| 9.4 Decision | Backport the driver change to v7.3.6 as submitted. |

## Verification

- **Phase 1:** Located the upstream object by path-limited subject
  search and read its full message and trailers with `git show`.
- **Phase 2:** Compared the supplied blob IDs and inspected the upstream
  diff, hunk by hunk. The commit statistics confirmed one file, +3/−5.
- **Phase 3:** Ran line-limited `git blame`, inspected the original
  driver and initialization-order diffs, and checked ancestry against
  v4.5, v4.6, and local `HEAD`. Searched path-limited file, function,
  and author history and checked maintainer assignments.
- **Phase 4:** Ran `b4 dig` in match, revision, recipient, and saved-
  thread modes. Read the v1–v3 correspondence, original report, and
  companion test. Some browser and archive requests failed. Direct
  archive downloads recovered the review and report, and a successful
  stable-list query returned 160 messages for the bounded MACsec search.
- **Phase 5:** Used `git grep`, `rg`, and direct source reads to verify
  link dispatch, privilege checks, helper callers, SCI construction,
  duplicate lookup, registration, transmit-tag use, and the receive-side
  comparison.
- **Phase 6:** Checked the release tag, Makefile, unchanged driver
  source, related commit ancestry, and equivalent-fix history. Dry-ran
  the actual patch, compiled the patched temporary source, and verified
  the resulting x86-64 object.
- **Phase 7:** Checked the driver Kconfig and Makefile entries,
  `MAINTAINERS`, and the last 20 commits touching the MACsec subsystem
  paths.
- **Phase 8:** Cross-checked the trigger and severity against local
  control flow, transmit-tag construction, and the published test
  results. **Unverified:** production frequency, downstream traffic
  loss, and any security compromise.
- **Phase 9:** Compared those findings with the checked-out stable
  rules. Local validation covered patch application and compilation. The
  runtime test results came from the upstream submission.

**YES**

 drivers/net/macsec.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/net/macsec.c b/drivers/net/macsec.c
index 34eaea102d353..4751f37869b65 100644
--- a/drivers/net/macsec.c
+++ b/drivers/net/macsec.c
@@ -4153,9 +4153,6 @@ static void macsec_init_secy(struct net_device *dev, sci_t sci, u8 icv_len)
 	struct macsec_dev *macsec = macsec_priv(dev);
 	struct macsec_secy *secy = &macsec->secy;
 
-	if (sci == MACSEC_UNDEF_SCI)
-		sci = dev_to_sci(dev, MACSEC_PORT_ES);
-
 	secy->netdev = dev;
 	secy->operational = true;
 	secy->key_len = DEFAULT_SAK_LEN;
@@ -4188,7 +4185,7 @@ static int macsec_newlink(struct net_device *dev,
 	u8 icv_len = MACSEC_DEFAULT_ICV_LEN;
 	struct net_device *real_dev;
 	int err, mtu;
-	sci_t sci;
+	sci_t sci = MACSEC_UNDEF_SCI;
 
 	if (!tb[IFLA_LINK])
 		return -EINVAL;
@@ -4241,7 +4238,8 @@ static int macsec_newlink(struct net_device *dev,
 		sci = nla_get_sci(data[IFLA_MACSEC_SCI]);
 	else if (data && data[IFLA_MACSEC_PORT])
 		sci = dev_to_sci(dev, nla_get_be16(data[IFLA_MACSEC_PORT]));
-	else
+
+	if (sci == MACSEC_UNDEF_SCI)
 		sci = dev_to_sci(dev, MACSEC_PORT_ES);
 
 	/* Registration can notify listeners before returning. */
-- 
2.53.0

