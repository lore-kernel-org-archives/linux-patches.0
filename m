Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874426;
	b=dECklHkUE5DZkChQFUp9Kr6GgRMMcl97efXN9PMIIhAqIrrEETZIQ7EggYZe2heBhzgD
	 Y1QmT/y5zRFuD+LGAT7/GgnZG1l5L2UngoveDDJMjxzdZkEYbu3KwEDfb8Jfet3/t3wn4
	 5lFHaeQ3npKzaKn5HN9cpT4Bf3B5jAJlEy4INKxuV9HEwv+SO2t08fuhFl2VItieG+Rz7
	 yGz5Ud+WMkIlBf2gf0B11PDOc7p9car/t+LHOvuwnYg5/0UerobJwQ8O5qWZzytr/hnPz
	 xSYudRUpl/MFhkgwwxlaPeqdv7gMTDf5IbTEA1Z9MTwGGSYS8womwXI1WZruSo9lFKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874426;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=nHTqgE8EC341nzVxc8fk24BIA4YB4GrkNxbfyPKVjRs=;
	b=13Mkg1Of9hnstDsDQ4his+Jtuh82mGMrwyaLNK3DM9yDO8rsgFJiW6qZb9S+bkcHUw2B
	 OW4ZqmQ4xwk7wjXnrnN4hNASIBakBFfeLgzlGAOzpe2+MyVTr6HahvgEnVlYFtpIHlObw
	 uz9OnsK3D2pM+0uE6T/UATCEn7bfsk01hRRJFz+Al2Y80BZG/kg4VvjSxx0CWU6UaaAmP
	 G82Z3RHO1cYR1b2fyNcdyS2WsaL6+39leLznv++0r9VfNaHzfgt8AmkjZbvKOy6hNZPUF
	 mJJMnQu0qA/o/WU87L3ShwM1DVOKfi6N+tHDvBQC5bctx5vXW9SroipQ7DiUO+HsmQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjScd0Hd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 416EA611577C;
	Mon, 21 Dec 2026 17:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjScd0Hd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 346981F000DC;
	Mon, 21 Dec 2026 17:33:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874426;
	bh=nHTqgE8EC341nzVxc8fk24BIA4YB4GrkNxbfyPKVjRs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UjScd0HdqYmsco2/tq1V5lVFWTFeU6SX35yvAM+jyGDVVVuwv8IEgq8yGfFgDz+JT
	 BjWiTFGWtwEgs7m+KO0h0Px4F6sXgIwYXR4iqQNf+FSUsFyN7BZCTcZzU97EAuXJIq
	 14pc1MScZgQ+nyHnI1Fj6+C46W+aDjs/FuIRocBwhNSUNG5oKVclj2IEuPF9lreOBr
	 AOtONXHfYU22ESzZE/8Qfc2AHS39VQwXmJeu42ZNXTzmSi7apyKEY7SuS84sO4SZnz
	 8WhMUG8puo5izc90YxFYapHWJ23xdFauoXTWqyPhsd/aXcktLnAeJQJiWsE86NiR3z
	 0hzkOlJvksD8A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Myeonghun Pak <mhun512@gmail.com>,
	Ijae Kim <ae878000@gmail.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] PNP: Detach device after resource transition failure
Date: Mon, 21 Dec 2026 11:59:30 -0500
Message-ID: <20261221171316.1184659-655-sashal@kernel.org>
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

From: Myeonghun Pak <mhun512@gmail.com>

[ Upstream commit d54229a6b6d68296a4d9c5067c3bc061da639a66 ]

pnp_device_probe() attaches the PNP device before it activates or
disables its resources.  The attach changes the status from PNP_READY
to PNP_ATTACHED, but errors from either resource transition return
directly and leave that status behind.  A later bind or manual PNP
configuration attempt then sees a device that is still marked in use.

Route both errors through the existing failure path so it restores the
status to PNP_READY.  Do not disable the device or clean its resources:
pnp_activate_dev() only marks it active after a successful start, while
pnp_disable_dev() preserves the active state and resource table when
stopping fails.

This issue was identified during our ongoing static-analysis research while
reviewing kernel code.

Co-developed-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
Link: https://patch.msgid.link/20260910203727.63489-1-mhun512@gmail.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `d54229a6b6d6` to the checked-out **v7.3.6** tree. A failed PNP
resource transition leaves an unbound device marked `PNP_ATTACHED`. Even
after the original resource problem clears, that stale status blocks
another bind and prevents an administrator from reconfiguring the
device. The patch restores `PNP_READY` on both error paths, preserves
the original error, and applies cleanly.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **PNP**, verb **Detach**. Release the attachment acquired by
`pnp_device_probe()` when activation or disabling fails. |
| 1.2 | `Co-developed-by: Ijae Kim <ae878000@gmail.com>` · `Signed-off-
by: Ijae Kim <ae878000@gmail.com>` · `Signed-off-by: Myeonghun Pak
<mhun512@gmail.com>` · `Signed-off-by: Rafael J. Wysocki
<rafael.j.wysocki@intel.com>`. The fifth trailer is the [Link to the
original submission](https://patch.msgid.link/20260910203727.63489-1-
mhun512@gmail.com). |
| 1.3 | The authors found the issue through static analysis. Both
resource-error returns bypass detach after a successful attach. The
reported consequence is a device that appears busy on a subsequent bind
or configuration attempt. The message gives no affected version,
hardware incident, or crash trace. |
| 1.4 | This is an explicit error-recovery fix. The missing operation
releases a software attachment acquired earlier in the same probe. |

### Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 | One file, one hunk, one function. `drivers/pnp/driver.c`,
**+2/−2**, entirely within `pnp_device_probe()`. |
| 2.2 | For an inactive device requiring activation, a negative
`pnp_activate_dev()` result now goes to `fail`. For an active device
whose driver requests disabling, a negative `pnp_disable_dev()` result
takes the same path. Both previously returned immediately. |
| 2.3 | The bug is an unbalanced attach. `pnp_device_attach()` changes
`PNP_READY` to `PNP_ATTACHED`. At `fail`, `pnp_device_detach()` restores
`PNP_READY` under `pnp_lock`, then probe returns the original error. |
| 2.4 | The cleanup matches the operation that succeeded. Activation
sets `active` only after a successful start. A failed stop returns
before `pnp_disable_dev()` clears `active` or cleans the resource table.
Detach itself only updates attachment status. The initial attach failure
still returns directly, protecting an existing attachment. [Probe and
detach](/home/sasha/linux-cve/drivers/pnp/driver.c:60) · [Resource
transitions](/home/sasha/linux-cve/drivers/pnp/manager.c:383) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame traces both direct returns to `1da177e4c3f4`, the initial
Linux 2.6.12-rc2 Git snapshot. Both are visible in that snapshot. Git
establishes that lower bound, but cannot identify the original pre-Git
introduction. |
| 3.2 | There is no `Fixes:` trailer. I checked the blamed snapshot
directly and verified it is an ancestor of this checkout. |
| 3.3 | The relevant intervening change is `e0f03e87fc6f2`, which moved
hardware disabling out of `pnp_device_detach()` and into removal. It is
an ancestor of local `HEAD`. More recent changes to `driver.c` include
allocation conversions and an ISAPNP uevent fix. |
| 3.4 | The path-limited author search found no earlier `drivers/pnp`
commit by Myeonghun Pak in local history. The PNP maintainer listed in
`MAINTAINERS` is Rafael J. Wysocki, who signed this commit. [PNP
maintainer entry](/home/sasha/linux-cve/MAINTAINERS:21696) |
| 3.5 | No prerequisite backport is needed. The local detach helper
already has the required semantics, and the entire local `driver.c`
matches the candidate’s parent blob. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the submission by patch ID. `-a` found one
revision, v1. The saved thread contains the patch and Rafael Wysocki’s
upstream acceptance. His reply requested no changes and made no stable
recommendation. [Submission](https://patch.msgid.link/20260910203727.634
89-1-mhun512@gmail.com) · [Maintainer
reply](https://lore.kernel.org/linux-acpi/CAJZ5v0gsa3ybAQvusfO0WZX+ZjK9L
GOD3HUWHiO+5HVC8WUXgg@mail.gmail.com/) |
| 4.2 | `b4 dig -w` identified both authors, Rafael Wysocki, `linux-
acpi`, and `linux-kernel`. Maintainer acceptance is verified. The thread
contains no independent test report or formal review trailer. |
| 4.3 | The `Link:` leads to the static-analysis submission. Neither
message identifies an affected user or machine. A separate incident
report and the number of affected users remain unverified. |
| 4.4 | `b4` identified a standalone `[PATCH]`. The matched thread and
diff identify no companion patch. |
| 4.5 | Separate stable-list discussion remains **unverified**. Direct
archive searches returned HTTP 403 or 503, mirror requests timed out,
and web search returned no match. This did not affect the decision. |

### Phase 5 — Call paths and user impact

| Step | Record: |
|---|---|
| 5.1 | `pnp_device_probe()` is the only modified function. |
| 5.2 | It is the PNP bus `.probe` callback. The generic driver core
invokes it through `call_driver_probe()`. There is also a direct caller
through the bus callback in `pnp_request_card_device()`. On probe
failure, that caller clears the generic driver and card link, leaving
the PNP probe responsible for its attachment status. [Bus
callback](/home/sasha/linux-cve/drivers/pnp/driver.c:277) · [Card-device
caller](/home/sasha/linux-cve/drivers/pnp/card.c:332) |
| 5.3 | Probe calls attach, conditionally activates or disables
resources, and then can match an ID and invoke the driver’s probe. The
two failures occur before the driver callback and before assignment of
`pnp_dev->driver`. The generic failed-probe cleanup also skips the bus
remove callback. [PNP probe](/home/sasha/linux-
cve/drivers/pnp/driver.c:82) · [Driver-core failure
path](/home/sasha/linux-cve/drivers/base/dd.c:707) |
| 5.4 | A sysfs bind on a matching device reaches
`device_driver_attach()`, `__driver_probe_device()`, `really_probe()`,
and the bus probe. A subsequent attach sees the stale status and returns
`-EBUSY`. Independently, `resources_store()` checks `PNP_ATTACHED`
before interpreting any configuration command and returns `-EBUSY`
itself. [Manual bind](/home/sasha/linux-cve/drivers/base/bus.c:258) ·
[Resource write](/home/sasha/linux-cve/drivers/pnp/interface.c:336) |
| 5.5 | Two local paths corroborate the intended cleanup. The same PNP
probe already detaches when the driver callback fails. The `aha152x`
driver explicitly pairs successful PNP attach with detach when
activation fails. [Existing probe cleanup](/home/sasha/linux-
cve/drivers/pnp/driver.c:113) · [SCSI driver example](/home/sasha/linux-
cve/drivers/scsi/aha152x.c:3251) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` reported **v7.3.6** at `1a0388846138`. The
Makefile agrees. Both faulty returns are present at lines 99 and 105.
[Local code](/home/sasha/linux-cve/drivers/pnp/driver.c:95) |
| 6.2 | `git apply --check` passed. The checked-out file and upstream
preimage both hash to `6d58b146508136b00dc78eee20120308d4cc74df`. No
backport adjustment is required. |
| 6.3 | The local file still contains both direct returns. Inspection of
the generic and card-device failure paths found no compensating detach.
|

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT** within the PNP subsystem. This is shared probe
code for PNP devices. The local configuration enables `CONFIG_PNP`.
[Kconfig](/home/sasha/linux-cve/drivers/pnp/Kconfig:6) |
| 7.2 | The subsystem remains maintained. Its recent path history
includes ACPI PNP changes and a distinct card-registration cleanup fix,
`fcdae14b64e9a`. The two returns under review substantially predate that
work. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected users need a PNP device and a driver requiring the
relevant transition. In-tree examples include the 8250 PNP serial driver
with default flags and the Sound Blaster 16 PNP card driver with
`PNP_DRIVER_RES_DISABLE`. [Serial driver](/home/sasha/linux-
cve/drivers/tty/serial/8250/8250_pnp.c:518) · [Sound
driver](/home/sasha/linux-cve/sound/isa/sb/sb16.c:608) |
| 8.2 | Triggering requires a successful attach followed by an
activation or disable error. No timing race is required. Frequency in
deployed systems is unknown. Automatic probing can reach the code. The
verified manual interfaces are owner-writable by default, with mode
`0200` for bind and `0644` for resources. |
| 8.3 | **MEDIUM** severity. A single resource failure can keep the
affected device unavailable on later attempts, even when those attempts
could otherwise succeed. The verified consequence is loss of device use
and configuration access. |
| 8.4 | Benefit outweighs the low regression risk. The patch lets a
subsequent operation retry the actual hardware transition. Its only
added action is the existing status rollback on two post-attach errors.
|

### Phase 9 — Synthesis and stable criteria

**9.1 Record:** The case for backporting rests on a directly verified
recovery failure, an exact source match, and two narrowly scoped
replacements. The limits are the unknown field frequency and lack of a
physical-device test. Neither is needed to establish why the stale
status blocks recovery.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Patched `driver.o` compiled
against the local configuration. An isolated test of the actual probe,
attach, detach, activate, and disable function bodies passed with mocked
low-level operations. |
| Fixes a real user-visible bug | **PASS** | Both bind and manual
resource configuration consult the stale attachment state. |
| Important issue | **PASS** | Device availability and administrator
recovery are impaired. This meets the local rules’ provision for
concrete user-impacting failures. [Stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:14) |
| Small and contained | **PASS** | Two replaced statements in one
function. |
| No new feature or API | **PASS** | Both branches reuse an existing
cleanup label and helper. |
| Applies to this tree | **PASS** | Identical preimage, successful apply
check, and successful object build. |

**9.3 Record:** No exception category is needed. This is a functional
error-path fix.

**9.4 Record:** The technical evidence supports backporting the commit
as written to v7.3.6.

### Verification

- **Phase 1:** Compared the supplied message with `git log` on the
  upstream release history. Verified the subject, body, author, five
  trailers, and upstream commit identity.
- **Phase 2:** Used `git show --numstat`, the actual diff, and the local
  probe, manager, and sysfs source to verify both changed branches,
  error propagation, and state-update ordering.
- **Phase 3:** Ran bounded `git blame`, inspected the initial snapshot
  and `e0f03e87fc6f2`, checked ancestry with `git merge-base --is-
  ancestor`, and searched path-limited file, function, and author
  history.
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then read both
  messages in the saved mailbox. This recovered the thread despite
  direct web-fetch failures. Broader archive searches remained
  inconclusive after retry.
- **Phase 5:** Used `git grep`, `rg`, and source inspection because
  semcode was unavailable. Traced automatic probing, manual bind, direct
  card probing, generic cleanup, resource writes, and the analogous SCSI
  unwind.
- **Phase 6:** Checked the tag, Makefile version, local file against
  `HEAD`, both Git blob IDs, recent history, and `git apply --check`.
  All applicability checks passed.
- **Phase 7:** Checked `MAINTAINERS`, PNP Kconfig and Makefiles,
  `.config`, and the last 20 path-limited `drivers/pnp` commits.
- **Phase 8:** Checked actual driver flags, card-driver flag
  propagation, resource-manager error exits, sysfs modes, and default
  ownership. **Unverified:** deployed failure frequency, affected-user
  count, and physical-hardware behavior.
- **Phase 9:** Read the checkout’s stable rules and compiled the patched
  object against its v7.3.6 headers and configuration. After correcting
  a source-extraction error in the temporary test harness, the isolated
  test passed resource-assignment, start, and stop failures, successful
  retries after activation and disable errors, protection of an existing
  attachment, and driver-callback failure cleanup.

**YES**

 drivers/pnp/driver.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pnp/driver.c b/drivers/pnp/driver.c
index 6d58b14650813..80c2a0f15b808 100644
--- a/drivers/pnp/driver.c
+++ b/drivers/pnp/driver.c
@@ -96,13 +96,13 @@ static int pnp_device_probe(struct device *dev)
 		if (!(pnp_drv->flags & PNP_DRIVER_RES_DO_NOT_CHANGE)) {
 			error = pnp_activate_dev(pnp_dev);
 			if (error < 0)
-				return error;
+				goto fail;
 		}
 	} else if ((pnp_drv->flags & PNP_DRIVER_RES_DISABLE)
 		   == PNP_DRIVER_RES_DISABLE) {
 		error = pnp_disable_dev(pnp_dev);
 		if (error < 0)
-			return error;
+			goto fail;
 	}
 	error = 0;
 	if (pnp_drv->probe) {
-- 
2.53.0

