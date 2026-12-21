Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874802;
	b=ssb25nOMMThlTovceqbafpnpLmbntzXBy9QzVrVt1Zz1mAkt1YhCNClAhA7wARGz5/AJ
	 MnEMvEb1FYBPFH09WngXNnDvg+GVJltnVHgoyU15T9jkWvyPqgPYROsbI52Oz6kCeiZIu
	 aAdu3rPyYiYiWFJvcCDq7j0sOI+ak2DgP6ZEJLKQCg+5OqNSC/rVLRsyHSN0fiyhpmKj4
	 X7v83yM44hjnrz8P43bMymbdfP8+cGG3/RzgVuuw+nKlettvh7sE71PnSW4iPT7PeXDHf
	 YKFe5VsW756vpSHh2uEmSjlXJy/9lCxBtPA1eCj9JMnarUiBC/b2/LSy/cRIlnI6cCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874802;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=9uTxTQN0/jqjpiAiZZzpp2JDQdcokpiJj75WABgajGQ=;
	b=BzaWkYZ5LDn10LaMixJPq+UveFn+XhcI8EDtdwnWuZgJ8VXWzWgORyYUf+b0xRFfWVhK
	 QqHD7aYEdny2faXGC/AH/rpEVFvfdH7BlvXXhdL0cgZxAmuvpPj4t3/txyYRLPrHVP2UB
	 YO5JtW2eESNmp/C/blM5wMBTpqkDfw7OQB2Qh9FN4MPj7iAm4Qx4/ds2/A7603GJky7XT
	 aKT+0oyM46FTzktyJFKcEXi+oFMQNYcY6n2PXkK1ONyl/JLU3LURRZB/+N5KIQAjlDrF0
	 yuOT5FlVJqAV4/ayybDqojOqTb/46A+K3CoOiJPkiS19BNdHHxjEWfLP82ur9GU+V3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvdTjee9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 355B260BBC14;
	Mon, 21 Dec 2026 17:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvdTjee9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 055B51F000DB;
	Mon, 21 Dec 2026 17:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874802;
	bh=9uTxTQN0/jqjpiAiZZzpp2JDQdcokpiJj75WABgajGQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UvdTjee9pzelstO2B4NITRVf0jg7HBVt1t3cGmbjhXqxy04UCQNxx88z47BJaqp5u
	 HaA62u8FngMBcP+yN2cHhLc2FmTpRmEPG2zlNadXVIsbzzv8N6rJGR2wJu1F6ZRYJx
	 rFqcvE+rcoHiHTlxOzhysur7eue+qC+9TEUk6yWkvLRi0v4dYoO//1yMWdLW7cf365
	 84HDgbQ30rF96rSq1ch8H+ghsluFnTBigps+G5GoyCaOw70bU2h18i5GXkb5T0SG5+
	 mQpCeQsxAwD1FVRPO+ROJ41AB0djLeoWCPr2VJ+5ElD5JVapmdBaOEzYAI+eqsUMYK
	 LXBc4SiB0S0LA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	hkallweit1@gmail.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] net: phy: Fix device_set_wakeup_enable() reference in kernel-doc
Date: Mon, 21 Dec 2026 12:03:03 -0500
Message-ID: <20261221171316.1184659-868-sashal@kernel.org>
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

From: Karl Mehltretter <kmehltretter@gmail.com>

[ Upstream commit d4f90143b9ffdac1fae765354b72366ad6c5ce65 ]

The phy_may_wakeup() documentation refers to
device_set_wakeup_enabled(), but the function is named
device_set_wakeup_enable(). Correct the reference.

Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Link: https://patch.msgid.link/20260917063051.52727-1-kmehltretter@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `d4f90143b9ff` to the checked-out **Linux v7.3.6** tree. Its
`phy_may_wakeup()` documentation names a nonexistent helper. I verified
that the patch applies cleanly and that regenerating the documentation
changes exactly that name to `device_set_wakeup_enable()`, the helper
this tree declares and implements. [Incorrect
reference](/home/sasha/linux-cve/include/linux/phy.h:1700) · [Helper
implementation](/home/sasha/linux-cve/drivers/base/power/wakeup.c:495)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `net: phy:` · `Fix` · Correct the wakeup setter named in
the kernel-doc for `phy_may_wakeup()`. |
| 1.2 Tags | `Signed-off-by: Karl Mehltretter
<kmehltretter@gmail.com>`<br>`Reviewed-by: Andrew Lunn
<andrew@lunn.ch>`<br>`Reviewed-by: Florian Fainelli
<florian.fainelli@broadcom.com>`<br>`Link:` [September 17 submission](ht
tps://patch.msgid.link/20260917063051.52727-1-
kmehltretter@gmail.com)<br>`Signed-off-by: Jakub Kicinski
<kuba@kernel.org>` |
| 1.3 Body | The author identifies the extra trailing `d` in
`device_set_wakeup_enabled()`. The symptom is an incorrect API name in
the documentation. The message gives no affected version, crash report,
or build failure. |
| 1.4 Hidden fix | The subject accurately describes the entire change.
The diff contains no executable fix. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `include/linux/phy.h`, with one line removed
and one added. The hunk edits the comment above `phy_may_wakeup()`. |
| 2.2 Before and after | The return-value description changes
`device_set_wakeup_enabled()` to `device_set_wakeup_enable()`. The
declaration and both descriptions of wakeup behavior stay identical. |
| 2.3 Mechanism | Documentation correctness. The misspelled identifier
occurs only in this comment in the local C sources and headers. The
corrected identifier matches the [PM header](/home/sasha/linux-
cve/include/linux/pm_wakeup.h:118). |
| 2.4 Quality | The change removes one character. A before-and-after
kernel-doc extraction confirmed that this was the only difference in the
generated entry. Runtime regression risk is negligible. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `b344bfacf1de` (`net: phy: add phy_may_wakeup()`)
introduced the comment and typo together. The typo first shipped in
v6.19. It was absent at v6.18 and present at v6.19-rc1 and v6.19. |
| 3.2 Introducing commit | The committed message has no `Fixes:`
trailer. The posted v2 identifies `b344bfacf1de`, which I independently
verified by inspecting its diff and confirming it is an ancestor of
local `HEAD`. [Posted v2](https://lists.openwall.net/linux-
kernel/2026/09/17/572) |
| 3.3 File history | Later header changes include Clause 45 helpers and
EEE support. Local blame still attributes the incorrect line to its
introducing commit. |
| 3.4 Author | The path-limited author history through the candidate
returned this patch alone. Karl Mehltretter is the contributor. Reviewer
Andrew Lunn is a listed Ethernet PHY Library maintainer. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:9760) |
| 3.5 Prerequisites | The documented function and the correctly named
setter both exist locally. The patch needs no prerequisite commit. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the September 11 v1 by
patch ID. Its `-a` output listed only v1, but the commit link and
retrieved mailboxes establish a September 17 v2. Andrew Lunn requested
targeting `net` and identifying the introducing commit, explaining the
value to developers working on stable kernels. V2 made those submission
changes with the same source diff. The newer-revision check found no
later posting. [Lunn’s review](https://lists.openwall.net/linux-
kernel/2026/09/14/1881) · [V2 and
changelog](https://lkml.iu.edu/2609.2/03498.html) |
| 4.2 Reviewers and recipients | `b4 dig -w` identified Andrew Lunn,
Heiner Kallweit, Russell King, Jakub Kicinski, Florian Fainelli, Maxime
Chevallier, `netdev`, and `linux-kernel` among the recipients. Lunn and
Fainelli each replied to v2 with `Reviewed-by`. |
| 4.3 Bug report | The commit link leads to the patch submission.
Neither retrieved thread contains a separate incident report, an
affected-user count, or a runtime failure. |
| 4.4 Series | V1 and v2 are revisions of one standalone patch. The
thread contains no companion patch or technical objection to the
correction. |
| 4.5 Stable discussion | Lunn explicitly described the benefit for
stable-tree developers in the netdev review. A separate `linux-stable`
discussion remains **unverified** because direct archive access and
list-filtered searches failed. [Stable
rationale](https://lists.openwall.net/linux-kernel/2026/09/14/1881) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions changed | None. `phy_may_wakeup()` is the documented
function. |
| 5.2 Callers | The three local direct callers are
`mdio_bus_phy_may_suspend()`, `phy_suspend()`, and
`phylink_phy_pm_speed_ctrl()`. They consult wakeup state during PHY
power management. [MDIO suspend check](/home/sasha/linux-
cve/drivers/net/phy/phy_device.c:313) · [PHY suspend](/home/sasha/linux-
cve/drivers/net/phy/phy_device.c:1998) · [phylink speed
control](/home/sasha/linux-cve/drivers/net/phy/phylink.c:2607) |
| 5.3 Callees | `phy_may_wakeup()` tests `phy_can_wakeup()`, then reads
`device_may_wakeup()` for a driver-model wakeup-capable PHY, otherwise
`phy_drv_wol_enabled()`. The setter named in the comment describes how
the state is configured. [Function body](/home/sasha/linux-
cve/drivers/net/phy/phy_device.c:252) |
| 5.4 Reachability | The runtime path includes `phylink_suspend()` →
`phylink_phy_pm_speed_ctrl()` → `phy_may_wakeup()`. The defect reaches
readers through the header and its kernel-doc output. There is no
userspace runtime trigger for a comment typo. [Networking documentation
input](/home/sasha/linux-cve/Documentation/networking/kapi.rst:125) |
| 5.5 Similar patterns | The neighboring `phy_can_wakeup()`
documentation correctly names `device_set_wakeup_capable()`. The tree-
wide C-source and header search found no second instance of the
misspelled call. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The incorrect reference is present at
[include/linux/phy.h:1700](/home/sasha/linux-
cve/include/linux/phy.h:1700). |
| 6.2 Application | `git apply --check --verbose` succeeded with an
18-line offset. The patch needs no editing. |
| 6.3 Equivalent fix | The checked-out header and its generated
documentation both contain the typo. The intervening path history showed
no effective correction. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Subsystem | **IMPORTANT** — Ethernet PHY Library, a shared
networking subsystem. The affected audience for this particular defect
is its API documentation readers. |
| 7.2 Activity | The latest 20 local commits under `drivers/net/phy/`
show active maintenance, including Marvell Wake-on-LAN interrupt
handling and Realtek resume corrections. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Developers consulting the PHY API in this stable
tree, including driver authors looking up the wakeup setter. |
| 8.2 Trigger | Reading the header or extracting the `phy_may_wakeup()`
entry exposes the wrong name. I reproduced the latter locally. No
particular hardware, timing, or privileges are involved. |
| 8.3 Severity | **LOW.** The documented identifier is wrong. No runtime
malfunction or documentation-build failure was demonstrated. |
| 8.4 Trade-off | The benefit is modest and verified: readers get the
name of an existing API. The change applies cleanly, and its entire
observable effect in the tested documentation entry is the corrected
name. |

### Phase 9 — Final synthesis

**9.1 Record:** The local defect, exact API match, successful
documentation test, clean application, and maintainer’s stable-specific
rationale favor backporting. The limiting factor is low severity. The
unverified separate stable-list history does not affect the technical
decision.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The spelling matches the
implementation, and kernel-doc generated the expected correction. |
| Fixes a real bug affecting users | PASS | The networking API
documentation gives developers a nonexistent helper name. |
| Important runtime issue | FAIL | Severity is low. The defect affects
documentation accuracy. |
| Small and contained | PASS | One character in one comment in one
header. |
| No new feature or API | PASS | All declarations and executable code
are identical. |
| Applies to the local tree | PASS | Dry-run application succeeded
without adjustment. |

**9.3 Record:** The requested documentation-fix exception applies. The
local stable rules exclude trivial spelling changes *without user
benefit*. Here the spelling determines which kernel API a reader looks
up, and the PHY maintainer identified that benefit for stable-tree
developers. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:30) · [Maintainer
rationale](https://lists.openwall.net/linux-kernel/2026/09/14/1881)

**9.4 Record:** The technical evidence supports backporting the patch as
written to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the repository and `HEAD` with `git rev-parse`, `git
describe HEAD`, and the Makefile version fields. A path-limited subject
search identified `d4f90143b9ff`. `git show` verified its author, body,
and complete trailer list. The matching project directory had no memory
index. |
| 2 | Compared the supplied blob IDs and Git diff, checked `--numstat`
and full-commit `--stat`, and inspected the PM declaration and
implementation. Confirmed `+1/−1` in one header and the exact API
spelling. |
| 3 | Ran line-limited `git blame`, inspected the introducing diff,
checked ancestry, and searched release snapshots. Reviewed file, author,
and function-name histories with path limits. Checked maintainer roles
against `MAINTAINERS`. |
| 4 | Ran `b4 dig`, `-a`, and `-w`. Retrieved both threads with `b4
mbox`, including a newer-revision check on v2. Read the two v1 messages
and four v2 messages and cross-checked the archived posts. Direct Lore
web requests failed. After initializing the `b4` search configuration,
the title search returned the six netdev messages, while stable-list-
filtered queries returned server errors. A separate stable-list thread
remains unverified. |
| 5 | Used `git grep`, `rg`, and function-body inspection because
semcode was unavailable. Verified all three direct callers, the suspend
call chain, both wakeup-query branches, the neighboring comment, and the
networking kernel-doc directive. |
| 6 | Confirmed the working header matched `HEAD`, inspected intervening
header history, and ran `git apply --check --verbose`. Applied the patch
to a temporary copy of the local header and ran `tools/docs/kernel-doc`
before and after. Both runs completed without diagnostics, and the
output comparison passed. |
| 7 | Read the Ethernet PHY Library entry in `MAINTAINERS` and the
latest 20 path-limited commits under `drivers/net/phy/`. |
| 8 | Compared the source and generated entry. Those checks establish
the reader-facing defect and bound the impact to documentation. |
| 9 | Read the checked-out stable rules and evaluated the six requested
criteria against the diff, local application test, generated
documentation, and review discussion. |

**YES**

 include/linux/phy.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/phy.h b/include/linux/phy.h
index 5f8d65868e0ff..da2febc6425ed 100644
--- a/include/linux/phy.h
+++ b/include/linux/phy.h
@@ -1697,7 +1697,7 @@ static inline bool phy_can_wakeup(struct phy_device *phydev)
  * phy_may_wakeup() - indicate whether PHY has wakeup enabled
  * @phydev: The phy_device struct
  *
- * Returns: true/false depending on the PHY driver's device_set_wakeup_enabled()
+ * Returns: true/false depending on the PHY driver's device_set_wakeup_enable()
  * setting if using the driver model, otherwise the legacy determination.
  */
 bool phy_may_wakeup(struct phy_device *phydev);
-- 
2.53.0

