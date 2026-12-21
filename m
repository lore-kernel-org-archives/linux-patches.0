Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873716;
	b=vdERAAxF39BUykdex7lAOJ73OTxEjT3dYUd3hYR9741NENt8EREdKRcmx16s1Fu/IM5N
	 O+W7uba0kOGkaqnn9mmQFOU9cNCKW/hTca43L65BxnDwPc0wcFeI+/RbYFCjS8Xli3mRV
	 cawh3YUa1a0I5U/8aJKiqFWhJL6DjfO9FZDF8wUmLpTH66IDL3JTKuC3dKtuiCPav6Mt8
	 hqo9HV04k4ucPFf5IkKNH3AOXQFa4gmdinggubascNN3RR2oEDDSxT2X0vuT4bFNbJxaF
	 iaY0wdzoSClhxMcvtTzuf2Q2W7R3wrj//6Svz3R8LFweQIwC1E/Ymltebaa6WBhBVWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873716;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=L2MCvxn17In4gAshoJOn6v1qKLndIS0pZtGb2lN8A2I=;
	b=wakiG6XR5ZUcm8RkgVfXEE6dUAZTgrT3x0YENz9dLat3TfVdAzWGTUkqBO3tijk0wv83
	 x9Ic+/6XpNTDChMGf3QlTcbXer+3rKWctLQ1YJUGxjahGZUGe50k3Y7aZbzla6cNvskkM
	 KIxh/cOgfJVzMITLrjOneHJsYRUrD7ef8bbrKhWtQWifTkm9GbjlerDZlsBTGaCan3bjn
	 5xWpCrOxVv+xjdcHT+ikQdWmZevz5QQeQSqSvWzQS06uNVRWQKJ9xwvhtuzJzZ/ve+oap
	 jFTgReslBRf+JTjanJ7Qt4Tn6uhgVdYQoUhMwHs/VNtDBKQ4HCzDdmQxJ8n9oghUVTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R09Q4eQN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 725D460AB5E7;
	Mon, 21 Dec 2026 17:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R09Q4eQN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 087641F000D9;
	Mon, 21 Dec 2026 17:21:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873716;
	bh=L2MCvxn17In4gAshoJOn6v1qKLndIS0pZtGb2lN8A2I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R09Q4eQNKbN5LhrrZx6UQ+Jt/GlzRHnmDSbfk7vsUrIIwKubhgrszXdy5ONBPupjw
	 r/CW/gwcJ/Ml6Jkrc9Ae+p+L+N0wQgVmonrUHej9hBEjfdvW79gwUagf87wjXuJeE8
	 XWehTKYn62qpQ+e+hS6ibTJt0vOTnAuVi7qx/vdrtPX/rTXjzBu0PaqrkYLxb3BK2w
	 WYzDIbtrT/LVrg612cyfog7lIpV3D1gpjE4vTmR3xXUg5H7XIcZvXjua44ISg9mAeK
	 fmGB1P+fOeOQoevdZr8pSc/eLFO/I0EaKLcV6RZxKBvRomJhc9wJB5uktZGgutYGiJ
	 7mrRQeUtTbQug==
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
Subject: [PATCH AUTOSEL 7.3-6.1] net: dsa: mv88e6xxx: check the port when deleting a policy rule
Date: Mon, 21 Dec 2026 11:53:17 -0500
Message-ID: <20261221171316.1184659-282-sashal@kernel.org>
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

[ Upstream commit 242ebf4c51148d5202b9c57841082c44c4284082 ]

ETHTOOL_SRXCLSRLDEL removes the policy the location names out of the
switch-wide IDR without checking which port owns it, then hands it to
mv88e6xxx_policy_apply() along with the port the request arrived on.
Deleting another port's rule therefore purges an ATU entry on and clears
the policy register of the requesting port, while the owning port keeps
its hardware policy - and, with the software object freed, no longer has
a location that can be used to remove it.

Initially I thought that we're just able to delete a rule from one port
using another port as a handle. But if the reading of the code outlined
above is correct, this is just broken, not a "feature" someone could
depend on.

Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Link: https://patch.msgid.link/20260918185326.3940857-3-kuba@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `242ebf4c5114` to the checked-out **Linux
v7.3.6** tree. A delete request on the wrong switch port can discard the
owning port’s only software handle for a hardware drop rule. Matching
traffic can then continue to be dropped even though ethtool no longer
lists the rule. The patch applies cleanly, the patched driver object
builds, and all three ownership cases passed an isolated test.

## Verification

### Phase 1 — Commit message

- **1.1 Record:** `git show` identified the subsystem as `net: dsa:
  mv88e6xxx` and the action as **check**. The stated intent is to verify
  port ownership before deleting a policy rule.
- **1.2 Record:** The complete trailers are `Signed-off-by: Jakub
  Kicinski <kuba@kernel.org>`, `Link:
  https://patch.msgid.link/20260918185326.3940857-3-kuba@kernel.org`,
  and `Signed-off-by: Paolo Abeni <pabeni@redhat.com>`. There is no
  reporter, tester, reviewer, acknowledgment, `Fixes`, or stable
  trailer. [Original submission](https://patch.msgid.link/20260918185326
  .3940857-3-kuba@kernel.org)
- **1.3 Record:** The author describes a switch-wide rule lookup
  followed by hardware cleanup on the *requesting* port. The owning port
  loses the rule location while its hardware policy can persist. The
  message gives no affected version, crash trace, or field report.
- **1.4 Record:** This is an explicit correctness fix. The deletion path
  changes which requests can remove a live configuration object.

### Phase 2 — Diff and hardware behavior

- **2.1 Record:** `git show --numstat -p` found one hunk in
  `mv88e6xxx_set_rxnfc()`, **3 insertions and 2 deletions** in one file.
  [Local delete handler](/home/sasha/linux-
  cve/drivers/net/dsa/mv88e6xxx/chip.c:2490)
- **2.2 Record:** The old handler calls `idr_remove()` before examining
  the rule. The patched handler first calls `idr_find()`. A missing or
  foreign rule returns `-ENOENT` before mutation. An owned rule proceeds
  through removal, hardware update, and free.
- **2.3 Record:** This is a port-ownership error. Insertion records
  `policy->port`, but deletion passes the requesting port to
  `mv88e6xxx_policy_apply()`. The hardware consequence is conditional:
  the ATU helper clears that port’s bit and purges the entry only if no
  bits remain. The policy helper resets that port’s mapping only if no
  other rule there needs it. That explains how the owner’s drop policy
  can survive the loss of its software handle. [ATU
  update](/home/sasha/linux-cve/drivers/net/dsa/mv88e6xxx/chip.c:2267) ·
  [Policy application](/home/sasha/linux-
  cve/drivers/net/dsa/mv88e6xxx/chip.c:2304) · [Ownership
  assignment](/home/sasha/linux-
  cve/drivers/net/dsa/mv88e6xxx/chip.c:2422)
- **2.4 Record:** Lookup, ownership check, and removal all run under the
  existing chip register mutex. The patch adds no lock ordering or
  allocation. One pre-existing limitation remains relevant: an owned
  deletion can still lose its software handle if the hardware update
  fails. [Register mutex](/home/sasha/linux-
  cve/drivers/net/dsa/mv88e6xxx/chip.h:877)

### Phase 3 — Git history and prerequisites

- **3.1 Record:** `git blame -L 2498,2518 HEAD` traced the delete
  sequence to Vivien Didelot’s `da7dc8755304`, “net: dsa: mv88e6xxx: add
  RXNFC support.” Ancestry checks placed it outside `v5.3`, inside
  `v5.4-rc1`, and in local `HEAD`. Its first mainline release was v5.4.
- **3.2 Record:** There is no `Fixes` trailer to follow. Independently,
  `git show da7dc8755304` confirmed that this commit introduced ethtool
  configuration of per-port Layer 2 drop policies.
- **3.3 Record:** Path-limited history identified `b1fffc273112e`, which
  bounds the rule-list dump, and `e3624f5eeac4`, which checks ownership
  during single-rule readback. Inspection of both diffs confirmed that
  they change the getter. The candidate changes the setter.
- **3.4 Record:** The author-filtered DSA log showed that Jakub Kicinski
  also wrote both related changes. `MAINTAINERS` lists Jakub and Paolo
  Abeni as general networking maintainers and Andrew Lunn as the Marvell
  driver maintainer. [Networking maintainers](/home/sasha/linux-
  cve/MAINTAINERS:19014) · [Driver maintainer](/home/sasha/linux-
  cve/MAINTAINERS:15748)
- **3.5 Record:** The local tree already has the IDR, stored owner,
  lookup helper, and mutex. The readback companion is outside local
  `HEAD`. Applying and compiling the deletion patch alone confirmed its
  independence.

### Phase 4 — Mailing list and external review

- **4.1 Record:** `b4 dig` matched the exact patch ID. Separate `-a`,
  `-w`, and `-m` runs recovered the revision, recipients, and six-
  message thread after `b4` rejected combining those options. It found
  one revision, **v1, patch 2/2**. The cover letter says the series was
  build-tested only and characterizes the outcome as unlikely
  misconfiguration. Automated review suggested a `Fixes` trailer for
  stable tracking and raised the existing hardware-error issue. The
  thread contains no human NAK or explicit human stable nomination.
  [Cover letter](https://lore.kernel.org/netdev/20260918185326.3940857-
  1-kuba@kernel.org/) · [Review of the deletion patch](https://lore.kern
  el.org/netdev/179001694385.2160803.5943748264874534397@kernel.org/)
- **4.2 Record:** `b4 dig -w` confirmed that netdev, Andrew Lunn,
  Vladimir Oltean, Florian Fainelli, Vivien Didelot, and networking
  maintainers received the patch. The thread records Paolo applying the
  series to `net-next`. It contains no independent hardware-test
  endorsement. [Maintainer application notice](https://lore.kernel.org/n
  etdev/179007720874.3575540.14084472427997041384.git-patchwork-
  notify@kernel.org/)
- **4.3 Record:** The commit link leads to the patch submission. The
  cover letter attributes discovery to Sashiko’s review of the earlier
  dump fix. The archive search returned the submission thread without an
  independent user report. Field incidence and the number of affected
  users are unverified.
- **4.4 Record:** The cover letter and both diffs identify patch 1 as
  single-rule readback and patch 2 as deletion. Only patch 2 is required
  to correct deletion. [Readback companion](https://lore.kernel.org/netd
  ev/20260918185326.3940857-2-kuba@kernel.org/)
- **4.5 Record:** Direct web fetches failed, and the stable archive
  returned HTTP 403/404 through the attempted interfaces. A working
  cross-list subject search returned only the netdev thread. A separate
  stable-list discussion therefore remains **unverified** and carries no
  weight in the verdict.

### Phase 5 — Call paths and reachability

- **5.1 Record:** The diff modifies only `mv88e6xxx_set_rxnfc()`. No
  semcode tool was available, so I traced the definitions and operation
  tables in the checkout.
- **5.2 Record:** The Marvell switch operations register that setter.
  `dsa_user_set_rxnfc()` obtains the DSA port from the selected
  netdevice and passes `dp->index` to it. This is an ethtool
  configuration path. [DSA caller](/home/sasha/linux-
  cve/net/dsa/user.c:1765) · [Marvell operation
  table](/home/sasha/linux-cve/drivers/net/dsa/mv88e6xxx/chip.c:7278)
- **5.3 Record:** On deletion, the setter updates the IDR, calls
  `mv88e6xxx_policy_apply()`, and frees the object. The hardware callees
  use the supplied port for the ATU update and for the selected policy-
  register field. [Port register implementations](/home/sasha/linux-
  cve/drivers/net/dsa/mv88e6xxx/port.c:1673)
- **5.4 Record:** The socket ethtool ioctl reaches
  `ethtool_set_rxnfc()`, the DSA callback, and then the Marvell setter.
  Deletion requires `CAP_NET_ADMIN` in the user namespace governing the
  network namespace. [Capability check](/home/sasha/linux-
  cve/net/ethtool/ioctl.c:3334) · [Delete dispatch](/home/sasha/linux-
  cve/net/ethtool/ioctl.c:3466)
- **5.5 Record:** Local count and list operations already filter on
  `policy->port`. Local single-rule readback has the analogous omission
  addressed by patch 1. These sibling operations establish that ethtool
  presents the rules per port. [Local getter](/home/sasha/linux-
  cve/drivers/net/dsa/mv88e6xxx/chip.c:2435)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, the Makefile
  reports `7.3.6`, and `HEAD` is `1a0388846138`. Its delete handler
  still contains the unconditional `idr_remove()`. [Local
  source](/home/sasha/linux-cve/drivers/net/dsa/mv88e6xxx/chip.c:2504)
- **6.2 Record:** `git apply --check --verbose` passed. I applied the
  upstream diff to a temporary copy of the local file and built
  `drivers/net/dsa/mv88e6xxx/chip.o` with DSA and the Marvell driver
  enabled. `nm` confirmed that the object contains the setter. The
  checkout’s own `.config` disables DSA, so the build used a separate
  configuration. The checked-out driver file still matches `HEAD`.
- **6.3 Record:** The path-limited local history and current source show
  no equivalent delete guard. The related dump-bound fix is present and
  leaves deletion untouched. A subsequent upstream source check also
  found the candidate’s guard intact.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL, driver-specific.** The affected code
  configures receive filtering on Marvell 88E6xxx DSA switches with a
  `port_set_policy` operation. [Driver configuration](/home/sasha/linux-
  cve/drivers/net/dsa/mv88e6xxx/Kconfig:2) · [Hardware support
  check](/home/sasha/linux-cve/drivers/net/dsa/mv88e6xxx/chip.c:2316)
- **7.2 Record:** The 20-entry driver-directory log shows active
  maintenance, including statistics, PTP, PCS, and rule-dump fixes. Line
  blame establishes that this particular delete sequence dates to 2019.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure is limited to users configuring hardware-
  offloaded source- or destination-MAC discard rules on supported
  switches. The insertion code verifies those supported rule types.
  [Rule insertion](/home/sasha/linux-
  cve/drivers/net/dsa/mv88e6xxx/chip.c:2353)
- **8.2 Record:** The trigger is a privileged delete whose location
  belongs to another port on the same switch. No race is required. The
  author considers it unlikely, and the available evidence provides no
  frequency estimate.
- **8.3 Record:** **MEDIUM severity.** The concrete failure is loss of
  configuration control: a hardware rule can continue dropping matching
  traffic after its software location disappears. The evidence
  establishes neither a kernel crash nor unprivileged deletion.
- **8.4 Record:** **Moderate benefit, low regression risk.** An isolated
  compiled test exercised the patched setter with mocked IDR and
  hardware operations. Missing and foreign locations both returned
  `-ENOENT` with no removal, hardware call, or free. An owned location
  performed one removal, one hardware call, and one free. Physical-
  switch behavior was not tested.

### Phase 9 — Stable decision

- **9.1 Record:** The case for backporting is the verified loss of a
  hardware rule’s management handle, the existing per-port ownership
  convention, clean application, successful build, and passing ownership
  tests. The limiting evidence is the privileged and reportedly uncommon
  trigger, absence of a field report or hardware test, and separate pre-
  existing hardware-error path.
- **9.2 Record:** Against the requested checklist and the [local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:7):

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Existing mutex covers the
  guard. Patched object built and three isolated ownership cases passed.
  |
  | Fixes a real user-visible bug | PASS | A foreign delete removes the
  owner’s software handle while its hardware rule can persist. |
  | Important issue | PASS | Losing control of an active traffic-discard
  rule is a material configuration failure. |
  | Small and contained | PASS | One hunk, one function, three lines
  added and two removed. |
  | No new feature or API | PASS | Uses the existing owner field, IDR
  API, and `-ENOENT` result. |
  | Applies to the local tree | PASS | Clean application and compilation
  on v7.3.6 without the companion patch. |

- **9.3 Record:** No exception category is needed. This is an ordinary
  driver correctness fix.
- **9.4 Record:** The ownership check prevents a privileged
  configuration mistake from orphaning an active drop rule, at a
  verified low cost to the local tree.

**YES**

 drivers/net/dsa/mv88e6xxx/chip.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/dsa/mv88e6xxx/chip.c b/drivers/net/dsa/mv88e6xxx/chip.c
index ee25a4695bc18..a067f9b34c051 100644
--- a/drivers/net/dsa/mv88e6xxx/chip.c
+++ b/drivers/net/dsa/mv88e6xxx/chip.c
@@ -2503,8 +2503,9 @@ static int mv88e6xxx_set_rxnfc(struct dsa_switch *ds, int port,
 		break;
 	case ETHTOOL_SRXCLSRLDEL:
 		err = -ENOENT;
-		policy = idr_remove(&chip->policies, fs->location);
-		if (policy) {
+		policy = idr_find(&chip->policies, fs->location);
+		if (policy && policy->port == port) {
+			idr_remove(&chip->policies, fs->location);
 			policy->action = MV88E6XXX_POLICY_ACTION_NORMAL;
 			err = mv88e6xxx_policy_apply(chip, port, policy);
 			devm_kfree(chip->dev, policy);
-- 
2.53.0

