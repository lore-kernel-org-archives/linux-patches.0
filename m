Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873922;
	b=LjOHqr+u+E127BFq8AV9aoUlPEe7O6lLIHFgEGdboLBgq1iF7dczQqKlbhj7HrJqy2t1
	 GB+7PWC9yQjYzeB0AucBkz6c9hdZKArKXtgh//Dbx1L+I45tIokEzc37+LtwzeaB7uC4/
	 QzmU5AXJFfHRHlPRGSSGTIqZuFZeUeR1IDYYs9MoiTEk3pcgU63Z7XVQ/rSlvXYBS7gWG
	 y4zGgTwkycu1gJ1zgb23tQSJNOZKpZdBHT4omTCHMBrjhzC0a5Z8RNK0Tc7+HHVDWVYXQ
	 6cpCfIZUHCKwlna/0P9Qim2XyodlvQG/sNEVYkE8c8uyaQP1JgDDAZ39wBb+sAGx1RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873922;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=NuFCZ/xMe47HhdojvAArDwfBUuNgGbTtLD76+8gwjSE=;
	b=EXM40FZ2x4G/OzGmQ/XTYRY9KS3fnKh3vnA9pruNXIXuY16bHDu/d6G4FiCME5aR5qI0
	 ebWoilSAqqE2rWCF8Hxcwm0fFadJCkhouhOZpec5oYfukvyouVjbi8LeGf/6R4/gEHKiU
	 51mN4HjkKygP3Y8Lxj4ZohkJa48epaF5316jIww6gsc5edArvU4K/Eshm4MLD1TIB3n22
	 JVg0VllxMMLWHqkL0tL4wbsK8Ie3WyXBavoRNFdSqb7yhTt0ZpSEI/R9ftndEeU+yDABs
	 dGJ5PfC0PknyCiVg5fj3THd+2eGMC/IQRIMAOXILHdWffvkkh8iqpU8XniOpwytJtYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKGBLjOs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A0FB60895CD;
	Mon, 21 Dec 2026 17:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKGBLjOs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A873C1F000E4;
	Mon, 21 Dec 2026 17:25:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873922;
	bh=NuFCZ/xMe47HhdojvAArDwfBUuNgGbTtLD76+8gwjSE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IKGBLjOsFKZqjAm3o1u6AMd20gxLKm1qRjKk9COJv7lBjCGFeesQ+JhiElDA43DjT
	 RT1bdCTHwg8aCVhBpv6p0OZpE6bBnnTmzJ9KeTiH5yTWEqhKM5LMLxDZMbjeZvAUEB
	 glsu9+Jc/IAQGVj7/VvoNguYl0GadDQNK8mRUD5cDKUHhM/lZHpVSANbpMRC/7hLR1
	 WRb+fGiNPGTHt6X1maYrUTc3p1IZuRe+D1gNlfk/O12NGXRDXLGqic+ELwQVBcK/K1
	 5SNDLJ1wmMsqFxAMZVlgxEFPaqbUfDbyZv3dgiW5Kj1k074/neb8EiWum+TKObTp1P
	 sAtT1PxWOvOBA==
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
Subject: [PATCH AUTOSEL 7.3-6.1] net: dsa: qca8k: fail mgmt Ethernet MDIO access on busy wait errors
Date: Mon, 21 Dec 2026 11:55:05 -0500
Message-ID: <20261221171316.1184659-390-sashal@kernel.org>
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

[ Upstream commit fe0811dd1a33f4b50d7107220334a1eb783bbe6b ]

qca8k_phy_eth_command() polls MASTER_CTRL over management Ethernet until
BUSY clears, but only bails out when the poll timed out and the last
poll request also failed. If every request succeeds while BUSY stays
set, the -ETIMEDOUT is dropped. A read then returns MASTER_CTRL data
from a transaction that has not completed, and
qca8k_internal_mdio_read() does not fall back to the MDIO bus.

A failed poll request does not stop the loop either.
qca8k_phy_eth_busy_wait() leaves the value unchanged on failure, so the
BUSY test then uses the previous value, or an uninitialized one if the
first request fails.

Stop polling when a request fails and return the poll error or timeout.
The poll-error path also leaked read_skb, which is only consumed when the
read request is sent; free it on this path.

The Sashiko review of v1 identified the dropped timeout. A userspace
model of the driver's functions reproduces it and the poll-error path
with scripted BUSY responses and failed poll requests; these cases pass
after this change.

The polling loop comes from commit 2cd548566384 ("net: dsa: qca8k: add
support for phy read/write with mgmt Ethernet").

Signed-off-by: Yongzhao Chen <yongzhao.derek@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Link: https://patch.msgid.link/20261003172405.342-4-yongzhao.derek@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `fe0811dd1a33f` to the checked-out **Linux v7.3.6** tree. Its
QCA8K driver can return a PHY register value after the transaction timed
out, suppressing the existing MDIO fallback. A separate error exit leaks
the preallocated read packet. The patch fixes both defects, applies
without edits, and builds for arm64 with `W=1`. The affected path has
reported model-test coverage. Hardware failure frequency remains
unverified.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `net: dsa: qca8k`. Action `fail`. The intent
is to fail a management-Ethernet PHY access when polling fails or the
switch stays busy. |
| 1.2 Tags | `Signed-off-by: Yongzhao Chen <yongzhao.derek@gmail.com>` ·
`Reviewed-by: Andrew Lunn <andrew@lunn.ch>` · `Link:` to the [v3 submiss
ion](https://patch.msgid.link/20261003172405.342-4-
yongzhao.derek@gmail.com) · `Signed-off-by: Jakub Kicinski
<kuba@kernel.org>`. These are the complete committed trailers. |
| 1.3 Body | The author identifies three defects. A successful poll
request can report BUSY until the deadline, a failed request leaves its
output untouched, and the poll-error exit loses `read_skb`. The message
reports userspace model tests and identifies the introducing commit. It
gives no affected release number, crash trace, or field report. |
| 1.4 Hidden fix | The subject describes error propagation. The
additional memory-leak fix is explicit in the body and independently
visible in the packet ownership paths. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in `qca8k_phy_eth_command()`, one file, **5
insertions and 2 deletions**. [Local driver](/home/sasha/linux-
cve/drivers/net/dsa/qca/qca8k-8xxx.c:725) |
| 2.2 Before and after | Previously, successful polls that kept
returning BUSY produced `ret = -ETIMEDOUT` and `ret1 = 0`. The `ret < 0
&& ret1 < 0` check fell through. On a read, the subsequent register
fetch could overwrite the timeout and return its low 16 bits. The patch
preserves the timeout. A negative helper result now stops the poll
immediately and becomes the returned error. |
| 2.3 Mechanism | `qca8k_phy_eth_busy_wait()` writes `*val` only on
success. The new short-circuit condition checks `ret1 < 0` before
inspecting `val`, covering both an uninitialized first sample and a
stale later sample. The helper transmits an `skb_copy()` of `read_skb`.
The original still belongs to the caller on poll failure, so the new
`kfree_skb()` balances its allocation. [Poll helper](/home/sasha/linux-
cve/drivers/net/dsa/qca/qca8k-8xxx.c:587) |
| 2.4 Quality and risk | A successful poll with BUSY clear takes the
existing completion path. Both failure cases go through the existing
controller-clear and mutex-release path. The new free occurs before the
original packet can be transmitted. Regression risk is low. [Cleanup
path](/home/sasha/linux-cve/drivers/net/dsa/qca/qca8k-8xxx.c:735) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | All nine lines around the original poll and error check
trace to `2cd548566384`, in the former `drivers/net/dsa/qca8k.c`.
Ancestry checks place its first mainline release in **v5.18**. It is an
ancestor of local `HEAD`. |
| 3.2 Origin | There is no `Fixes:` trailer. I followed the SHA in the
body. Its diff introduced management-Ethernet PHY access with this exact
poll condition and error exit. Later locking fixes `526c8ee04bdb` and
`078e0d596f7b` left those lines intact. |
| 3.3 Related history | This was patch 3 of 3. `d11306ac2689` addresses
lower-level MDIO error propagation. `2fc23f832e30` addresses controller
cleanup after failed page selection. Their diffs touch different
functions. |
| 3.4 Author and reviewers | The author search found Yongzhao Chen’s
three related QCA driver commits. `MAINTAINERS` lists Christian Marangi
for QCA8K and reviewer Andrew Lunn for DSA and the Ethernet PHY library.
[QCA8K entry](/home/sasha/linux-cve/MAINTAINERS:22337) · [DSA
entry](/home/sasha/linux-cve/MAINTAINERS:18962) |
| 3.5 Prerequisites | Neither sibling commit is an ancestor of local
`HEAD`. The candidate uses the existing poll macro, packet, cleanup
label, and fallback. Applying and building it alone verified that
neither sibling is a prerequisite. |

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the exact patch ID to
**v3 3/3**. The fix first appeared in v2 following Sashiko’s review of
v1. The added and removed code is identical in v2 and v3. On v2 patch 1,
Andrew Lunn asked whether anyone had reported actual MDIO errors and
requested `net-next` if none were known. Chen confirmed he knew of none.
Lunn subsequently reviewed v3 patch 3. This is a reason to temper the
urgency estimate. [Review request](https://lore.kernel.org/netdev/128751
33-1659-4507-a007-c3cfa425ec76@lunn.ch/) · [Author’s reply](https://lore
.kernel.org/netdev/20260930212323.1031-1-yongzhao.derek@gmail.com/) ·
[Patch 3 review](https://lore.kernel.org/netdev/acbcea38-30e5-4aba-908a-
7ff986bc4da0@lunn.ch/) |
| 4.2 Recipients | `b4 dig -w` confirmed that Christian Marangi, Andrew
Lunn, Vladimir Oltean, Jakub Kicinski, other networking maintainers,
`netdev`, and `linux-kernel` received the patch. Lunn supplied the
committed review. |
| 4.3 Report and testing | Sashiko identified the dropped timeout by
code review. The author reports seven remaining failing model cases
after patch 2 and zero after patch 3. The reported router connectivity
test used PHYs on the SoC MDIO bus and lacked CPU port 0, so it did not
exercise the affected path. No affected-user count was established.
[Original finding](https://lore.kernel.org/netdev/179054715863.3145.1017
9961093285192493@kernel.org/) · [Test report](https://lore.kernel.org/ne
tdev/20261003172405.342-1-yongzhao.derek@gmail.com/) |
| 4.4 Series | The v3 cover letter and all three diffs confirm the split
described in Phase 3. Patch 3 independently restores the Ethernet-to-
MDIO fallback decision. [Series cover letter](https://lore.kernel.org/ne
tdev/20261003172405.342-1-yongzhao.derek@gmail.com/) |
| 4.5 Stable discussion | Stable-archive searches by subject phrase and
SHA found no candidate-specific discussion. Searching the helper name
found an older `skb_copy()` allocation check. The retrieved reviews
contained no explicit stable nomination or patch-3 NAK. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Modified function | `qca8k_phy_eth_command()` is the sole modified
function. |
| 5.2 Callers | Its two direct callers are `qca8k_internal_mdio_read()`
and `qca8k_internal_mdio_write()`. The driver registers them as internal
MII bus callbacks, directly or through legacy port-mapping wrappers.
These operations take mutexes and wait for completions in sleepable
context. [Callbacks and registration](/home/sasha/linux-
cve/drivers/net/dsa/qca/qca8k-8xxx.c:898) |
| 5.3 Callees | The key operations are `read_poll_timeout()`,
`qca8k_phy_eth_busy_wait()`, `skb_copy()`, `dev_queue_xmit()`, and
`wait_for_completion_timeout()`. The poll macro returns zero when its
condition becomes true, including when a helper error satisfies the new
condition. This is why assigning `ret = ret1` is necessary. [Poll
implementation](/home/sasha/linux-cve/include/linux/iopoll.h:34) |
| 5.4 Reachability | QCA8337 link-status processing calls
`genphy_read_status()`, which reads PHY registers through the registered
bus. A second verified path is a DSA port’s `SIOCGMIIREG` request
through phylink and `mdiobus_read()`. That ioctl requires
`CAP_NET_ADMIN` in the network namespace. [QCA8337 status
reader](/home/sasha/linux-cve/drivers/net/phy/qcom/qca83xx.c:95) ·
[Phylink ioctl](/home/sasha/linux-cve/drivers/net/phy/phylink.c:3541) ·
[Permission check](/home/sasha/linux-cve/net/core/dev_ioctl.c:756) |
| 5.5 Similar pattern | The local direct-MDIO sibling
`qca8k_mdio_busy_wait()` also checks BUSY separately from the accessor
result. Its accessor clears the output on error. Series patch 1
addresses that distinct defect. If the fallback read itself fails, this
checkout’s wrapper can still return `0xffff`. Patch 3 repairs the
decision to attempt fallback. [Sibling poll](/home/sasha/linux-
cve/drivers/net/dsa/qca/qca8k-8xxx.c:794) · [Local
fallback](/home/sasha/linux-cve/drivers/net/dsa/qca/qca8k-8xxx.c:912) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The Makefile agrees. The original condition and leak are
present at lines 725–733. [Local source](/home/sasha/linux-
cve/drivers/net/dsa/qca/qca8k-8xxx.c:725) |
| 6.2 Application | `git apply --check --index --verbose` succeeded with
a five-line offset. I applied only this candidate to a temporary copy of
`HEAD` and built both `qca8k-8xxx.o` and the composite `qca8k.o` for
arm64 with `W=1`. Both succeeded. |
| 6.3 Other fixes | Local commit `87355b7c3da9` makes the poll helper
return `-ENOMEM` when `skb_copy()` fails. The caller still mishandles
that result. Local history and direct inspection found no equivalent
repair. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL**, specific to the Qualcomm Atheros
QCA8K DSA switch driver. It affects PHY management on qualifying switch
configurations. |
| 7.2 Activity | The last 20 local QCA directory commits include LED,
fixed-link, and phylink work. The driver is maintained, while blame
dates this particular error check to 2022. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | The affected configuration requires
`CONFIG_NET_DSA_QCA8K`, internal PHY access, and an operational
management-Ethernet conduit on CPU port 0. The in-tree RB3011 device
tree provides a concrete QCA8337 topology with CPU port 0 and internal
user ports. [Conduit selection](/home/sasha/linux-
cve/drivers/net/dsa/qca/qca8k-8xxx.c:1763) · [RB3011 device
tree](/home/sasha/linux-cve/arch/arm/boot/dts/qcom/qcom-
ipq8064-rb3011.dts:66) |
| 8.2 Trigger | The initial command must be acknowledged. The failure
then requires either BUSY to persist through the deadline or an
individual poll request to fail. Kernel link management can reach the
path during ordinary operation. The verified userspace register ioctl is
privileged. Field frequency and deliberate unprivileged triggering are
unverified. |
| 8.3 Severity | **MEDIUM.** The driver can present unconfirmed data as
a successful PHY read, including to link-status processing. The old
combined-error exit also loses one allocated skb each time it is taken.
The evidence establishes a correctness and resource-ownership defect. It
does not establish a crash, outage, or security impact. |
| 8.4 Trade-off | **Moderate benefit, low regression risk.** The
affected population is narrow, but the failure silently defeats an
existing recovery mechanism. The fix restores that mechanism and
releases the retained packet with seven changed lines. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the verified local
defect, a normal PHY-status consumer, the packet ownership error,
reported model coverage, maintainer review, and a clean standalone
application and build. The counterweight is the absence of a known field
report and direct hardware testing of this path. The direct-MDIO
fallback also has its own error-handling limitations. None prevents this
patch from correcting the Ethernet path.

**9.2 Record:** Assessment against the [local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:10).

| Criterion | Result | Basis |
|---|---|---|
| Obviously correct and tested | PASS | Poll semantics and packet
ownership checked, model tests reported, local arm64 build passed. |
| Fixes a real user-reachable bug | PASS | A timed-out PHY read can
return apparent success to an actual register consumer. |
| Important issue | PASS | Silent incorrect PHY data, suppressed
recovery, and a repeatable error-path resource leak meet the rules’
correctness threshold. Severity is medium. |
| Small and contained | PASS | One function, one file, +5/−2. |
| No new feature or API | PASS | Only the existing poll decision and
error cleanup change. |
| Applies to this checkout | PASS | Clean application and successful
build against `v7.3.6`. |

**9.3 Record:** No exception category is needed. This is a driver bug
fix.

**9.4 Record:** The verified read and ownership defects justify
backporting this commit independently to the checked-out tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the candidate by exact subject in path-limited Git
history. Read its full message and checked all committed trailers
against the supplied text. |
| 2 | Used `git show --numstat` and inspected the full hunk, local
helper, poll macro, completion, transmit, and cleanup paths. Confirmed
+5/−2, the lost timeout, output validity, and skb ownership. |
| 3 | Ran line-limited `git blame`, inspected `2cd548566384` and both
sibling diffs, searched path-limited file and author histories, and
checked `MAINTAINERS`. `git merge-base --is-ancestor` confirmed the
origin is absent from v5.17 and present in v5.18-rc1, v5.18, and local
`HEAD`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the archived v1
finding, v2 review and author reply, and v3 thread. Compared v2/v3 code
and searched the stable archive. The web viewer could not open the links
and an initial archive query returned HTTP 403. Direct lore retrieval
and `b4` supplied the messages and search results. |
| 5 | Semcode was unavailable. Traced callers, callbacks, phylink,
phylib, ioctl permissions, packet consumption, and the sibling poll
using local source searches and function bodies. |
| 6 | Checked `git describe`, the Makefile, local file history,
ancestry, and `git apply --check`. Built the patched arm64 objects with
QCA8K enabled. Initial scratch-build attempts lacked support files in
the temporary source export. Supplying those files resolved the errors.
The checkout’s driver file remained clean. |
| 7 | Read the QCA8K and DSA maintainer entries, Kconfig, and the last
20 local QCA directory commits. |
| 8 | Checked CPU-port gating, internal-bus selection, the RB3011
topology, QCA8337 link-status reads, and the local fallback return
contract. These support the population and medium-severity assessment. |
| 9 | Compared the findings with the checked-out stable rules.
**Unverified:** hardware fault behavior on this exact path, field
incidence, and an unprivileged trigger. I did not independently rerun
the author’s model. |

**YES**

 drivers/net/dsa/qca/qca8k-8xxx.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/dsa/qca/qca8k-8xxx.c b/drivers/net/dsa/qca/qca8k-8xxx.c
index 43cc0396c0066..27c0f527bed90 100644
--- a/drivers/net/dsa/qca/qca8k-8xxx.c
+++ b/drivers/net/dsa/qca/qca8k-8xxx.c
@@ -726,12 +726,15 @@ qca8k_phy_eth_command(struct qca8k_priv *priv, bool read, int phy,
 	}
 
 	ret = read_poll_timeout(qca8k_phy_eth_busy_wait, ret1,
-				!(val & QCA8K_MDIO_MASTER_BUSY), 0,
+				ret1 < 0 || !(val & QCA8K_MDIO_MASTER_BUSY), 0,
 				QCA8K_BUSY_WAIT_TIMEOUT * USEC_PER_MSEC, false,
 				mgmt_eth_data, read_skb, &val);
 
-	if (ret < 0 && ret1 < 0) {
+	if (ret1 < 0)
 		ret = ret1;
+
+	if (ret < 0) {
+		kfree_skb(read_skb);
 		goto exit;
 	}
 
-- 
2.53.0

