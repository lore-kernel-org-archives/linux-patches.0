Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873605;
	b=32Mk2i1oPYIJ1zwejiiHXO2SJL9UjZ2ET4H1CX4ewIaGFhxXHbuPxv0dH24Ym8cd4l9O
	 OJQJb8tQG2phnxg0nGsfWIT+UDKHki8WQcELqy48AkMIt77HEnzgNOyBCDzz/vFIyDnZn
	 5UUHwrW6PqlOCROzH7nSjU02Hs/64kHu17ZbXGf8C3Yag76jQKGr8tvFjVgzlwYXQFlfD
	 7qs56po9odaIRr2PB+8PFuShzOPJ6Gfn52weSsGCGvrk1oWE0u00vI9D7x+bFqji/eotJ
	 7Brakg0PIJMfjOlATItqhca6FQzgY09ezDKF9fqhif+3Xg6KEvBQleqn1uau+kMA5tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873605;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=AgC884eTCqkSNeLAyADgW4xNUbQNV77iDbwmncqi7L8=;
	b=OreYN/Fr0ff9tDeefJ+PTcyEXHnzSKLJMm7qNeRitL3sPqPKGv2zO65NkTpK+opa1hDV
	 ydkME0oF1f3ZM+XViLkG1lVJQLbnoZQxu9AQag77MGHOggTt3rIuX0HUfzS5x6C9cEKgb
	 vmCJW3tEyfK5rbUpO8kn10Yzp7l8f4rtpzvemKxq8qYFvZPRxamjny9Q2JfZiZ4ehmetN
	 bJGL/t18CSAlzp4U+dsgLCHpX2d3Dkne+0uWw18vAhpk4zSnIedvjslwZvLwVPOLtmCMX
	 xdTP/feU++luLRuQ0CZcHoFbYOj55ckMK+PJulG0KH9zmSrvjqN5HwwQeA1E8VK1fag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N03wdi6J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E449606A33D;
	Mon, 21 Dec 2026 17:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N03wdi6J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46EA51F000DE;
	Mon, 21 Dec 2026 17:20:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873604;
	bh=AgC884eTCqkSNeLAyADgW4xNUbQNV77iDbwmncqi7L8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N03wdi6J14i0FWMcUQ22APzgsB/qScPyF6ECIOYRR1RWwEYteaD1uPsHT7LrLsNbS
	 wh+b+DRf6NTIo/iwCH3VVIwpax8EOod63+rDLFW0GJUhDLZUPgaLka1CY9eWxf4dus
	 nX550rKpucM0HcjhTmEZg88Ricc7IJzyB4gDzVUPoCS3j4j2GCh4FD0FtBCcjc54mm
	 pCgha9V4McyO0mjenUqJWjnKPweoqk3l2Gksy1P1PYxQn4YEF4HMu7YbzGPHXKTx0r
	 eQr9BJVpXrAMgViqVVj7biY1vwP7vGrlem2Yy8gDOMPAlDeP32LU1M/WWuyuscUVHL
	 ZxQ6NDN0Vustg==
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
Subject: [PATCH AUTOSEL 7.3-6.6] net: dsa: qca8k: do not clear MASTER_EN after a failed page select
Date: Mon, 21 Dec 2026 11:52:15 -0500
Message-ID: <20261221171316.1184659-220-sashal@kernel.org>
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

[ Upstream commit 2fc23f832e30a7918ca3e97e03845ea2f863af45 ]

qca8k_mdio_write() and qca8k_mdio_read() take the common exit path when
selecting the page of QCA8K_MDIO_MASTER_CTRL fails. That path clears
MASTER_CTRL[31:16] with a raw write to phy 0x10, reg 0x1f, which only
addresses MASTER_CTRL while page 0 is selected. After a failed page
select that did not reach the switch, the previous page remains selected.
The write can then clear the upper half of an unrelated register at
page * 0x200 + 0x3c.

No MDIO master transaction has been started at that point, so there is
nothing to clean up. Unlock and return the error directly.

qca8k_set_page() also keeps the old cached page when the page write
fails. If the write did reach the switch, a later access to the cached
page skips the page select and reaches the wrong register. Invalidate
the cache on failure so that the next access selects the page again.

The Sashiko review of v1 identified the stray cleanup write. A userspace
model of the driver's functions reproduces both problems by injecting
page-select failures with and without a hardware page change; these cases
pass after this change.

The cleanup write comes from commit 759bafb8a322 ("net: dsa: qca8k: add
support for internal phy and internal mdio"), and the stale page cache
from commit ba5707ec58cf ("net: dsa: qca8k: handle qca8k_set_page
errors").

Signed-off-by: Yongzhao Chen <yongzhao.derek@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Link: https://patch.msgid.link/20261003172405.342-3-yongzhao.derek@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `2fc23f832e30` to the checked-out **Linux v7.3.6** tree. Both
defects are present. A failed MDIO page selection can direct a cleanup
write to an unrelated switch register, and the cached page can misdirect
a later access. The upstream diff needs a small adjustment for this
tree. I verified that the adjusted patch applies, builds for arm64 with
`W=1`, and passes six local mock-bus checks. [Verified v7.3.6
backport](/tmp/qca8k-v736-review.7X5Xy8yV/qca8k-v7.3.6.patch)

## Verification

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `git show` identified `net: dsa: qca8k` as the subsystem
and “do not clear” as the action. The intent is to skip MDIO master
cleanup when page selection fails before the transaction begins. |
| 1.2 Tags | The commit has four trailers. `Signed-off-by: Yongzhao Chen
<yongzhao.derek@gmail.com>`, `Reviewed-by: Andrew Lunn
<andrew@lunn.ch>`, `Link:
https://patch.msgid.link/20261003172405.342-3-yongzhao.derek@gmail.com`,
and `Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. The mailed
submission additionally carried `Assisted-by: LLM`. [Original submission
](https://patch.msgid.link/20261003172405.342-3-
yongzhao.derek@gmail.com) |
| 1.3 Body | The author describes two possible hardware outcomes after
the page write returns an error. If the switch retained its previous
page, the immediate cleanup can write to the wrong register. If the
switch changed pages, the old cache can make a later access skip a
necessary page selection. The body reports model tests and identifies
two historical commits. It gives no affected release or field incident.
|
| 1.4 Hidden fix | The cache defect is a second correctness fix beyond
the subject. Skipping the immediate cleanup alone leaves later accesses
exposed to a stale cache hit. |

### Phase 2 — Diff and control flow

| Step | Record: |
|---|---|
| 2.1 Inventory | `git show --numstat` reports **6 insertions and 2
deletions** in `drivers/net/dsa/qca/qca8k-8xxx.c`. The three modified
functions are `qca8k_set_page()`, `qca8k_mdio_write()`, and
`qca8k_mdio_read()`. |
| 2.2 Hunks | The first hunk invalidates `*cached_page` on a failed
selector write. In each MDIO function, one hunk redirects the page-
selection error to `unlock`, and a second places that label after the
cleanup write. Once page selection succeeds, the existing transaction
and cleanup paths still run. |
| 2.3 Mechanism | `QCA8K_MDIO_MASTER_CTRL` is `0x3c`.
`qca8k_split_addr()` maps its upper half to PHY `0x10`, register `0x1f`,
on page zero. The cleanup writes zero there without selecting a page. On
another page it instead addresses the upper half of `page * 0x200 +
0x3c`. This is switch-register corruption on an I/O error. [Address
split and write helper](/home/sasha/linux-
cve/drivers/net/dsa/qca/qca8k-8xxx.c:28) · [Register
definition](/home/sasha/linux-cve/drivers/net/dsa/qca/qca8k.h:76) |
| 2.4 Quality | The page field is ten bits, so no valid page equals
`0xffff`. The driver already initializes the cache to that value at
probe. Both changed branches run under the existing bus mutex, release
it once, and preserve the selector error in the low-level helper. [Page
cache](/home/sasha/linux-cve/drivers/net/dsa/qca/qca8k-8xxx.c:142) ·
[Probe initialization](/home/sasha/linux-
cve/drivers/net/dsa/qca/qca8k-8xxx.c:2096) |

### Phase 3 — Git history and dependencies

| Step | Record: |
|---|---|
| 3.1 Blame | Range-limited `git blame` and the historical diffs confirm
that `ba5707ec58cf` retained the previous cached page on error.
`759bafb8a322` changed cleanup to a raw write on the selected page.
Later, `a4165830ca23` narrowed that write to the upper half. Ancestry
checks place both original defects in the v5.14 development cycle and in
local `HEAD`. |
| 3.2 Introducing commits | The candidate has no `Fixes:` trailer. I
followed both SHAs named in its body. `git show` confirms the changes
above, and `git merge-base --is-ancestor` succeeds for both against
v7.3.6. |
| 3.3 File history | The path-limited local history includes lock
nesting, MDIO registration, and phylink changes. The upstream candidate
immediately follows `d11306ac2689`, which propagates MDIO errors and
changes the surrounding cleanup code. |
| 3.4 Author | The path-limited author search found Yongzhao Chen’s
three related qca8k commits upstream. Local `MAINTAINERS` lists
Christian Marangi for qca8k and Andrew Lunn and Vladimir Oltean for DSA.
Lunn reviewed this patch. [qca8k maintainership](/home/sasha/linux-
cve/MAINTAINERS:22337) · [DSA maintainership](/home/sasha/linux-
cve/MAINTAINERS:18963) |
| 3.5 Prerequisites | `d11306ac2689` is absent from local `HEAD`. It
explains the textual conflict. The standalone backport built and passed
the checks below using v7.3.6’s existing helpers. Patch 3,
`fe0811dd1a33`, changes management-Ethernet polling and is independent
of this fix. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig -c 2fc23f832e30` matched **v3
2/3** by patch ID. `-a` found v2 and v3. Reading the v1 thread confirmed
that Sashiko identified the stray cleanup while reviewing an earlier
patch. This candidate first appeared separately in v2. Lunn questioned
field impact during v2 review and requested `net-next` routing in the
absence of reports. He gave the v3 candidate his `Reviewed-by`. I found
no later revision or technical objection to v3 in the retrieved threads.
[v1 discussion](https://lore.kernel.org/netdev/20260928220858.1982-1-
yongzhao.derek@gmail.com/) · [v2 feedback](https://lore.kernel.org/netde
v/12875133-1659-4507-a007-c3cfa425ec76@lunn.ch/) · [v3 review](https://l
ore.kernel.org/netdev/6c5a59a0-a75e-4d0b-8231-9a126ed9fa9a@lunn.ch/) |
| 4.2 Recipients | `b4 dig -w` confirmed that Marangi, Lunn, Oltean,
Jakub Kicinski, other networking maintainers, `netdev`, and `linux-
kernel` received the patch. Lunn’s reply verifies his review
independently of the recipient list. |
| 4.3 Report and tests | Chen explicitly said he knew of no real MDIO
failure reports. His model exercised both possible page-selection
outcomes. He also reported normal connectivity checks on a QCA8337
board, but that board used the SoC MDIO bus and did not exercise the
internal-master failure path. The number of affected users is unknown.
[Author’s reply](https://lore.kernel.org/netdev/20260930212323.1031-1-
yongzhao.derek@gmail.com/) · [Test coverage](https://lore.kernel.org/net
dev/20261003172405.342-1-yongzhao.derek@gmail.com/) |
| 4.4 Series | The retrieved cover letter and commits identify three
changes in order: MDIO error propagation, this page-selection fix, and
management-Ethernet busy-wait handling. The local build and mock checks
isolate the middle fix. [Series cover letter](https://lore.kernel.org/ne
tdev/20261003172405.342-1-yongzhao.derek@gmail.com/) |
| 4.5 Stable discussion | I found no explicit stable nomination or
stable-specific rejection in the retrieved review. Direct archive
fetches failed, but `b4` retrieved the review threads. Separate stable-
archive queries returned HTTP 404 and the web search returned no hits.
**Unverified:** whether a separate stable-list discussion exists. |

### Phase 5 — Callers, callees, and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | Diff headers and local source confirm three existing
functions changed and no function added. |
| 5.2 Callers | `qca8k_set_page()` has five local callers: the two MDIO
master functions, `qca8k_read_mii()`, `qca8k_write_mii()`, and
`qca8k_regmap_update_bits_mii()`. The internal MDIO bus callbacks invoke
the master functions when management Ethernet is unavailable or fails.
The legacy callbacks delegate to the internal ones. [Register-access
callers](/home/sasha/linux-cve/drivers/net/dsa/qca/qca8k-8xxx.c:429) ·
[PHY callbacks and registration](/home/sasha/linux-
cve/drivers/net/dsa/qca/qca8k-8xxx.c:898) |
| 5.3 Callees | The selector calls `bus->write()`. After selection, the
master functions issue the command and poll for completion. The read
path then reads the low half. Both use `qca8k_mii_write_hi()` for
cleanup. On this checkout, the outer internal-read callback maps a
negative low-level result to `0xffff`. The backport preserves that
existing callback behavior. [Local MDIO
implementation](/home/sasha/linux-
cve/drivers/net/dsa/qca/qca8k-8xxx.c:816) |
| 5.4 Reachability | On a DSA port with a PHY on this bus, a Clause 22
MII register ioctl passes through the DSA and phylink handlers to
`mdiobus_read()` or `mdiobus_write()`, then to the registered driver
callback. The ioctl route requires `CAP_NET_ADMIN` in the relevant user
namespace. I found no evidence that an unprivileged user can force the
underlying bus error. [DSA ioctl](/home/sasha/linux-
cve/net/dsa/user.c:579) · [Phylink dispatch](/home/sasha/linux-
cve/drivers/net/phy/phylink.c:3541) · [Permission
checks](/home/sasha/linux-cve/net/core/dev_ioctl.c:757) |
| 5.5 Sibling paths | The three ordinary MII register helpers already
jump directly to unlock on a selector error. All three benefit from
invalidating the shared page cache. A source search found the raw high-
half zero cleanup at the two master paths identified by the candidate. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Tree and defects | `git describe --exact-match HEAD` returned
`v7.3.6`, commit `1a0388846138`. The Makefile independently gives
`7.3.6`. Direct inspection confirmed the stale-cache return and both
jumps to raw cleanup. [Selector error](/home/sasha/linux-
cve/drivers/net/dsa/qca/qca8k-8xxx.c:151) · [Write
path](/home/sasha/linux-cve/drivers/net/dsa/qca/qca8k-8xxx.c:835) ·
[Read path](/home/sasha/linux-cve/drivers/net/dsa/qca/qca8k-8xxx.c:872)
|
| 6.2 Backport adjustment | `git apply --check` rejected the upstream
diff at the write path. The local version uses a `void` write helper and
has one fewer branch to cleanup. I redirected both selector failures to
unlock, invalidated the cache, and removed the write path’s now-unused
`exit` label. The result is **+6/−3**. It passed `git apply --check
--whitespace=error` and built as `qca8k.o` with `ARCH=arm64`,
`CONFIG_NET_DSA_QCA8K=m`, and `W=1` in an isolated source and build
directory. [Adjusted
patch](/tmp/qca8k-v736-review.7X5Xy8yV/qca8k-v7.3.6.patch) |
| 6.3 Equivalent fixes | The path-limited history search found the
earlier cache relocation and master cleanup changes. Reading `HEAD`
confirmed neither corrects these failure paths. The tracked checkout was
clean after verification. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT, driver-specific.** Kconfig and the
device match table identify the QCA8327, QCA8328, QCA8334, and QCA8337
switch driver. The affected code controls switch register and PHY
access. [Driver configuration](/home/sasha/linux-
cve/drivers/net/dsa/qca/Kconfig:11) · [Device table](/home/sasha/linux-
cve/drivers/net/dsa/qca/qca8k-8xxx.c:2214) |
| 7.2 Activity | The latest 20 path-limited commits under
`drivers/net/dsa/qca` include LED, fixed-link, phylink, locking, and
bridge changes. The introducing-commit ancestry establishes that this
particular defect predates those changes. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | QCA8K users whose switch registers are accessed over
paged MDIO are exposed to the stale cache. The immediate stray cleanup
specifically affects the internal PHY master’s MDIO path. |
| 8.2 Trigger | The driver must need a page change and the selector
write must return an error. The subsequent effect depends on whether the
switch accepted that write. The code and reported model tests establish
the mechanism. Its frequency on deployed hardware is unverified. |
| 8.3 Severity | **HIGH for switch-register integrity.** An operation
that already returned an error can also overwrite an unrelated register,
or leave later accesses targeting the wrong page. The evidence
establishes the register-level failure. A particular outage, kernel
crash, or security impact remains unverified. |
| 8.4 Benefit and risk | The benefit is preventing a second, unintended
hardware operation during error handling. Regression risk is **low**. I
compiled the adapted functions against a mock bus and ran six cases
covering read and write, each with selector failure, busy timeout, and
success. All passed. The checks verified unlock and error return, no
transaction or cleanup after selector failure, reselection of the
formerly cached page, and retained cleanup after a transaction starts. |

### Phase 9 — Synthesis and stable criteria

**9.1 Record:** The strongest evidence for inclusion is the pair of
demonstrable register-addressing errors in local code, the narrow
correction, and the standalone build and test results. The strongest
evidence against inclusion is the absence of a known field incident, the
reviewer’s explicit concern about real-world impact, and the lack of
hardware fault-path coverage. The decision rests on the verified wrong-
register operation. It does not require assuming a particular outage or
trigger frequency.

**9.2 Record:** I checked the six requested criteria against the local
stable rules. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Correct and tested | PASS | Control-flow inspection, author’s fault
model, local arm64 build, and six passing mock-bus cases. |
| Real bug affecting users of the driver | PASS | The registered access
paths can use the wrong hardware register after a selector error. Field
incidence is unknown. |
| Important issue | PASS | Unintended modification of switch-register
state and misdirection of subsequent accesses. |
| Small and contained | PASS | Three internal functions in one file. The
adjusted diff is 49 lines including context. |
| No new feature or API | PASS | The changes are confined to error
branches and the existing cache field. |
| Applies to this tree | PASS | The linked v7.3.6 adjustment applies
cleanly and builds independently of the surrounding series. |

**9.3 Record:** No exception category is needed. This is a driver
correctness fix.

**9.4 Record:** Use the verified standalone backport for v7.3.6. It
fixes both failure modes while preserving cleanup whenever the local
driver has attempted a transaction.

**YES**

 drivers/net/dsa/qca/qca8k-8xxx.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/dsa/qca/qca8k-8xxx.c b/drivers/net/dsa/qca/qca8k-8xxx.c
index 27c0f527bed90..c3170db8e662f 100644
--- a/drivers/net/dsa/qca/qca8k-8xxx.c
+++ b/drivers/net/dsa/qca/qca8k-8xxx.c
@@ -153,6 +153,8 @@ qca8k_set_page(struct qca8k_priv *priv, u16 page)
 
 	ret = bus->write(bus, 0x18, 0, page);
 	if (ret < 0) {
+		/* The switch may or may not have switched pages. */
+		*cached_page = 0xffff;
 		dev_err_ratelimited(&bus->dev,
 				    "failed to set qca8k page\n");
 		return ret;
@@ -839,7 +841,7 @@ qca8k_mdio_write(struct qca8k_priv *priv, int phy, int regnum, u16 data)
 
 	ret = qca8k_set_page(priv, page);
 	if (ret)
-		goto exit;
+		goto unlock;
 
 	ret = qca8k_mii_write32(bus, 0x10 | r2, r1, val);
 	if (ret < 0)
@@ -854,6 +856,7 @@ qca8k_mdio_write(struct qca8k_priv *priv, int phy, int regnum, u16 data)
 	if (!ret)
 		ret = ret1;
 
+unlock:
 	mutex_unlock(&bus->mdio_lock);
 
 	return ret;
@@ -880,7 +883,7 @@ qca8k_mdio_read(struct qca8k_priv *priv, int phy, int regnum)
 
 	ret = qca8k_set_page(priv, page);
 	if (ret)
-		goto exit;
+		goto unlock;
 
 	ret = qca8k_mii_write_hi(bus, 0x10 | r2, r1 + 1, val);
 	if (ret < 0)
@@ -899,6 +902,7 @@ qca8k_mdio_read(struct qca8k_priv *priv, int phy, int regnum)
 	if (!ret)
 		ret = ret1;
 
+unlock:
 	mutex_unlock(&bus->mdio_lock);
 
 	if (ret >= 0)
-- 
2.53.0

