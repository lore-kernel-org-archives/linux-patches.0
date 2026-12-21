Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873279;
	b=yhxlaQHEWiMowXU50HLBTBLESKysBBhPMybYYot+ouj4qFfNByAC/ANUDaqSTwE7KuMZ
	 AY0QILYCO1nz+o55QxAYu8xcpQo6C5GgS04eoUvHO0pUslVARCmJZSeqvot2DJfglBR6S
	 G8kck6EeQ9m0Mu2hDvrEtD+WD1CI+M/4OOUnH9bjEcg28SbBtqoq5FySFiFLH3Fm3FRby
	 eFOYSOIa7tPKRNfd+sqw8KtZ586oJHjVcuIOXQxFvsw8WJ24+t7Ievf14WQ4g1tOs+S+A
	 PNB66w8HEJ89dgvZKc2i9q35cHwK0XaUavGZyeB4CSW6OpOeuK/zR9cHA6r/FTDVgaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873279;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=a/1eUeAZ+oz8y2mrh2y24jojGJJ4b+aFsY+2MzKj58M=;
	b=RRZvmvIUP+y5AwaPjNZi+TFtlG1bl+qcvMFO4bnu7vNxmy3xaq2rlZiW55In/ZUne8Ih
	 +f5ZeirD8yRL2XNgIH/b8g1n63pLv7zcDLZz16tyzELgts/jYNhqkIQWzIG6TSVFKJSeI
	 WrlbiL6F6QELt6h0ca5GFLWPrx5bYniTwkMTmgwPF+Afe5+t5qx0msCOw4UqwUzD7GSJ7
	 yuGvE4IJ1BKtDrrXJ9jpP3mr6vfAb2LsD4kWEaQ7VV31liv7jWQkz8Qjvf8DVJkfwTLha
	 WSmrmf3774mfNPtx0KldMkJnSpQbOtCR17mkQ3z2xBOinDVsX+CFR2AjpyZpFGht05Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=agXgJdgY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB8F1606A6BA;
	Mon, 21 Dec 2026 17:14:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=agXgJdgY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9297E1F000E8;
	Mon, 21 Dec 2026 17:14:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873279;
	bh=a/1eUeAZ+oz8y2mrh2y24jojGJJ4b+aFsY+2MzKj58M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=agXgJdgYlhmJHG9yxA4vT88ovEzemZMH9tLp3wrRKMbwlWyXTdba/pRGXS3CiHzq3
	 nlOl8/H+0DJJvnmEMoywNrVlbrm5p2bBBzW6+uirCPCUAepl4lY9DpH2K0Wq3ERa64
	 L2pcMaA2OB/UmkZWozVlchZO+Snt4/FoaQpoOUY+ShxTiYhiKg+a+wyiOq1AUQDkCK
	 vVKX37O7IbFW8Q4vzrkPjDEck+orCC3PX69k/Uf3gfTN+J0BElmK7eU1ZAWyqpYiSO
	 P5MDjsl5BPX4o6/OxDrP4EfFOeWANP0IW+aIyYHzC58HlOoQzuiAdZaJD8R8sg9onz
	 927ZgzalmWDyQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Prasad Koya <prasad@arista.com>,
	Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] macvlan: fix allmulti reference counting in passthru mode
Date: Mon, 21 Dec 2026 11:49:19 -0500
Message-ID: <20261221171316.1184659-44-sashal@kernel.org>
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

From: Prasad Koya <prasad@arista.com>

[ Upstream commit d8a4f4c59da52b7c31ae337243b8473a19a3f819 ]

Enabling allmulticast on a down passthru macvlan, bringing it up,
then toggling allmulticast off and on can underflow the lower device's
allmulti reference count.

macvlan_change_rx_flags() only propagates IFF_ALLMULTI changes while
the macvlan is up. However, the passthru path in macvlan_open() skips
taking an allmulti reference when IFF_ALLMULTI is already set.
Clearing allmulticast after opening the device therefore decrements
a reference that was never taken. With no other allmulti users, the
unsigned counter wraps from zero to UINT_MAX. The next increment
fails with -EOVERFLOW and reports "allmulti touches roof".

The issue was observed during development testing with 5.10 and 6.12
kernels. It was reproduced on Linux 6.12.68 by enabling allmulticast
on a down passthru macvlan, bringing it up, and toggling allmulticast
off and on. This triggered the “allmulti touches roof” warning.

Signed-off-by: Prasad Koya <prasad@arista.com>
Signed-off-by: Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `d8a4f4c59da52` to the checked-out Linux v7.3.6 tree.** A
passthru macvlan can release an allmulti reference it never acquired.
That can leave the lower device’s multicast receive-mode count at
`UINT_MAX`, where the next increment fails. The ten-line fix restores
balanced accounting, applies to an exact source match, and passed a
targeted build and callback tests. [Local macvlan
code](/home/sasha/linux-cve/drivers/net/macvlan.c:634) · [Upstream
commit](https://git.kernel.org/netdev/net/c/d8a4f4c59da5)

### Phase 1 — Commit message

| Step | Record |
|---|---|
| 1.1 | **Record:** Subsystem `macvlan`, verb `fix`. The stated intent
is to balance the lower device’s allmulti reference across passthru open
and stop. |
| 1.2 | **Record:** The complete commit trailers are `Signed-off-by:
Prasad Koya <prasad@arista.com>` and `Signed-off-by: Dave Miller
<davem@davem-thinkpadp1gen8.ibmlond.csb>`. The mailing-list follow-up
supplies additional history below. |
| 1.3 | **Record:** The author observed the issue during development
testing on 5.10 and 6.12 and specifically reproduced the `allmulti
touches roof` warning on 6.12.68. The stated cause is the combination of
an open path that skips acquisition and a live flag-change path that
performs the release. [Author’s testing
report](https://lists.openwall.net/netdev/2026/10/27/71) |
| 1.4 | **Record:** This is an explicit reference-accounting fix. The
reference controls multicast reception on the lower network device. |

### Phase 2 — Diff analysis

| Step | Record |
|---|---|
| 2.1 | **Record:** One file, `drivers/net/macvlan.c`, with 10 additions
and zero deletions. Eight lines change `macvlan_open()` and two change
`macvlan_stop()`. |
| 2.2 | **Record:** **Open** formerly jumped to `hash_add` after
optional promiscuity setup. The patch first acquires an allmulti
reference if `IFF_ALLMULTI` is set. If acquisition fails, it undoes any
promiscuity reference taken by this open and returns the error before
hash insertion. **Stop** formerly jumped past the allmulti release. It
now drops the reference if `IFF_ALLMULTI` is still set.
[Patch](https://git.kernel.org/netdev/net/c/d8a4f4c59da5) |
| 2.3 | **Record:** `macvlan_change_rx_flags()` propagates allmulti
changes only while the upper device is up. On the unpatched tree, a
later decrement can therefore take the lower count from zero to
`UINT_MAX`. If another consumer holds the only reference, that same
decrement takes its count from one to zero and clears the lower device’s
`IFF_ALLMULTI`. Both outcomes follow from the local counter
implementation. [Flag callback](/home/sasha/linux-
cve/drivers/net/macvlan.c:795) · [Counter and flag
updates](/home/sasha/linux-cve/net/core/dev.c:9791) |
| 2.4 | **Record:** The open, live-change, and stop paths agree on
ownership after the patch. The rollback condition matches the earlier
acquisition condition, including `MACVLAN_FLAG_NOPROMISC`. The diff adds
no lock, allocation, or public interface. |

### Phase 3 — Git history

| Step | Record |
|---|---|
| 3.1 | **Record:** Blame traces the passthru jumps to `eb06acdc8558`,
first released in v2.6.38. The change responsible for the reported down-
then-open behavior is `bbeb0eadcf9f`, which restricted flag propagation
to interfaces that are up. It first appeared in mainline v3.15. Both
commits are ancestors of local `HEAD`. |
| 3.2 | **Record:** The committed message has no `Fixes:` trailer. In
reply to Simon Horman, Koya identified `bbeb0eadcf9f`. Its diff confirms
that it added the `IFF_UP` guard. A later fix, `c3891fa2543c`, corrected
rollback in the ordinary open path, which the passthru jump bypasses.
[Author’s follow-up](https://lists.openwall.net/netdev/2026/10/30/336) |
| 3.3 | **Record:** The closest recent local change is `62f5a53cc643`,
which guards promiscuity adjustments in `macvlan_changelink()` while the
interface is down. It addresses a different counter and leaves both
allmulti lifecycle paths exposed. |
| 3.4 | **Record:** The author-scoped networking-driver history also
found Koya’s `9ac3fc2f42e5`, an `igc` fix. The local networking-driver
maintainer entry lists Dave Miller and the other netdev maintainers.
Koya is the reporting developer and patch author. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:18896) |
| 3.5 | **Record:** The candidate uses helpers and flags already used in
this file. The file history, matching preimage, and successful build
establish that it can stand alone here. |

### Phase 4 — Mailing-list research

| Step | Record |
|---|---|
| 4.1 | **Record:** `b4 dig` matched the exact patch ID. Its revision
search found one submission, v1. The bot asked how the bug was found,
and Horman asked for the introducing commit. Koya answered both. The
retrieved six-message thread contains no technical objection or request
to change the code. [Original thread](https://lore.kernel.org/netdev/202
61027024635.366900-1-prasad@arista.com/) |
| 4.2 | **Record:** `b4 dig -w` identified netdev, linux-kernel, stable,
and all five listed networking-driver maintainers: Andrew Lunn, David
Miller, Eric Dumazet, Jakub Kicinski, and Paolo Abeni. Horman’s reply
addressed the missing trailer. The commit carries no formal `Reviewed-
by` or `Tested-by`. [Original submission and
recipients](https://lists.openwall.net/netdev/2026/10/27/58) |
| 4.3 | **Record:** The original submission includes the author’s link-
configuration test. His follow-up identifies the kernel on which he
observed the warning. The search found one reporting developer.
Production incidence and the number of affected deployments are
unverified. [Testing
report](https://lists.openwall.net/netdev/2026/10/27/71) |
| 4.4 | **Record:** The patch was submitted individually as `[PATCH
net]`. The revision and author searches found no companion patch needed
for this change. |
| 4.5 | **Record:** The stable-list subject search returned the same six
messages. Stable was copied on the original email. No separate reviewer
nomination or stable-specific objection appeared in those results. |

### Phase 5 — Code semantics and reachability

| Step | Record |
|---|---|
| 5.1 | **Record:** `macvlan_open()` and `macvlan_stop()` are the two
modified functions. The existing `macvlan_change_rx_flags()` callback
explains why both changes are needed. |
| 5.2 | **Record:** `macvlan_netdev_ops` registers all three callbacks.
The networking core calls `ndo_open` in `__dev_open()` and `ndo_stop` in
`__dev_close_many()`. These are interface lifecycle operations. [Driver
registrations](/home/sasha/linux-cve/drivers/net/macvlan.c:1193) ·
[Open](/home/sasha/linux-cve/net/core/dev.c:1689) ·
[Close](/home/sasha/linux-cve/net/core/dev.c:1758) |
| 5.3 | **Record:** The relevant callees are `dev_set_allmulti()`,
`dev_set_promiscuity()`, and the macvlan hash helpers.
`dev_set_allmulti()` calls `netif_set_allmulti()`, which stores the
unsigned count, changes `IFF_ALLMULTI` at the zero boundary, and rejects
a positive increment that would wrap to zero.
[Wrapper](/home/sasha/linux-cve/net/core/dev_api.c:310) · [Counter
implementation](/home/sasha/linux-cve/net/core/dev.c:9791) |
| 5.4 | **Record:** The administrative path is `rtnl_setlink()` →
`do_setlink()` → `netif_change_flags()` → `__dev_change_flags()`. It
reaches both lifecycle operations and receive-flag changes. The macvlan
flag callback returns `void`, so the lower helper’s `-EOVERFLOW` on a
live toggle is logged and does not propagate through that callback to
userspace. [Rtnetlink handler](/home/sasha/linux-
cve/net/core/rtnetlink.c:3565) · [Core flag handling](/home/sasha/linux-
cve/net/core/dev.c:9858) |
| 5.5 | **Record:** The ordinary macvlan open and stop paths already
pair conditional allmulti acquisition and release. The 802.1Q and ipvlan
callbacks also forward allmulti transitions to a lower device, but use
different flag-change logic. The direct comparison for this fix is the
ordinary macvlan path. [Existing acquisition](/home/sasha/linux-
cve/drivers/net/macvlan.c:670) · [Existing release](/home/sasha/linux-
cve/drivers/net/macvlan.c:721) |

### Phase 6 — Applicability to this checkout

| Step | Record |
|---|---|
| 6.1 | **Record:** `git describe HEAD`, the Makefile, and the release
tag identify **v7.3.6**, `1a0388846138e`. The passthru jumps and the
`IFF_UP` guard are present. The local scratch `.config` disables
`CONFIG_MACVLAN`. Builds of this source that enable the driver contain
the affected path. |
| 6.2 | **Record:** The local file and the candidate’s parent both hash
to `a48c9e662fe9f`. `git apply --check` passed. Applying the diff to a
temporary copy produced `4f8416bb5169b`, exactly the upstream result.
The patched driver object built against the local x86-64 kernel build
tree. No backport adjustment is required. |
| 6.3 | **Record:** The file contents and path-limited history show no
equivalent allmulti fix. The nearby promiscuity fix and earlier rollback
fix leave the two passthru jumps intact. |

### Phase 7 — Subsystem context

| Step | Record |
|---|---|
| 7.1 | **Record:** **IMPORTANT** — the macvlan virtual network driver.
The exposure is limited to users of passthru mode. Macvtap also uses
`macvlan_common_setup()` and shares these network-device operations.
[Driver configuration](/home/sasha/linux-cve/drivers/net/Kconfig:165) ·
[Macvtap setup](/home/sasha/linux-cve/drivers/net/macvtap.c:130) |
| 7.2 | **Record:** The last 20 local `drivers/net` changes show active
networking-driver maintenance. The macvlan history includes recent
fixes, while blame dates these specific accounting paths to much earlier
releases. |

### Phase 8 — Impact and risk

| Step | Record |
|---|---|
| 8.1 | **Record:** Affected users are those running a macvlan-enabled
kernel with a passthru interface that uses all-multicast reception. The
corrupted count belongs to the lower device and is shared with its other
allmulti consumers. |
| 8.2 | **Record:** The reported trigger requires allmulti to be
requested while the passthru interface is down, followed by an interface
state change and a live flag change. It is deterministic and requires no
race. The verified rtnetlink configuration path requires `CAP_NET_ADMIN`
in the relevant network namespace. Its frequency in production is
unknown. [Capability check](/home/sasha/linux-
cve/net/core/rtnetlink.c:7068) |
| 8.3 | **Record:** **MEDIUM.** The demonstrated symptom is a warning
with failed lower-device accounting. The functional consequence is that
the lower receive mode can disagree with its consumers. The count itself
is also exposed through rtnetlink’s `IFLA_ALLMULTI`. The report
establishes neither a crash nor observed packet loss. [Netlink
reporting](/home/sasha/linux-cve/net/core/rtnetlink.c:2164) |
| 8.4 | **Record:** **Benefit is meaningful for affected configurations.
Regression risk is low.** The patch repairs a shared device setting with
ten lines in two configuration callbacks. Conditional rollback preserves
other consumers’ references, and the local tests covered both settings
of `NOPROMISC`. |

### Phase 9 — Stable decision

**9.1 Record:** In favor are the author’s observed failure, the verified
introducing commit, the faulty paths in v7.3.6, the exact source match,
and successful targeted tests. The limiting factors are the
configuration-specific trigger and the absence of a booted, patched
v7.3.6 integration test. Production frequency and packet-level impact
remain unverified.

**9.2 Record:** Applied the criteria against the [local stable-kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:6).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Balanced acquisition and
release by inspection. Patched object compiled. Isolated tests exercised
the actual patched callbacks with mocked lower-device helpers, including
error rollback. |
| Fixes a real user-affecting bug | **PASS** | Author reproduced the
warning. The local code implements the same failing accounting. |
| Important enough for stable | **PASS** | A valid administrative
operation corrupts a shared receive-mode count and can make subsequent
legitimate requests fail. |
| Small and contained | **PASS** | Ten added lines, one driver, two
functions. |
| No new feature or API | **PASS** | Uses the existing flag, counter,
and helper interfaces. |
| Applies to the local tree | **PASS** | Exact preimage and postimage,
clean application, successful object build. |

**9.3 Record:** No exception is needed. This qualifies as a runtime
correctness fix.

**9.4 Record:** The verified receive-mode failure and low backport risk
justify taking the patch for v7.3.6.

### Verification

- **Phase 1:** Used `git show -s --format=fuller` to verify identity,
  message, version claims, and every trailer against upstream
  `d8a4f4c59da52`.
- **Phase 2:** Used `git show --numstat`, the two-hunk diff, and the
  local driver and counter implementations to verify scope, control
  flow, arithmetic, and error handling.
- **Phase 3:** Used range-limited blame, `git show`, path-limited author
  and subject logs, and `git merge-base --is-ancestor` against release
  tags and `HEAD`. These distinguished the original passthru jumps, the
  later down-state guard, and the separate promiscuity and rollback
  fixes.
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then read the six-
  message mailbox. Direct web retrieval of lore failed, and direct
  archive queries returned HTTP 403. The b4 archive search succeeded
  after initializing its configuration and returned the thread for the
  stable-list, author, and warning-text queries. Indexed copies
  corroborated the author’s report and the history supplied during
  review.
- **Phase 5:** Traced driver registration, netdev open and close,
  rtnetlink flag changes, and the allmulti helper using source searches
  and function-body reads. Compared the ordinary macvlan, 802.1Q, and
  ipvlan paths.
- **Phase 6:** Checked the release tag, Makefile, `.config`, file
  history, Git blob IDs, and `git apply --check`. Applied the patch only
  to a temporary copy and compiled `macvlan.o` with MACVLAN enabled for
  that build. The tracked driver source matched `HEAD` afterward.
- **Phase 7:** Read `MAINTAINERS`, Kconfig, the driver Makefile, and
  macvtap setup. Checked the 20 most recent local networking-driver
  commits.
- **Phase 8:** Verified the namespace capability check, unsigned counter
  boundary, flag update, warning, and netlink count reporting. Ran the
  patched callbacks across eight combinations of initial allmulti,
  `NOPROMISC`, and an existing lower-device reference. All 24 open/stop
  cycles and the injected failure checks passed. This was an isolated
  callback test with mocked helpers. [Test harness](/tmp/macvlan-
  review.XUN5uRuy/lifecycle.c)
- **Phase 9:** Compared those results with the checked-out stable rules.
  A booted patched-kernel test, production prevalence, and packet loss
  remain unverified and were not used to justify the decision.

**YES**

 drivers/net/macvlan.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/macvlan.c b/drivers/net/macvlan.c
index a48c9e662fe9f..4f8416bb5169b 100644
--- a/drivers/net/macvlan.c
+++ b/drivers/net/macvlan.c
@@ -643,6 +643,14 @@ static int macvlan_open(struct net_device *dev)
 			if (err < 0)
 				goto out;
 		}
+		if (dev->flags & IFF_ALLMULTI) {
+			err = dev_set_allmulti(lowerdev, 1);
+			if (err < 0) {
+				if (!(vlan->flags & MACVLAN_FLAG_NOPROMISC))
+					dev_set_promiscuity(lowerdev, -1);
+				goto out;
+			}
+		}
 		goto hash_add;
 	}
 
@@ -713,6 +721,8 @@ static int macvlan_stop(struct net_device *dev)
 	dev_mc_unsync(lowerdev, dev);
 
 	if (macvlan_passthru(vlan->port)) {
+		if (dev->flags & IFF_ALLMULTI)
+			dev_set_allmulti(lowerdev, -1);
 		if (!(vlan->flags & MACVLAN_FLAG_NOPROMISC))
 			dev_set_promiscuity(lowerdev, -1);
 		goto hash_del;
-- 
2.53.0

