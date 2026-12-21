Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874825;
	b=RI0MbNGDzt/Kjfnf6f4rgbi2f/lzmhiOL0YUi4fQkJYF/RYxalQyqCGp/GNyQn8tZIxb
	 joBX9gjlpK2zbDsa8gKUAqm4kZyP00QYgIpInvatc+Qy3l5+nKEU136O+nSjgI7AOBDNl
	 +DNpiiGBq/OZFdZtFl3+EsGEqlA9ovwwH4R9JLdxHAj8deik+fREPnpROY6qpzUW9bctu
	 6PMupQqrMeeBsOo1i0bE8OYjmH5XeZgpIEZ/Ck8CC7z+Sae+vDxdRu/v81mqTJKejPmV4
	 5wSu16xyfJrpK5tK9J7d04O2Zw7UxXRZRhZBWLXmPlz2kC+N0Hn6vjpLMDsoOgUGs8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874825;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=KLPoxqrkeqK6VG9ecsoZv8u/jo2XRASO9wH2gTf/jXQ=;
	b=HZYXkCLeJBgDHDtIOnjxhK2X7RHvZgkksBq0m47aKyAy3M/Kq5gqYykoLI/t1J6LBEC+
	 m3EULViuSlrUCtKrq6NNURj2q4YKQWGqfVNggC7WKpCJ84ux4/g4FNWR4LW5obj9GMlJt
	 vEa4FmeIROZ1PC2Ju9k5McA0WR7reejkJdG7DI+9oY5QivFR8xrf/PZ98s1lE+GBb0Uwa
	 p3w9xVfMCQ1mGSExe6Cv/oycvJn7vpnKTRE7E71IgUbRYq7wcwLQu47JtR4aVAujNUp0P
	 eV9kEtxpDWDckCiWWHm26YFrr76ILnCe4DYMQ6azrUupC5zprZ6aPQrs5l3dVpXZ4Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YsagWOK5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA62608426B;
	Mon, 21 Dec 2026 17:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YsagWOK5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACAC91F000DB;
	Mon, 21 Dec 2026 17:40:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874824;
	bh=KLPoxqrkeqK6VG9ecsoZv8u/jo2XRASO9wH2gTf/jXQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YsagWOK51kovC80cG+ywr5pYwVp2p6Ok36a4ZX/9ZJZyJpzk3E7KvlH5kXQ3KkoS4
	 uapf7nd9yFoA9Xhsgcf4yQcY0SGP9L1CsVYBh4W+SKZkF+6ZEnWA0UkcptL9IiV4xv
	 MS1UMehD2MtVYdpjOmk0lJgKVu6SlT5mrHxBxj0JRyB2FyYpxghcgVNMgLqOTPPPP8
	 NTsxDmO029Uxf0bDIaxCtUNBTe+DUSQZgC/qfhR8FceoQzH4uWPiuqTDnbyRwKw3T9
	 iR3O75nYF1q9cr++mZAh4//PF0hHqiGytvnhmpGUoOzZetdGzUeGYp22+prmDVyYIU
	 Vm1AdXzrN3hww==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jozef Riha <jose1711@gmail.com>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	jikos@kernel.org,
	benjamin.tissoires@redhat.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] HID: betop: add support for SPEEDLINK TORID
Date: Mon, 21 Dec 2026 12:03:16 -0500
Message-ID: <20261221171316.1184659-881-sashal@kernel.org>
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

From: Jozef Riha <jose1711@gmail.com>

[ Upstream commit 98d30aedb99d8486e1457b823f55c112e1776af4 ]

The SPEEDLINK TORID wireless gamepad (11c0:9105) is a Betop based
device. Its output report has the same 4 byte layout as the other
devices handled by hid-betopff, with the motors in bytes 2 and 3.

Without the device ID the gamepad is bound to hid-generic and has no
force feedback. Add it to betop_devices[].

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Jozef Riha <jose1711@gmail.com>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `98d30aedb99d` to the checked-out v7.3.6 tree.** The
SPEEDLINK TORID loses rumble because its USB ID is missing from an
existing driver that already implements its motor protocol. The patch
applies cleanly. I compiled the driver before and after the change and
verified that the only difference in the device table is the new
`11c0:9105` entry. The author reports testing the gamepad. I could
verify the code and compiled table locally, but had no TORID attached
for a playback test.

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `HID: betop`. Action `add`. The stated intent
is to match the SPEEDLINK TORID to the Betop force-feedback driver. |
| 1.2 Tags | `Assisted-by: Claude:claude-opus-5-5` · `Signed-off-by:
Jozef Riha <jose1711@gmail.com>` · `Signed-off-by: Jiri Kosina
<jkosina@suse.com>`. These are all the trailers. The hardware-test
statement appears in the diff. |
| 1.3 Body | The author reports that `hid-generic` binds USB `11c0:9105`
and the user gets no force feedback. The TORID uses the four-byte Betop
output report, with the motors in bytes 2 and 3. The message gives no
affected kernel version, crash trace, or separate bug report. |
| 1.4 Hidden fix | The subject describes hardware support. The body
identifies a specific functional loss that a missing device match
explains. |

## Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/hid/hid-betopff.c`, `+4/−0`. Three
comment lines and one `betop_devices[]` entry. No function body changes.
|
| 2.2 Hunks | The first hunk records the hardware test. The second adds
`HID_USB_DEVICE(USB_VENDOR_ID_BETOP_2185PC, 0x9105)` to the normal
device-matching path. `betop_probe()` appears only as diff context. |
| 2.3 Mechanism | The vendor constant is `0x11c0`. The new entry lets
this USB product use the existing driver, which already advertises
`FF_RUMBLE` and writes the strong and weak motor magnitudes to output
fields 2 and 3. |
| 2.4 Quality | The match specifies bus, vendor, and product. Its
`driver_data` is zero, so it requests no multi-input quirk. The material
regression risk is whether the specialized driver handles the identified
hardware correctly. The reported hardware test addresses that risk. |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `52cd7785f3cdd` introduced the driver file, its four
original IDs, and the motor writes. The file first shipped in v4.0. This
dates the table, not the first use of a TORID with Linux. |
| 3.2 Fixes target | The candidate has no `Fixes:` trailer. There is no
identified regression commit to follow. |
| 3.3 File history | The local tree contains `1e4ce418b1cb1` and
`3782c0d6edf65`, which hardened report handling, and `5cdad13a40acc`,
which moved force-feedback initialization to `.input_configured`. The
candidate changes only the device list and comment. |
| 3.4 Author | The path-limited history search found this candidate as
Jozef Riha’s only `drivers/hid` commit through the candidate revision.
Jiri Kosina, its committer and second signatory, is a listed HID
maintainer. |
| 3.5 Dependencies | No missing prerequisite found. The local driver is
byte-for-byte identical to the candidate parent’s file. The vendor
constant, callback, and device table are all present. |

## Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched v2 by patch ID. The
author says v1 went only to the maintainers. V2 corrected the
author/sign-off name mismatch and copied the public lists. The newer-
revision check found no later posting. Kosina replied that he had
applied it. The public thread contains no objection or stable
nomination. [Original submission](https://lore.kernel.org/linux-
input/20261118143306.75858-1-jose1711@gmail.com/) · [Maintainer
reply](https://lists.openwall.net/linux-kernel/2026/11/19/3361) |
| 4.2 Recipients | `b4 dig -w` and the message headers confirm that Riha
addressed HID maintainers Jiri Kosina and Benjamin Tissoires and copied
`linux-input` and `linux-kernel`. Kosina replied. The thread contains no
independent `Tested-by` or `Reviewed-by`. |
| 4.3 Bug report | The author’s submission documents the symptom and
identifies the tested model. Archive searches found no separate user
report. The number of affected users is unknown. [Archived submission
and diff](https://lists.openwall.net/linux-kernel/2026/11/18/2085) |
| 4.4 Series | V2 is a single patch. The retrieved thread contains the
submission and Kosina’s reply. No companion patch was identified. |
| 4.5 Stable discussion | Stable-archive searches for the product name
and USB ID returned no matches. No stable-specific objection or
nomination was found. |

## Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Changed functions | None. `betop_devices[]` is the only changed
runtime data. |
| 5.2 Callers | `betop_driver.id_table` points to the table, and
`MODULE_DEVICE_TABLE` exports it for module matching.
`hid_match_device()` consults the table. Under normal matching,
`hid_generic_match()` yields when a registered specialist matches. HID
core can reprobe a generically bound device when the specialist
registers. |
| 5.3 Callees | `betop_probe()` calls `hid_parse()` and
`hid_hw_start()`. During input setup, `betop_input_configured()` checks
that an output report exists, has at least four fields, and has values
in each field. It then registers `hid_betopff_play()` with
`input_ff_create_memless()`. Playback sends `HID_REQ_SET_REPORT`. |
| 5.4 Reachability | USB enumeration reaches `usbhid_probe()`, HID
device registration, and the Betop probe. An application with writable
evdev access can upload an effect with `EVIOCSFF` and play it with
`EV_FF`. The input force-feedback layer then reaches the Betop motor
callback. |
| 5.5 Similar patterns | The four existing Betop entries use the same
match form. Those older IDs also appear in `hid-quirks.c`. The generic
driver’s registered-driver check and HID core’s reprobe path explain why
the TORID does not need a second table edit here. [Generic
matching](/home/sasha/linux-cve/drivers/hid/hid-generic.c:37) · [Reprobe
path](/home/sasha/linux-cve/drivers/hid/hid-core.c:3154) |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Target and omission | `git describe HEAD` returned `v7.3.6` at
`1a0388846138e`. Its Betop table has four product IDs and omits
`0x9105`. [Local device table](/home/sasha/linux-cve/drivers/hid/hid-
betopff.c:137) |
| 6.2 Backport difficulty | Clean application. The working file, `HEAD`
blob, and upstream preimage all hash to `f802046a688a7`. `git apply
--check --index` passed without adjustment. |
| 6.3 Equivalent fix | Searches of the local HID and joystick sources
and relevant file histories found no TORID match or equivalent fix. The
existing report-validation changes do not add the missing ID. |

## Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **Peripheral.** The change affects the Betop USB HID
force-feedback driver. Its behavioral scope is one vendor/product pair.
|
| 7.2 Activity | The latest 20 local HID commits show active work across
several drivers. The Betop file itself has only eight commits in local
history, and blame attributes all four original table entries to the
driver’s introduction. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of a TORID enumerating as `11c0:9105`, on
kernels with `CONFIG_HID_BETOP_FF` built in or available as a module.
That option depends on `USB_HID` and selects `INPUT_FF_MEMLESS`. The
workspace’s current `.config` disables Betop, so that particular
configuration cannot provide the benefit. |
| 8.2 Trigger | Ordinary device binding exposes the omission. A user
notices it when an application tries to use rumble. An unprivileged
application with appropriate device-node access can use the playback
path. No race or error injection is involved. |
| 8.3 Severity | **Low for system stability.** The documented failure is
complete loss of rumble on the affected gamepad. The report describes no
crash, corruption, or security impact. |
| 8.4 Balance | The benefit is concrete for affected users and the
regression risk is very low. The compiled table comparison confirmed
that every prior entry and the terminating sentinel are preserved. |

## Phase 9 — Stable rules and decision

**9.1 Record:** The exact hardware match, reported device test, existing
motor implementation, clean application, and compiled-table comparison
support the backport. The benefit is limited to one device and
configurations that enable its driver. Independent physical playback on
v7.3.6 and the size of the affected population remain unverified.

**9.2 Record:**

| Criterion | Result |
|---|---|
| Obviously correct and tested | **PASS.** The author reports testing
the named device. Local compilation and table inspection independently
confirm the intended match. |
| Real user-visible issue | **PASS.** The author reports missing force
feedback, and the missing match is present in this checkout. |
| Serious crash, security, corruption, or deadlock | **FAIL** on this
criterion. The impact is peripheral functionality. The local rules
explicitly allow a device-ID addition as a separate basis for inclusion.
|
| Small and contained | **PASS.** Four added lines in one driver, one of
them functional. |
| No new feature implementation or API | **PASS.** The ID selects the
existing rumble implementation and existing input API. |
| Applies to this tree | **PASS.** Exact preimage, successful indexed
apply check, and successful driver-object build. |

**9.3 Record:** The applicable exception is **a new device ID in an
existing driver**. The checked-out stable rules expressly permit it.
[Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15)

**9.4 Record:** Backport the commit unchanged to v7.3.6.

## Verification

- **Phase 1.** Located the exact subject in path-limited upstream
  history. Read `git show` and `git interpret-trailers --parse` to
  verify authorship, the stated symptom, and all three trailers.
- **Phase 2.** Checked the patch and `--numstat`, then read both hunks,
  the vendor definition, and the complete local Betop driver to verify
  the scope, initialization, and motor-field assignments.
- **Phase 3.** Ran line-limited blame, path-limited file and author
  histories, commit inspection, ancestry checks, and release-tree
  lookups. The original driver is absent from v3.19 and present in
  v4.0-rc1 and v4.0. Checked the HID entry in `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, `-m`, and the newer-revision
  check. Read both archived messages and searched for related
  submissions, bug reports, and stable discussion. Direct lore HTML
  access failed, but `b4` recovered the thread and the public mirror
  corroborated it. Stable-list queries returned the archive’s no-results
  response.
- **Phase 5.** Semcode was unavailable. Used `git grep`, `rg`, and
  direct source inspection to trace USB probe, HID matching and reprobe,
  input configuration, evdev upload and playback, and the output report.
  Compared sibling IDs and the special-driver table.
- **Phase 6.** Verified the tag, `HEAD`, Makefile version, blob
  identity, clean indexed apply check, and absence of an equivalent
  local entry. Built the original and patched driver objects separately
  against the checkout’s generated v7.3.6 headers. Compared their
  compiled `betop_devices` tables with ELF inspection tools. The sole
  addition was USB `11c0:9105` with zero `driver_data`.
- **Phase 7.** Compared the latest 20 local `drivers/hid` commits with
  the complete local Betop file history.
- **Phase 8.** Checked Kconfig, the HID Makefile, the workspace
  `.config`, evdev permission context, and USB enumeration. No TORID was
  attached. Physical playback remains author-reported.
- **Phase 9.** Read the checked-out stable rules and evaluated the
  serious-failure criterion separately from the explicit device-ID
  exception.

**YES**

 drivers/hid/hid-betopff.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/hid/hid-betopff.c b/drivers/hid/hid-betopff.c
index f802046a688a7..28ab0acce6ad7 100644
--- a/drivers/hid/hid-betopff.c
+++ b/drivers/hid/hid-betopff.c
@@ -16,6 +16,9 @@
  *
  *  0x20bc:0x5500 "BTP2185 V2 BFM mode Joystick"
  *   - tested with BTP2171s.
+ *
+ *  0x11c0:0x9105 "SPEEDLINK TORID"
+ *   - tested with Speedlink TORID wireless gamepad.
  *  Copyright (c) 2014 Huang Bo <huangbobupt@163.com>
  */
 
@@ -137,6 +140,7 @@ static int betop_probe(struct hid_device *hdev, const struct hid_device_id *id)
 static const struct hid_device_id betop_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_BETOP_2185BFM, 0x2208) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_BETOP_2185PC, 0x5506) },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_BETOP_2185PC, 0x9105) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_BETOP_2185V2PC, 0x1850) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_BETOP_2185V2BFM, 0x5500) },
 	{ }
-- 
2.53.0

