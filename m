Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873433;
	b=uZPsn+9eSeouteinTa6IovGebgB14iu4W7mchiIRR4t1fvXKd/R9d9LGRG24qt3M4N+C
	 f865MV2DumDfkkdHTH+vBjiwifWEHOCYVFHXYrWwZ01cDUdxA6p0WfZnTqeaj0gA36ERV
	 xadZDjbqdo/n7DW3dkYzcFYrCQFr2kGf4Uq2SsyoTKIUmMs8EdI/VfENgg20lo+FD5np+
	 ltkLw+2TvxYEv7rAtd5DCTe5b9YV9bNcyqnHHKL4ixhrKBv/ZeT794wqPHAQqIsAWsW63
	 trk5ntoJPnqPSip6Cre6YNjUdo3Rr/LnzlGaunhW0q+3wW/Z91DnRCY0L9DllGdKovg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=+m7hmJ/OytuL+38nKiXbkEF1ozJCWrqiQeERUttu+2o=;
	b=ROHpT5YQOw0FonLd8nRDrTaI5fBw+Uxpfie5xmX7/nhUqIMObo+bda3A0S6hnGmDGacM
	 ey3+9v0kBcl1rIiblfp9f7I5uNBWsGpH96xutnwtTOsf3RgFCgHek/ZJPYl9Oxn+dz+Ng
	 7Z9qA1RNJjYx+i1bT3ivv7AIM4r8H3N5CH8oNvKYcVC7kGJiPb+um16rY8MA6WaF5UHfN
	 LbubzBrl0KxCh49zMbl0lJUtoLEmt0tkPzXI+VnlAvsAHZH0KVtxHpEj1V5sq2RgZ/XHr
	 DTmO9Un4F/ZVtrEPxRiyGuAs/uYekcg0nsMdYD0SWrO+tnhm4JbINGEqMM9xlwD8H3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJt3Kwfd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22512607EB0B;
	Mon, 21 Dec 2026 17:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJt3Kwfd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 013971F000DE;
	Mon, 21 Dec 2026 17:17:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873433;
	bh=+m7hmJ/OytuL+38nKiXbkEF1ozJCWrqiQeERUttu+2o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OJt3KwfduoG0QzsOzlbmatxPgLyN0KLEgoAUXFFuYbHAVeXBQ/N8ZTYvdWVo0mw4L
	 qZ+bhkdxSt2vnTAbClIXfpnmwJNs/nOctvFkxUM6Ldd3ZxgKmXD37z3sjiMTyPz6sN
	 KbQ7jYJQOB3yQ7xDxvX7aC3k6cZ5v/egS7voKeWuW/MQ9fyu6BlAZ4I8VFsVA5kEPp
	 AqL5709Bvcd0ADyIgsXS3zVz/YGA7EtVFcgb45GiTnvYtsugMPyugXBQGiikztMF6D
	 5aHYhiZgMbvnzvDzGkWig0MxW2oB3sv7hBjCFyGy+r/7+eetu5z/LZI0Apy6GKZC2B
	 EZ+JlNO9scMWQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Niklas Neronin <niklas.neronin@linux.intel.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	mathias.nyman@intel.com,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] usb: xhci: fix 'num_active_eps' accounting on allocation failure
Date: Mon, 21 Dec 2026 11:50:40 -0500
Message-ID: <20261221171316.1184659-125-sashal@kernel.org>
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

From: Niklas Neronin <niklas.neronin@linux.intel.com>

[ Upstream commit 3149e8b3237f58d4dd440fc64c45c93404c4b064 ]

For controllers affected by XHCI_EP_LIMIT_QUIRK, endpoint resources for
the default control endpoint are accounted before the virtual device is
allocated.

If xhci_alloc_virt_device() fails, the slot is disabled and cleanup is
handled through the Disable Slot completion path. However, because no
virtual device is installed in 'xhci->devs', the endpoint accounting
is never released and 'num_active_eps' remains incremented.

As a result, each allocation failure leaks one endpoint from the
driver's accounting.

Fix this by undoing the endpoint reservation when virtual device
allocation fails.

Signed-off-by: Niklas Neronin <niklas.neronin@linux.intel.com>
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
Link: https://patch.msgid.link/20261105175106.241182-6-mathias.nyman@linux.intel.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `3149e8b3237f` to the checked-out **v7.3.6**
tree. A failed virtual-device allocation leaves one endpoint charged
against the controller’s limit of 64. That can make the driver reject a
later USB device even when hardware capacity is available. The five-line
fix applies cleanly, the patched driver object builds, and all 260
isolated accounting checks passed. [Reservation and failure
path](/home/sasha/linux-cve/drivers/usb/host/xhci.c:4204) · [Controller
limit](/home/sasha/linux-cve/drivers/usb/host/xhci-pci.c:351)

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `usb: xhci`. Action `fix`. The stated intent
is to balance `num_active_eps` when virtual-device allocation fails. |
| 1.2 Tags | `Signed-off-by: Niklas Neronin
<niklas.neronin@linux.intel.com>` · `Signed-off-by: Mathias Nyman
<mathias.nyman@linux.intel.com>` · `Link:` to the November 5 submission
· `Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>`.
These are all four trailers. [Linked submission](https://patch.msgid.lin
k/20261105175106.241182-6-mathias.nyman@linux.intel.com) |
| 1.3 Body | The driver reserves the default control endpoint, EP0,
before allocating its virtual device. If allocation fails, there is no
new virtual device for Disable Slot completion to use when releasing
that reservation. The message identifies one leaked accounting unit per
failure. It gives no version, crash trace, or field report. |
| 1.4 Hidden fix | The subject and body explicitly describe a resource-
accounting bug. The consequence for users is that the incorrect count
feeds a real admission check. |

## Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk, one function, one file.
`drivers/usb/host/xhci.c` gains five lines and loses zero, all in
`xhci_alloc_dev()`. |
| 2.2 Before and after | On `xhci_alloc_virt_device()` failure, the old
code warns and jumps to `disable_slot`. The patch first subtracts one
under `xhci->lock` when `XHCI_EP_LIMIT_QUIRK` is set, then takes that
same exit. |
| 2.3 Mechanism | `xhci_reserve_host_control_ep_resources()` increments
by exactly one on success. A rejected reservation jumps directly to
`disable_slot` and bypasses the new decrement. A successful device
allocation retains its charge. [Reservation and
branches](/home/sasha/linux-cve/drivers/usb/host/xhci.c:4263) |
| 2.4 Quality | The guard, amount and lock match the reservation. The
allocator publishes `xhci->devs[slot_id]` only after its allocations
succeed. For an empty slot, Disable Slot completion returns before
releasing endpoints, so it cannot release this reservation a second
time. Regression risk is low. [Allocator](/home/sasha/linux-
cve/drivers/usb/host/xhci-mem.c:969) · [Completion
handler](/home/sasha/linux-cve/drivers/usb/host/xhci-ring.c:1607) |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Sarah Sharp’s `2cf95c18d506`, *Intel xhci: Limit number of
active endpoints to 64*, introduced both the reservation and the failure
jump in 2011. Its first mainline release was v3.0. It is an ancestor of
local `HEAD`. |
| 3.2 Introducing commit | The candidate has no `Fixes:` trailer.
Inspection of `2cf95c18d506` independently confirms the origin. Anfernee
Cao’s separate submission identified the same commit. [Independent submi
ssion](https://lore.kernel.org/stable/20261017111114.1135-1-
anferneemelokc5@gmail.com/) |
| 3.3 Related changes | Two nearby upstream changes matter.
`2f2fe3201029` corrects the slot ID passed on allocation failure.
`d1ec1859f3b8` clears stale accounting after hibernation. Neither
supplies the per-allocation rollback. |
| 3.4 Author | Local history shows Niklas Neronin is a regular xHCI
contributor, including changes to device-context allocation and endpoint
structures. The local maintainers file names Mathias Nyman for xHCI and
Greg Kroah-Hartman for USB. Both signed the candidate. [xHCI
maintainers](/home/sasha/linux-cve/MAINTAINERS:28480) · [USB
maintainers](/home/sasha/linux-cve/MAINTAINERS:28390) |
| 3.5 Prerequisites | The accounting fix stands alone. In v7.3.6, the
error label still passes `udev->slot_id`, which is assigned only after
successful allocation. The candidate returns this invocation’s EP0
charge **before** reaching that label. The sibling fix independently
corrects which hardware slot is disabled. [Local error
label](/home/sasha/linux-cve/drivers/usb/host/xhci.c:4302) · [Slot-ID
patch](https://lore.kernel.org/linux-
usb/20261105175106.241182-3-mathias.nyman@linux.intel.com/) |

## Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` found the October 6 original,
November 2 v2, and November 5 maintainer submission. All three produce
the same patch ID. Michal Pecio initially questioned the leak, then
confirmed it was reproducible. He suggested allocating the virtual
device first and identified the separate slot-ID bug. Neronin discussed
deferring the change, then resubmitted the five-line fix with a clearer
explanation. The November 5 submission was the latest matching version
found. [Pecio’s follow-up](https://lore.kernel.org/linux-
usb/20261006230207.0faaac31.michal.pecio@gmail.com/) · [Author’s
reply](https://lore.kernel.org/linux-usb/36ec399c-46ad-46db-
aeaa-c12354261dc1@linux.intel.com/) ·
[v2](https://lore.kernel.org/linux-
usb/20261102134228.584032-3-niklas.neronin@linux.intel.com/) |
| 4.2 Recipients and review | `b4 dig -w` identified Nyman, Kroah-
Hartman, Neronin and `linux-usb`. The final thread contains an automated
Sashiko review reporting no issues. The commit carries no formal
`Reviewed-by:` or `Tested-by:`. [Final
thread](https://lore.kernel.org/linux-
usb/20261105175106.241182-6-mathias.nyman@linux.intel.com/) |
| 4.3 Bug report | Pecio’s confirmation is independent evidence that the
bug is reproducible. Cao also independently described the leak and the
resulting enumeration failure. Neither discussion establishes field
frequency or an affected-user count. [Reproduction
confirmation](https://lore.kernel.org/linux-
usb/20261006230207.0faaac31.michal.pecio@gmail.com/) · [Independent anal
ysis](https://lore.kernel.org/stable/20261017111114.1135-1-
anferneemelokc5@gmail.com/) |
| 4.4 Series | The candidate was patch 5/5 in Nyman’s final series.
Patch 2/5 corrects the slot ID. The other patches address port-state
flags, PCI ownership and hibernation accounting. The local source and
standalone apply check establish that none is required for this counter
change. [Series cover](https://lore.kernel.org/linux-
usb/20261105175106.241182-1-mathias.nyman@linux.intel.com/) |
| 4.5 Stable discussion | Cao explicitly copied `stable@vger.kernel.org`
on his equivalent proposal. He withdrew it after learning that Neronin
had submitted the same fix. The discussion identifies duplication as the
reason for withdrawal. [Stable-list proposal](https://lore.kernel.org/st
able/20261017111114.1135-1-anferneemelokc5@gmail.com/) ·
[Withdrawal](https://lore.kernel.org/linux-
usb/179251153301.11928.2472677014573396901@gmail.com/) |

## Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Function | `xhci_alloc_dev()` is the sole modified function. |
| 5.2 Callers | It implements the xHCI `.alloc_dev` callback used by
`usb_alloc_dev()` for non-root devices. Direct callers are
`xhci_discover_or_reset_device()` during reallocation and
`xhci_setup_device()` during transaction-error recovery. The ordinary
enumeration path runs in hub workqueue context. [USB core
callback](/home/sasha/linux-cve/drivers/usb/core/usb.c:659) · [Reset
path](/home/sasha/linux-cve/drivers/usb/host/xhci.c:3944) · [Setup
recovery](/home/sasha/linux-cve/drivers/usb/host/xhci.c:4440) |
| 5.3 Callees | `xhci_alloc_dev()` enables a slot, reserves EP0, then
calls `xhci_alloc_virt_device()`. Allocation of the virtual device, its
contexts, or its EP0 ring can fail before publication. Normal endpoint
release counts rings belonging to an installed virtual device.
[Allocation sequence](/home/sasha/linux-cve/drivers/usb/host/xhci-
mem.c:979) · [Release helper](/home/sasha/linux-
cve/drivers/usb/host/xhci.c:3881) |
| 5.4 Reachability | A port connection goes through `hub_port_connect()`
→ `usb_alloc_dev()` → the xHCI callback. If the callback rejects the
device, USB core returns `NULL` and the hub reports `couldn't allocate
usb_device`. A permitted userspace USB reset can also enter reset
handling. An unprivileged user’s ability to force the allocation failure
is unverified. [Hub failure path](/home/sasha/linux-
cve/drivers/usb/core/hub.c:5488) · [USB reset access
checks](/home/sasha/linux-cve/drivers/usb/core/devio.c:1502) |
| 5.5 Sibling pattern | The Configure Endpoint path already returns
reserved endpoints under the same lock when bandwidth reservation,
command queuing, or command completion fails. That provides a local
precedent for the proposed rollback. [Configure Endpoint
rollback](/home/sasha/linux-cve/drivers/usb/host/xhci.c:2997) |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Target and defect | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The Makefile independently reports 7.3.6. The
allocation-failure branch goes directly from the warning to `goto
disable_slot`. [Local branch](/home/sasha/linux-
cve/drivers/usb/host/xhci.c:4279) |
| 6.2 Backport difficulty | `git apply --check --verbose` succeeded with
a two-line offset. The unchanged upstream diff also applied to a
temporary copy of the local source, and Kbuild compiled the resulting
`xhci.o`. No edit to the backport was needed. |
| 6.3 Equivalent fixes | Local history and inspection of the counter’s
writes found no equivalent per-failure rollback. `xhci_mem_cleanup()`
resets the counter during controller teardown, which does not restore
capacity while that controller continues serving devices. [Controller
cleanup](/home/sasha/linux-cve/drivers/usb/host/xhci-mem.c:1995) |

## Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** — the USB xHCI host-controller driver
controls device enumeration. The affected accounting branch is hardware-
specific. |
| 7.2 Activity | The latest 20 local USB host commits include November
fixes for xHCI registration, sideband cleanup and bounce buffers. The
driver is actively maintained. Blame separately establishes the age of
this particular defect. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Users of controllers with `XHCI_EP_LIMIT_QUIRK`.
The local PCI driver explicitly sets it for Intel Panther Point
`8086:1e31`, with a 64-endpoint limit. The local configuration enables
both xHCI and its PCI driver. [Quirk assignment](/home/sasha/linux-
cve/drivers/usb/host/xhci-pci.c:351) · [Device ID](/home/sasha/linux-
cve/include/linux/pci_ids.h:2784) |
| 8.2 Trigger | Slot enable and EP0 reservation must succeed, then
virtual-device allocation must fail. Each such failure costs one unit of
usable capacity. Timing between concurrent operations is unnecessary for
the imbalance. Its frequency in production is unknown. |
| 8.3 Severity | **MEDIUM** — a functional loss on the affected
controller. Once the inflated count reaches the cap, a later device can
fail enumeration. Endpoint configuration checks the same counter and can
also reject otherwise valid requests. [EP0 admission
check](/home/sasha/linux-cve/drivers/usb/host/xhci.c:4206) · [Endpoint
configuration check](/home/sasha/linux-cve/drivers/usb/host/xhci.c:2271)
|
| 8.4 Risk versus benefit | The benefit is concrete for affected users
because a transient allocation failure can impair later devices.
Regression risk is low because the patch reverses exactly one successful
charge, under its existing lock, on one failure branch. |

## Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the independently
confirmed defect, the verified enumeration impact, the longstanding
local code, the clean application, and the build and accounting-test
results. The limiting factors are the hardware-specific trigger, unknown
field incidence, and lack of a physical-controller test of the patched
kernel. The separate slot-ID bug does not prevent this rollback from
working.

**9.2 Record:** Applying the requested criteria to the local tree gives
the following results. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Exact inverse of the
reservation. The patched object built and an isolated test of the actual
patched accounting code passed all 260 cases. |
| Fixes a real user-affecting bug | **PASS** | Independent reproduction
confirmation and a verified path from a false limit check to failed
enumeration. |
| Important issue | **PASS** | Loss of usable controller capacity can
prevent later devices from functioning. |
| Small and contained | **PASS** | Five added lines in one existing
error branch. |
| No new feature or API | **PASS** | Only an internal counter update
under the existing controller lock. |
| Applies to the local tree | **PASS** | Clean application and
successful compilation against v7.3.6. |

**9.3 Record:** No exception is needed. This fixes accounting in an
existing hardware-quirk path.

**9.4 Record:** Backport the five-line change to v7.3.6 as supplied.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject in path-limited upstream history. `git
show` and trailer extraction verified the author, message, link and
three sign-offs. |
| 2 | Compared the supplied blob IDs and inspected the upstream hunk and
`--numstat`. Confirmed `+5/−0`, the quirk guard, lock pair, decrement
and placement before the error jump. |
| 3 | Blamed the reservation, increment and failure jump in `HEAD` and
the candidate parent. Inspected `2cf95c18d506` and checked ancestry
against the release boundary and `HEAD`. Read the latest 20 file
commits, the author’s subsystem history, `MAINTAINERS`, and the slot-ID
and hibernation commits. |
| 4 | Ran `b4 dig -c`, `-a`, `-w` and `-m`. Matched the three mailed
diffs with `git patch-id --stable`. Direct web opens failed, and some
auxiliary `b4` lookups returned HTTP 503. The saved final thread,
downloaded original and v2 mailboxes, and `lei` searches provided the
cited messages. A stable-list body search found Cao’s differently titled
proposal. |
| 5 | Traced callers using `git grep` and direct source reads across USB
core, xHCI allocation, slot completion and resource release. Checked the
virtual-device publication point, the empty-slot return, USB reset
access checks and sibling rollback paths. |
| 6 | Verified the tag, commit and Makefile version. Compared the local
file with the candidate parent, searched local related-fix history,
checked ancestry, and ran the clean-apply check. Compiled a patched
temporary copy and confirmed the resulting object contains
`xhci_alloc_dev`. The tracked checkout remained clean. |
| 7 | Read the USB and xHCI maintainer entries, driver Kconfig and the
latest 20 path-limited USB host commits. |
| 8 | Checked the PCI quirk, numeric ID, local configuration, both
admission checks, hub failure handling and teardown reset. These
establish the hardware scope and user-visible consequence. |
| 9 | Read the local stable rules. Ran the extracted patched reservation
helper and allocation branch over initial counts 0–64, with the quirk on
and off and allocation set to succeed or fail. All 260 cases passed
checks on the final count, allocation attempt, return value and balanced
mock lock. **Unverified:** patched-kernel behavior on physical Panther
Point hardware, field incidence, and deliberate triggering by an
unprivileged process. |

**YES**

 drivers/usb/host/xhci.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index e1d13f800c3c0..e2d173eba5e4b 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -4245,6 +4245,11 @@ int xhci_alloc_dev(struct usb_hcd *hcd, struct usb_device *udev)
 	 */
 	if (!xhci_alloc_virt_device(xhci, slot_id, udev, GFP_NOIO)) {
 		xhci_warn(xhci, "Could not allocate xHCI USB device data structures\n");
+		if (xhci->quirks & XHCI_EP_LIMIT_QUIRK) {
+			spin_lock_irqsave(&xhci->lock, flags);
+			xhci->num_active_eps -= 1;
+			spin_unlock_irqrestore(&xhci->lock, flags);
+		}
 		goto disable_slot;
 	}
 	vdev = xhci->devs[slot_id];
-- 
2.53.0

