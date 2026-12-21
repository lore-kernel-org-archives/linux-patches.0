Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874826;
	b=w0eKciIDETnlPrX/qcBH5PP+QLMfRVbpVcs1eXz+CdeOKy7OuokgJUYuXntfYfcr2vcK
	 v/dDTVwsM5v/8p67H8YRL+HVvLcxzch9dAUyu76mqSzD/Cpnb/JbLLdakCgZQFYhU7uTq
	 tYmjz6zCrj9uUIuv7CU5/u/cj0kyNOy/XdMtHMytJcVNrU0EBzSO7hSD0jKMC5/lfuTJb
	 C3uBxc+1PlarlJCNRlAsbF93XJqM6r3qPBTQMLDfjGtXmmJVwvf4nTMgkCqGMw0/3fUVi
	 APdiqPKp7eSl46uQ7B2rBYYh7EoqqmIbShDHfAKBfvqL5WoW96U9IocSrj2Y6D3/7bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874826;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=EXAPyuNTS9Tqo9Atl/9qdVKZz3ZlQeZQU8xj2V4gP08=;
	b=FgeSfXuoI20DrU0AIeRGBGKIP30eAc6MKDaN5oJuKCb4Eu2u2LWA5wZyXP+quFqtdECO
	 avj530+lW7GhA22SQ/faqv6OdESXiZraJCkgUgTn92qtm1hqgd4SGKMpF2GkeCfoouFGw
	 WgBNc+tPRi5dE0phAGrXV95TNwPUF2VNOz4zjPZSnbLvzRCK7jvp9aPym+089cw7KVVy8
	 3j7C/cZqZGS/xU6WDMPVkaKvh4mduyhxXk7tGRogJyMqDVFBg9fX9J1gi7u+FsQg5LFhD
	 oUGTxnxwd4H99jFbpcKjrJfZiu1t5rrmbqXnUVnC/JKYE7Rgb4cj4AexKHmZ2q52rGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUPzQyUP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578E860BD2BB;
	Mon, 21 Dec 2026 17:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUPzQyUP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EB341F000D9;
	Mon, 21 Dec 2026 17:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874826;
	bh=EXAPyuNTS9Tqo9Atl/9qdVKZz3ZlQeZQU8xj2V4gP08=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OUPzQyUPCNl1k/N3xVh4Eq7beV0g8lf4MHjukmULThYiiGuScqdXjx26pPrOkZVfP
	 iMNvUyjQ+pufxgCb0JGYwrPn3YRb+kNQ1iFAwhR+iZlEq15KiSI+PZbJiMbRYlSr5D
	 wZYLXqQbQdlQpO7gW6n0Qw9rGAaS6BYHBm4xUYI+Is9cglaqbMS/PEf4yK4/MfjnKX
	 VfwlOkXYdis+ICU7uIRSQQoqDzDp0sI+brrER/dbVxLskIluF0dn1m6UZUCrrzrf0u
	 UMKW3JmSZTxP+uRg5+N8WVJq8PVNGV/GSEKkzSGQhKzOR/URcE+U1lE4eazBsqv25R
	 BSnoaP5BE05bQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>,
	syzbot+356ae236154297f0d60d@syzkaller.appspotmail.com,
	Alan Stern <stern@rowland.harvard.edu>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-usb@vger.kernel.org,
	usb-storage@lists.one-eyed-alien.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] usb: storage: ene_ub6250: set transport_reset to avoid NULL deref
Date: Mon, 21 Dec 2026 12:03:17 -0500
Message-ID: <20261221171316.1184659-882-sashal@kernel.org>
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

From: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>

[ Upstream commit 6a3ee813d5fc41c4d0e7d19689b885c7bdd6f3be ]

ene_ub6250_probe() sets us->transport but never sets
us->transport_reset. get_transport() only fills in transport_reset
for the standard USB_PR_CB/CBI/BULK protocols; since this driver
matches on VID/PID alone, a device can report any bInterfaceProtocol
value and still bind, leaving transport_reset NULL.

When the transport then reports an error, usb_stor_invoke_transport()
calls us->transport_reset(us) in its Handle_Errors path, dereferencing
a NULL function pointer:

  BUG: kernel NULL pointer dereference, address: 0000000000000000
  RIP: 0010:0x0
  Call Trace:
   usb_stor_invoke_transport+0x55a/0x1a40 drivers/usb/storage/transport.c:926
   usb_stor_control_thread+0x44c/0x8f0 drivers/usb/storage/usb.c:462
   kthread+0x38b/0x480 kernel/kthread.c:436

Set transport_reset to usb_stor_Bulk_reset: ene_send_scsi_cmd()
already frames its command/status packets with the shared
struct bulk_cb_wrap/bulk_cs_wrap from include/linux/usb/storage.h
and only ever transfers over us->send_bulk_pipe/recv_bulk_pipe, i.e.
this device speaks the Bulk-Only Transport wire protocol underneath
its own SCSI translation layer, so the Bulk-Only reset is the correct
recovery action for it, matching the pattern already used by the
other subdrivers with a custom transport function (alauda, datafab,
jumpshot, karma).

Also harden usb_stor_probe2()'s existing sanity check to require
transport_reset alongside transport and proto_handler, so a future
subdriver making the same mistake fails to probe instead of crashing
on the first error recovery.

Reported-by: syzbot+356ae236154297f0d60d@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=356ae236154297f0d60d
Signed-off-by: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
Acked-by: Alan Stern <stern@rowland.harvard.edu>
Link: https://patch.msgid.link/20260909171926.54111-1-ngocthang2710.1999@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `6a3ee813d5fc` to the checked-out Linux v7.3.6 tree.** This
tree can bind the ENE reader with a missing reset callback, and syzbot
recorded a kernel oops at the corresponding call site. Both patch hunks
apply cleanly. The patched USB-storage and ENE objects compiled and
linked, and isolated tests passed for the callback initialization and
probe guard. Physical-device recovery remains unverified.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `usb: storage: ene_ub6250`. Action `set`.
  The driver supplies the reset method required by its custom transport.
- **1.2 Record:** The commit has six trailers, in order.

  | Tag | Value |
  |---|---|
  | `Reported-by` |
  `syzbot+356ae236154297f0d60d@syzkaller.appspotmail.com` |
  | `Closes` | [syzbot report 356ae236154297f0d60d](https://syzkaller.ap
  pspot.com/bug?extid=356ae236154297f0d60d) |
  | `Signed-off-by` | `Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>`
  |
  | `Acked-by` | `Alan Stern <stern@rowland.harvard.edu>` |
  | `Link` | [v2 submission](https://patch.msgid.link/20260909171926.541
  11-1-ngocthang2710.1999@gmail.com) |
  | `Signed-off-by` | `Greg Kroah-Hartman <gregkh@linuxfoundation.org>`
  |

- **1.3 Record:** The body describes a missing `transport_reset` pointer
  and an instruction fetch at address zero in the USB-storage worker. It
  names no affected release. One qualification matters for this tree: in
  the reported transport-error path, the worker first attempts a port
  reset. It calls `transport_reset` when that attempt fails. [Local
  recovery path](/home/sasha/linux-
  cve/drivers/usb/storage/transport.c:919)
- **1.4 Record:** This is an explicit crash fix. The common probe check
  also prevents another subdriver from registering the same incomplete
  set of callbacks.

### Phase 2 — Diff

- **2.1 Record:** `ene_ub6250.c` gains two lines in
  `ene_ub6250_probe()`. `usb.c` gains four and loses two in
  `usb_stor_probe2()`. Total **+6/−2**, confined to USB-storage probe
  code.
- **2.2 Record:** The ENE hunk assigns `usb_stor_Bulk_reset` immediately
  after `ene_transport`, before common probe continues. The common hunk
  extends its existing validation to require a reset callback. Failure
  takes the existing `-ENXIO` cleanup path before worker startup and
  SCSI host registration. [ENE probe](/home/sasha/linux-
  cve/drivers/usb/storage/ene_ub6250.c:2351) · [Common
  probe](/home/sasha/linux-cve/drivers/usb/storage/usb.c:1098)
- **2.3 Record:** The bug is a missing callback initialization leading
  to a NULL indirect call. The SCSI host allocator zeroes the driver-
  private area. `get_transport()` initializes the callback for CB, CBI
  and Bulk, while ENE installs its own transport independently. A
  successful pre-fix probe therefore does not guarantee a callable reset
  method. [Host allocation](/home/sasha/linux-
  cve/drivers/scsi/hosts.c:408) · [Transport
  selection](/home/sasha/linux-cve/drivers/usb/storage/usb.c:748)
- **2.4 Record:** Bulk-Only reset fits the implementation.
  `ene_send_scsi_cmd()` sends Bulk-Only command and status wrappers over
  the bulk pipes. The existing reset helper issues the class reset and
  clears the bulk endpoint halts after a successful request. The broader
  compatibility question is whether another driver relies on an absent
  reset method. The local caller audit found no such valid
  configuration. [ENE command framing](/home/sasha/linux-
  cve/drivers/usb/storage/ene_ub6250.c:490) · [Reset
  implementation](/home/sasha/linux-
  cve/drivers/usb/storage/transport.c:1359)

### Phase 3 — Git history

- **3.1 Record:** Blame identifies `41e568d14ec0` as introducing the ENE
  assignment without a reset method. Its original source already had the
  relevant device matching and unchecked recovery call. Ancestry places
  the introduction in **v2.6.39**, present by `v2.6.39-rc1`. The common
  two-pointer guard dates to `e6e244b6cb1f`.
- **3.2 Record:** The candidate has no `Fixes:` target to follow. The
  independently identified introducing commit is an ancestor of local
  `HEAD`.
- **3.3 Record:** Two recent local ENE fixes are `445fc368c6bc7`, which
  locks the card-status read against scanning, and `5fc3f333c001f`,
  which corrects the media-ready condition. Neither supplies the reset
  callback.
- **3.4 Record:** Path-limited author history found this candidate as
  Nguyen Ngoc Thang’s sole authored USB-storage commit through the
  candidate revision. Local `MAINTAINERS` names Alan Stern, who
  acknowledged the change, as USB mass-storage maintainer. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:28283)
- **3.5 Record:** No prerequisite was identified. The callback field,
  compatible function declaration, implementation and exported symbol
  all exist in v7.3.6. The submission is a standalone patch.

### Phase 4 — Mailing list and bug report

- **4.1 Record:** `b4 dig` recovered v1 and v2. Stern questioned why
  Bulk-Only reset was appropriate and suggested protecting other
  subdrivers. The author explained the wire format and added the common
  probe guard. Stern acknowledged v2, the latest revision found and the
  one matching the commit. The recovered thread contains no outstanding
  objection or stable nomination. [v1
  discussion](https://lore.kernel.org/linux-
  usb/20260909162710.28740-1-ngocthang2710.1999@gmail.com/) · [v2
  acknowledgement](https://lore.kernel.org/linux-
  usb/49a9586b-cb7e-4c9b-ad1b-c4920ac0f9a5@rowland.harvard.edu/)
- **4.2 Record:** `b4 dig -w` confirmed that Stern, Greg Kroah-Hartman,
  `linux-usb`, `usb-storage`, `linux-kernel` and the reporting syzbot
  address received the submission. Stern’s reply establishes his
  acknowledgement independently of the recipient list.
- **4.3 Record:** The original report names kernel commit `28924df2a08f`
  and records an oops with `RIP=0` in `usb_stor_invoke_transport()`. The
  dashboard records repeated crashes and a C reproducer. This
  establishes a real failure. The number of affected field users is
  unknown. [Original report](https://lore.kernel.org/all/6aa0876d.f81106
  d8.285f0a.0003.GAE@google.com/) · [syzbot dashboard](https://syzkaller
  .appspot.com/bug?extid=356ae236154297f0d60d)
- **4.4 Record:** V1 contained the ENE assignment. V2 retained it and
  added the common guard. The revisions are successive versions of one
  patch, with no companion patch required. [v2 submission](https://patch
  .msgid.link/20260909171926.54111-1-ngocthang2710.1999@gmail.com)
- **4.5 Record:** Searches by subject and syzbot ID found no separate
  stable-specific discussion. Direct stable archive searches returned
  HTTP 403, so archive coverage is incomplete. This carries no weight in
  the verdict.

### Phase 5 — Code semantics

- **5.1 Record:** The only modified functions are `ene_ub6250_probe()`
  and `usb_stor_probe2()`.
- **5.2 Record:** The USB core invokes `ene_ub6250_probe()` through the
  registered interface driver. The common helper has 14 in-tree probe
  callers: generic storage, Alauda, Cypress, Datafab, ENE, Freecom,
  ISD200, Jumpshot, Karma, OneTouch, Realtek, SDDR09, SDDR55 and USBAT.
  Both edits execute at device probe. [USB core
  dispatch](/home/sasha/linux-cve/drivers/usb/core/driver.c:399) · [ENE
  registration](/home/sasha/linux-
  cve/drivers/usb/storage/ene_ub6250.c:2429)
- **5.3 Record:** ENE calls `usb_stor_probe1()`, initializes private
  state and transport callbacks, then calls `usb_stor_probe2()`. The
  common helper validates callbacks before endpoint discovery, resource
  acquisition, `scsi_add_host()` and scan scheduling. Its failure path
  calls `release_everything()`. [Common probe](/home/sasha/linux-
  cve/drivers/usb/storage/usb.c:1098)
- **5.4 Record:** A queued SCSI command wakes the storage worker. The
  protocol handler invokes the transport, whose error recovery can call
  the reset method. Separately, the registered SCSI `device_reset()`
  handler calls the same method directly. Enforcing the invariant at
  probe protects both consumers. Peripheral-driven reachability is
  confirmed by syzbot. An ordinary unprivileged software-only trigger is
  unverified. [Worker dispatch](/home/sasha/linux-
  cve/drivers/usb/storage/usb.c:462) · [Protocol
  handler](/home/sasha/linux-cve/drivers/usb/storage/protocol.c:104) ·
  [SCSI reset handler](/home/sasha/linux-
  cve/drivers/usb/storage/scsiglue.c:468)
- **5.5 Record:** Alauda, Datafab, Jumpshot and Karma explicitly install
  Bulk-Only reset with their custom transports. Freecom, SDDR09, SDDR55
  and USBAT also install reset methods. ENE was the sole local custom-
  transport probe found that omitted the assignment. [Alauda
  example](/home/sasha/linux-cve/drivers/usb/storage/alauda.c:1291)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, at
  `1a0388846138`. The Makefile agrees. Both the missing ENE assignment
  and the incomplete common guard are present in this checkout.
- **6.2 Record:** Both touched files are byte-identical between local
  `HEAD` and the candidate’s parent. `git apply --check` passed, and the
  exact patch applied to a temporary copy without adjustment. Kbuild
  compiled and linked `usb-storage.o` and `ums-eneub6250.o` from that
  copy.
- **6.3 Record:** The local scan-race and media-ready fixes leave this
  failure reachable. Inspection of the current code and path-limited
  history found no equivalent fix.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT** subsystem. The crash is specific to the
  ENE SD/MS reader driver. The new validation applies to the shared USB
  mass-storage probe. [Kconfig](/home/sasha/linux-
  cve/drivers/usb/storage/Kconfig:177)
- **7.2 Record:** The subsystem is actively maintained. The latest 20
  local USB-storage commits include ENE, Realtek, Sierra and Alauda
  fixes, including Alauda fixes dated November 23, 2026.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure requires a kernel built with
  `CONFIG_USB_STORAGE_ENE_UB6250` built in or as a module. The
  workspace’s current `.config` disables the ENE driver. The source tree
  supports it, and the isolated build explicitly enabled it.
- **8.2 Record:** A matching interface can reach ENE probe with a
  protocol for which generic setup supplies no reset. The reported oops
  occurs later during error recovery. The ID table also checks the
  device revision range, a detail omitted from the commit’s “VID/PID
  alone” shorthand. Field frequency is unknown. [Device
  table](/home/sasha/linux-
  cve/drivers/usb/storage/unusual_ene_ub6250.h:5) · [Device-match
  macro](/home/sasha/linux-cve/include/linux/usb.h:1029)
- **8.3 Record:** **CRITICAL** under the requested severity scale. The
  observed failure is a kernel oops from execution at address zero. The
  evidence establishes the oops; privilege escalation and data
  corruption are unverified. [Crash
  report](https://syzkaller.appspot.com/bug?extid=356ae236154297f0d60d)
- **8.4 Record:** **High benefit for affected systems, low regression
  risk.** The fix prevents a demonstrated crash with an existing
  protocol-appropriate reset. The common guard changes probe behavior
  for incomplete callback sets. The caller audit and isolated tests
  support that behavior. Actual recovery on physical ENE hardware
  remains the principal test gap.

### Phase 9 — Decision

- **9.1 Record:** Evidence for backporting includes the recorded oops,
  identical local pre-fix source, two unchecked consumers, maintainer
  acknowledgement, clean application and passing build and callback
  checks. The consideration against is the shared guard’s reach across
  14 probe callers. Physical-device behavior, field prevalence and
  complete stable-list coverage remain unverified.
- **9.2 Record:**

  | Stable criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | **PASS** | Reset matches the wire
  protocol. Patched objects built, and all 11 isolated callback checks
  passed. |
  | Fixes a real bug | **PASS** | syzbot recorded the NULL call at the
  corresponding source line. |
  | Important issue | **PASS** | Kernel oops in storage error recovery.
  |
  | Small and contained | **PASS** | Two probe functions, +6/−2. |
  | No new feature or API | **PASS** | Uses an existing callback and
  exported helper. |
  | Applies to this tree | **PASS** | Identical preimages and successful
  application to v7.3.6. |

- **9.3 Record:** No exception is needed. Preventing a demonstrated oops
  meets the ordinary stable criteria. [Local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9)
- **9.4 Record:** Backport both hunks together. The driver assignment
  keeps ENE usable, and the shared check enforces the requirement
  assumed by both recovery paths.

### Verification

| Phase | Verification action and result |
|---|---|
| 1 | Located the exact subject in path-limited `origin/master` history
and read the commit body and all six trailers. |
| 2 | Inspected `git show --numstat --patch`, both complete probe
functions, the ENE transfer code and the reset helper. `git diff
--check` passed. |
| 3 | Ran range-limited blame, inspected the original driver and
contemporaneous common code, checked ancestry against release tags and
`HEAD`, and searched file and author history. Later upstream file
history showed no corrective follow-up to the reset change. |
| 4 | Ran `b4 dig -c`, `-a`, `-w` and `-m`. Exact patch-ID search
returned a server error, but author/subject lookup recovered the thread.
Read both revisions, Stern’s replies and the original syzbot email.
Checked the dashboard and searched stable archives. Direct HTML access
returned 403, and list-scoped mailbox queries returned 404. |
| 5 | Used source reads and `git grep` because semcode was unavailable.
Checked every common-probe caller, transport assignments, worker
dispatch, both reset consumers and the standard reset implementation. |
| 6 | Checked `HEAD`, Makefile version, preimage equality, clean
application and local history. The first isolated build lacked the
relative SCSI header path. Supplying the checkout’s SCSI headers
resolved it. Both composite objects linked, and `nm` confirmed the ENE
reference and USB-storage definition of `usb_stor_Bulk_reset`. |
| 7 | Checked `MAINTAINERS`, Kconfig, the driver Makefile and the latest
20 path-limited subsystem commits. |
| 8 | Compared the local source with the reported stack and inspected
`.config`. A host-side test using the patched assignment and guard
passed all eight callback-presence combinations and three ENE reset-
initialization cases. No physical-device or end-to-end kernel recovery
test was run. |
| 9 | Checked the local stable rules and ran `checkpatch.pl` on the
formatted patch. It reported zero errors and one metadata warning
suggesting a `Fixes:` trailer. The source checkout had no tracked
changes after verification. |

**YES**

 drivers/usb/storage/ene_ub6250.c | 2 ++
 drivers/usb/storage/usb.c        | 6 ++++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/storage/ene_ub6250.c b/drivers/usb/storage/ene_ub6250.c
index 670187fe30261..e4fdca8497ea5 100644
--- a/drivers/usb/storage/ene_ub6250.c
+++ b/drivers/usb/storage/ene_ub6250.c
@@ -2403,6 +2403,8 @@ static int ene_ub6250_probe(struct usb_interface *intf,
 
 	us->transport_name = "ene_ub6250";
 	us->transport = ene_transport;
+	/* get_transport() only sets this for the standard USB_PR_* protocols */
+	us->transport_reset = usb_stor_Bulk_reset;
 	us->max_lun = 0;
 
 	return usb_stor_probe2(us);
diff --git a/drivers/usb/storage/usb.c b/drivers/usb/storage/usb.c
index 064c7fc8e368a..823a4b2e9033b 100644
--- a/drivers/usb/storage/usb.c
+++ b/drivers/usb/storage/usb.c
@@ -1100,8 +1100,10 @@ int usb_stor_probe2(struct us_data *us)
 	int result;
 	struct device *dev = &us->pusb_intf->dev;
 
-	/* Make sure the transport and protocol have both been set */
-	if (!us->transport || !us->proto_handler) {
+	/* Make sure the transport, its reset method, and the protocol
+	 * have all been set
+	 */
+	if (!us->transport || !us->transport_reset || !us->proto_handler) {
 		result = -ENXIO;
 		goto BadDevice;
 	}
-- 
2.53.0

