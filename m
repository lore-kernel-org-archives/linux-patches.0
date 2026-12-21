Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874133;
	b=bdSOCndkDlOaAgChOz6VUay0P6u7BMTxTjX2IhsQkQCqmaWhbXytLy+3zk0aueAIJFHw
	 hbVRPOm/V8GchWxlMYIZwpiIwGDenQ3/akp7HfLFKnKh4ZqfR2vpNITztPLvrRUH7oZZ+
	 vBiGyOyEy27h1muY4prHsTDLL4//SmiDkiqadKVlTSkL7HMoAQvHIUhBZZSnyXMthCPdG
	 wu6CFK07i4EYmWtvTbm0+NXazgfyGINN2wPdhPt0IX6PSLsRi8B2UGo50aAC9iis0sMLT
	 4EWuJQ4QXaRChsjBkalA2fPf0kp1Bb6HPs9BxIe0rd9UoC6WaIVV9ZD50DIHTvTJSBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874133;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=yxHgoCDHruIDnMArrfdrG0pAguDzdQPgsPzX+BduopU=;
	b=BcP7h3TZdZjQX6Z5dsTFNjslZM0ddfon9var7e6pkClxnzxT0p3m33GzBjSdyp3dWfqA
	 gDCz6/Z+N7g6JlP7LDNQmhrteMAZRrE9yRfc3J/3n2bG3H42jD5jer0pWEOY6trVUvj4s
	 cxddbkoNz6rSMnk/2/R5POQ4jcUBzlwg1GYfQ3kC1Ebgp2sntHtK07Fi/yGAboG7NLgeG
	 /Tvzz7v9p5W4iPrPhzPcvU4r1Vuok0sHxjTo04J5Z+9gDuB1yD/HM6VWF9Ek2yswOFLe+
	 dBJt1rYQEuVrYuSTmuoPbrdUcm9D2BZkbrIpUiAJyLw1lvhwhohZVV4F7tiY0wAD1pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7tzZ82r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A0A606CBA6;
	Mon, 21 Dec 2026 17:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7tzZ82r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A9891F000DB;
	Mon, 21 Dec 2026 17:28:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874133;
	bh=yxHgoCDHruIDnMArrfdrG0pAguDzdQPgsPzX+BduopU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I7tzZ82rLBnPuSVRGI7VDek4hCzUSqF/1FdppBf3vzAYADwpbv3VHf9qcrX4HmPqS
	 QIhcDUHsLruiecTkOWXYz5AqnxcTZbC/Pu3HNKRJ5adcRlLEMh5xSn5brsCdFc3B1i
	 7gl0LFZoRLdX8qL4TkkdzbENCkxoZV9mNTh2WzLiIFgksqQ0ssYUfqgfM6bF2vR9IQ
	 VwSz3w8Ggg8yWrJyiCRfZz/dTq5arVrGAy6sC0Dnr2u4feYZVNlM26DTLAk6CDvjby
	 iGeJITBzjqs5kzoLEuhNA0O8y6LCCZlzpqZfdkwbNtr2vaQ05t3PC7RARzqC58DiC2
	 Y+2kxUzGhDuXQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Dmitry Antipov <dmantipov@yandex.ru>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	erazor_de@users.sourceforge.net,
	jikos@kernel.org,
	benjamin.tissoires@redhat.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] HID: roccat: use atomic_t for device status flag
Date: Mon, 21 Dec 2026 11:56:51 -0500
Message-ID: <20261221171316.1184659-496-sashal@kernel.org>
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

From: Dmitry Antipov <dmantipov@yandex.ru>

[ Upstream commit 6569d814fa49384e3e0f4f41947ecfabf2eb93c8 ]

In roccat_disconnect(), per-device 'exist' status flag is cleared
with 'devices_lock' locked but both roccat_read() and roccat_poll()
checks this flag unlocked. To avoid data races, convert the flag
to atomic_t and introduce the convenient roccat_device_available()
wrapper.

Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
Link: https://patch.msgid.link/20261022054454.238343-2-dmantipov@yandex.ru
Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `6569d814fa49` to the checked-out **Linux
v7.3.6** tree. Device removal writes `exist` under `devices_lock`, while
`read()` and `poll()` consult it without that lock. The flag determines
whether an empty blocking read returns `-EIO` and whether poll reports a
hangup. The patch fixes that concrete data race, applies without edits,
and builds against this checkout. I verified the poll return values in
an isolated test. A hardware disconnect under concurrent I/O remains
untested.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `HID: roccat`. The verb is *use*. The stated
  intent is to make concurrent accesses to the device-availability flag
  atomic.
- **1.2 Record:** The complete trailers are `Signed-off-by: Dmitry
  Antipov <dmantipov@yandex.ru>`, `Link:
  https://patch.msgid.link/20261022054454.238343-2-dmantipov@yandex.ru`,
  and `Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>`. There
  are no reporter, tester, reviewer, acknowledgment, `Fixes:`, or stable
  trailers. [Original submission](https://patch.msgid.link/2026102205445
  4.238343-2-dmantipov@yandex.ru)
- **1.3 Record:** The author identifies the conflicting writer and both
  readers. The message gives no affected version, observed hang, crash
  trace, reproducer, or sanitizer report.
- **1.4 Record:** The subject describes a type change, but the body
  explicitly identifies a synchronization bug. The diff confirms it
  changes how every access to the shared flag is performed.

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/hid/hid-roccat.c`, with **11
  insertions and 6 deletions**. The patch changes one private field and
  five existing functions, and adds one static helper.
- **2.2 Record:** The seven standard-context hunks have the following
  effects.

  | Location | Before → after |
  |---|---|
  | `struct roccat_device` | `int exist` → `atomic_t exist` |
  | `roccat_device_available()` | New helper reads the flag with
  `atomic_read()` |
  | `roccat_read()` | The empty-buffer wait loop uses the helper for its
  `-EIO` decision. The earlier nonblocking and signal checks keep their
  precedence. |
  | `roccat_poll()` | After registering the wait and checking buffered
  data, the helper supplies the `EPOLLERR \| EPOLLHUP` decision. |
  | `roccat_release()` | The last-close branch reads through the helper
  while holding `devices_lock`. |
  | `roccat_connect()` | Initializes availability with `atomic_set(...,
  1)`. |
  | `roccat_disconnect()` | Clears availability with `atomic_set(...,
  0)` before the existing wakeup. |

- **2.3 Record:** This is a read/write data race. `roccat_read()` holds
  `cbuf_lock` at the flag test, but disconnect does not take that mutex.
  `roccat_poll()` also tests the flag without `devices_lock`. The
  writer’s mutex alone cannot serialize either pair of accesses. [Read
  path](/home/sasha/linux-cve/drivers/hid/hid-roccat.c:91) · [Poll
  path](/home/sasha/linux-cve/drivers/hid/hid-roccat.c:146) ·
  [Disconnect path](/home/sasha/linux-cve/drivers/hid/hid-roccat.c:365)
- **2.4 Record:** The change is sufficient for this single 0/1 value. It
  adds no lock acquisition, changes no return mask, and leaves wait
  registration and wakeup in place. The kernel documents `READ_ONCE()`
  and `WRITE_ONCE()` as sufficient for load/store-only uses of this
  kind. The chosen atomics give the flag marked accesses without
  promising ordering for other fields. [Atomic API
  documentation](/home/sasha/linux-cve/Documentation/atomic_t.txt:80)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the field, both racing tests, and the
  disconnect store to `206f5f2fcb5f`, which introduced the Roccat event
  device. The file was absent in v2.6.34, and the introducing commit was
  present by v2.6.35-rc1. The first final release was **v2.6.35**.
- **3.2 Record:** There is no `Fixes:` target. I inspected the
  introducing commit identified by blame and verified it is an ancestor
  of local `HEAD`.
- **3.3 Record:** Local history includes `d76994443eed`, which extended
  `devices_lock` in connect and disconnect, and `bbff0ccbff36`, which
  freed buffered reports on destruction. Both plain reader accesses
  survive. Upstream also changed the device lookup in `roccat_release()`
  in `b0a42af46363`.
- **3.4 Record:** Dmitry Antipov authored both the earlier
  connect/disconnect locking fix and the upstream release fix.
  `MAINTAINERS` lists Stefan Achatz for Roccat and Jiri Kosina and
  Benjamin Tissoires for HID core. Tissoires committed this patch.
  [Roccat maintainership](/home/sasha/linux-cve/MAINTAINERS:23665) ·
  [HID maintainership](/home/sasha/linux-cve/MAINTAINERS:11598)
- **3.5 Record:** `b0a42af46363` is absent locally. It changes how
  release obtains `device`, but the flag test it reaches is the same.
  Applying and compiling the candidate independently verified that the
  release fix is **not a prerequisite**. The later `kref` patch uses the
  helper introduced here.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the patch ID to **v8 1/3**, the
  latest matching revision found. The author’s changelog starts this
  patch at v3, records `READ_ONCE()`/`WRITE_ONCE()` in v4, and describes
  adjustments in v5 and v6. Review of v6 questioned the lifetime of the
  device pointer used by `device_is_registered()`. V7 returned to an
  explicit atomic flag; v8 kept that patch unchanged. Tissoires endorsed
  v8. The retrieved v8 discussion contains no NAK or reviewer request
  for stable. [v6 discussion](https://lore.kernel.org/linux-
  input/20261016113321.892452-3-dmantipov@yandex.ru/T/) · [v8
  discussion](https://lore-kernel.gnuweeb.org/linux-
  input/179318447271.1921288.13099676877524488401.b4-ty%40b4/T/)
- **4.2 Record:** `b4 dig -w` identified Tissoires, Kosina, `linux-
  input`, `lvc-project`, and Antipov. Tissoires’s endorsement is visible
  in the thread. Recipient status alone establishes no review by the
  others. [Maintainer reply](https://lore-kernel.gnuweeb.org/linux-
  input/179318447271.1921288.13099676877524488401.b4-ty%40b4/T/)
- **4.3 Record:** The candidate’s `Link:` leads to the patch submission.
  I found no independent failure report or affected-user count for the
  flag race. The two syzbot reports in the series belong to the device-
  lifetime fix in patch 2. [Series and reports](https://lore-
  kernel.gnuweeb.org/linux-
  input/179318447271.1921288.13099676877524488401.b4-ty%40b4/T/)
- **4.4 Record:** Patch 2, `be90794d15c6`, manages device lifetime with
  `kref`. Patch 3, `8343dd786b47`, protects report-buffer access in
  poll. The lost-wakeup objection during v7 review concerned patch 3’s
  placement of `poll_wait()`. This candidate preserves its placement.
  [v7 discussion](https://lore.kernel.org/linux-
  input/20261019165251.280027-2-dmantipov@yandex.ru/T/)
- **4.5 Record:** The stable archive contains a November 24 submission
  from Antipov grouping this change with related fixes. That posting
  supplies series context. The recommendation here rests on the v7.3.6
  source and independent applicability check. [Stable-list thread](https
  ://lore.kernel.org/stable/20261124132434.134814-2-
  dmantipov@yandex.ru/)

### Phase 5 — Code semantics and reachability

- **5.1 Record:** The affected functions are `roccat_read`,
  `roccat_poll`, `roccat_release`, `roccat_connect`,
  `roccat_disconnect`, and the new `roccat_device_available`.
- **5.2 Record:** `roccat_ops` registers read, poll, and release as
  character-device callbacks. All three call the new helper. Nine Roccat
  model drivers call the shared connect/disconnect functions, including
  Savu, Kone, and Isku. [File operations](/home/sasha/linux-
  cve/drivers/hid/hid-roccat.c:417) · [Savu removal](/home/sasha/linux-
  cve/drivers/hid/hid-roccat-savu.c:148)
- **5.3 Record:** Read uses a wait queue, `schedule()`, and `cbuf_lock`.
  Poll calls `poll_wait()`. Connect initializes the device and wait
  queue. Disconnect clears availability and wakes waiters when the
  device is open. Release can close the HID hardware or free the device.
  The new helper only reads the flag. [Driver
  implementation](/home/sasha/linux-cve/drivers/hid/hid-roccat.c:82)
- **5.4 Record:** `read()` reaches the callback through `ksys_read()`
  and `vfs_read()`. Poll reaches it through `do_pollfd()` and
  `vfs_poll()`. On the removal side, HID core dispatches the driver’s
  `.remove` callback; for Savu, that reaches `savu_remove_specials()`
  and `roccat_disconnect()`. These are independent paths while a
  descriptor is open. [VFS read](/home/sasha/linux-
  cve/fs/read_write.c:705) · [VFS poll](/home/sasha/linux-
  cve/fs/select.c:860) · [HID removal](/home/sasha/linux-
  cve/drivers/hid/hid-core.c:2886)
- **5.5 Record:** `hidraw` has analogous availability checks in read and
  poll and a clear in `drop_ref()`. Within Roccat, poll’s separate
  buffer-index accesses are the subject of patch 3. [HID raw
  polling](/home/sasha/linux-cve/drivers/hid/hidraw.c:266)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138`. The Makefile agrees. The racing accesses are the reads
  at lines 108 and 152 and the store at line 372.
  [Read](/home/sasha/linux-cve/drivers/hid/hid-roccat.c:108) ·
  [Poll](/home/sasha/linux-cve/drivers/hid/hid-roccat.c:152) ·
  [Store](/home/sasha/linux-cve/drivers/hid/hid-roccat.c:372)
- **6.2 Record:** `git apply --check --verbose` passed. Three hunks
  moved by five lines because of the release-function difference.
  Applying to a temporary copy succeeded with zero fuzz and no edits.
  The patched driver object compiled against the checkout’s configured
  x86-64 headers with `W=1`.
- **6.3 Record:** The local file history and inspection of every `exist`
  access confirm there is no equivalent flag fix in this tree.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL** — the shared special-event character
  device for supported Roccat USB HID hardware. `CONFIG_HID_ROCCAT`
  depends on `USB_HID`. [Kconfig](/home/sasha/linux-
  cve/drivers/hid/Kconfig:1101) · [Driver selection](/home/sasha/linux-
  cve/drivers/hid/Makefile:126)
- **7.2 Record:** The latest 20 local HID commits include fixes across
  multiple devices, including Roccat Savu and Ryos. The common Roccat
  file has also received recent locking and cleanup fixes. Blame
  establishes that this particular race predates that activity.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users are applications consuming the Roccat
  special-event device on a kernel built with its driver. The checkout’s
  saved `.config` disables Roccat. The source is present and the
  targeted build explicitly compiled it.
- **8.2 Record:** The relevant overlap is device removal while a process
  reads or polls an open descriptor. An empty blocking read checks
  availability after the nonblocking and signal checks. Poll checks
  availability after checking for pending reports. A process with
  descriptor access needs no additional capability for either callback.
  Deployment-specific permissions and incident frequency are unverified.
- **8.3 Record:** **MEDIUM** — the race affects the decision to continue
  waiting or report disconnection. The intended results are verifiable
  from the code. I found no evidence that this flag race alone caused an
  indefinite hang, crash, corruption, or security compromise.
- **8.4 Record:** **Moderate benefit, low regression risk.** The patch
  corrects concurrent access to a user-visible status decision during
  ordinary device removal. Its scope is one private field, all access
  sites are accounted for, and buffered data retains precedence over
  hangup. Four isolated poll-state checks confirmed that behavior.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the conflicting
  accesses in this checkout, reachable read/poll and removal paths,
  maintainer endorsement, clean application, successful compilation, and
  passing poll-state checks. Evidence limiting the benefit is the
  hardware-specific scope and lack of an independently reported symptom.
  Hardware hot-unplug behavior, incident frequency, and KCSAN results
  remain unverified.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:7)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Every flag access is
  converted. The driver compiled and four poll-state checks passed. Test
  coverage excludes concurrent hardware removal. |
  | Fixes a real bug affecting users | PASS | Device removal and user
  I/O access the same status field without common synchronization. |
  | Important issue | PASS | The field controls blocking-read
  termination and poll hangup reporting. Assessed severity is medium. |
  | Small and contained | PASS | One driver file, +11/−6, with 70 lines
  in the standard-context diff. |
  | No new feature or API | PASS | Private field and static helper;
  existing file operations and return values are preserved. |
  | Applies to this tree | PASS | Unmodified upstream diff applied with
  zero fuzz and compiled on v7.3.6. |

- **9.3 Record:** No device-ID, quirk, device-tree, build, or
  documentation exception applies. This qualifies as a driver
  concurrency fix.
- **9.4 Record:** Backport the candidate on its own technical merit. The
  local release-function difference requires no adjustment, and the
  candidate has standalone value for the read and poll paths.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Confirmed the repository root, `HEAD`, and Makefile version. The
matching project-memory directory had no memory index. The local
`master` subject search returned no match; the path-limited
`origin/master` search located `6569d814fa49`. `git show` confirmed the
subject, body, authorship, and three trailers. |
| 2 | Compared the supplied preimage and postimage blobs, inspected the
seven hunks, counted the changes, and read the surrounding functions.
`git show --check` and `checkpatch.pl` found no whitespace or style
issue. Read the local atomic documentation and x86 accessors to check
the ordering claim. |
| 3 | Ran targeted blame, inspected the introducing commit and release
tags, and checked ancestry. Reviewed the last 20 file commits, author-
filtered HID history, function-name history, the candidate’s parent, and
neighboring commits. Compared the parent blob with local `HEAD` to
isolate the release-function difference. |
| 4 | Ran `b4 dig` in match, revisions, recipients, and mbox modes. Some
direct archive requests returned HTTP 403/503. The saved v8 mbox, v6/v7
thread downloads, archive mirror, and stable Atom search supplied the
discussion and stable posting. Read the individual messages to
distinguish review of the flag, lifetime, and buffer changes. |
| 5 | Semcode was unavailable. Used source searches and direct
inspection of the driver, nine model-driver call sites, HID removal
dispatch, VFS callbacks, wait registration, and the analogous `hidraw`
paths. |
| 6 | Checked the exact local flag accesses, path-limited history, `git
apply --check`, zero-fuzz application to a temporary copy, and the `W=1`
object build. The output was an x86-64 relocatable object. A final
source diff confirmed the checkout’s driver file was unchanged. |
| 7 | Checked `MAINTAINERS`, Kconfig, the HID Makefile, saved
configuration, and the most recent 20 commits under `drivers/hid/`. |
| 8 | Ran the compiled patched poll logic in an isolated host fixture.
Empty/connected returned zero; buffered/connected and
buffered/disconnected returned readable; empty/disconnected returned
error plus hangup. The initial host link pulled in unrelated kernel
symbols; isolating the test sections resolved it. No Roccat device node
or matching HID vendor was present for a hardware test. |
| 9 | Compared the verified results with the checkout’s stable rules.
The verdict does not rely on a presumed crash, a sibling patch’s syzbot
reports, or selection history. |

**YES**

 drivers/hid/hid-roccat.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-roccat.c b/drivers/hid/hid-roccat.c
index b3e69c79c4b43..c76929c0456e9 100644
--- a/drivers/hid/hid-roccat.c
+++ b/drivers/hid/hid-roccat.c
@@ -40,7 +40,7 @@ struct roccat_device {
 	unsigned int minor;
 	int report_size;
 	int open;
-	int exist;
+	atomic_t exist;
 	wait_queue_head_t wait;
 	struct device *dev;
 	struct hid_device *hid;
@@ -70,6 +70,11 @@ static struct roccat_device *devices[ROCCAT_MAX_DEVICES];
 /* protects modifications of devices array */
 static DEFINE_MUTEX(devices_lock);
 
+static bool roccat_device_available(struct roccat_device *device)
+{
+	return atomic_read(&device->exist);
+}
+
 static void roccat_free_device(struct roccat_device *device)
 {
 	int i;
@@ -105,7 +110,7 @@ static ssize_t roccat_read(struct file *file, char __user *buffer,
 				retval = -ERESTARTSYS;
 				break;
 			}
-			if (!device->exist) {
+			if (!roccat_device_available(device)) {
 				retval = -EIO;
 				break;
 			}
@@ -149,7 +154,7 @@ static __poll_t roccat_poll(struct file *file, poll_table *wait)
 	poll_wait(file, &reader->device->wait, wait);
 	if (reader->cbuf_start != reader->device->cbuf_end)
 		return EPOLLIN | EPOLLRDNORM;
-	if (!reader->device->exist)
+	if (!roccat_device_available(reader->device))
 		return EPOLLERR | EPOLLHUP;
 	return 0;
 }
@@ -226,7 +231,7 @@ static int roccat_release(struct inode *inode, struct file *file)
 
 	if (!--device->open) {
 		/* removing last reader */
-		if (device->exist) {
+		if (roccat_device_available(device)) {
 			hid_hw_power(device->hid, PM_HINT_NORMAL);
 			hid_hw_close(device->hid);
 		} else {
@@ -345,7 +350,7 @@ int roccat_connect(const struct class *klass, struct hid_device *hid, int report
 	mutex_init(&device->cbuf_lock);
 	device->minor = minor;
 	device->hid = hid;
-	device->exist = 1;
+	atomic_set(&device->exist, 1);
 	device->cbuf_end = 0;
 	device->report_size = report_size;
 
@@ -364,7 +369,7 @@ void roccat_disconnect(int minor)
 	mutex_lock(&devices_lock);
 	device = devices[minor];
 
-	device->exist = 0; /* TODO exist maybe not needed */
+	atomic_set(&device->exist, 0);
 
 	device_destroy(device->dev->class, MKDEV(roccat_major, minor));
 
-- 
2.53.0

