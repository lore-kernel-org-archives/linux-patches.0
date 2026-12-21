Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873872;
	b=CmNa3x8spcRvQB9qMdzGBeHWP17ibzuN1vECPTh9UJo+QqsPMs+ipKReUhs9o77JopGV
	 sHDXdhJ5nLW1kSGTOSrZkZ7O5IfrKEpvwy6OxTjhxeimQ8C8ZO19FZcNCfUBBtycs1MVO
	 57QB8nmk6a/rw9YBhOS/5SASOjrRNpX51pT9MGg560XVDYsKkBZ32Az6evHxZXofAFS4C
	 484FRqHqmnJvTlV/Mlw7tKcGMPiLUaLMRErwYxetSbs6KRMLQNtIHqA3gY5H+zBChDgx1
	 sAYVNrIKnQkBg/jx8YwwGDP52CaxfFIYR2XVx0OmJTcCI5kv3CMWWbCWBUzIFFcdhmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873872;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=dxeO8cq9yXscVWK0X2l+xnYCyEr6LOk757t8q/2fxck=;
	b=ak32ew0t0HL54eHcIlqhtK2o6q8U5NJBH7//J5I/TsNUjhgT7qghnKO9k5ejzX/ZLDEk
	 S2Ob/ytMG2Z603MJYLthCYKIp9Sip7ss1puFoTiHWCczZcTPNSaPgi39GXHxYnbY3Q/q4
	 AyvCX/VsHc9/B/gWB04QIlLBmRO3t0684GevO/7++V2VCXOkOL1ub8bDFJ0u65kj0RO8d
	 czKve0gtVgAKDZFfjXPNptSWjYWCjN4xE9y9SCktoVqbgFUsz0J8Bct57jdhg71Z+EYMx
	 aLRN1FuoKVM988QSIEz5ShnhBa1RUADkFrc8TsjbsgB9gBm4Dr5vk9JzeZ4hFQV6REA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FYJy/Q0b";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468E660C6553;
	Mon, 21 Dec 2026 17:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYJy/Q0b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F0E91F00AEB;
	Mon, 21 Dec 2026 17:24:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873872;
	bh=dxeO8cq9yXscVWK0X2l+xnYCyEr6LOk757t8q/2fxck=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FYJy/Q0bOCx9l0J/0xgnHZxpIVs86ViN/ljK4yxGIUo4eBloDY1sOh8Lq8UCYXQT7
	 7DvzJSA5t37t3MpbgcBd/jEFn1GLoCxmCQ59Ug5VsQjcyzU0ZdH60XPCNkUpTpnTjr
	 Gge2Wk383R0UAb4f+YjG9FMoW25E+k2SldlzYfo22kmesuTm0CcdSLh2YKCqeUYnxA
	 iG3QppyC5JvwZBej3KYzzhW9btZkow4pMpUdq6cvmzVvPIJhTW4ubpUFKJTusG7XEh
	 HOCK2yRpp1GnAzay5qy8SaRgWaEsls7NN0tgdJ3vZXiA6zG43n9zZ/z+Oe0+gPJN+Y
	 olR2B7T+ihIhQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Mathias Nyman <mathias.nyman@linux.intel.com>,
	Anton Bulakh <him@necauq.ua>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	mathias.nyman@intel.com,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] xhci: Fix reporting incorrect supported speeds in roothub BOS descriptor
Date: Mon, 21 Dec 2026 11:54:42 -0500
Message-ID: <20261221171316.1184659-367-sashal@kernel.org>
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

From: Mathias Nyman <mathias.nyman@linux.intel.com>

[ Upstream commit 1894b7bc3024accc95adc83cd07df576ddecd391 ]

xhci driver can show incorrect supported speeds for roothub ports if the
xHC controller lists several port protocol capabilities with the same
revision but with different supported speeds.

AMD xHCI 1022:149c lists several port protocol capabilities with the
same USB 3.1 revision. Some of these capabilities report that a set of
ports only support 5Gbps, while other capabilities report their ports
support both 5Gbps and 10Gbps.

xhci_create_usb3x_bos_desc() builds the root hub SSP capability from one
port capability only: the first one with the highest revision, ending up
with a roothub BOS SSP capability descriptor claiming that roothub only
supports 5Gbps speeds.

Fix this by picking the port protocol capability with highest revision
and largest unique protocol speed ID count. Prefer a capability with a
protocol speed ID count of 0, as that means its ports support all
default speeds of that USB revision.

This won't guarantee that the supported speeds of all protocol
capabilities are listed in the BOS descriptor, but it's an improvement
over the current situation.

Reported-by: Anton Bulakh <him@necauq.ua>
Closes: https://lore.kernel.org/linux-usb/8a954797-4eb4-44db-b53f-6e83f4b7b03a@necauq.ua/
Tested-by: Anton Bulakh <him@necauq.ua>
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
Link: https://patch.msgid.link/20261127121755.281420-5-mathias.nyman@linux.intel.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The xHCI root-hub BOS builder in this 7.3.6 tree picks one protocol
capability and can advertise only 5 Gbps on controllers that also have
10 Gbps ports. That misclassification is what this commit corrects, and
the change belongs in this tree.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [xhci] [Fix] [roothub BOS descriptor reports the wrong supported
USB speeds when several port-protocol capabilities share a revision]

**Step 1.2**
Record: Tags present:
- Reported-by: Anton Bulakh <him@necauq.ua>
- Closes: https://lore.kernel.org/linux-
  usb/8a954797-4eb4-44db-b53f-6e83f4b7b03a@necauq.ua/
- Tested-by: Anton Bulakh <him@necauq.ua>
- Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com> (USB xHCI
  maintainer, `MAINTAINERS` "USB XHCI DRIVER")
- Link: https://patch.msgid.link/20261127121755.281420-5-
  mathias.nyman@linux.intel.com (this is `[PATCH 04/10]` of the series)
- Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
- No Fixes: tag and no Cc: stable (expected for this review)
- Notable: one real-user report plus Tested-by from that same reporter

**Step 1.3**
Record: On AMD xHCI `1022:149c`, several USB 3.1 port-protocol
capabilities share a revision. Some ports list only 5 Gbps; others list
5 Gbps and 10 Gbps. `xhci_create_usb3x_bos_desc()` keeps the first
capability with the highest revision, so the root-hub SSP capability
describes only 5 Gbps. The user-visible result is a Gen2 link reported
as SuperSpeed. The author states the new selection is an improvement and
still does not merge every capability's speeds into one descriptor. No
kernel-version range is given in the message.

**Step 1.4**
Record: This is an explicit bug fix, not a cleanup disguised as one. The
subject and body both describe incorrect speed reporting and name the
selection rule that causes it.

## Phase 2: Diff analysis

**Step 2.1**
Record: `drivers/usb/host/xhci-hub.c` only. The submitted diff is +11/−4
inside `xhci_create_usb3x_bos_desc()`. Single-function, single-file
change.

**Step 2.2**
Record: Before, the loop kept the first `xhci_port_cap` with the highest
`maj_rev:min_rev`. After, a tie at that revision keeps a capability with
`psi_count == 0` (all default speeds of that revision) or, otherwise,
the capability with the larger `psi_uid_count`. The rest of the function
is unchanged: `ssac`/`ssic` and the SSP sublink attributes are still
built from that one chosen `port_cap`. This runs when the USB core reads
the USB 3 root-hub BOS descriptor (`Get Descriptor` in
`xhci_hub_control()`).

**Step 2.3**
Record: Logic/correctness fix. The bug is selecting a narrow PSI table
when another capability at the same revision lists more unique protocol
speed IDs. On the reported controller the 5 Gbps-only table is first, so
speed ID 5 (10 Gbps) never appears in the BOS. `get_port_ssp_rate()` in
`drivers/usb/core/hub.c` then fails to match that ID, returns
`USB_SSP_GEN_UNKNOWN`, and `hub_port_finish_reset()` stores
`USB_SPEED_SUPER`. Downstream, `xhci_setup_addressable_virt_dev()`
programs the slot as `SLOT_SPEED_SS` rather than `SLOT_SPEED_SSP`, and
`usb_submit_urb()` skips the SuperSpeedPlus isochronous
`dwBytesPerInterval` limit.

**Step 2.4**
Record: The change is small and matches the existing meaning of
`psi_count == 0` already used later in the same function. `port_caps` is
allocated with `kcalloc_node()`, so `psi_uid_count` starts at 0 and is
filled in `xhci-mem.c` before this loop runs. Once a `psi_count == 0`
capability is chosen, a later narrower table at the same revision is
left alone. Equal `psi_uid_count` keeps the earlier capability.
Regression risk is low: a 5 Gbps device whose speed ID is absent from
the richer table still falls through to `USB_SPEED_SUPER`. The author is
explicit that speeds from every capability are not unioned, so a
controller whose 10 Gbps ID lives only in a smaller table can remain
wrong.

## Phase 3: Git history

**Step 3.1**
Record: At `v7.3.6`, `git blame` attributes the selection loop (the pre-
fix form) to `eb02aaf21f29e` ("usb: xhci: Rewrite
xhci_create_usb3_bos_desc()", Thinh Nguyen, committed 2021-03-23). That
commit is an ancestor of `v7.3.6`. `psi_uid_count` was introduced with
that rewrite (`git log -S psi_uid_count` on the xHCI files) and is
already consumed for `ssic`.

**Step 3.2**
Record: No Fixes: tag. The introducing commit is `eb02aaf21f29e`, and it
is in this tree. Its message says the hub driver matches extended port
status to SSP sublink speed attributes and that the USB stack depends on
that match to detect SuperSpeed Plus.

**Step 3.3**
Record: Recent history of `xhci-hub.c` on this tree is comment and macro
cleanup. No earlier commit changes this tie-break. `git log --grep` for
BOS / supported-speed fixes on `v7.3.6` does not show another fix for
this selection. The patch is item 04/10 in "xhci fixes for usb-linus";
the cover letter lists unrelated fixes (UAF, locking, a missing
semicolon, a warning demotion). This hunk does not depend on the others.

**Step 3.4**
Record: Mathias Nyman is the xHCI maintainer and the author. Nearby
commits from him are other xHCI fixes. This one stands alone in `xhci-
hub.c`.

**Step 3.5**
Record: The patch uses `maj_rev`, `min_rev`, `psi_count`, and
`psi_uid_count`, all present in `v7.3.6` `xhci.h` and filled in `xhci-
mem.c`. The pre-fix loop in `v7.3.6` matches the patch context line for
line. It applies on its own.

## Phase 4: Mailing list and reports

**Step 4.1**
Record: `b4 dig -c 47607dc354c76` found `[PATCH 04/10]` at https://patch
.msgid.link/20261127121755.281420-5-mathias.nyman@linux.intel.com. `b4
dig -a` shows a single v1 of the 10-patch usb-linus series (2026-11-27).
The saved mbox has no reply on patch 04. Replies in the thread are on
patches 02 and 09 (Michal Pecio, Alan Stern) and a series-level review
note. No NAK and no request to change this patch. No reviewer added Cc:
stable.

**Step 4.2**
Record: Original recipients from `b4 dig -w`: Mathias Nyman, Greg Kroah-
Hartman, linux-usb, Anton Bulakh. Greg's Signed-off-by is on the merged
commit.

**Step 4.3**
Record: The report (fetched) is from Anton Bulakh, 2026-10-30, on a
Gigabyte X570 board, xHCI `1022:149c`, seen on 6.18.55. Four USB 3.1
protocol capabilities: ports 7–8 have PSI ID 4 (5 Gbps) only; ports 9–10
have ID 4 and ID 5 (10 Gbps). `PORTSC` on the Gen2 ports is
`PortSpeed:5`, and a SATA SSD plus a flash drive on port 10 measured 849
MB/s (above 5 Gbps). The kernel still logged "new SuperSpeed USB device"
at speed 5000. Devices behind a VL822 hub were reported as Gen 2x1
because that hub has its own BOS. The reporter also points at bugzilla
218943 as a possible duplicate; that bug was not fetched.

**Step 4.4**
Record: Cover letter subject is "[PATCH 00/10] xhci fixes for usb-
linus". Mathias describes this item as "reporting current USB3 supported
speeds correctly on a set of xHCI hosts." The other nine patches touch
different bugs and files. This patch's diff stat in the series is only
`xhci-hub.c`.

**Step 4.5**
Record: No stable-list discussion was retrieved. WebFetch returned 403
for lore.kernel.org thread pages after the bug-report page had already
been read. The mbox from `b4` has no stable nomination.

## Phase 5: Code paths

**Step 5.1**
Record: Modified function: `xhci_create_usb3x_bos_desc()`.

**Step 5.2**
Record: The function is static. The only caller is `xhci_hub_control()`
for `USB_REQ_GET_DESCRIPTOR` of `USB_DT_BOS` when `hcd->speed >=
HCD_USB3`. That is the root-hub descriptor read during USB 3 hub setup,
so it runs for every USB 3 xHCI host.

**Step 5.3**
Record: The changed loop only reads `xhci->port_caps[]`. Later in the
same function the chosen cap supplies PSI entries for
`ssp_cap->bmSublinkSpeedAttr[]`. No new locks, allocations, or calls.

**Step 5.4**
Record: USB core stores the BOS as `hdev->bos->ssp_cap`
(`drivers/usb/core/config.c`). `hub_is_superspeedplus()` is true when
that SSP capability exists (it still does here, because the highest
revision is still 3.1). `get_port_ssp_rate()` matches the port's Rx
speed ID to those sublink attributes. A miss yields
`USB_SSP_GEN_UNKNOWN`, then `udev->speed = USB_SPEED_SUPER`. That speed
is what userspace reads from sysfs (`speed_show()` prints "5000" versus
"10000") and what xHCI writes into the slot context. Reachable from
ordinary device plug-in on the affected ports. Unprivileged users can
observe it; triggering it needs those ports and a Gen2 device, not a
special capability.

**Step 5.5**
Record: The same "first highest revision wins" choice is only in this
function. No sibling copy of the bug showed up in the xHCI hub code.

## Phase 6: This tree

**Step 6.1**
Record: `Makefile` is `VERSION = 7`, `PATCHLEVEL = 3`, `SUBLEVEL = 6`.
`git describe HEAD` is `v7.3.6-9106-gd1461b6bd0c5b`.
`v7.3.6:drivers/usb/host/xhci-hub.c` contains the pre-fix loop.
`eb02aaf21f29e` is an ancestor of `v7.3.6`. Upstream `1894b7bc3024` is
not an ancestor of `HEAD`. The bug has been in this tree's xHCI code
since the 2021 rewrite.

**Step 6.2**
Record: `git diff v7.3.6 <parent of the xhci-hub change> --
drivers/usb/host/xhci-hub.c` is empty. The only `xhci.h` delta in that
range is unrelated device-notification macros. The patch context is
present at `v7.3.6`. Expected backport: clean apply.

**Step 6.3**
Record: No other commit on `v7.3.6` changes this selection. No
equivalent fix is already in the release.

## Phase 7: Subsystem

**Step 7.1**
Record: USB host controller driver (`drivers/usb/host/xhci-hub.c`).
Criticality: IMPORTANT. xHCI is the usual USB 3 host controller on PCs,
including AMD X570 (`1022:149c`).

**Step 7.2**
Record: `xhci-hub.c` has ongoing maintainer fixes (descriptor handling,
port-status helpers, comment cleanups). The buggy loop itself has stayed
in the 2021 form through 7.3.6.

## Phase 8: Impact and risk

**Step 8.1**
Record: Driver-specific and hardware-specific. Hosts whose highest-
revision protocol capabilities disagree about PSI tables. Confirmed
case: AMD `1022:149c` (X570). Other ports and external hubs that publish
their own BOS are unaffected.

**Step 8.2**
Record: Trigger is plug-in or reset of a Gen2 device on a root port
whose speed ID is missing from the capability the driver happened to
pick. On the reported board that is every device on the two 10 Gbps root
ports. Not a timing race. Any user with that hardware hits it; no
elevated privilege is required to observe the wrong speed.

**Step 8.3**
Record: Failure mode is wrong device speed, not a panic. The link still
trains at 10 Gbps (reporter measured 849 MB/s; `PORTSC` speed ID 5),
while the kernel records `USB_SPEED_SUPER`, programs `SLOT_SPEED_SS`,
and skips SSP isochronous sizing in `usb_submit_urb()`. Severity: HIGH
for correct enumeration metadata and slot programming on that hardware;
the machine stays up and bulk throughput still works.

**Step 8.4**
Record: Benefit is high for users of this common chipset: Gen2 devices
are classified and programmed as SuperSpeed Plus, which is what
`get_port_ssp_rate()` exists to do. Risk is low: one function, about 15
lines, no API or structure change, tested on the reported hardware by
the reporter and written by the maintainer. The heuristic can still miss
a 10 Gbps ID that lives only in a smaller table; it does not make the
AMD tables worse, because the 5+10 Gbps capability has the larger
`psi_uid_count` and still contains the Gen1 ID 4.

## Phase 9: Synthesis

**Step 9.1**
For: real report on shipping AMD X570 hardware; mechanism confirmed in
this tree (`get_port_ssp_rate()` → `USB_SPEED_SUPER` → `SLOT_SPEED_SS`);
bug present since 2021; fix is tiny, uses fields this tree already
maintains, applies cleanly, and was tested by the reporter and merged by
the USB maintainer. The 10-patch series mates are separate fixes.

Against: not a crash, leak, or data corruption; the wire rate was
already 10 Gbps for bulk; the author describes the selection as
incomplete rather than a full merge of every PSI table. That residual
gap is the same class of miss the old code had, limited to controllers
where the richer table is not a superset.

Unresolved: bugzilla 218943 was not opened, so it is not evidence. No
stable-list thread was retrieved after lore returned 403.

**Step 9.2**
1. Obviously correct and tested? PASS. The tie-break matches the
   reported PSI tables (uid count 1 vs 2), keeps `psi_count == 0` as
   "all default speeds", and carries Tested-by from the reporter.
2. Fixes a real bug that affects users? PASS. Gen2 root-port devices on
   `1022:149c` are reported and slotted as 5 Gbps.
3. Important issue? PASS as an "oh, that's not good" functional bug:
   wrong speed in the USB core and the xHCI slot context on a widely
   shipped host. It is not an oops or corruption.
4. Small and contained? PASS. One function, +11/−4.
5. No new features or APIs? PASS. Selection among existing capabilities
   only.
6. Can apply to the local tree? PASS. Pre-fix function at `v7.3.6`
   matches the patch, and `psi_uid_count` already exists.

**Step 9.3**
Record: Not a device-ID, quirk-table, devicetree, build, or
documentation exception. It qualifies as a normal bug fix.

**Step 9.4**
The wrong BOS capability makes this tree treat 10 Gbps devices on
affected xHCI root ports as SuperSpeed and program the slot that way.
The repair is local, already tested, and the code it edits is in 7.3.6.
It should be backported here.

Verification:
- [Phase 1] Parsed the message: Reported-by and Tested-by Anton Bulakh,
  Closes lore report, SOB Mathias Nyman and Greg Kroah-Hartman, Link to
  patch 04/10. No Fixes: tag.
- [Phase 2] Diff is the `xhci_create_usb3x_bos_desc()` loop in
  `drivers/usb/host/xhci-hub.c` only (+11/−4): same-revision tie prefers
  `psi_count == 0` or a larger `psi_uid_count`.
- [Phase 2] `xhci-mem.c` fills `psi_count` / `psi_uid_count`;
  `port_caps` comes from `kcalloc_node()` at line 2265.
- [Phase 3] `git blame -L 60,80 v7.3.6 -- drivers/usb/host/xhci-hub.c` →
  `eb02aaf21f29e` (2021-03-23). `git merge-base --is-ancestor
  eb02aaf21f29e v7.3.6` succeeded.
- [Phase 3] `git log -S psi_uid_count` on the xHCI files shows
  `eb02aaf21f29e` and the earlier PSI parser. No Fixes: tag to follow.
- [Phase 3] `git log --oneline --grep` for BOS and "supported speed" on
  `v7.3.6` found no earlier fix for this selection.
- [Phase 4] `b4 dig -c 47607dc354c76` → https://patch.msgid.link/2026112
  7121755.281420-5-mathias.nyman@linux.intel.com, `[PATCH 04/10]`.
- [Phase 4] `b4 dig -a`: one series revision, v1 dated 2026-11-27. `b4
  dig -w`: Greg, linux-usb, and the reporter were on the patch.
- [Phase 4] `b4 dig -m /tmp/xhci-bos.mbox`: cover letter calls this a
  speed-reporting fix among otherwise unrelated xHCI fixes. No reply and
  no NAK on patch 04.
- [Phase 4] WebFetch of the Closes URL: X570 / `1022:149c`, speed 5000
  vs a 10 Gbps link, 849 MB/s measurement, PSI tables for caps 01–04.
- [Phase 4] WebFetch of the lore thread URLs returned 403. Thread
  content used here is from the b4 mbox and the earlier successful bug-
  report fetch.
- [Phase 5] Caller is `xhci_hub_control()` line 1241, BOS Get Descriptor
  for USB 3 root hubs. `get_port_ssp_rate()` (`hub.c` 2832) and the
  speed assignment at `hub.c` 3044–3057 implement the misclassification.
  `xhci_setup_addressable_virt_dev()` writes `SLOT_SPEED_SS` vs
  `SLOT_SPEED_SSP`. `urb.c` 463 applies SSP isoc sizing only for
  `USB_SPEED_SUPER_PLUS`.
- [Phase 6] `Makefile` is 7.3.6. `git describe HEAD` is
  `v7.3.6-9106-gd1461b6bd0c5b`. Pre-fix loop is in
  `v7.3.6:drivers/usb/host/xhci-hub.c`. `git diff v7.3.6` against the
  parent of this change does not touch `xhci-hub.c`. Upstream
  `1894b7bc3024` is not in `HEAD`.
- [Phase 7] `MAINTAINERS` lists Mathias Nyman for USB XHCI DRIVER.
- [Phase 8] Failure confirmed as wrong `udev->speed` / slot speed, with
  the link still at Gen2 per the reporter's PORTSC and throughput
  numbers. Not a crash.
- UNVERIFIED: bugzilla.kernel.org bug 218943 was not fetched; it is not
  used as evidence. Stable-list discussion was not retrieved after lore
  403.

**YES**

 drivers/usb/host/xhci-hub.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/host/xhci-hub.c b/drivers/usb/host/xhci-hub.c
index 55430b673f1e9..d47d1e736a378 100644
--- a/drivers/usb/host/xhci-hub.c
+++ b/drivers/usb/host/xhci-hub.c
@@ -59,13 +59,20 @@ static int xhci_create_usb3x_bos_desc(struct xhci_hcd *xhci, char *buf,
 
 	/* Create the descriptor for port with the highest revision */
 	for (i = 0; i < xhci->num_port_caps; i++) {
-		u8 major = xhci->port_caps[i].maj_rev;
-		u8 minor = xhci->port_caps[i].min_rev;
-		u16 rev = (major << 8) | minor;
+		struct xhci_port_cap *cap = &xhci->port_caps[i];
+		u16 rev = (cap->maj_rev << 8) | cap->min_rev;
 
 		if (i == 0 || bcdUSB < rev) {
 			bcdUSB = rev;
-			port_cap = &xhci->port_caps[i];
+			port_cap = cap;
+		} else if (bcdUSB == rev && port_cap->psi_count != 0) {
+			/*
+			 * Same revision: prefer psi_count 0 (all default speeds),
+			 * otherwise the highest psi_uid_count.
+			 */
+			if (cap->psi_count == 0 ||
+			    cap->psi_uid_count > port_cap->psi_uid_count)
+				port_cap = cap;
 		}
 	}
 
-- 
2.53.0

