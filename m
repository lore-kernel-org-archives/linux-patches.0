Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875133;
	b=L8xDRw15w3l7CNmDF0Hv90uwezSJzWM2+iTzZNr+1BYPnwSVvCV70LYA5L3Hdit7L/RF
	 05nO3ItdY+CWY/0f90zmkHtaqBcNMFDCVbpwiG1LUanoBVQk7tuyOJKQ8fzVepp0GMs1u
	 PYLFWGUEkr/cnduPmGJ0W8wsY5/NnC/F/8rjdw7DE2UYySItNmBE7pTsgb3hK2RwoHx/I
	 LHx403H4UcGY3gLQFHaMgLyMwpLFiVY1MMP0CmQ3VugqzBktkWTrnKE08eGA2nFN1Fzs1
	 9+1MQeEbUSDXbyZmAahZP0p8f/Edh2zyjSsdBm5D0UtBHH6a11vEmCJV50Y5I3EzYgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875133;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ZwQXdi5FMSAe7Ws5G1NQ1VLERFhYOfFADdAdrQ9smHc=;
	b=lN/dnCJWWbo0KFeh+jzdthUMKMvV+zyexInP4pwbZYAwre3SJMOXSMAsRa5JuLgLoYBf
	 qrpcv98PzQYcZF9tYwANnwwIGx1K2p9WVQ7rlj79ZgA/U2xCq0F6HIzdfQxp5G2B0Fusm
	 w9GwGeHtuzx5hFK2ahrXniqKvFnv1uACGtH9cLUTk1VNgRzFjQY26o48BBHT4Wae06AWx
	 ikk+bLQ95fqo4oEf9wD797uzRyM7ocvR4zirUDVGiRvCYhytUF2SBvT0cu3/Kab/OrG2J
	 GehE3xVT5+d5nmZbzsOgutasyWM9RsZ97761qdrid9YBcdjyjaM7203VT0/X+Nr6JnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OxGtXvHY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 361A160CD564;
	Mon, 21 Dec 2026 17:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OxGtXvHY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E0C91F008B4;
	Mon, 21 Dec 2026 17:45:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875133;
	bh=ZwQXdi5FMSAe7Ws5G1NQ1VLERFhYOfFADdAdrQ9smHc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OxGtXvHYV2kWfz7rO7GwQ4VIAC16i18IUZBQT46hjkk8zl2HIotrLrniVYbDRODyE
	 z4csdWmtl1WhQIocSQDOBgFpNHIH2OWqOAq/n4JN5qRWfVV75lu7AycJ/9ua0vn0Mu
	 kp8OQ+KT2h9Jlk5CWZzN++zDqiosT6dsw1P9cOeKouGINPRY9BsptBxzFeAOlF6ug2
	 0DNK2VIDcQobk1F6tgq8EAqLnlhJFWgbTeGHz/cVnrN/l4j+sxryG+sEazgpapqx4F
	 7WYAtLuhbCTLdqZS7sHjvcJbem49tFJgyz7Gylzl0Z+Dy6cCL9M/IxLd5e3Jgr2CmV
	 OtuHiLgWOQ3LQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Shaikh Kamaluddin <shaikhkamal2012@gmail.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Anisa Su <anisa.su@samsung.com>,
	Li Ming <ming.li@zohomail.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	vishal.l.verma@intel.com,
	ira.weiny@intel.com,
	bwidawsk@kernel.org,
	dan.j.williams@intel.com,
	linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] cxl/events: Return IRQ_NONE when no event is pending
Date: Mon, 21 Dec 2026 12:06:15 -0500
Message-ID: <20261221171316.1184659-1060-sashal@kernel.org>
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

From: Shaikh Kamaluddin <shaikhkamal2012@gmail.com>

[ Upstream commit a8c458611a7daf67ffd9088088aeb28626135a92 ]

CXL event interrupts may share an MSI/MSI-X vector with other event
logs or device features. Consequently, cxl_event_thread() is registered
with IRQF_SHARED and must determine whether the event-log facility
claimed the interrupt.

The handler masks the Device Event Status register to the event logs
supported by the driver. However, when no supported status bit is set,
it exits the processing loop and still returns IRQ_HANDLED. This
incorrectly reports that the interrupt was claimed and prevents the
generic spurious-interrupt detector from accounting it as unhandled.

Track whether the CXL event handler claimed the interrupt and return
IRQ_NONE when no supported event is detected. If no handler sharing the
vector claims a sustained interrupt storm, the generic spurious-
interrupt detector can eventually identify and disable the affected
IRQ.

Signed-off-by: Shaikh Kamaluddin <shaikhkamal2012@gmail.com>
Reviewed-by: Alison Schofield <alison.schofield@intel.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Anisa Su <anisa.su@samsung.com>
Reviewed-by: Li Ming <ming.li@zohomail.com>
Link: https://patch.msgid.link/20260912093815.14455-1-shaikhkamal2012@gmail.com
Signed-off-by: Dave Jiang <dave.jiang@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `a8c458611a7d` to the checked-out **Linux
v7.3.6** tree. Its CXL event thread claims an interrupt even when it
finds no supported event. I verified the consequence using the local
IRQ-core code: at the spurious-interrupt threshold, the false claim
suppresses the IRQ-disable decision. With the patch, an empty CXL wakeup
allows that decision, while a genuine claim by another handler still
counts. The patch applies cleanly and the patched driver object builds.
[CXL event handler](/home/sasha/linux-cve/drivers/cxl/pci.c:513) ·
[Threaded IRQ accounting](/home/sasha/linux-
cve/kernel/irq/manage.c:1143) · [Spurious-interrupt
detector](/home/sasha/linux-cve/kernel/irq/spurious.c:222)

### Phase 1 — Commit message

1.1 **Record:** Subsystem `cxl/events`, action `Return`. The intended
change is to return `IRQ_NONE` when the event thread sees no supported
event-log status bit.

1.2 **Record:** The committed trailers are:

| Trailer | Value |
|---|---|
| Signed-off-by | Shaikh Kamaluddin `<shaikhkamal2012@gmail.com>` |
| Reviewed-by | Alison Schofield `<alison.schofield@intel.com>` |
| Reviewed-by | Jonathan Cameron `<jonathan.cameron@oss.qualcomm.com>` |
| Reviewed-by | Anisa Su `<anisa.su@samsung.com>` |
| Reviewed-by | Li Ming `<ming.li@zohomail.com>` |
| Link | [September 12 v2 submission](https://patch.msgid.link/202609120
93815.14455-1-shaikhkamal2012@gmail.com) |
| Signed-off-by | Dave Jiang `<dave.jiang@intel.com>` |

There are no `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or `Cc`
trailers in the commit.

1.3 **Record:** The author describes a false interrupt claim on a shared
MSI/MSI-X vector. A zero masked status ends the loop, but the handler
still reports success. The stated consequence is incorrect spurious-
interrupt accounting. The message supplies no affected kernel version,
crash trace, reproducer, or field incident. [Original submission](https:
//patch.msgid.link/20260912093815.14455-1-shaikhkamal2012@gmail.com)

1.4 **Record:** The correctness change is explicit. The part that needs
tracing is why the return value matters: the IRQ core uses it to decide
whether any threaded handler serviced the interrupt. [IRQ thread return
handling](/home/sasha/linux-cve/kernel/irq/manage.c:1143)

### Phase 2 — Diff

2.1 **Record:** One file, `drivers/cxl/pci.c`, with **4 insertions and 1
deletion**. Only `cxl_event_thread()` changes. The vector-allocation and
registration functions in the supplied context are untouched.

2.2 **Record:** The first edit initializes `handled` to false. The
second sets it after a nonzero masked status and uses it at return. An
empty first read therefore returns `IRQ_NONE`. A supported status
followed by a zero read returns `IRQ_HANDLED`. This distinction matters
because a zero read is also how a successful drain normally ends.
[Handler and drain loop](/home/sasha/linux-cve/drivers/cxl/pci.c:513)

2.3 **Record:** This is an IRQ ownership and accounting bug. `handled`
records whether the device advertised a supported event during this
invocation. It makes no claim about whether every mailbox operation
succeeded. [Event-record retrieval](/home/sasha/linux-
cve/drivers/cxl/core/mbox.c:1063)

2.4 **Record:** Regression risk is low. The flag is local to one
invocation. The diff preserves the status mask, mailbox calls,
rescheduling, and loop termination. Scripted tests confirmed the same
drain calls for supported events before and after the change.

### Phase 3 — Git history

3.1 **Record:** `git blame` attributes the zero-status break and
unconditional return to `a49aa8141b65`, **“cxl/mem: Wire up event
interrupts.”** Its original diff introduced both. Ancestry checks place
it after v6.2, in v6.3-rc1 and v6.3, and in the checked-out `HEAD`.

3.2 **Record:** The committed patch has no `Fixes` target. The v1
submission named `a49aa8141b65`, independently matching blame.
Subsequent changes added oneshot handling (`5a84711fd734`) and
simplified threaded registration (`08b8a8c05423`). The unconditional
return survived both. [v1 submission](https://patch.msgid.link/202609061
55705.13252-1-shaikhkamal2012@gmail.com)

3.3 **Record:** Recent local file history includes `70986b02d57c`, which
moved event setup before PMU setup, and `5224ef91eaf0`, which changed
dport lookup. Comparing the candidate’s parent with local `HEAD` showed
differences outside the event handler. Neither change is a prerequisite.

3.4 **Record:** Shaikh Kamaluddin has other CXL contributions in local
history, including `2850d37994f6` and `4ee75140669c`. The local
`MAINTAINERS` entry lists reviewers Alison Schofield and Jonathan
Cameron and committer Dave Jiang as CXL maintainers, and Li Ming as a
designated reviewer. [CXL maintainers](/home/sasha/linux-
cve/MAINTAINERS:6563)

3.5 **Record:** The patch adds no helper, field, or external dependency.
The v2 submission is standalone, and the exact diff applies to the local
file. [v2 submission](https://patch.msgid.link/20260912093815.14455-1-
shaikhkamal2012@gmail.com)

### Phase 4 — Mailing-list evidence

4.1 **Record:** I verified v1 on September 6 and v2 on September 12.
Jonathan Cameron questioned the practical impact. The author confirmed
that no interrupts were lost and explained the deferred accounting
error. Li Ming pointed out why returning `IRQ_NONE` immediately at the
zero read would mishandle a successful drain. The v2 changelog reports a
rebase and revised explanation with no code change. Four reviewers
endorsed v2. I found no NAK or stable nomination in either candidate
thread. [v1 discussion](https://lore.kernel.org/linux-
cxl/20260906155705.13252-1-shaikhkamal2012@gmail.com/T/) · [v2
discussion](https://lore.kernel.org/linux-
cxl/20260912093815.14455-1-shaikhkamal2012@gmail.com/T/)

4.2 **Record:** The recipient lists included the CXL maintainers,
`linux-cxl`, and `linux-kernel`. The v2 headers also include Anisa Su
and Ben Cheatham. The four review trailers correspond to replies in the
v2 thread. [v2 thread and headers](https://lore.kernel.org/linux-
cxl/20260912093815.14455-1-shaikhkamal2012@gmail.com/T/)

4.3 **Record:** The commit link leads to patch review. I found no user
or hardware report of a sustained **zero-status** interrupt storm there.
Anisa Su did report a sample-device failure in a related thread, but
that device kept a status bit **set**. This patch would continue down
the existing drain path in that case. The reported CPU consumption and
unbind hang therefore provide no evidence of a failure fixed by this
candidate. [Anisa Su’s hardware report](https://lore.kernel.org/linux-
cxl/apfd9eH0cVxMJJ5F@4470NRD-ASU.ssi.samsung.com/)

4.4 **Record:** Su’s earlier four-patch series included a similar IRQ
return change as patch 4. Cameron supported restoring spurious detection
on shared vectors. Kamaluddin’s submission works with the existing drain
loop and requires none of that series. Review also raised separate
drain-loop and mailbox-validation concerns, outside this diff. [Earlier
series discussion](https://lore.kernel.org/linux-
cxl/20260908232626.064abcf2@jic23-huawei/) · [Candidate
review](https://lore.kernel.org/linux-
cxl/20260912093815.14455-1-shaikhkamal2012@gmail.com/T/)

4.5 **Record:** A separate stable-list request or objection remains
**unverified**. Direct stable-archive queries returned HTTP 403, a
mirror returned 503, and web search returned no result. I gave this no
weight in the decision.

### Phase 5 — Code semantics

5.1 **Record:** `cxl_event_thread()` is the sole modified function.

5.2 **Record:** `cxl_event_req_irq()` passes the callback to
`cxl_request_irq()`, which requests a threaded IRQ with a default
primary handler and `IRQF_SHARED | IRQF_ONESHOT`. Setup requests
handlers for the informational, warning, failure, and fatal logs using
the device’s interrupt policy. The IRQ thread invokes the callback.
[Registration](/home/sasha/linux-cve/drivers/cxl/pci.c:99) · [Per-log
setup](/home/sasha/linux-cve/drivers/cxl/pci.c:603)

5.3 **Record:** The handler calls `readl()`, masks to the four supported
log bits, calls `cxl_mem_get_event_records()` for nonzero status, and
calls `cond_resched()`. The retrieval path reads, traces, and clears
records under the event-log lock. [Supported bits](/home/sasha/linux-
cve/drivers/cxl/cxl.h:191) · [Mailbox processing](/home/sasha/linux-
cve/drivers/cxl/core/mbox.c:1063)

5.4 **Record:** The setup chain is `cxl_pci_probe()` →
`cxl_event_config()` → `cxl_event_irqsetup()` → `cxl_event_req_irq()`.
At interrupt time, the default primary handler wakes the thread.
`irq_thread_fn()` increments `threads_handled` on `IRQ_HANDLED`. When
accounting is deferred, `note_interrupt()` checks on a subsequent
interrupt whether that counter advanced. This is a device IRQ path. I
verified no direct unprivileged userspace trigger.
[Probe](/home/sasha/linux-cve/drivers/cxl/pci.c:896) · [Thread
dispatch](/home/sasha/linux-cve/kernel/irq/manage.c:1143) · [Deferred
accounting](/home/sasha/linux-cve/kernel/irq/spurious.c:271)

5.5 **Record:** Two nearby handlers use the same ownership convention.
`cxl_pci_mbox_irq()` returns `IRQ_NONE` when background completion is
absent. `cxl_pmu_irq()` does so when no counter overflowed. Local commit
`8ea9c33d48f2` introduced the mailbox-side correction. [Mailbox
handler](/home/sasha/linux-cve/drivers/cxl/pci.c:123) · [PMU
handler](/home/sasha/linux-cve/drivers/perf/cxl_pmu.c:910)

### Phase 6 — Local-tree applicability

6.1 **Record:** `git describe HEAD` identified **v7.3.6**, commit
`1a0388846138e`; the Makefile independently reports 7.3.6. The local
event thread still breaks on zero status and unconditionally returns
`IRQ_HANDLED`. [Local return statement](/home/sasha/linux-
cve/drivers/cxl/pci.c:534)

6.2 **Record:** `git apply --check --verbose` passed. I then applied the
exact diff to a temporary copy of the local source, enabled
`CONFIG_CXL_BUS=y` and `CONFIG_CXL_PCI=y` in an isolated build
configuration, and built `drivers/cxl/pci.o` for x86-64. `nm` confirmed
that the built object contains `cxl_event_thread`. No backport
adjustment was needed.

6.3 **Record:** The local mailbox fix and probe-order change address
different behavior. The live event-handler body establishes that this
checkout has no equivalent fix. [Local handler](/home/sasha/linux-
cve/drivers/cxl/pci.c:513)

### Phase 7 — Subsystem context

7.1 **Record:** **IMPORTANT, driver-specific.** The affected component
is PCI manageability for CXL memory devices. Its return value feeds the
generic IRQ core, but the patch changes only the CXL callback. [Driver
configuration](/home/sasha/linux-cve/drivers/cxl/Kconfig:22)

7.2 **Record:** The subsystem is actively maintained. The last 20 local
`drivers/cxl/` commits include PCI, mailbox-adjacent, port, region, and
locking fixes. Blame independently establishes the age of this
particular handler.

### Phase 8 — Impact and risk

8.1 **Record:** The affected population is systems using the CXL PCI
driver with OS-owned event reporting and available device interrupts.
`cxl_event_config()` checks native error ownership and IRQ availability
before registering the event handlers. [Configuration
gates](/home/sasha/linux-cve/drivers/cxl/pci.c:647)

8.2 **Record:** An empty masked status on invocation is sufficient for a
false CXL claim. If another handler legitimately claims the vector,
aggregate handling remains correct. Storm containment becomes relevant
when repeated interrupts would otherwise go unclaimed. Field frequency
and unprivileged triggerability are unverified.

8.3 **Record:** The verified failure is incorrect accounting that can
defeat storm containment. The local detector can disable an IRQ when its
100,000-count window closes with more than 99,900 unhandled interrupts.
In an isolated threshold test, the original handler’s empty claim
suppressed that decision. With the patch, the core reached the disable
branch only when neither simulated handler claimed the IRQ. I rate the
accounting failure **medium severity**, with a more consequential loss
of protection during a sustained storm. No production hang or event loss
was established. [Threshold and disable action](/home/sasha/linux-
cve/kernel/irq/spurious.c:334)

8.4 **Record:** **Positive benefit-to-risk balance.** The benefit is
preserving an existing kernel recovery decision for otherwise unclaimed
interrupts. The risk is low because the driver still claims every
invocation that observes a supported bit, and the IRQ core continues to
honor other handlers’ claims.

### Phase 9 — Stable decision

9.1 **Record:** Evidence for backporting includes the exact local
defect, a demonstrated effect on the detector, independent subsystem
review, clean applicability, successful compilation, and return-path
tests. The strongest counterweight is the limited field evidence.
Reviewers described this as hardening, and no affected production device
was identified. Field incidence, hardware validation, and separate
stable-list discussion remain unverified.

9.2 **Record:** I applied the six requested criteria against the local
stable rules. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:11)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Patched object built. Scripted
handler and IRQ-accounting tests passed. |
| Fixes a real bug affecting users | PASS | An empty invocation falsely
advances the handled counter used for this device IRQ. |
| Important issue | PASS | A false claim can suppress the kernel’s
decision to disable a persistently unclaimed IRQ. |
| Small and contained | PASS | Four insertions and one deletion in one
callback. |
| No new feature or API | PASS | Uses the existing shared-IRQ return
contract. |
| Applies to the local tree | PASS | Exact diff applied and compiled
against v7.3.6. |

9.3 **Record:** No exception category applies. This qualifies on the
IRQ-accounting correction itself.

9.4 **Record:** The decisive evidence is the different IRQ-core outcome
for the same empty CXL wakeup, together with preserved handling when CXL
or a peer has real work. That supports inclusion in this checkout
without relying on a claimed field crash.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject in `origin/master` after local `master`
returned no match. `git show` verified the commit identity, author,
committer, body, and trailers. |
| 2 | Inspected the unified diff and `--numstat`. Confirmed one
callback, +4/−1, and a flag that survives the final zero read. |
| 3 | Ran line-range blame, inspected the introducing and related
commits, checked release and `HEAD` ancestry with `merge-base --is-
ancestor`, and ran path-limited file, author, and subject histories.
Cross-checked reviewer roles in `MAINTAINERS`. |
| 4 | `b4 dig -c` matched v2 by patch ID. `-a` surfaced v1 and `-w`
returned v1 recipients. Web fetch and b4’s mbox fetch encountered access
errors. Direct lore mbox downloads recovered the 11-message v1 thread,
9-message v2 thread, and 17-message related thread. I checked headers,
revisions, reviews, objections, hardware reports, and stable mentions.
The separate stable-archive search remained inconclusive. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and direct source
reads to trace registration, dispatch, status masks, mailbox operations,
sibling handlers, and deferred accounting. |
| 6 | Checked `git describe`, `HEAD`, Makefile version fields, local
source, candidate-parent differences, related-fix history, clean
application, isolated object build, and object symbol. A final diff
check confirmed the checkout’s `drivers/cxl/pci.c` was untouched. |
| 7 | Read CXL Kconfig, Kbuild, and `MAINTAINERS`; inspected the latest
20 path-limited subsystem commits. |
| 8 | Compiled the original and patched handler bodies with mocked MMIO
and mailbox calls. **62 status sequences per version** checked empty,
reserved-only, supported, mixed, and repeated reads. **Four additional
cases per version** used the local `irq_thread_fn()` and
`note_interrupt()` bodies with mocked IRQ state at the disable
threshold. An initial harness compile exposed a stub-signature mismatch;
after correction, all cases passed. These were software tests. No
physical IRQ was raised or disabled. |
| 9 | Compared the verified behavior and scope with the checked-out
stable rules. The decision does not depend on field prevalence, a
production crash, or a stable nomination. |

**YES**

 drivers/cxl/pci.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/cxl/pci.c b/drivers/cxl/pci.c
index d51f00d4a7a70..3d2cb0fc61b40 100644
--- a/drivers/cxl/pci.c
+++ b/drivers/cxl/pci.c
@@ -515,6 +515,7 @@ static irqreturn_t cxl_event_thread(int irq, void *id)
 	struct cxl_dev_id *dev_id = id;
 	struct cxl_dev_state *cxlds = dev_id->cxlds;
 	struct cxl_memdev_state *mds = to_cxl_memdev_state(cxlds);
+	bool handled = false;
 	u32 status;
 
 	do {
@@ -527,11 +528,13 @@ static irqreturn_t cxl_event_thread(int irq, void *id)
 		status &= CXLDEV_EVENT_STATUS_ALL;
 		if (!status)
 			break;
+
+		handled = true;
 		cxl_mem_get_event_records(mds, status);
 		cond_resched();
 	} while (status);
 
-	return IRQ_HANDLED;
+	return handled ? IRQ_HANDLED : IRQ_NONE;
 }
 
 static int cxl_event_req_irq(struct cxl_dev_state *cxlds, u8 setting)
-- 
2.53.0

