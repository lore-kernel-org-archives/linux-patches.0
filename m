Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873843;
	b=CvEzbmSxQc1xUm3BXCvZoSMVRt/Zm+HoV87iecOEyVxy0NNlVJ9dBiJqkgKQnJ3xRDw6
	 dvPLg3MUqufcaTjZLhvq/AVM00Re43N+SrrC9TEUzpPtGSQWvJXjdFFQuciAVL4ycJX89
	 zZeglL45/LbyKAoq/vzMDfdozvgZy5ssG/0J1MdQmisYmMoOwSc2BkvI7ErrloZhINr9p
	 HBn75Rtax/6yidsq8WbcXxLcbZxX7LxPD2m9s9DmjiMngxRjPcHPkLQ8jOoFDgbV/unL3
	 a39CiSa9t+c2dOli2OzSfFTVfwzvAwOy9R7QxW7AE4WMC9Mq6ZRcSmlPsOfOMSIR0hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873843;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=mvlUZznCoC1tRvDiE4FprKMFruxQGPg0LlWj2BcQP1g=;
	b=U6YsdiEiopWipWthbci46DwcMcvfr1Y0TJ6l6pEkje3Yu4Dn+0s0MOU9heyfQLT04H2z
	 xHCT0Czob8itJHZTyg47hUBvqL4bYD9N+Pswz6K9PkwjmbD+f7qtjI8Ru6QxzxUfCCRNr
	 anicstRnXg5Cs8XQKAxJgUgFlhTFd9Tc+0mbh10401lzbSejqvukwM099sA/wKA7hrTA/
	 dWjhEBVSXLRCQ/+tSo9EFI7xu/rskUxqiD561taFaFPoZqMCqPERKT179+l4pcLSNlDE1
	 TjyudWhQphhgS93j0TgTEt7LmpA0hlH7woM93+M50rEZROpp1pbeuHy/wuJYS8afCAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G9yG0QXW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8883D60C0450;
	Mon, 21 Dec 2026 17:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G9yG0QXW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED1741F000DA;
	Mon, 21 Dec 2026 17:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873843;
	bh=mvlUZznCoC1tRvDiE4FprKMFruxQGPg0LlWj2BcQP1g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G9yG0QXWcj5hb2JiV2I8KIYYXyVc5FED7bvingn6GbrkhNQMqayP6zuOteZpgmgUf
	 vs0NtKNoc/1S3wMiz6eBFthVbcj2Ehv/+t0XotwJ8Q2joSmmr8GCwX4oi5QlMS6Je5
	 N+Efucs09qYrq6+bqQCVNg5YFk6B8XKh4UzvqtCaLKXdC8jXIpHYO38FWarxCVWyQx
	 Cmc0o7kW4VN3OUaY7Bhu/ChvzQHRIP/TqWVD4uEQDEwi01olpw/fGdB5wRlFR+jxzT
	 o1MM3I7kTK0zBgR5d2s3drYglrUvRTL8ZCGynIk4DpHyj+NWm8YZfd+gXE9jRgJGCY
	 oB2aizxLfNcbA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Yongzhao Chen <yongzhao.derek@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	f.fainelli@gmail.com,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] net: dsa: qca8k: propagate MDIO errors
Date: Mon, 21 Dec 2026 11:54:28 -0500
Message-ID: <20261221171316.1184659-353-sashal@kernel.org>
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

From: Yongzhao Chen <yongzhao.derek@gmail.com>

[ Upstream commit d11306ac26896ade50a0d706f781999eb2e37c5c ]

qca8k_mii_write32() ignores errors from both 16-bit half-word writes.
Its callers (register writes and read-modify-write helpers) then return
the earlier successful page selection or read result, incorrectly
reporting success even when writing the switch register failed.

Propagate write errors from both the low and high half-words through the
regmap paths and internal MDIO master transactions. Attempt to clear
MASTER_EN even if a transaction fails, preserving the initial error, and
report a cleanup failure if the transaction itself succeeded. Preserve
the existing Ethernet-to-MDIO fallback order.

Propagate read errors through the internal and legacy MDIO bus callbacks
instead of masking them as 0xffff. Returning 0xffff causes PHY
read-modify-write callers to treat the failed read as valid register
data, which can corrupt unrelated bits on writeback.

Stop polling when reading the MDIO busy status fails, and return the
error immediately. Because the read helper clears its output on failure,
checking only the BUSY bit mistakes an unsuccessful read for transaction
completion.

Code inspection found these problems. Fault injection into a userspace
model of the driver's functions reproduces them; the corresponding cases
pass after this change.

qca8k_mii_write32() has not returned write errors since its introduction
in commit 6b93fb46480a ("net-next: dsa: add new driver for qca8xxx
family").

Signed-off-by: Yongzhao Chen <yongzhao.derek@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Link: https://patch.msgid.link/20261003172405.342-2-yongzhao.derek@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `d11306ac2689` to the checked-out **Linux
v7.3.6** tree. A failed PHY read can become a successful write of
incorrect register data. In a fault test using this checkout’s driver
and phylib functions, clearing one bit after an injected `-EIO` changed
a simulated register from `0x1234` to `0xffdf`. With the candidate
applied, phylib returned `-EIO` and issued no write. The patch applies
cleanly.

### Phase 1 — Commit message forensics

| Step | Record: |
|---|---|
| 1.1 Subject | `net: dsa: qca8k:` is the subsystem prefix. The verb is
*propagate*. The stated intent is to deliver MDIO transaction failures
to callers. |
| 1.2 Tags | `Signed-off-by: Yongzhao Chen <yongzhao.derek@gmail.com>` ·
`Reviewed-by: Andrew Lunn <andrew@lunn.ch>` · `Link:
https://patch.msgid.link/20261003172405.342-2-yongzhao.derek@gmail.com`
· `Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. These are all four
trailers. |
| 1.3 Body | The author identifies three false-success paths: dropped
half-word write errors, failed PHY reads returned as `0xffff`, and
failed BUSY reads interpreted as completion. The evidence cited is code
inspection and userspace fault injection. The body names the original
driver commit `6b93fb46480a` and gives no affected release number, field
report, or crash trace. |
| 1.4 Hidden fix | The fix is explicit. The important consequence behind
“propagate” is that a caller can act on fabricated register data and
overwrite unrelated bits. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/net/dsa/qca/qca8k-8xxx.c`, **29
insertions and 24 deletions** across seven existing functions. |
| 2.2 Before and after | `qca8k_mii_write32()` changes from `void` to
`int`, returning the low-half error immediately or the high-half result.
`qca8k_write_mii()` and `qca8k_regmap_update_bits_mii()` return that
result. `qca8k_mdio_busy_wait()` stops on a failed status read and
returns its errno. `qca8k_mdio_write()` and `qca8k_mdio_read()` check
the command write before polling, attempt cleanup, and return a cleanup
error only when the transaction succeeded. `qca8k_internal_mdio_read()`
returns the fallback read result directly. The legacy callback delegates
to it. |
| 2.3 Mechanism | These are I/O error-handling bugs. The high-half read
helper zeroes its output on error, which satisfies the old BUSY-clear
test. Separately, `0xffff` is valid 16-bit data. Phylib treats it as a
successful read and computes the next register value from it. |
| 2.4 Quality and risk | The patch preserves lock scope, access order,
and Ethernet-first fallback. A genuine `0xffff` read still succeeds. A
failed high-half write can leave the low half written, so the guarantee
is accurate failure reporting. One pre-existing hazard remains when page
selection itself fails, discussed in Phase 4. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | The original driver, `6b93fb46480a`, logged
write errors through a `void` helper. It first appeared in the v4.9
development cycle. Blame traces the current split helper to
`cfbd6de588ef`, the high-half poll to `a4165830ca23`, and the explicit
`0xffff` conversion to `6cfc03b60220`. |
| 3.2 Introducing commit | The candidate has no `Fixes:` trailer. I
followed the body’s reference and verified that `6b93fb46480a` is an
ancestor of local `HEAD`. An important intervening change,
`6cfc03b60220`, deliberately restored `0xffff` for consistency between
the internal and legacy callbacks. That explains the existing behavior.
The local phylib consumer demonstrates its drawback. |
| 3.3 File history | Recent local changes include fixed-link support and
phylink updates. The candidate is the first of three upstream MDIO
patches. The next two address separate failures. |
| 3.4 Author | Yongzhao Chen authored all three MDIO patches. The scoped
author search found no earlier commit by Chen under `drivers/net/dsa/`
in local `HEAD`. `MAINTAINERS` lists Christian Marangi for QCA8K and
reviewer Andrew Lunn for DSA. |
| 3.5 Prerequisites | All required helpers and callback signatures exist
locally. The upstream parent differs from the local driver only by a
trailing comma in the device-match table. Neither later series patch is
a prerequisite for this one. |

### Phase 4 — Mailing list and external research

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched v3 patch 1/3 by patch ID.
Its revision search returned v2 and v3. The retrieved correspondence
also identified v1. V2 added two companion fixes after review. V3
reordered declarations and targeted `net-next` after Andrew Lunn asked
whether anyone had reported actual MDIO failures. The author knew of
none. Lunn reviewed v3. I found no later revision or stable nomination
in the retrieved threads. [V3 submission](https://lore.kernel.org/netdev
/20261003172405.342-2-yongzhao.derek@gmail.com/) · [Lunn’s routing feedb
ack](https://lore.kernel.org/netdev/12875133-1659-4507-a007-
c3cfa425ec76@lunn.ch/) |
| 4.2 Recipients | `b4 dig -w` confirmed that Christian Marangi, Andrew
Lunn, Vladimir Oltean, Jakub Kicinski, other networking maintainers,
original driver author John Crispin, `netdev`, and `linux-kernel` were
included. Lunn supplied the review trailer. [Review reply](https://lore.
kernel.org/netdev/314592e3-8c67-44e0-a4ce-08f5cb47fe50@lunn.ch/) |
| 4.3 Reports and testing | The `Link:` leads to the submission. The
author reported arm64 `W=1` builds and a fault model in which patch 1
reduced failing cases from 15 to 10. A Redmi AX5400 with a QCA8337
passed normal connectivity checks on v2. Its topology exercised normal
paged register access. The internal MDIO master and management-Ethernet
fault paths had model coverage only. Field incidence is unknown. [Series
cover letter](https://lore.kernel.org/netdev/20261003172405.342-1-
yongzhao.derek@gmail.com/) |
| 4.4 Series context | `2fc23f832e30` prevents cleanup from writing to
an unrelated register after failed page selection and invalidates the
uncertain page cache. `fe0811dd1a33` fixes management-Ethernet polling
so an error or timeout can reach fallback. Both problems predate this
candidate. Patch 1 independently fixes failures once the MDIO path is in
use. [Page-selection fix](https://lore.kernel.org/netdev/20261003172405.
342-3-yongzhao.derek@gmail.com/) · [Ethernet polling fix](https://lore.k
ernel.org/netdev/20261003172405.342-4-yongzhao.derek@gmail.com/) |
| 4.5 Stable discussion | Targeted stable-list searches returned no
matching discussion. The relevant reservation I could verify was Lunn’s
question about field impact on `netdev`. His `Reviewed-by` establishes
code review, not a stable endorsement. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | The seven modified functions are identified
individually in step 2.2. `qca8k_legacy_mdio_read()` inherits the change
through delegation. |
| 5.2 Callers | `qca8k_bulk_gather_write()` calls `qca8k_write_mii()`.
The regmap update callback calls `qca8k_regmap_update_bits_mii()`. Both
use `qca8k_mii_write32()`, as does `qca8k_mdio_write()`. The internal
PHY read/write callbacks call `qca8k_mdio_read()` and
`qca8k_mdio_write()` on Ethernet failure. Both MDIO transactions use
`qca8k_mdio_busy_wait()`. Driver setup registers either the internal or
legacy bus callbacks. |
| 5.3 Callees | The half-word helpers call the parent bus’s `read` and
`write` methods. The busy wait uses `read_poll_timeout()`. The
transaction helpers hold `bus->mdio_lock` across page selection,
command, poll, and cleanup. The MDIO core documents these operations as
sleepable. |
| 5.4 Reachability | An administrator’s bridge VLAN change reaches DSA’s
`port_vlan_add`, then `qca8k_port_vlan_add()`, switch register writes,
and the MDIO fallback. On the PHY side, generic autonegotiation uses
`phy_modify_changed()`, which reaches `__mdiobus_modify_changed()`. That
function aborts on a negative read and can write back a value derived
from any nonnegative read. [QCA8K VLAN callback](/home/sasha/linux-
cve/drivers/net/dsa/qca/qca8k-common.c:1011) · [Phylib read-modify-
write](/home/sasha/linux-cve/drivers/net/phy/mdio_bus.c:164) |
| 5.5 Similar patterns | The driver’s ordinary register-read path
already propagates MDIO errors. Its management-Ethernet busy poll has a
related error test, addressed separately by `fe0811dd1a33`. |

### Phase 6 — Applicability to the checked-out tree

| Step | Record: |
|---|---|
| 6.1 Local presence | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The local file contains the `void` write helper,
unchecked command writes, BUSY-only test, and `0xffff` conversion.
[Write helper](/home/sasha/linux-
cve/drivers/net/dsa/qca/qca8k-8xxx.c:133) · [Busy
wait](/home/sasha/linux-cve/drivers/net/dsa/qca/qca8k-8xxx.c:794) ·
[Read callback](/home/sasha/linux-
cve/drivers/net/dsa/qca/qca8k-8xxx.c:912) |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check` passed
against the checkout. I also applied the upstream diff to a temporary
copy of the local file and tested that result. No backport edits were
necessary. |
| 6.3 Equivalent fixes | A path-limited history search and direct
inspection found no equivalent repair in local `HEAD`. The earlier
`0xffff` compatibility change is present. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL, hardware-specific.** The code manages
Qualcomm Atheros DSA switches. The local match table covers QCA8327,
QCA8328, QCA8334, and QCA8337. |
| 7.2 Activity | The local QCA directory history shows ongoing fixed-
link, LED, phylink, and locking work. The specific error-handling code
has substantially older provenance, established by blame. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using `CONFIG_NET_DSA_QCA8K` and matching
hardware. Switch-register operations and internal PHY operations are
distinct exposure paths. The latter depends on the board’s PHY wiring. |
| 8.2 Trigger | An MDIO access must fail while the driver is using that
transport. PHY register corruption additionally requires a read-modify-
write that proceeds to a successful write. The verified VLAN
configuration path requires `CAP_NET_ADMIN`. I found no evidence
establishing an unprivileged fault trigger or the frequency of hardware
failures. |
| 8.3 Severity | **HIGH for configuration integrity when triggered.**
The test demonstrated an incorrect PHY register write and false success.
It established neither a kernel crash nor a field outage. |
| 8.4 Trade-off | The benefit is concrete on a failing bus. Regression
risk is low but observable: callers that historically saw `0xffff` can
now receive an error. For example, a Clause 22 scan can stop on certain
bus errors. That behavior follows the documented MDIO interface. Normal
reads, genuine all-ones data, Ethernet success, fallback success, and
BUSY timeout retained their expected results in the local model. |

### Phase 9 — Synthesis and stable rules

**9.1 Record:** The strongest evidence for inclusion is the incorrect
writeback demonstrated using local code, together with a clean
application and independently useful error propagation. The strongest
reasons for caution are the intentional historical sentinel, the
maintainer’s field-impact question, and the limits of the hardware
testing. The frequency of real MDIO faults and the number of affected
users remain unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Source inspection, DSA
maintainer review, author-reported builds and fault tests, and
independent before/after tests against local source. |
| Fixes a real user-affecting bug | **PASS** | The local phylib consumer
wrote incorrect register data after a simulated transport error. The
driver also lost errors on switch configuration writes. |
| Important issue | **PASS** | Silent PHY configuration corruption and
falsely acknowledged switch programming. |
| Small and contained | **PASS** | 53 edited lines in one driver. The
default three-line-context diff has 131 changed-plus-context lines,
above the documented 100-line guideline. With one context line the same
edit has 85 changed-plus-context lines and also passes `git apply
--check`. |
| No new feature or API | **PASS** | The signature change is confined to
a static helper. Existing callbacks use their documented errno
convention. |
| Applies to this tree | **PASS** | The upstream diff applied to the
v7.3.6 source without modification. |

**9.3 Record:** No exception category is needed. This is a driver
correctness fix.

**9.4 Record:** The demonstrated writeback gives this patch standalone
value for v7.3.6. The two later series members explain the remaining
limits of MDIO error handling, but neither is needed to prevent the
incorrect write demonstrated here.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the subject in path-limited upstream history. `git show`
verified the full message, author, four trailers, and candidate
identity. |
| 2 | Inspected the upstream diff, `--numstat`, local half-word helpers,
polling macro, and cleanup paths. Confirmed seven functions, one file,
and `+29/−24`. |
| 3 | Ran line-limited `git blame`, inspected the original and
intervening commits, checked ancestry with `git merge-base --is-
ancestor`, and searched file and author history with path restrictions.
Release-tag checks place the original write bug after v4.8 and by
v4.9-rc1. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. The first three identified
the patch, revisions, and recipients. Direct web access failed, and `b4
-m` returned HTTP 503. `lei q --no-save` recovered eight v3 messages and
18 messages across the revision threads. I read the cover letters,
reviewer feedback, author replies, and follow-up patches. Two targeted
stable-list searches returned zero messages. |
| 5 | Semcode was unavailable. Traced callers directly through bridge,
switchdev, DSA, QCA8K, regmap callbacks, and phylib. Checked the MDIO
return contract, Clause 22 error handling, and the neighboring Ethernet
poll. |
| 6 | Checked `git describe HEAD`, the Makefile version, candidate
ancestry, local file history, and the diff against the upstream parent.
Verified clean application with both a dry run and a temporary copy. The
checkout’s driver file remained unmodified. |
| 7 | Read QCA Kconfig, Makefile, device-match table, and `MAINTAINERS`.
Inspected the 20 most recent local QCA directory changes. |
| 8 | Compiled the local and patched driver functions with the local
polling macro and phylib modify helper against a scripted bus. **25
expected observations passed on each version**, including the differing
writeback result, cleanup-error precedence, and successful controls.
These were userspace tests. Local kernel execution, on-device error
injection, and field incidence remain unverified. [Test
harness](/tmp/qca8k-stable-7.3.6-2rzE4oi4/model.py) |
| 9 | Checked the local stable rules, verified mainline ancestry,
counted changed and context lines, and weighed the demonstrated failure
against the review and testing limits. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9) |

**YES**

 drivers/net/dsa/qca/qca8k-8xxx.c | 53 +++++++++++++++++---------------
 1 file changed, 29 insertions(+), 24 deletions(-)

diff --git a/drivers/net/dsa/qca/qca8k-8xxx.c b/drivers/net/dsa/qca/qca8k-8xxx.c
index 4c928983b8623..43cc0396c0066 100644
--- a/drivers/net/dsa/qca/qca8k-8xxx.c
+++ b/drivers/net/dsa/qca/qca8k-8xxx.c
@@ -129,13 +129,16 @@ qca8k_mii_read32(struct mii_bus *bus, int phy_id, u32 regnum, u32 *val)
 	return ret;
 }
 
-static void
+static int
 qca8k_mii_write32(struct mii_bus *bus, int phy_id, u32 regnum, u32 val)
 {
-	if (qca8k_mii_write_lo(bus, phy_id, regnum, val) < 0)
-		return;
+	int ret;
+
+	ret = qca8k_mii_write_lo(bus, phy_id, regnum, val);
+	if (ret < 0)
+		return ret;
 
-	qca8k_mii_write_hi(bus, phy_id, regnum + 1, val);
+	return qca8k_mii_write_hi(bus, phy_id, regnum + 1, val);
 }
 
 static int
@@ -462,7 +465,7 @@ qca8k_write_mii(struct qca8k_priv *priv, uint32_t reg, uint32_t val)
 	if (ret < 0)
 		goto exit;
 
-	qca8k_mii_write32(bus, 0x10 | r2, r1, val);
+	ret = qca8k_mii_write32(bus, 0x10 | r2, r1, val);
 
 exit:
 	mutex_unlock(&bus->mdio_lock);
@@ -492,7 +495,7 @@ qca8k_regmap_update_bits_mii(struct qca8k_priv *priv, uint32_t reg,
 
 	val &= ~mask;
 	val |= write_val;
-	qca8k_mii_write32(bus, 0x10 | r2, r1, val);
+	ret = qca8k_mii_write32(bus, 0x10 | r2, r1, val);
 
 exit:
 	mutex_unlock(&bus->mdio_lock);
@@ -794,19 +797,18 @@ static int
 qca8k_mdio_busy_wait(struct mii_bus *bus, u32 reg, u32 mask)
 {
 	u16 r1, r2, page;
-	u32 val;
 	int ret, ret1;
+	u32 val;
 
 	qca8k_split_addr(reg, &r1, &r2, &page);
 
-	ret = read_poll_timeout(qca8k_mii_read_hi, ret1, !(val & mask), 0,
+	ret = read_poll_timeout(qca8k_mii_read_hi, ret1,
+				ret1 < 0 || !(val & mask), 0,
 				QCA8K_BUSY_WAIT_TIMEOUT * USEC_PER_MSEC, false,
 				bus, 0x10 | r2, r1 + 1, &val);
 
-	/* Check if qca8k_read has failed for a different reason
-	 * before returnting -ETIMEDOUT
-	 */
-	if (ret < 0 && ret1 < 0)
+	/* Preserve an MDIO read error instead of treating it as ready. */
+	if (ret1 < 0)
 		return ret1;
 
 	return ret;
@@ -817,8 +819,8 @@ qca8k_mdio_write(struct qca8k_priv *priv, int phy, int regnum, u16 data)
 {
 	struct mii_bus *bus = priv->bus;
 	u16 r1, r2, page;
+	int ret, ret1;
 	u32 val;
-	int ret;
 
 	if (regnum >= QCA8K_MDIO_MASTER_MAX_REG)
 		return -EINVAL;
@@ -836,14 +838,18 @@ qca8k_mdio_write(struct qca8k_priv *priv, int phy, int regnum, u16 data)
 	if (ret)
 		goto exit;
 
-	qca8k_mii_write32(bus, 0x10 | r2, r1, val);
+	ret = qca8k_mii_write32(bus, 0x10 | r2, r1, val);
+	if (ret < 0)
+		goto exit;
 
 	ret = qca8k_mdio_busy_wait(bus, QCA8K_MDIO_MASTER_CTRL,
 				   QCA8K_MDIO_MASTER_BUSY);
 
 exit:
 	/* even if the busy_wait timeouts try to clear the MASTER_EN */
-	qca8k_mii_write_hi(bus, 0x10 | r2, r1 + 1, 0);
+	ret1 = qca8k_mii_write_hi(bus, 0x10 | r2, r1 + 1, 0);
+	if (!ret)
+		ret = ret1;
 
 	mutex_unlock(&bus->mdio_lock);
 
@@ -855,8 +861,8 @@ qca8k_mdio_read(struct qca8k_priv *priv, int phy, int regnum)
 {
 	struct mii_bus *bus = priv->bus;
 	u16 r1, r2, page;
+	int ret, ret1;
 	u32 val;
-	int ret;
 
 	if (regnum >= QCA8K_MDIO_MASTER_MAX_REG)
 		return -EINVAL;
@@ -873,7 +879,9 @@ qca8k_mdio_read(struct qca8k_priv *priv, int phy, int regnum)
 	if (ret)
 		goto exit;
 
-	qca8k_mii_write_hi(bus, 0x10 | r2, r1 + 1, val);
+	ret = qca8k_mii_write_hi(bus, 0x10 | r2, r1 + 1, val);
+	if (ret < 0)
+		goto exit;
 
 	ret = qca8k_mdio_busy_wait(bus, QCA8K_MDIO_MASTER_CTRL,
 				   QCA8K_MDIO_MASTER_BUSY);
@@ -884,7 +892,9 @@ qca8k_mdio_read(struct qca8k_priv *priv, int phy, int regnum)
 
 exit:
 	/* even if the busy_wait timeouts try to clear the MASTER_EN */
-	qca8k_mii_write_hi(bus, 0x10 | r2, r1 + 1, 0);
+	ret1 = qca8k_mii_write_hi(bus, 0x10 | r2, r1 + 1, 0);
+	if (!ret)
+		ret = ret1;
 
 	mutex_unlock(&bus->mdio_lock);
 
@@ -919,12 +929,7 @@ qca8k_internal_mdio_read(struct mii_bus *slave_bus, int phy, int regnum)
 	if (ret >= 0)
 		return ret;
 
-	ret = qca8k_mdio_read(priv, phy, regnum);
-
-	if (ret < 0)
-		return 0xffff;
-
-	return ret;
+	return qca8k_mdio_read(priv, phy, regnum);
 }
 
 static int
-- 
2.53.0

