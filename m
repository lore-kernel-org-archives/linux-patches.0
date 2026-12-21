Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873793;
	b=c4aHxrXpehceyCiqy5Qa779oTR+H66TRWKkkuo5mB9IseKFoJoW18fD5YlQvjp77aE0+
	 aqqzTI7c4aJL9Lqaet1452M9HH8hoj0spedRqd4nHQA+NxOdy9O55J6EAk+jatbPB6erT
	 DxGc1yJAohHT6ig8UBF3sJ9TPulyUsHE4vfGz0dLmCuwyR1yED/Z0OfLJ8APyH+IOQ6Dh
	 /RJ5ooaTuPgfGHszaJg1yARPVjwaOpInUTW0VNvp1s9X5Gt3xiiwUh3qj6h0jb4Ree32t
	 qKTTpEqj4wrKvZf+BnRiCwqULRtxtBPWc8hNfrqvKLUh98crRtLvNWU2NQZpYMME/7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873793;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=7sg66k6aPVXjpOalDksc5ZINdQgbNOGFkgCEHhBFODM=;
	b=WC8rJTDdcvuZG4KYYib9BTZDvJD9rY3C0Gpj5iUqhnZjhRUexNEzu7+s6W/IVg6C4fkJ
	 dz2WnjCtQ8Go0GHXyYeWg7BLJKIAuO8TZhZvLJ19N2ikkj3Tosb+hd0bwA0iGi8slvdNV
	 0ESHYRyShlcNdYDUx3kgNyrTdlIOBNG5KkXpL6SZgZS3F45+2ntdSaKZm7ATZ5Iz/HmyD
	 vyrX50zZfbh338w4ehesrkq4c04Q+uegN+D3QQF6tNc8U7dhbX4bDtyMBZLgpZVbJEf33
	 csK/cVs+gcsvQfAbi7HVDE99FYS4DNAGfoCv17inoekIo10icAiLUa9Xm2awJdBbf5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4lhedgj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7586D6072050;
	Mon, 21 Dec 2026 17:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4lhedgj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BBD81F008B4;
	Mon, 21 Dec 2026 17:23:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873793;
	bh=7sg66k6aPVXjpOalDksc5ZINdQgbNOGFkgCEHhBFODM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D4lhedgj3K9v9ri2T8mrN5VY9chQBCA2mtXMDEXFKJpux2kBk0m7a/rpDprBR+10q
	 7DCF0/EolfrhZbcS9ILQ+eocTOju3Dbx4+f5l9ox2NvBWs7LBdsjBFaW/uKuZ6h6Ux
	 fBZ8H+aoTZ5l0jb6dDyjKlkQj+6O1z9D25BThQXpV1yOwxL6WU+ApvO2be5IYhLfVC
	 lqt/JpgEhjMeo950JtLADksX7AtMqzmyY6n+lb1mwpeBfRVzijNsNgWegeZtEmUKYF
	 nLQwFVxUeCcEY+2ypdgBUwQgfuYWg5kqYNfYDTKrqEDs+Aowknb+dzDJw+ImVEL+yu
	 yWuznIHKrVX4A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Michael Schwarz <michael.neero@gmail.com>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	jikos@kernel.org,
	benjamin.tissoires@redhat.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] HID: logitech-dj: Add support for G915 receiver 0xc541
Date: Mon, 21 Dec 2026 11:54:00 -0500
Message-ID: <20261221171316.1184659-325-sashal@kernel.org>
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

From: Michael Schwarz <michael.neero@gmail.com>

[ Upstream commit fd2ae56889ee949348c878222be12f6448db793e ]

The Logitech G915 keyboard has a lightspeed receiver with a product id of
0xc541. It seems to behave like its smaller brother, the G910 TKL which
has a 0xc545 receiver.

Add a definition for this new receiver id and a mapping for the
recvr_type_gaming_hidpp_ls_1_3 type, the receiver now reports battery
status of the connected keyboard.

Signed-off-by: Michael Schwarz <michael.neero@gmail.com>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `fd2ae56889ee9` to the checked-out **v7.3.6** tree. It adds the
G915 receiver’s exact USB ID, `046d:c541`, to a driver that already
implements its receiver type. The author reports that this makes the
wireless keyboard’s battery status available. The patch applies cleanly,
and a before-and-after build confirmed that the compiled receiver table
gains exactly one entry. The local stable rules explicitly allow device-
ID additions. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `HID: logitech-dj`. The verb is “Add.” The stated intent
is to support the G915 Lightspeed receiver with product ID `0xc541`. |
| 1.2 Tags | The complete trailer list is `Signed-off-by: Michael
Schwarz <michael.neero@gmail.com>` and `Signed-off-by: Jiri Kosina
<jkosina@suse.com>`. |
| 1.3 Body | The author identifies the missing receiver mapping and
reports that adding it exposes the connected keyboard’s battery status.
The message gives no affected kernel version or crash report. It calls
the `0xc545` sibling “G910 TKL.” The commit that added that ID
identifies it as **G915 TKL**. Both refer to the same numeric ID. |
| 1.4 Hidden fix | The user-visible issue is explicit. “Add support”
means enabling existing battery reporting for one more receiver. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `drivers/hid/hid-ids.h` gains one line.
`drivers/hid/hid-logitech-dj.c` gains four. Five insertions, zero
deletions, zero functions modified. |
| 2.2 Code flow | The header hunk defines
`USB_DEVICE_ID_LOGITECH_NANO_RECEIVER_LIGHTSPEED_1_6` as `0xc541`. The
table hunk makes normal USB HID enumeration match that Logitech product
and supplies `recvr_type_gaming_hidpp_ls_1_3` to probe. |
| 2.3 Mechanism | Hardware identification. Without the entry, the
receiver misses the DJ driver’s static match table and therefore its
paired-keyboard HID++ path. |
| 2.4 Quality | The entry follows the adjacent `0xc545` mapping exactly.
The compatibility risk is confined to how `046d:c541` behaves when bound
to this driver. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `5329fc30cbeab` introduced the receiver type, first
present in the v6.19 mainline release. `f70a82e20d012` added the G915
TKL `0xc545` entry, first present in v7.3. Both are ancestors of local
`HEAD`. The history identifies a missing ID rather than a commit that
removed working G915 support. |
| 3.2 `Fixes:` target | No `Fixes:` trailer is present, so there is no
target to follow. |
| 3.3 File history | Related entries include `ae9416f1f4adc` for
`0xc54d` and `f70a82e20d012` for `0xc545`. The recent local report-
validation change `28d0c18328218` is already reflected in the
candidate’s driver preimage. |
| 3.4 Author | The HID history search by Michael Schwarz’s author
address returned this submission only. `MAINTAINERS` lists Jiri Kosina
and Benjamin Tissoires for HID core and Filipe Laíns as reviewer for the
Logitech HID drivers. |
| 3.5 Prerequisites | The required enum, probe case, report handling,
and table are present. The local `hid-logitech-dj.c` is byte-for-byte
identical to the candidate’s parent version. No prerequisite cherry-pick
is needed. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Original discussion | `b4 dig` matched the patch by exact patch
ID. It found one revision, v1, submitted November 8, 2026. Jiri Kosina
replied on November 19 that he had applied it. The two-message thread
contains no objection, requested revision, or stable nomination.
[Original submission](https://lore.kernel.org/linux-
input/20261108170117.76927-1-michael.neero@gmail.com/) · [Maintainer
reply](https://lore.kernel.org/linux-
input/821s2o67-orrq-o57p-s004-nq355ss5398n@xreary.bet/) |
| 4.2 Recipients | The submission went to both HID maintainers, with
Filipe Laíns and `linux-input` copied. Kosina’s reply confirms
maintainer handling. The thread contains no independent test report. |
| 4.3 Bug report | The original submission is the direct evidence for
the battery result. It gives no separate bug report or affected-user
count. |
| 4.4 Series | `b4 dig -a` found a standalone `[PATCH]`. The author and
receiver searches found no companion patch required for `0xc541`. |
| 4.5 Stable discussion | The stable-list search found older G915 TKL
material. None of the returned messages mentioned `0xc541` in its
subject or body. I found no stable-specific objection or nomination for
this receiver. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified functions | None. The runtime change comes from the
`logi_dj_receivers[]` initializer. |
| 5.2 Callers | `logi_djreceiver_driver.id_table` points to that table,
and `MODULE_DEVICE_TABLE` exports it. The HID bus matches the USB vendor
and product and passes the matched entry to `logi_dj_probe()`. [Driver
registration](/home/sasha/linux-cve/drivers/hid/hid-logitech-dj.c:2166)
· [HID matching](/home/sasha/linux-cve/drivers/hid/hid-core.c:2233) |
| 5.3 Callees | `logi_dj_probe()` uses `id->driver_data` to select
receiver handling. On the HID++ interface it starts I/O and queries
paired devices. Pairing work calls `logi_dj_recv_add_djhid_device()`,
which registers the keyboard as a child HID device. [Receiver
probe](/home/sasha/linux-cve/drivers/hid/hid-logitech-dj.c:1861) ·
[Child registration](/home/sasha/linux-cve/drivers/hid/hid-logitech-
dj.c:789) |
| 5.4 Reachability | USB enumeration and keyboard connection reach this
path during ordinary hardware use. The HID++ driver matches the Logitech
DJ child group, schedules `hidpp_connect_event()`, and calls
`hidpp_initialize_battery()`. A successful battery query leads to power-
supply registration. [HID++ child matching](/home/sasha/linux-
cve/drivers/hid/hid-logitech-hidpp.c:4815) · [Battery
initialization](/home/sasha/linux-cve/drivers/hid/hid-logitech-
hidpp.c:4309) |
| 5.5 Similar patterns | The local entries for `0xc547`, `0xc54d`, and
`0xc545` all use `recvr_type_gaming_hidpp_ls_1_3`. The last is the
closest keyboard precedent. [Receiver table](/home/sasha/linux-
cve/drivers/hid/hid-logitech-dj.c:2105) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local state | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138e`. The driver and receiver type exist. A search of
`drivers/hid/` found neither `0xc541` nor the proposed symbolic ID. |
| 6.2 Backport difficulty | `git apply --check --verbose` passed with
the supplied 20-line context. The header hunk moved nine lines. Both
hunks applied without edits to temporary copies of the local sources,
and the patched driver object compiled. |
| 6.3 Equivalent fix | The local history search found the sibling
`0xc545` change. Inspection of the compiled baseline table confirmed
that `046d:c541` has no entry. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL.** This is the Logitech USB HID
receiver driver. The new match is specific to one vendor/product pair. |
| 7.2 Activity | The latest 20 local HID commits include device support,
probe fixes, and teardown fixes. The receiver driver’s own history
includes both Lightspeed ID additions and report-validation work. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | G915 users connecting through `046d:c541` on kernels
with `CONFIG_HID_LOGITECH_DJ` available. That option selects
`HID_LOGITECH_HIDPP`, which selects `POWER_SUPPLY`. [HID
configuration](/home/sasha/linux-cve/drivers/hid/Kconfig:686) |
| 8.2 Trigger | Normal receiver enumeration with a connected keyboard.
The missing match is deterministic. With the drivers available, ordinary
hardware use requires no privileged userspace operation to trigger it. |
| 8.3 Severity | **LOW.** The demonstrated symptom is missing wireless
battery status. The submission provides no evidence of lost typing, a
crash, or data loss. |
| 8.4 Risk versus benefit | The benefit is specific and observed.
Regression risk is low because the compiled table adds one exact match
and preserves every existing entry. Residual risk is model-specific
keyboard or LED behavior, which I could not exercise on hardware. |

### Phase 9 — Stable rules and decision

| Step | Record: |
|---|---|
| 9.1 Evidence | **For inclusion:** author-observed battery reporting,
an existing sibling mapping, maintainer acceptance, clean application,
and a verified one-entry change in the compiled table. **Against:** the
symptom is low severity. **Unresolved:** independent physical testing
and the number of users affected. |
| 9.2 Stable criteria | **1. Correct and tested — PASS.** The author
reports the hardware result, and local build and table checks passed.
**2. Real user impact — PASS.** Battery status becomes available. **3.
Serious failure — FAIL.** The documented symptom is low severity. **4.
Small and contained — PASS.** Five additions in two HID files. **5. No
new feature or API — PASS.** The ID enables existing driver
functionality. **6. Applies locally — PASS.** No adjustment was needed.
|
| 9.3 Exception | **New device ID in an existing driver.** The checked-
out stable rules expressly allow this category independently of the
serious-bug criterion. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15) |
| 9.4 Decision | Include `fd2ae56889ee9` in the checked-out tree. The
implemented receiver type, exact ID match, and reported hardware result
support the backport. |

### Verification

- **Phase 1.** Located the exact subject with a path-limited history
  search and read the commit body and trailers with `git show`. Cross-
  checked the sibling model name against `f70a82e20d012`.
- **Phase 2.** Inspected both hunks and `git show --numstat`. `git diff
  --check` passed.
- **Phase 3.** Ran line-limited `git blame`, path-limited file and
  author histories, and `git merge-base --is-ancestor` checks. Inspected
  adjacent release tags for the receiver type and sibling ID. Compared
  the local and upstream-parent driver blob IDs.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then read both
  messages in the saved mailbox. Direct web access to the thread failed,
  but the mailbox retrieval succeeded. After initializing the b4 search
  configuration, searched the archive by author, receiver ID, and stable
  list, and filtered the returned messages for `0xc541`.
- **Phase 5.** Semcode was unavailable. Traced the USB probe, HID match,
  DJ child registration, HID++ work item, and power-supply registration
  directly in the checked-out source.
- **Phase 6.** Verified the tag, Makefile version, missing local ID, and
  clean patch application. Built baseline and patched `hid-logitech-
  dj.o` in temporary directories. Used `objdump` and `objcopy` to
  compare the compiled tables. They contained **24 and 25 receiver
  entries** respectively. The sole addition was USB `046d:c541` with
  `driver_data=3`, the same value as `046d:c545`. Entry order and the
  terminator were preserved.
- **Phase 7.** Checked the applicable `MAINTAINERS` entries and the
  latest 20 commits under `drivers/hid/` and against the receiver
  source.
- **Phase 8.** Checked Kconfig dependencies, the driver’s type-specific
  report handling, and the author’s stated battery result. No
  `046d:c541` device was attached to this host, so independent runtime
  behavior remains **unverified**.
- **Phase 9.** Read the checked-out stable rules, verified upstream
  ancestry, and confirmed that the investigation left the tracked
  checkout clean.

**YES**

 drivers/hid/hid-ids.h         | 1 +
 drivers/hid/hid-logitech-dj.c | 4 ++++
 2 files changed, 5 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index b2a95fa5a06df..eaef8322c4635 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -979,6 +979,7 @@
 #define USB_DEVICE_ID_LOGITECH_NANO_RECEIVER_LIGHTSPEED_1_3	0xc547
 #define USB_DEVICE_ID_LOGITECH_NANO_RECEIVER_LIGHTSPEED_1_4	0xc54d
 #define USB_DEVICE_ID_LOGITECH_NANO_RECEIVER_LIGHTSPEED_1_5	0xc545
+#define USB_DEVICE_ID_LOGITECH_NANO_RECEIVER_LIGHTSPEED_1_6	0xc541
 #define USB_DEVICE_ID_LOGITECH_NANO_RECEIVER_POWERPLAY	0xc53a
 #define USB_DEVICE_ID_LOGITECH_BOLT_RECEIVER	0xc548
 #define USB_DEVICE_ID_SPACETRAVELLER	0xc623
diff --git a/drivers/hid/hid-logitech-dj.c b/drivers/hid/hid-logitech-dj.c
index 6e8db01d27ec0..230abff5fcd5e 100644
--- a/drivers/hid/hid-logitech-dj.c
+++ b/drivers/hid/hid-logitech-dj.c
@@ -2114,6 +2114,10 @@ static const struct hid_device_id logi_dj_receivers[] = {
 	  HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH,
 		USB_DEVICE_ID_LOGITECH_NANO_RECEIVER_LIGHTSPEED_1_5),
 	.driver_data = recvr_type_gaming_hidpp_ls_1_3},
+	{ /* Logitech lightspeed receiver (0xc541) */
+	  HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH,
+		USB_DEVICE_ID_LOGITECH_NANO_RECEIVER_LIGHTSPEED_1_6),
+	.driver_data = recvr_type_gaming_hidpp_ls_1_3},
 
 	{ /* Logitech 27 MHz HID++ 1.0 receiver (0xc513) */
 	  HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH, USB_DEVICE_ID_MX3000_RECEIVER),
-- 
2.53.0

