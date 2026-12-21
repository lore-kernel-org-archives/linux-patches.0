Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874172;
	b=x763PA9lwCDMEwdxhR/kvx/8HxhzG+BCCbK8Da6akA9aTwhi4G0BlfBkkuuGoQXkLa7v
	 /uhJvI9ynbMjhvt3z/15L6z+2XoAJstC9Dbn2EG+gSiNPrT30R3rNnVOjs9Aoc5nmrAAx
	 aseE/zXDOXnuHkLw40DDWRi461EyamdG1mxjCSri5UFzuKNTHWHH984ekjMsTihTAdff0
	 YZHcgP+KsAgScA6Zw6sMx+qICejzBQ5ZTbl51nWzDtjbnNqY3tm97dTXF0kiNDdakBoE4
	 XEI0IFSy+xZJO//n2yx9kJmJqUDVo16NDzehXqM6w/PEUkh1pr9mZeyoAoqouz5+LCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874172;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=4oGpyn32Gg8chFNZoTmCHuooH7iJKkPgqYXoIfjUi5A=;
	b=HTcNkDhikpFwdolP94bOwd8sj/KeWaO2eyvP3A47/Flboh2ZCQafMyjYGnhrTaSRY9sv
	 NfppjRd/syVCRO8WMhvB6Sf6tIRgOcGI1wiqhGu6ikndCjsQvaIHZKZB+t/kZ1eejoygj
	 weyN5dQEMDByhLzkc7I5/zieyk5VLIsiY+uBlRvWNku1W/hntqmQhrtnkyxxIEh754QS0
	 WA25ECJ6+PjlzsrTue5AqkF5BOW9Ko7f/W5100F1FgZd9ce8vdK9yGnnWk1X3RYGUQY5s
	 cBIzEEy51Frl1BrQT1B9QMrsKaVC5ennqDdlEesKhvTNhCqt4CV8/wuQ28FCj2DIhcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TnGFfeUk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06C0D6094BA1;
	Mon, 21 Dec 2026 17:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TnGFfeUk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E26E1F000D9;
	Mon, 21 Dec 2026 17:29:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874171;
	bh=4oGpyn32Gg8chFNZoTmCHuooH7iJKkPgqYXoIfjUi5A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TnGFfeUkVhUp64IsCIdsEhN8aEr8/ILFzd9GzBUeEzHEfVK7geSMH0n4h80j76XBC
	 sVnhKNAB+7ZVqRBjD2lpdU3UXmEMnFFGM18ugvnUWmazAyOGKMLzEqw6uLy+h/f8ZW
	 TH8KbFcRNzBgKLAQkLuE58pvQCvogAXvLxj6foUx20XgQzxJj+VegrnS9XFkvUQT5Z
	 IjagNwSBC4l6mbKoMBSIY6P3wRHNedSLg1nUc1eA+hriM+w/ungo60Ezf5C6+Q1U8f
	 YhBBxx5tV9Uwj0I7itrImv81U4Cv9KnRgYVbdHgfjeRm+JPNdK2ZH7cyIvQBGqC4x5
	 pMMBMN2D20oVg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	andrew@lunn.ch,
	f.fainelli@gmail.com,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] net: dsa: mv88e6xxx: check the port when reading back a policy rule
Date: Mon, 21 Dec 2026 11:57:13 -0500
Message-ID: <20261221171316.1184659-518-sashal@kernel.org>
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

From: Jakub Kicinski <kuba@kernel.org>

[ Upstream commit e3624f5eeac40e2f95e54e5ed684222438d56e23 ]

chip->policies is one IDR for the whole switch, so the location an
ETHTOOL_GRXCLSRULE caller supplies can name a rule belonging to any port.
mv88e6xxx_get_rxnfc() copies it out without looking at policy->port, which
lets a user on one user port read the MAC address and VID of a policy an
admin installed on another.  ETHTOOL_GRXCLSRULE needs no CAP_NET_ADMIN.

The GRXCLSRLCNT and GRXCLSRLALL arms of the same switch statement already
filter on policy->port, which makes the GRXCLSRULE omission look
unintentional. Nonetheless, changing this does carry some regression
risk.

Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Link: https://patch.msgid.link/20260918185326.3940857-2-kuba@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `e3624f5eeac4` to the checked-out **Linux v7.3.6** tree. An
unprivileged ethtool read on one Marvell switch port can return another
port’s configured MAC filter and optional VLAN ID. The one-line fix
applies cleanly. I tested the patched getter in isolation and verified
that it returns the rule on its owning port and `-ENOENT` on another
port. The remaining compatibility risk is limited to software that
relies on cross-port reads.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `net: dsa: mv88e6xxx`. The action verb is
**check**. The intended change is to verify that a policy belongs to the
requesting port before returning it. |
| 1.2 Tags | `Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. `Link:
https://patch.msgid.link/20260918185326.3940857-2-kuba@kernel.org`.
`Signed-off-by: Paolo Abeni <pabeni@redhat.com>`. These are the complete
upstream trailers. |
| 1.3 Body | The author identifies a switch-wide policy table, a single-
rule lookup that omits the port check, and an unprivileged read that
exposes the stored flow specification. The count and list operations
already filter by port. The author flags compatibility risk and gives no
affected version, crash trace, or user incident. |
| 1.4 Hidden fix | The message explicitly describes an information
disclosure. The subject’s modest wording understates the consequence of
the missing check. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/net/dsa/mv88e6xxx/chip.c`, with one
insertion and one deletion in `mv88e6xxx_get_rxnfc()`. |
| 2.2 Before and after | Previously, any successful `idr_find()` caused
the driver to copy `policy->fs` and return success. The new condition
also requires `policy->port == port`. A foreign or absent rule follows
the existing `-ENOENT` path. |
| 2.3 Mechanism | This is a missing ownership check. Insertion saves
both the flow specification and its owning port in a per-switch IDR.
Looking up a location alone therefore establishes that the rule exists
somewhere on the switch. [Policy insertion](/home/sasha/linux-
cve/drivers/net/dsa/mv88e6xxx/chip.c:2399) |
| 2.4 Quality | The comparison uses the port already recorded by
insertion, under the existing register mutex. The patch changes one
readback decision. A caller deliberately using another port as a handle
will now receive `ENOENT`. [Local getter](/home/sasha/linux-
cve/drivers/net/dsa/mv88e6xxx/chip.c:2435) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `git blame` attributes the unchecked lookup and copy to
`da7dc87553046`, “net: dsa: mv88e6xxx: add RXNFC support.” Release-tag
ancestry places its first mainline release at **v5.4**. It is an
ancestor of local `HEAD`. |
| 3.2 Introducing commit | There is no `Fixes:` trailer to follow. I
inspected the blame-identified commit directly. It introduced per-port
Layer 2 policy configuration through ethtool, including MAC matching and
optional VLAN matching. |
| 3.3 File history | `b1fffc273112e` fixed the rule-list buffer bound in
this getter. It is present locally and addresses a different command.
The candidate was submitted as patch 1 of 2. |
| 3.4 Author | `MAINTAINERS` lists Jakub Kicinski for networking drivers
and ethtool. His path-limited history includes the earlier mv88e6xxx
rule-list fix and the corresponding Broadcom fix. Andrew Lunn is the
listed mv88e6xxx maintainer. [Driver maintainership](/home/sasha/linux-
cve/MAINTAINERS:15749) |
| 3.5 Dependencies | The getter already has the requesting port, stored
owner, lookup, lock, and error path. Companion commit `242ebf4c51148`
changes deletion and has the readback commit as its parent. The readback
fix applies independently. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched the exact patch ID.
`-a` found v1 only. The cover letter says the author build-tested the
series, considered the scenario unlikely, and chose `net-next`.
Sashiko’s automated reply asked about a `Fixes:` tag for stable
tracking. The six-message thread contains no human NAK or explicit human
stable nomination. [Cover letter](https://lore.kernel.org/netdev/2026091
8185326.3940857-1-kuba@kernel.org/) · [Review reply](https://lore.kernel
.org/netdev/179001694253.2160803.16390239637008123615@kernel.org/) |
| 4.2 Review participants | `b4 dig -w` confirmed that netdev, Andrew
Lunn, Vladimir Oltean, Florian Fainelli, Vivien Didelot, and networking
maintainers including Paolo Abeni received the patch. Paolo signed it.
The commit records no `Reviewed-by:` or `Tested-by:` trailer. [Original
submission](https://lore.kernel.org/netdev/20260918185326.3940857-2-
kuba@kernel.org/) |
| 4.3 Bug report | The commit link leads to the patch. The cover letter
attributes discovery to review of the earlier rule-list fix. I found no
separate user report or hardware reproduction in the retrieved
discussion. The number of affected deployments is unknown. |
| 4.4 Series | Patch 1 fixes readback. Patch 2 checks ownership during
deletion in `mv88e6xxx_set_rxnfc()`. The readback verdict relies solely
on patch 1. [Companion patch](https://lore.kernel.org/netdev/20260918185
326.3940857-3-kuba@kernel.org/) |
| 4.5 Stable discussion | Stable-archive searches for the exact subject
and for the driver, command, and policy terms returned no matches.
Control queries returned stable-list messages. I found no stable-
specific objection or request in those searches. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | Only `mv88e6xxx_get_rxnfc()` changes. |
| 5.2 Callers | The driver registers the function as its DSA
`.get_rxnfc` operation. `dsa_user_get_rxnfc()` derives the port from the
addressed netdevice and passes `dp->index` to the driver. The ethtool
core also has channel and RSS checks that read locations first listed on
the same device. [DSA callback](/home/sasha/linux-
cve/net/dsa/user.c:1753) · [Et­htool core](/home/sasha/linux-
cve/net/ethtool/common.c:698) |
| 5.3 Callees | The single-rule arm takes the chip mutex, calls
`idr_find()`, conditionally copies the saved specification, and releases
the mutex. This arm performs no switch-register I/O. |
| 5.4 Reachability | The socket ioctl path dispatches to ethtool on the
named interface. `dev_ethtool_locked()` explicitly allows
`ETHTOOL_GRXCLSRULE` without `CAP_NET_ADMIN`. `ethtool_get_rxnfc()`
calls the driver and copies the result to userspace only after success.
That last check is why returning `-ENOENT` closes the disclosure.
[Permission check](/home/sasha/linux-cve/net/ethtool/ioctl.c:3318) ·
[Userspace copy](/home/sasha/linux-cve/net/ethtool/ioctl.c:1277) |
| 5.5 Similar patterns | The same driver filters count and list by
`policy->port`. The Broadcom SF2 DSA driver likewise matches both port
and location for individual rule reads. Local mv88e6xxx deletion has a
separate ownership omission covered by patch 2. [Broadcom
lookup](/home/sasha/linux-cve/drivers/net/dsa/bcm_sf2_cfp.c:567) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The Makefile agrees. The local single-rule arm still
says `if (policy)` immediately before the copy. [Unchecked
condition](/home/sasha/linux-cve/drivers/net/dsa/mv88e6xxx/chip.c:2457)
|
| 6.2 Backport difficulty | The entire local getter matches the upstream
parent’s getter byte for byte. `git apply --check --verbose` passed on
the exact upstream diff. I also applied it to a temporary copy for
testing. No adaptation is needed. |
| 6.3 Alternative fix | The local source and path-limited history show
the earlier list-bound fix. Direct inspection confirms the single-rule
path still returns a foreign-port policy, so that earlier change does
not resolve this issue. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT, driver-specific.** This is the Marvell
88E6xxx Ethernet switch driver under DSA. `CONFIG_NET_DSA_MV88E6XXX`
depends on `NET_DSA`, and policy installation requires chip support for
`port_set_policy`. [Driver configuration](/home/sasha/linux-
cve/drivers/net/dsa/mv88e6xxx/Kconfig:2) |
| 7.2 Activity | The latest 20 local directory commits include November
statistics fixes, September PTP and policy-list fixes, and earlier PCS
and SERDES changes. The unchecked read itself dates to the original
RXNFC implementation. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected population | Users of policy-capable mv88e6xxx switches
with a rule installed on another user port of the same switch. |
| 8.2 Trigger | A read through an accessible port names a location owned
by another port. Installation is privileged, but the read is
unprivileged. The mismatch is deterministic and requires no race.
Deployment frequency is unverified. |
| 8.3 Severity | **CRITICAL under the requested information-disclosure
rubric.** The verified exposure is bounded to the stored filter
specification, including the matched MAC address and optional VLAN ID.
The read path establishes a confidentiality impact. |
| 8.4 Trade-off | The benefit is restoring port-scoped policy
visibility. Regression risk is low and specific: software relying on
switch-wide single-rule reads will receive `ENOENT` on the wrong port.
Same-port reads and per-port enumeration passed the isolated tests. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** a verified unprivileged disclosure in the
local tree, an existing ownership field, consistent sibling operations,
a one-line fix, clean application, and passing isolated tests.
**Against:** the author identified compatibility risk and reported build
testing only. **Unresolved:** physical-switch behavior, incident
frequency, and whether deployed tools rely on cross-port reads. |
| 9.2 Stable rules | The six requested criteria are assessed below
against the [local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9). |
| 9.3 Exceptions | None needed. This qualifies as a security and
correctness fix. |
| 9.4 Decision basis | The verified disclosure and narrow fix outweigh
the compatibility risk. The existing count and list operations already
direct callers to rules owned by the addressed port. |

| Stable criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | **PASS** | Direct owner comparison,
author-reported build test, and five passing isolated behavior checks.
Hardware validation remains unverified. |
| 2. Fixes a real user-visible bug | **PASS** | The local driver returns
a foreign rule, and the ioctl copies it to userspace. |
| 3. Important issue | **PASS** | An unprivileged read discloses another
port’s configured filter. |
| 4. Small and contained | **PASS** | One predicate in one function,
`+1/−1`. |
| 5. No new features or APIs | **PASS** | The existing operation uses
its existing `-ENOENT` result for a rule outside the addressed port. |
| 6. Applies to this tree | **PASS** | Exact getter preimage and
successful clean-apply check on v7.3.6. |

### Verification

- **Phase 1.** Resolved the subject in path-limited upstream history and
  read the full commit, author, committer, body, and trailers. The local
  `master` search had no match. `origin/master` supplied the exact
  object `e3624f5eeac4`.
- **Phase 2.** Inspected the upstream diff, `--numstat`, local policy
  structure, insertion path, and complete getter. Verified one changed
  condition, the saved owner and specification, and the existing error
  and lock handling.
- **Phase 3.** Ran bounded line blame, inspected the introducing and
  related commits, checked file and author history, and tested ancestry
  with `git merge-base --is-ancestor`. The introducing commit is absent
  from v5.3 and present in v5.4-rc1, v5.4, and local `HEAD`. Verified
  the companion patch’s parent.
- **Phase 4.** Ran `b4 dig` with the commit, `-a`, `-w`, and `-m`. Read
  all six recovered messages. Direct web fetches failed and direct
  archive requests returned HTTP 403, including on retry. The b4/liblore
  archive interface recovered the thread and completed the subject, bug-
  term, series, and stable-list searches. Stable-list control queries
  succeeded.
- **Phase 5.** Semcode was unavailable. Traced the operations tables,
  socket and ethtool dispatch, capability check, DSA port argument,
  driver lookup, and userspace copy directly in source. Checked the
  count, list, deletion, and Broadcom lookup paths. A filename glob
  matched no ethtool source files, so I repeated the search across
  `net/ethtool/`.
- **Phase 6.** Checked `HEAD`, the release description, Makefile
  version, file history, and getter preimage. Ran the exact patch
  through `git apply --check` and applied it to a temporary copy of the
  local source. The checkout’s driver file had no diff against `HEAD`.
- **Phase 7.** Read `Kconfig`, `MAINTAINERS`, the chip policy-operation
  tables, and the latest 20 commits scoped to the driver directory.
- **Phase 8.** Compiled the exact patched getter from the temporary copy
  with stand-ins for the IDR and mutex. Five checks passed: owning-port
  read, foreign-port rejection, absent-rule rejection, per-port count,
  and per-port list. Both rejected reads preserved the output
  specification. This was an isolated function test. No physical-switch
  test was performed.
- **Phase 9.** Compared the verified behavior and test coverage with the
  checkout’s stable rules. Deployment prevalence and reliance on the
  former behavior remain unverified and did not determine the verdict.

**YES**

 drivers/net/dsa/mv88e6xxx/chip.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/dsa/mv88e6xxx/chip.c b/drivers/net/dsa/mv88e6xxx/chip.c
index 070086cda0618..ee25a4695bc18 100644
--- a/drivers/net/dsa/mv88e6xxx/chip.c
+++ b/drivers/net/dsa/mv88e6xxx/chip.c
@@ -2457,7 +2457,7 @@ static int mv88e6xxx_get_rxnfc(struct dsa_switch *ds, int port,
 	case ETHTOOL_GRXCLSRULE:
 		err = -ENOENT;
 		policy = idr_find(&chip->policies, fs->location);
-		if (policy) {
+		if (policy && policy->port == port) {
 			memcpy(fs, &policy->fs, sizeof(*fs));
 			err = 0;
 		}
-- 
2.53.0

