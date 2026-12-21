Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874722;
	b=MMKtrSW5DRbffXHAPZ3vCPNK7izd2Yv3dIBEbJr8x/EKgVe/dPqvJ9jnmY9oeRHFnmAf
	 rZmqzyI7vqPIAxnykogS1RoP5lodlLK2JY5ijKa92lfE3BRjoLIgDKwTGG7M3XWktA4oh
	 SbPAwIgFmSQqaPJEH1wk60eViw4kEg5ZjppP1MLewXaNRUA5TFNvBgpi6w5LTwuSC4vGf
	 yDyRei7e1oNk7eGVrgvrLZfh6g0nafLTYpJCfjEN1h2SynLJcdQE0xbeK2Oy6bgp4co89
	 Rdgg6ludg0jWP1o9hIAiXrhk1Pb/F+65eEBtR5VBrrONmcdrirlJ5hN1m/WIuqqUobw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874722;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=lNVcEyFGXBHlEDdNC7DH9wb9ZG6cvWzHvP0NDjMZR6k=;
	b=kYpaiqh9arbFTTE3PUBx1H+/D0VWjMoEc+3vUZh3SG5GHVPxaunx20jU1O8pF5EdZrWw
	 X06hKob60FsEDzXVxDWZ9P5z2pgEjBa4swF7dHPXAR8iDIG2HqHAuW5v7mTHsQKX2aFfo
	 zUpm2PRa042md9RokT7jyO/05/6XN14sqe4HB/pvct8zEwa1t9RUMJiqE5rGIE4YaX2CN
	 z1xwsXa3v38VPLd1ODPx24S0PSy9Z/E46z8jg655urDavPy3HVOdQ2Ba/MBjMYiID4Wv7
	 FBRDjSNb9M9dY2zkaPR+TqQHTrscMzo9PCUNfKnnGOtEyBAhd5wS38LZXcN6RzaQ6Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=anOilQY+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B1660B7020;
	Mon, 21 Dec 2026 17:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=anOilQY+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D15BB1F00ACA;
	Mon, 21 Dec 2026 17:38:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874722;
	bh=lNVcEyFGXBHlEDdNC7DH9wb9ZG6cvWzHvP0NDjMZR6k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=anOilQY+7f8D0PsZsUNxZ6iLAGRrocyNVchmgbeEzh71Q9fDaTFQfmY35MEaNe/kq
	 p7fZfihffJhC39/dqD8YO3PYwTAur74lPUgavVsNUur83MctijHW23k0at3MLyvBEg
	 f8rvnEiqA2pHDYBiRmf+WSmjAE+OiZn3ffGTzqoKhm+A5bZNC7yZWpZPyVwXHfY7s2
	 eMg8n4IoyP8RZ84ZFHqKsP29EHNq4/7L+lKGIg1ejOykxdJYFyftl77Q/ie+pUOEjx
	 1X3joHUy9EPiibEQbRuRrzDaHhHwuj0rYJphf8XlOC8JlUd3wPmiTfnNC77OpX5rFG
	 /T1vmWkktwGlA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Umang Pokhriyal <umangpokhriyall@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] tap: report IFF_DETACH_QUEUE in TUNGETIFF
Date: Mon, 21 Dec 2026 12:02:19 -0500
Message-ID: <20261221171316.1184659-824-sashal@kernel.org>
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

From: Umang Pokhriyal <umangpokhriyall@gmail.com>

[ Upstream commit 60b5268444a1e684785ee4dec8226338a1b54919 ]

tun sets IFF_DETACH_QUEUE in the flags returned by TUNGETIFF when the
queue is detached, since commit 3d407a80b62f ("tun: Report whether the
queue is attached or not"). tap does not, so userspace cannot tell a
detached macvtap or ipvtap queue from an attached one.

Cloud Hypervisor ran into this when checking queue state on macvtap.

Report the flag from q->enabled, as tun does. Unlike tun, tap accepts
TUNSETIFF on a bound fd, so ignore IFF_DETACH_QUEUE there to keep
writing the TUNGETIFF flags back working.

Signed-off-by: Umang Pokhriyal <umangpokhriyall@gmail.com>
Reviewed-by: Willem de Bruijn <willemb@google.com>
Link: https://patch.msgid.link/20261004174739.36179-1-umangpokhriyall@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `60b5268444a1` to the checked-out Linux v7.3.6 tree.** Its
TAP driver returns identical `TUNGETIFF` flags for an attached queue and
a detached queue. Cloud Hypervisor documented a macvtap test failure
after guest reboot and removed its queue-state check to work around the
result. The five-line patch corrects the query, preserves flag write-
back, and applies cleanly. [Cloud Hypervisor failure
report](https://github.com/cloud-hypervisor/cloud-
hypervisor/pull/8772#issuecomment-5662689245) · [Local TAP
ioctl](</home/sasha/linux-cve/drivers/net/tap.c:930>)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `tap`. Action `report`. Return
`IFF_DETACH_QUEUE` when userspace queries a detached queue with
`TUNGETIFF`. |
| 1.2 Tags | `Signed-off-by: Umang Pokhriyal
<umangpokhriyall@gmail.com>` · `Reviewed-by: Willem de Bruijn
<willemb@google.com>` · `Link: https://patch.msgid.link/20261004174739.3
6179-1-umangpokhriyall@gmail.com` · `Signed-off-by: Jakub Kicinski
<kuba@kernel.org>`. These are all the committed trailers. |
| 1.3 Body | The author identifies a macvtap failure in Cloud Hypervisor
and the same omission in ipvtap. TAP stores attachment state separately
from the flags it returns. The body cites `3d407a80b62f` as the TUN
precedent and specifies no affected release. |
| 1.4 Hidden fix | The verb “report” describes an observable correctness
fix. An application checking the existing detach bit gets the wrong
answer after a successful detach. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `drivers/net/tap.c`, **+5/−0**, one function,
`tap_ioctl()`. Three executable lines, one comment, one blank line. |
| 2.2 Before and after | **`TUNSETIFF`** previously rejected an
otherwise valid flag word containing `IFF_DETACH_QUEUE` with `EINVAL`.
It now masks that bit before validating and storing flags.
**`TUNGETIFF`** previously copied `q->flags` alone. It now adds the
detach bit to the returned copy when `q->enabled` is false. Both changes
are in the normal ioctl path. |
| 2.3 Mechanism | This is a state-reporting error. `TUNSETQUEUE` updates
`q->enabled` on successful detach and reattach. The getter omitted that
field. |
| 2.4 Quality and risk | The getter reads `q->enabled` under the same
RTNL lock used for queue transitions. The setter mask preserves a read-
modify-write on a bound fd without changing attachment state. The
observable compatibility change is narrow: a setter input whose only
invalid bit was `IFF_DETACH_QUEUE` now succeeds. [Queue
transitions](</home/sasha/linux-cve/drivers/net/tap.c:81>) · [Candidate
diff](https://git.kernel.org/netdev/net-next/c/60b5268444a1) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | `815f236d6227` added macvtap
`TUNSETQUEUE`, including `q->enabled = false`, while leaving `TUNGETIFF`
to return `q->flags`. This omission dates to **v3.11**, verified against
release ancestry and the source at that commit. Blame attributes the
later `u = q->flags` spelling to `39ec7de7092b`. |
| 3.2 Referenced commit | There is no `Fixes:` trailer. I inspected the
body’s `3d407a80b62f` reference and verified it is an ancestor of HEAD.
It added the detach bit to `drivers/net/tun.c`; the macvtap getter at
that revision still omitted it. |
| 3.3 File history | Recent TAP fixes include VLAN transport-header
handling, USO validation, and `SIOCGIFHWADDR` handling. The candidate’s
parent and local HEAD have the identical `tap.c` blob, so none of that
history creates a context conflict. |
| 3.4 Author | The path-limited author search from January 2024 through
the candidate found this one `drivers/net` commit by Umang Pokhriyal.
The local `MAINTAINERS` lists Willem de Bruijn and Jason Wang for
TUN/TAP. Willem reviewed the revised patch. [TUN/TAP
maintainers](</home/sasha/linux-cve/MAINTAINERS:27862>) |
| 3.5 Dependencies | The queue-state field, flag definition, ioctl
handlers, and locking are present locally. The submitted patch stands
alone. |

### Phase 4 — Mailing list and external evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the committed diff by
patch ID. V1, September 29, changed only the getter. Review identified
the write-back regression. V2, October 4, added the setter mask and is
the latest revision found. Willem asked whether applications already
used this query, received confirmation, and renewed his review. No
outstanding NAK appeared in either thread. [V1 discussion](https://lore.
kernel.org/netdev/20260929142238.41742-1-umangpokhriyall@gmail.com/T/) ·
[V2 discussion](https://lore.kernel.org/netdev/20261004174739.36179-1-
umangpokhriyall@gmail.com/T/) |
| 4.2 Recipients | `b4 dig -w` identified both TUN/TAP maintainers,
networking maintainers including Jakub Kicinski, and the `netdev` and
`linux-kernel` lists. Willem supplied the review and Jakub signed off. |
| 4.3 Bug report and tests | Cloud Hypervisor PR 8772 records that
`test_macvtap` failed after guest reboot. Its author removed
`is_attached()` and handled an already-requested queue state through
`TUNSETQUEUE` instead. That establishes one affected project. V2 also
passed the published KASAN build, boot, and fuzz jobs. [Project
report](https://github.com/cloud-hypervisor/cloud-
hypervisor/pull/8772#issuecomment-5662689245) · [V2 CI
results](https://ci.syzbot.org/series/401ed8e8-d69c-4bbe-
ad08-f7a1ee5a17e2) |
| 4.4 Series | V1 and v2 were revisions of a single patch. No companion
patch is required. |
| 4.5 Stable discussion | The automated v1 review raised stable
conditionally. The author explicitly described the submission as parity
with TUN for `net-next`. I found no explicit reviewer nomination or
objection to a backport, and the stable-list searches returned no
matching discussion. The documented application failure is the technical
reason to backport it. [Author’s clarification](https://lore.kernel.org/
netdev/20261004173224.33809-1-umangpokhriyall@gmail.com/) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | `tap_ioctl()` is the sole modified function. |
| 5.2 Callers | `tap_fops.unlocked_ioctl` points to `tap_ioctl`;
`compat_ptr_ioctl` forwards compatible calls there. Both macvtap and
ipvtap register character devices through `tap_create_cdev()` with those
file operations. [File operations](</home/sasha/linux-
cve/drivers/net/tap.c:1033>) · [Character-device
registration](</home/sasha/linux-cve/drivers/net/tap.c:1241>) |
| 5.3 Callees | The getter takes RTNL, calls `tap_get_tap_dev()`, copies
the name and flags to userspace, drops the device reference, and
unlocks. A missing device returns `ENOLINK`. The setter reads userspace
flags, validates them, and updates `q->flags`. [Getter and
setter](</home/sasha/linux-cve/drivers/net/tap.c:930>) |
| 5.4 Reachability | A process holding an accessible TAP fd can call
`ioctl()` through VFS. `TUNSETQUEUE` reaches `tap_ioctl_set_queue()` and
then `tap_disable_queue()`. Detaching leaves the fd bound, so a
subsequent `TUNGETIFF` reaches the affected getter. [VFS
dispatch](</home/sasha/linux-cve/fs/ioctl.c:583>) · [Queue
ioctl](</home/sasha/linux-cve/drivers/net/tap.c:839>) |
| 5.5 Similar code | Local TUN already returns `IFF_DETACH_QUEUE` when
`tfile->detached` is set. Local TUN also rejects `TUNSETIFF` on an
already-bound fd, which explains why TAP needs its own setter handling.
[TUN ioctl implementation](</home/sasha/linux-
cve/drivers/net/tun.c:3249>) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned **v7.3.6**, HEAD
`1a0388846138`. Its getter copies `q->flags` without consulting
`q->enabled`. [Local getter](</home/sasha/linux-
cve/drivers/net/tap.c:943>) |
| 6.2 Backport difficulty | **Clean apply.** Local HEAD and the upstream
parent both identify `drivers/net/tap.c` as blob
`ff67d99deb39ec528c30400efff19c38797a44d3`. `git apply --check
--verbose` succeeded without adjustments. |
| 6.3 Equivalent fix | The local getter still has the omission. The
path-limited stable history search found no alternative correction, and
the candidate is not an ancestor of HEAD. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** — shared virtual-network driver code
used by macvtap and ipvtap. Both select `CONFIG_TAP`. [Driver
configuration](</home/sasha/linux-cve/drivers/net/Kconfig:179>) |
| 7.2 Activity | The recent 20-commit histories for networking drivers
and the TUN/TAP files show active fixes, including queue handling and
offloads. The specific getter omission is longstanding, as established
by the historical source. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Applications querying a macvtap or ipvtap queue. The
confirmed application report concerns macvtap; ipvtap exposure follows
from its registration of the same handler. |
| 8.2 Trigger | Query a detached queue while its fd remains bound to a
live device. The wrong result is deterministic. The ioctl cases contain
no capability check of their own, so an unprivileged process with an
accessible fd can reach them, subject to ordinary access and security
policy. Deployment frequency is unknown. |
| 8.3 Severity | **MEDIUM** — incorrect queue state returned to
userspace, with a documented application test failure and workaround.
The evidence establishes an interoperability failure; it does not
establish a kernel crash, corruption, or security impact. |
| 8.4 Trade-off | **Moderate benefit, low regression risk.** The patch
makes a query reliable for existing callers. The attached result is
preserved, detached flags can be written back, and queue transitions
remain under `TUNSETQUEUE`. A focused test checked both states, all four
TAP feature combinations, and every 16-bit setter input. |

### Phase 9 — Synthesis

**9.1 Record:** Evidence for backporting includes the downstream
failure, the observable error in this checkout, maintainer review,
passing v2 CI, focused flag tests, and an exact source match. The
considerations against are the author’s `net-next` parity framing, the
available application workaround, and the small but visible change to
setter input acceptance. Production incidence and a live-device test on
patched v7.3.6 remain unverified.

**9.2 Record:** The local stable rules include real bugs that bother
users. The documented failure meets that standard. [Local stable
rules](</home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9>)

| Criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** — the authoritative state is
read under RTNL. V2 passed build, boot, and fuzz CI. The focused test
verified getter and setter semantics. |
| Fixes a real user bug | **PASS** — Cloud Hypervisor documented the
failed macvtap test and workaround. |
| Important issue | **PASS** — medium-severity interoperability failure.
An existing ioctl gives applications the wrong answer about a queue they
manage. |
| Small and contained | **PASS** — five added lines in one driver
function. |
| No new feature or API | **PASS** — uses an existing ioctl and the
existing UAPI bit for detached state. |
| Applies to the local tree | **PASS** — identical source blob and
successful dry run. |

**9.3 Record:** No device-ID, hardware-quirk, device-tree, build, or
documentation exception applies.

**9.4 Record:** The demonstrated application failure and exact fit to
v7.3.6 justify the small compatibility change.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the upstream object with a path-limited subject search.
Read its complete message, author, and trailers with `git log` and `git
show`. Confirmed the checkout with `git describe HEAD`, `git rev-parse
HEAD`, and the Makefile version fields. |
| 2 | Inspected the diff and `--numstat`, then read the surrounding
ioctl cases, flag validation, and queue transitions. Confirmed +5/−0 and
the two behavior changes. |
| 3 | Blamed the getter, setter, and detach lines. Read the historical
macvtap source at `815f236d6227` and the TUN diff at `3d407a80b62f`.
Release ancestry placed macvtap detach support after v3.10 and in
v3.11-rc1. Checked path-limited file, author, and function histories and
the local maintainer entries. |
| 4 | Ran `b4 dig` in patch-ID, revision, recipient, and mbox modes.
Read both review threads, the downstream PR discussion, and v2 CI
results. Direct web retrieval failed for several archive URLs, and one
`b4` lookup returned HTTP 503. The mbox, `lei`, and direct CI and GitHub
responses supplied the evidence. An initial compound stable query
failed; simpler subject and body searches completed with zero matches. |
| 5 | Semcode was unavailable. Source searches traced VFS dispatch,
native and compat file operations, both driver registrations, queue
state changes, and TUN’s corresponding ioctl. |
| 6 | Compared blob IDs, checked ancestry, searched local path history,
ran `git apply --check --verbose`, and confirmed `drivers/net/tap.c`
matched HEAD after the check. |
| 7 | Read the common `drivers/net/Kconfig` and `MAINTAINERS` entries
and inspected the last 20 relevant commits. An initial lookup also named
a nonexistent per-driver Kconfig; the common Kconfig contains both
selections. |
| 8 | Compiled the actual before-and-after ioctl case bodies in a
userspace harness with kernel service calls stubbed. All eight queue-
state/feature combinations passed the getter and write-back checks.
Across all 65,536 input words per combination, the revised setter
matched the old setter with only the detach bit masked. This verifies
flag logic. A live-device run on patched v7.3.6 and the number of
affected deployments remain unverified. |
| 9 | Compared the verified failure, diff, test results, and dry run
against the checked-out stable rules and the six requested criteria. |

**YES**

 drivers/net/tap.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/tap.c b/drivers/net/tap.c
index f22c45a76b80a..bd5c061082f61 100644
--- a/drivers/net/tap.c
+++ b/drivers/net/tap.c
@@ -938,6 +938,9 @@ static long tap_ioctl(struct file *file, unsigned int cmd,
 		if (get_user(u, &ifr->ifr_flags))
 			return -EFAULT;
 
+		/* TUNGETIFF may report IFF_DETACH_QUEUE, ignore it here */
+		u &= ~IFF_DETACH_QUEUE;
+
 		ret = 0;
 		if ((u & ~TAP_IFFEATURES) != (IFF_NO_PI | IFF_TAP))
 			ret = -EINVAL;
@@ -956,6 +959,8 @@ static long tap_ioctl(struct file *file, unsigned int cmd,
 
 		ret = 0;
 		u = q->flags;
+		if (!q->enabled)
+			u |= IFF_DETACH_QUEUE;
 		if (copy_to_user(&ifr->ifr_name, tap->dev->name, IFNAMSIZ) ||
 		    put_user(u, &ifr->ifr_flags))
 			ret = -EFAULT;
-- 
2.53.0

