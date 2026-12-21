Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874433;
	b=216fd0RZC3KUHnmiQdQArAUl+H9PiYnNROnBBDLNUVp30I7NFLNMUMsMxUSi93lSBLrr
	 4tud1cj9hXSCPFIBrhvFty/Uuk+uYUhl1mmyxE1X4ZqhF4g6zk5jCdXIUfJrKGyB1atft
	 JH47zf8cXgqaoMkJnfbjrCwionwhS6HlYhUzf2Jqc8/eNdwM2UI+qcoQJ15pqX7ovAdNR
	 o3eS6gGyzUUrrdKqipv0XmELLcf6r7sBTvkD1uLWmuEa9LJ8zMAOhCNStp5tDbth8BPEj
	 dOoWzZ9ot4R1fNmafWUxYN7P8JplYQRvkKhOPHpvtIwRkpK3gX1G1kvP1ru8chxe4KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=kk5j8Wp6S4lw2EA+iywxMr5HnjfUgCfgHSMazLcTGtw=;
	b=VNfHwt9fbi8+KcFBbZi7PdI1PjEvChWdH9xzVSy4l5qXmdNRR0PHIPw5VcaAS7ozTx3j
	 Hjb/F9IFblRezoHY4NtXAgG5MBGLxQOhGR7Jj3178YiDZsz1i0KjsqdjAdVBlxMad/DRl
	 tzJ6FBzFsOpb00riblpa/yQSf/csDu1Kwa33H5MNoT30HjLl/MNvGTpfJuCabG3Dvusqt
	 WlOhur9b1km8CxD8CmBnX2qIM5Bh/xyDy19AwIN1H672jGVWOpewUP030iE9UOBpMJGqG
	 0Av6iCgjWw9tOFQKP44Yu38d2Of6dOZwMdccuNgKzbog1AjirfDRXg6BGxUlnLimfAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C2U91C70;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC2E760A6F52;
	Mon, 21 Dec 2026 17:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C2U91C70
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D68D1F000DD;
	Mon, 21 Dec 2026 17:33:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874433;
	bh=kk5j8Wp6S4lw2EA+iywxMr5HnjfUgCfgHSMazLcTGtw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C2U91C70HMElLaWmnWJEL94f2T/kDKpmMf+gDlhxVf7QwWagZlhNaBBpf7ppBgVGr
	 k+PHpwZZLb+vvwdx5D8zuecn4JLpAucP0fN0kO4mpUi5mURY4f59MXKOGeqd8wGUEO
	 62I2MD2vUq7DzhB0xEKmJIAhJa1JDA9UL0Zw41GMBrsNun9sQmh/UhmYlSS/yeywr7
	 w5NgmkgzJPPqZ0XwicsYkBG8tu3CDLBqWzJ4SJTTp58UZlbcIHDmhjiYGoDjNy5MKb
	 vYefb0AKdJ+HUMVuMf2pnyQIRF89dgXaPT802HwIKBpQdjy5RBQVGlCJAGqcgZts+u
	 Qgl51IiuTpjlA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Devarjya Purkayastha <unseentactician27062006@gmail.com>,
	Indrath <indrathftw@gmail.com>,
	Jason Gerecke <jason.gerecke@wacom.com>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	ping.cheng@wacom.com,
	jikos@kernel.org,
	benjamin.tissoires@redhat.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] HID: wacom: Prevent NULL dereference in wireless work
Date: Mon, 21 Dec 2026 11:59:34 -0500
Message-ID: <20261221171316.1184659-659-sashal@kernel.org>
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

From: Devarjya Purkayastha <unseentactician27062006@gmail.com>

[ Upstream commit 7220fddb3fc17cef19351cc9d12b6c9bc37a3b50 ]

wacom_wireless_work() assumes that the active USB configuration has
three interfaces and unconditionally accesses interface[1] and
interface[2].

A malformed configuration with fewer interfaces can therefore cause a
NULL pointer dereference in the wireless workqueue. Return early unless
the configuration has at least three interfaces.

Reported-by: Indrath <indrathftw@gmail.com>
Signed-off-by: Devarjya Purkayastha <unseentactician27062006@gmail.com>
Reviewed-by: Jason Gerecke <jason.gerecke@wacom.com>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `7220fddb3fc1` to the checked-out Linux v7.3.6 tree.** A
reporter observed a kernel oops in `wacom_wireless_work()` with a one-
interface receiver. The local worker makes the same unchecked accesses.
The patch applies cleanly, and its one-line guard returns before either
access. The patched driver object built successfully, and an isolated
test of the guard passed all 257 cases. [Original bug report](https://lo
re.kernel.org/r/CAGFfo9K1+WJjuKsSgx+ezLnzcZ+gPFXDBQmZ8W6dDC-oHbd-
iA@mail.gmail.com) · [Local worker](/home/sasha/linux-
cve/drivers/hid/wacom_sys.c:2605)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `HID: wacom`. Action `Prevent`. The stated
intent is to prevent a NULL dereference in the wireless worker. |
| 1.2 Tags | `Reported-by: Indrath <indrathftw@gmail.com>` · `Signed-
off-by: Devarjya Purkayastha <unseentactician27062006@gmail.com>` ·
`Reviewed-by: Jason Gerecke <jason.gerecke@wacom.com>` · `Signed-off-by:
Jiri Kosina <jkosina@suse.com>`. These are the four trailers. |
| 1.3 Body | The author describes a receiver configuration with fewer
than three interfaces. The worker assumes stylus and touch siblings
exist and dereferences their slots. The message gives no affected
version or crash trace. The separate reporter email supplies the trace.
|
| 1.4 Hidden fix | The subject and body explicitly identify the fault,
its cause, and the intended early return. |

### Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/hid/wacom_sys.c`, one hunk,
`+1/−1`, entirely inside `wacom_wireless_work()`. |
| 2.2 Execution flow | After `wacom_destroy_battery()`, the old guard
returned only for a NULL `usbdev`. The new guard also returns when
`usbdev->config->desc.bNumInterfaces < 3`. A count of three still
reaches normal receiver handling. |
| 2.3 Mechanism | This is a NULL interface-pointer dereference. USB core
stores the parsed interface count and populates that many entries. Slots
1 and 2 are within a fixed-size array, but an unpopulated slot contains
NULL. `usb_get_intfdata()` accesses the supplied interface’s device.
[USB configuration parser](/home/sasha/linux-
cve/drivers/usb/core/config.c:794) · [Interface
accessor](/home/sasha/linux-cve/include/linux/usb.h:279) |
| 2.4 Fix quality | Three is the minimum count for slot 2. The check
reads the count from the same configuration the worker indexes. One
qualification matters: `usbdev->config` points to the first
configuration, while `usbdev->actconfig` identifies the active one. A
sufficient count also does not establish that a sibling is bound. Those
limitations already exist in the worker. [USB field
definitions](/home/sasha/linux-cve/include/linux/usb.h:599) · [Wacom
maintainer review](https://lore.kernel.org/r/CANRwn3SF3Ywm_eLvH0H2J7960C
e0fngh0ToBJPiRnGjk_9ravw@mail.gmail.com) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | Blame attributes the two lookups to
`a2f091af75c6`, which moved the function in 2016. Following the accesses
through the old input-driver path found their introduction in
`16bf288c4be6`, *Input: wacom - create inputs when wireless connect*.
Ancestry places it in v3.4, outside v3.3, and in the local `HEAD`. |
| 3.2 Fixes target | The candidate has no `Fixes:` trailer. The
introducing commit was identified independently from the source history.
|
| 3.3 Related changes | `471d17148c8b` moved the driver to HID.
`720ac467204a` later added the existing NULL-`usbdev` guard for non-USB
devices. Recent local changes include shared-sibling lifecycle work in
`f1fb9f9087c7`. The local worker still contains both unchecked lookups.
|
| 3.4 Author | The scoped `origin/master` HID author search from January
2025 found only this commit by Devarjya Purkayastha. The listed Wacom
maintainer who reviewed it is Jason Gerecke.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:11665) |
| 3.5 Prerequisites | No prerequisite was identified. Every expression
used by the patch exists locally, and the local file is byte-identical
to the candidate’s parent file. |

### Phase 4 — Mailing lists and bug report

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the exact patch ID and
found one revision, v1. Sashiko flagged active-configuration and
sibling-binding concerns. Gerecke acknowledged that addressing them
would require wider changes and gave `Reviewed-by`. Kosina acknowledged
application upstream. The four-message thread contains no NAK or stable
nomination. [Submission and thread](https://lore.kernel.org/r/2026103017
3108.45408-1-unseentactician27062006@gmail.com) · [Automated
review](https://lore.kernel.org/r/sashiko-outbox-191355@kernel.org) |
| 4.2 Recipients | `b4 dig -w` listed Wacom maintainers Ping Cheng and
Jason Gerecke, HID maintainers Jiri Kosina and Benjamin Tissoires,
`linux-input`, `linux-kernel`, the author, and the reporter. Gerecke
supplied the substantive maintainer review. [Review](https://lore.kernel
.org/r/CANRwn3SF3Ywm_eLvH0H2J7960Ce0fngh0ToBJPiRnGjk_9ravw@mail.gmail.co
m) |
| 4.3 Bug report | On October 19, Indrath reported independently
reproducing a kernel NULL-pointer oops on a Debian kernel. The trace
names `wacom_wireless_work` as both the workqueue function and the fault
location. One reporter was verified. Gerecke requested logs privately. A
patched-device test result was not present in the public exchanges
found. [Bug report](https://lore.kernel.org/r/CAGFfo9K1+WJjuKsSgx+ezLnzc
Z+gPFXDBQmZ8W6dDC-oHbd-iA@mail.gmail.com) · [Maintainer
response](https://lore.kernel.org/r/CANRwn3Q8XOPThFUfQb4CPUf20o3ehnDN--
76i9K1ZHSs-W+tMw@mail.gmail.com) |
| 4.4 Series | The submission was a standalone patch. The revision
search and author/subject archive search found no companion patch or
newer revision. |
| 4.5 Stable discussion | Stable-list searches for the patch subject,
the original report subject, and the worker with the report terms
returned no matches. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Modified function | `wacom_wireless_work()` is the sole modified
function. |
| 5.2 Callers | `wacom_probe()` registers the callback with `INIT_WORK`.
`wacom_wireless_irq()` requests that work on a receiver connection-state
change, and `wacom_schedule_work()` queues it. Execution occurs in
workqueue context. [Probe](/home/sasha/linux-
cve/drivers/hid/wacom_sys.c:2966) · [Queue helper](/home/sasha/linux-
cve/drivers/hid/wacom.h:185) |
| 5.3 Callees | The worker destroys the monitor battery, obtains each
sibling’s HID and Wacom driver data, and releases sibling resources. On
a recognized connection it can stop and re-register the appropriate HID
devices. The guard precedes the first sibling lookup.
[Worker](/home/sasha/linux-cve/drivers/hid/wacom_sys.c:2620) |
| 5.4 Reachability | USB HID report completion reaches HID core, then
`wacom_raw_event()`, `wacom_wac_irq()`, the wireless handler, and the
scheduled worker. This establishes device-input reachability. An
ordinary unprivileged userspace trigger was not verified. [USB HID
completion](/home/sasha/linux-cve/drivers/hid/usbhid/hid-core.c:274) ·
[Wacom raw event](/home/sasha/linux-cve/drivers/hid/wacom_sys.c:170) ·
[Wireless handler](/home/sasha/linux-cve/drivers/hid/wacom_wac.c:3390) |
| 5.5 Similar patterns | A search of the local Wacom sources found these
two accesses as the only fixed `usbdev->config->interface[...]` lookups.
A single guard covers both. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Tree and bug | `git describe --exact-match HEAD` returned
`v7.3.6`, at `1a0388846138`. The local source contains the old guard at
line 2622 and the lookups at lines 2626 and 2632. [Local
source](/home/sasha/linux-cve/drivers/hid/wacom_sys.c:2622) |
| 6.2 Backport difficulty | Clean apply. The local and upstream-parent
blobs both start `628372ab818a2`. `git apply --check --index --verbose`
succeeded without adjustment. |
| 6.3 Equivalent fix | The local worker still proceeds from the USB-
device check directly to the sibling lookups. Inspection of the
scheduling path and path-limited history found no equivalent interface-
count check. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL.** The affected path belongs to the
Wacom HID receiver driver. Exposure is hardware- and configuration-
specific. [Driver configuration](/home/sasha/linux-
cve/drivers/hid/Kconfig:1362) |
| 7.2 Activity | The latest 20 local HID commits include Wacom, Magic
Mouse, Logitech, and other driver fixes. The Wacom file history also
shows recent maintenance. The specific interface-count assumption dates
to 2012. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected population | Kernels built with `CONFIG_HID_WACOM` and
its `USB_HID` dependency can run the affected receiver path. The
workspace’s current `.config` disables Wacom. The verdict concerns the
source tree, including builds that enable the driver. |
| 8.2 Trigger | A receiver state change queues the worker with fewer
than three interfaces in the configuration it indexes. The reporter
observed the one-interface case. The failure requires no timing race.
Field frequency and unprivileged reachability are unverified. |
| 8.3 Severity | **CRITICAL on trigger** under the requested oops
criterion. The documented outcome is a kernel NULL-pointer oops in the
worker. A system-wide panic or data loss was not established.
[Reporter’s trace](https://lore.kernel.org/r/CAGFfo9K1+WJjuKsSgx+ezLnzcZ
+gPFXDBQmZ8W6dDC-oHbd-iA@mail.gmail.com) |
| 8.4 Trade-off | **High benefit for affected systems, very low
incremental risk.** The early return prevents the documented fault.
Every count of three or greater takes the existing branch, and the patch
introduces no locking, allocation, or lifetime changes. |

### Phase 9 — Stable rules and synthesis

**9.1 Record:** The reproduced oops, matching local code, exact source
preimage, maintainer review, clean application, successful object build,
and guard tests support backporting. The principal limitation is
coverage of configurations with enough declared interfaces but unusable
sibling pointers. The public record and local checks leave end-to-end
testing of the patched receiver unverified.

**9.2 Record:** Applied the requested criteria against the [local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:10).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | The threshold covers the
highest accessed slot. The patched object built, and an isolated test of
the exact guard passed for a NULL device and all 256 possible interface
counts. |
| Fixes a real user bug | **PASS** | Independent reporter supplied a
workqueue oops trace. |
| Important issue | **PASS** | Prevents the reported kernel oops on the
affected path. |
| Small and contained | **PASS** | One conditional changed in one driver
function, `+1/−1`. |
| No new feature or API | **PASS** | Extends an existing early return. |
| Applies to this tree | **PASS** | Exact parent-blob match and
successful index-aware application check. |

**9.3 Record:** No exception category is needed. The patch qualifies as
a driver crash fix.

**9.4 Record:** The remaining sibling-validation concerns do not
diminish the demonstrated benefit for the reported short configuration.
The candidate is suitable as written for v7.3.6.

### Verification

- **Phase 1.** Checked the Makefile, exact release tag, and `HEAD`. A
  path-limited subject search followed by `git show` verified the non-
  merge commit, author, body, and four trailers.
- **Phase 2.** `git show --numstat --patch` verified the single hunk and
  `+1/−1`. Read the complete worker, USB configuration parser and setup
  loop, `usb_host_config`, `usb_get_intfdata()`, and `dev_get_drvdata()`
  to verify pointer validity and count semantics.
- **Phase 3.** Ran line-limited blame, path-limited `git log -S`, file
  and author histories, and `git show` on the origin, move, and guard
  commits. `git merge-base --is-ancestor` verified the origin against
  v3.3, v3.4, and local `HEAD`. Checked maintainer roles in
  `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then read the
  four-message patch thread. Direct web and archive GET requests failed.
  Lore’s mbox search returned the original report and maintainer reply,
  confirmed the patch-thread results, and returned no matches for the
  stable-list queries.
- **Phase 5.** Semcode was unavailable. Used targeted `git grep`, `rg`,
  and source reads to verify the HID callback, both wireless scheduling
  sites, worker registration, callees, and fixed-index accesses.
- **Phase 6.** Compared local and candidate-parent Git blobs, checked
  the file against `HEAD`, ran `git apply --check --index --verbose` and
  `git diff --check`, and searched path-limited history for an
  equivalent fix. Both patch checks passed.
- **Phase 7.** Read HID/Wacom `Kconfig`, Makefile, `MAINTAINERS`, and
  the latest 20 local HID and Wacom-file history entries.
- **Phase 8.** Compared the source path with the reporter’s trace. Built
  the patched `wacom.o` in a temporary directory against the local
  kernel build headers. The isolated control-flow test preserved the
  battery-cleanup call and verified early return or continuation in all
  257 cases.
- **Phase 9.** Checked the six criteria against the local rules and the
  evidence above. **Unverified:** end-to-end operation on a patched
  receiver, incident prevalence, and ordinary unprivileged reachability.
  None is assumed in the verdict.

**YES**

 drivers/hid/wacom_sys.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hid/wacom_sys.c b/drivers/hid/wacom_sys.c
index 628372ab818a2..dcf2811a5c483 100644
--- a/drivers/hid/wacom_sys.c
+++ b/drivers/hid/wacom_sys.c
@@ -2619,7 +2619,7 @@ static void wacom_wireless_work(struct work_struct *work)
 
 	wacom_destroy_battery(wacom);
 
-	if (!usbdev)
+	if (!usbdev || usbdev->config->desc.bNumInterfaces < 3)
 		return;
 
 	/* Stylus interface */
-- 
2.53.0

