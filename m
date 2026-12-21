Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873609;
	b=k9iCFE7AMUqxeidgTbsmmNmX6Q8Mb3BRWLgzIT8MyTLIl0Bz5Z77E2gXAiUeVCSnAuGx
	 SBqDw03VsmaNUUxvFS0knvW1VPeM2Boe3TgOUNudb0yaDdlOza9qjT1fDH3Mj+YT/oVNf
	 HzzAEewdY3soGVFtPzFJYuzKxO0RIur0VlauyBn+MuB6JR1LtjXshnBjqRZ1DtDVPnwUP
	 iBt2Uk3KSPgVNGIM+0Idauo4UGeAMcvbwETxnuuu8RfWdKuUJfsOKCHa/aiyuixBuipjh
	 8aN/kJIIhbSs5/IjkZt94vHgRuncEMw/02w3uBzajztA9LUf1vm0lYXFai1g6pfPLug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873609;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=To6iibx9hPvPbHKUZGb8qXIhVjECHf3UF4sKsde97eE=;
	b=wNxDWW8WmPLWVNi0jsVLeQ0Vy12WVAe2ShYQnFBohzbYzrFGt6jWb42JxQj5Gv907Ght
	 4escFd+tnbPKtq89uOWGjuEjjhXRBZqx+vCP2yh00iSXuqO6Usx6DYJgB4Yg7ZCDi3ztg
	 IV2F7SnHLQ5tsGx+9PQHj3joy33oWVzk2gtsRbT7T+BcwvVQ2faEjvjiQT+pXSHBaawoe
	 yHSdDOYgUv7esqr/igW+CRMxkXuS6BXiGAo2uq5T81dztT7XqtYS2G+wg7iTIoyAIwtuV
	 XpfIfJN7j+MJhRw02H9lFgMI8FFB+iQDnkGkfclFcMZ5xoykMXk4OH/v9OHb4TXFupg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hIEfT/9c";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB4E060987C1;
	Mon, 21 Dec 2026 17:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIEfT/9c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 430E61F000D9;
	Mon, 21 Dec 2026 17:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873609;
	bh=To6iibx9hPvPbHKUZGb8qXIhVjECHf3UF4sKsde97eE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hIEfT/9ciHBRI9JKJIByQDR+3yG1erAxstXyIS2NU5mmnxX6GI271ELWoGjicv4G1
	 lnLVAsOXmH5XNHAlGTrvVc1BG1d9dtbHTj1Je32rI1zfow2ddnH6+OtQ4LDaSiVGY2
	 Vne1APQ14F7kj6PSl4BUHM9ayTmlNZ2jkR9recjtNJWq1JuneP/QV+WeQEAJhP7Qbu
	 yfM77shkjh7M0L9o8ajEfNoxEKaUrau5C/qAAWteXeIsa8nZBi3psiqnpT/vnC/1rE
	 SOGBdtgfRIBZsr8l39mpYb5WsS6q6fZQkZF/f9R2VMrEACqmpZ3SWeFLCH2opPBusK
	 Z/2tqUiLIZ24A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	andreas.noever@gmail.com,
	michael.jamet@intel.com,
	YehezkelShB@gmail.com,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] thunderbolt: Require complete DROM entry headers
Date: Mon, 21 Dec 2026 11:52:18 -0500
Message-ID: <20261221171316.1184659-223-sashal@kernel.org>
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

From: Pengpeng Hou <pengpeng@iscas.ac.cn>

[ Upstream commit b946f490be576691c4c47998cf1d4e41d637fbfb ]

tb_drom_parse_entries() checks for one byte remaining before reading a
DROM entry header, but the header occupies two bytes. It also accepts a
declared length of one byte.

A one-byte tail consequently makes the parser read entry->len outside
the DROM. A one-byte generic string entry reaches the subtype parser and
underflows its payload-length calculation.

Require a complete entry header before reading it and require the
declared entry length to cover that header. Use subtraction-based bounds
checks so the firmware-provided length cannot overflow the DROM extent
calculation.

While at it, use the actual const type instead of void * to make it
clear we only read these.

Assisted-by: Codex:gpt-5
Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
Signed-off-by: Mika Westerberg <mika.westerberg@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The local tree is Linux 7.3.6, and its Thunderbolt DROM parser still
accepts a one-byte entry length. That length underflows the
vendor/device name copy and reads past the DROM buffer when a device is
enumerated.

## Phase 1: Commit message forensics

**Step 1.1:** [thunderbolt] [Require] complete DROM entry headers before
the parser reads or trusts them.

**Step 1.2:** Tags present:
- Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn> (author)
- Signed-off-by: Mika Westerberg <mika.westerberg@linux.intel.com>
  (Thunderbolt maintainer)
- Assisted-by: Codex:gpt-5
- No Reported-by, Tested-by, Reviewed-by, Acked-by, Link, Fixes, or Cc:
  stable in the commit text that was supplied

The submitted v3 patch did carry `Fixes: cd22e73bdf5e ("thunderbolt:
Read port configuration from eeprom.")`. Mika Westerberg dropped that
tag when applying it, and wrote that he considered the change an
improvement.

**Step 1.3:** The message describes two failures in
`tb_drom_parse_entries()`:
- The walker treats one leftover byte as enough to read a header, but
  `struct tb_drom_entry_header` is two bytes, so a one-byte tail is
  claimed to read `entry->len` past the DROM.
- A generic string entry whose declared length is one byte reaches
  `tb_drom_parse_entry_generic()`, and `header->len - sizeof(*header)`
  underflows.
- The replacement check refuses to read a header unless two bytes
  remain, refuses a declared length shorter than the header, and
  compares lengths by subtraction.

No kernel version, crash log, or reproducer is in the message.

**Step 1.4:** This is a bounds fix, not a cleanup disguised as one. The
`const` parameter changes do not alter behavior.

## Phase 2: Diff analysis

**Step 2.1:** One file, `drivers/thunderbolt/eeprom.c`. The behavioral
edit is inside `tb_drom_parse_entries()`.
`tb_drom_parse_entry_generic()` and `tb_drom_parse_entry_port()` only
gain `const` on the header pointer and on the port-entry cast. Scope is
a single-function bounds change plus type qualifiers.

**Step 2.2:**
- Before, the loop forms the header pointer, then rejects the entry only
  when `pos + 1 == drom_size`, `pos + entry->len > drom_size`, or
  `entry->len == 0`.
- After, it returns `-EIO` if fewer than `sizeof(struct
  tb_drom_entry_header)` bytes remain, and only then reads the header.
  It also returns `-EIO` when `entry->len < sizeof(*entry)` or
  `entry->len > drom_size - pos`.
- Affected path: every DROM entry during router enumeration. Error path
  stays `-EIO` plus the existing `"DROM buffer overrun"` warning.

**Step 2.3:** Memory-safety / bounds fix.

The header in this tree is packed and two bytes:

```245:250:drivers/thunderbolt/eeprom.c
struct tb_drom_entry_header {
        u8 len;
        u8 index:6;
        bool port_disabled:1; /* only valid if type is
TB_DROM_ENTRY_PORT */
        enum tb_drom_entry_type type:1;
} __packed;
```

`len` is a `u8`. A length of 0 was already rejected. A length of 1 was
not. For vendor and device name entries the parser does:

```333:336:drivers/thunderbolt/eeprom.c
        case 1:
                /* Length includes 2 bytes header so remove it before
copy */
                sw->vendor_name = kstrndup(entry->data,
                        header->len - sizeof(*header), GFP_KERNEL);
```

`sizeof(*header)` is 2. With `len == 1`, usual arithmetic conversions
turn that subtraction into `size_t` arithmetic. A standalone model of
this packed struct produced `len - sizeof == 18446744073709551615`
(`SIZE_MAX`). `kstrndup()` then calls `strnlen(s, max)` (`mm/util.c`),
so the copy walks until a NUL, starting at `entry->data` (two bytes past
the entry start). That is outside a one-byte entry and, when the entry
sits at the end of the allocated DROM, past the allocation.

The one-byte-tail claim in the message does not match the C `||` rules.
`pos + 1 == drom_size` is already true when one byte remains, so
`entry->len` is not evaluated. A model of that condition rejected the
one-byte tail and accepted `len == 1` when two bytes remained. The new
pre-check makes the tail case explicit; the new `len < sizeof(*entry)`
check is what stops the underflow.

`entry->len` cannot wrap `pos + entry->len` here. `data_len` is a 12-bit
field, `TB_DROM_DATA_START` is 13, and `len` is a `u8`, so the sum stays
far below 16 bits. The subtraction form is equivalent for those values.

**Step 2.4:** The new checks match the two-byte header and the comment
that length includes that header. They do not change the success path
for a spec-sized entry. Parse failure already returns `-EIO`. No new
API, lock, or data structure. Regression risk is limited to DROMs that
contain a declared length of 1, which cannot be a valid header.

## Phase 3: Git history

**Step 3.1:** `git blame` puts the weak check at `cd22e73bdf5e` (Andreas
Noever, 2014-06-19, “thunderbolt: Read port configuration from
eeprom.”). The underflowing `kstrndup()` was added in `72ee33907b629`
(Mika Westerberg, 2017-06-09, “thunderbolt: Read vendor and device name
from DROM”). Both are ancestors of HEAD.

**Step 3.2:** No Fixes tag remains on the applied commit. The original
v3 submission used `cd22e73bdf5e`. That commit is in this tree. It
introduced the one-byte check; the string underflow arrived later, with
the name parser.

**Step 3.3:** Recent history of `drivers/thunderbolt/eeprom.c` includes
`d6764992f17b2` (“thunderbolt: Bound the DROM dual link port number
before indexing sw->ports”, 2026-07-27), which is already in this tree.
That patch is a different DROM bounds bug, marked `Fixes:` and `Cc:
stable`, for a malicious or malformed device. No commit in this file has
the subject “Require complete DROM entry headers”. This change is
standalone. It was patch 1/2 of “thunderbolt: validate DROM entry
extents”; patch 2/2 (USB4 product-descriptor size) is not part of this
diff. The maintainer later dropped patch 2 after it failed on his
hardware because `sizeof` the descriptor was larger than the on-wire
entry.

**Step 3.4:** Pengpeng Hou has no thunderbolt commits in this tree. Mika
Westerberg is a listed maintainer and signed off.

**Step 3.5:** The patch uses only types and helpers already in this file
(`tb_drom_entry_header`, `tb_sw_warn`). It does not depend on patch 2/2.
It applies to the current function body as written.

## Phase 4: Mailing list

**Step 4.1:** The commit is not an object in this checkout, so `b4 dig
-c <sha>` cannot be run. Lore search found the submission:

- Series: `[PATCH v3 0/2] thunderbolt: validate DROM entry extents` (13
  Aug 2026), message `<20260813152206.28059-1-pengpeng@iscas.ac.cn>`
- This patch: `[PATCH v3 1/2] thunderbolt: require complete DROM entry
  headers`, `<20260813152357.32379-1-pengpeng@iscas.ac.cn>`
- Earlier revision: `[PATCH] thunderbolt: validate DROM entry lengths`
  (6 Jul 2026)

The cover letter says the series was reviewed statically and was not
tested with a malformed DROM. Mika applied both patches to
`thunderbolt.git/next` on 31 Aug 2026, dropped the Fixes tag (“more like
improvements”), and added the `const` qualifiers that are in the commit
under review. The same day he tested on hardware, reverted only patch 2,
and kept this one. It was then included in the USB/Thunderbolt pull for
7.4-rc1. No NAK of this patch showed up in the retrieved discussion.

**Step 4.2:** v3 was sent to Mika Westerberg, Andreas Noever, Yehezkel
Bernat, Greg Kroah-Hartman, and linux-usb. Those are the MAINTAINERS
entries for the Thunderbolt driver.

**Step 4.3:** No Reported-by, syzbot, or bugzilla link. The failure mode
is from inspection of the parser, not a published crash report.

**Step 4.4:** Patch 2/2 is not required for this fix and was reverted
upstream because it broke a real device. This commit is the patch that
remained.

**Step 4.5:** No stable-list discussion of this subject was in the lore
hits. The maintainer removed `Fixes:` rather than nominating it.

## Phase 5: Code paths

**Step 5.1:** Functions touched: `tb_drom_parse_entries`,
`tb_drom_parse_entry_generic`, `tb_drom_parse_entry_port`.

**Step 5.2:** `tb_drom_parse_entries()` is called from
`tb_drom_parse_v1()` and `usb4_drom_parse()`, both from
`tb_drom_parse()`, from `tb_drom_host_read()` / `tb_drom_device_read()`,
from `tb_drom_read()`. `tb_drom_read()` runs in `tb_switch_add()` during
domain setup and device scan (`tb_scan_port()` in `tb.c`, and the ICM
equivalents). That is device discovery, before the switch is registered
with the driver core. A CRC32 mismatch only logs and continues
(`tb_drom_parse_v1()` / `usb4_drom_parse()`), so a bad checksum does not
stop the walk.

**Step 5.3:** The name path calls `kstrndup()` → `strnlen()`. Names are
later emitted by `vendor_name_show()` and `device_name_show()`.

**Step 5.4:** A connected Thunderbolt or USB4 router supplies the DROM
(bit-bang EEPROM or USB4 DROM read). Enumeration calls the parser
without a separate userspace request. `DEVICE_ATTR_RO` is mode `0444`
(`include/linux/device.h`), so a copied name is world-readable. An
unprivileged process cannot inject the DROM by a normal syscall; a
device on the bus can.

**Step 5.5:** The same file already bounds `header->index` and, after
`d6764992f17b2`, `dual_link_port_nr`, before indexing `sw->ports[]`. The
generic index-9 product descriptor is still copied without a full-
structure length check. That was patch 2/2, which was reverted upstream,
and this commit does not change it.

## Phase 6: This tree

**Step 6.1:** `git describe HEAD` is `v7.3.6` (`VERSION = 7`,
`PATCHLEVEL = 3`, `SUBLEVEL = 6`). `tb_drom_parse_entries()` still has
the pre-patch check (`pos + 1 == drom_size || pos + entry->len >
drom_size || !entry->len`). The bug is in this tree. The length check
dates from 2014; the underflowing name copy from 2017.

**Step 6.2:** The hunk context matches this file, including the `const`
edits against the current non-const signatures. Expected apply result:
clean.

**Step 6.3:** `git log --grep="Require complete DROM" --
drivers/thunderbolt/eeprom.c` is empty. The dual-link bounds fix is a
different check and is already present. Nothing else in this file
rejects `len < 2`.

## Phase 7: Subsystem

**Step 7.1:** Thunderbolt driver (`drivers/thunderbolt/`). Important: it
enumerates routers and publishes their identity, on a bus that accepts
external devices. Not core mm/vfs, and not a staging driver.

**Step 7.2:** The file is still actively maintained (bounds fix in July
2026, USB4 DROM work earlier). The weak check itself has been stable
since v3.17-era code.

## Phase 8: Impact and risk

**Step 8.1:** Users with a Thunderbolt or USB4 host, when a router DROM
is parsed (host router at setup, device router on connect). Config-
specific to `CONFIG_USB4` / the thunderbolt driver.

**Step 8.2:** Trigger is a DROM entry with `len == 1`, type generic, and
index 1 or 2, while at least two bytes remain in the buffer. A device
can present that image; checksum failure does not skip parsing. Ordinary
spec-compliant entries use a length that includes the two-byte header
and never hit the new rejection. Not a timing race.

**Step 8.3:** `strnlen()` with a `SIZE_MAX` cap reads past the DROM
allocation until a NUL. That is an out-of-bounds read. If a NUL exists
in the following heap, the bytes are stored in `vendor_name` or
`device_name` and exposed through mode-0444 sysfs. If the read leaves
mapped memory, the scan path faults. Severity: HIGH.

**Step 8.4:** Benefit is stopping that over-read on device enumeration.
Risk is low: the added conditions are a few lines, maintainer-tested on
real hardware, and a rejected entry takes the existing `-EIO` path.
`tb_switch_add()` already warns and continues if `tb_drom_read()` fails,
which is the same outcome as today’s overrun return. Benefit outweighs
risk.

## Phase 9: Synthesis

**For:** Verified `len == 1` underflow to `SIZE_MAX` and an unbounded
`strnlen` into a world-readable sysfs string; reachable from router
enumeration of device-supplied DROM; CRC mismatch does not block
parsing; same threat class as the DROM OOB fix already in this tree;
small; no new ABI; maintainer kept it after a hardware test and it
shipped toward 7.4; the buggy code is in 7.3.6 and the patch matches it.

**Against:** No fuzzer or user report. The maintainer called it an
improvement and removed `Fixes:`. The one-byte tail does not actually
dereference `entry->len`, because `||` short-circuits. `pos + len`
cannot wrap given a 12-bit `data_len` and a `u8` length. The author did
not test a crafted DROM. Patch 2 of the same series was reverted after
breaking hardware; this commit does not contain that check.

**Unresolved:** No public crash report confirming a field oops. `b4 dig`
was not possible without a local commit object. Lore was retrieved
through mirrors after lore.kernel.org returned 403.

Stable-rule checklist:
1. Obviously correct and tested: PASS. The length check is direct; the
   maintainer ran it on hardware. Malformed-DROM testing was static
   only.
2. Fixes a real bug that affects users: PASS. A one-byte generic string
   entry over-reads on enumeration.
3. Important: PASS. Out-of-bounds read, heap disclosure or fault, from
   device-supplied firmware data. Severity HIGH.
4. Small and contained: PASS. One function’s bounds check, plus `const`.
5. No new features or APIs: PASS.
6. Applies to this tree: PASS. Pre-image matches 7.3.6.

Exception category: none. This is a parser bounds fix, not a device ID,
quirk, DT, build, or documentation change.

The commit should be backported to this 7.3.6 tree. It closes a real
DROM over-read that is still present, it is small, and the part of the
series that broke hardware is not in this patch.

Verification:
- [Phase 1] Commit text parsed: no stable/Fixes/Reported-by in the
  applied message; Assisted-by Codex; SOB from author and Mika
  Westerberg
- [Phase 2] Local `tb_drom_parse_entries()` still uses `pos + 1 ==
  drom_size || pos + entry->len > drom_size || !entry->len`; header
  struct is packed and `len` is `u8`
- [Phase 2] `kstrndup()` in `mm/util.c` calls `strnlen(s, max)`; name
  entries subtract `sizeof(*header)` from `header->len`
- [Phase 2] Compiled a packed-header model: `sizeof == 2`, `len == 1`
  yields `SIZE_MAX`; one-byte tail matches the old reject clause; `len
  == 1` with two bytes left is accepted
- [Phase 3] `git blame`: weak check from `cd22e73bdf5e` (2014), name
  copy from `72ee33907b629` (2017); both `git merge-base --is-ancestor`
  HEAD
- [Phase 3] `git log --oneline -20` and `--grep="Require complete DROM"`
  on `drivers/thunderbolt/eeprom.c`: fix absent; `d6764992f17b2` is a
  different, already-applied DROM bounds fix with `Cc: stable`
- [Phase 3] `4796efdd16a80` message confirms USB4 DROM CRC mismatch
  warns and continues parsing
- [Phase 4] Lore/patchew: v3 1/2 is this change; maintainer applied it,
  dropped `Fixes:`, kept it after hardware testing, and reverted only
  patch 2; listed in the 7.4-rc1 USB/Thunderbolt pull
- [Phase 4] `b4 dig` not run: the commit object is not in this checkout.
  lore.kernel.org fetch returned 403; thread content came from the
  search index and patchew
- [Phase 5] Call chain: `tb_scan_port` / domain init → `tb_switch_add` →
  `tb_drom_read` → `tb_drom_parse_entries`; names shown from `switch.c`
  `vendor_name_show` / `device_name_show`
- [Phase 5] `__DEVICE_ATTR_RO` is mode `0444`
- [Phase 6] `git describe HEAD` = `v7.3.6`; Makefile `7.3.6`; buggy
  lines present; patch context matches
- [Phase 7] MAINTAINERS Thunderbolt driver: Mika Westerberg, Andreas
  Noever, Yehezkel Bernat, linux-usb
- [Phase 8] Failure mode: `strnlen` past the DROM allocation on router
  scan; HIGH
- UNVERIFIED: no field crash report; malformed DROM was not executed on
  this machine

**YES**

 drivers/thunderbolt/eeprom.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/thunderbolt/eeprom.c b/drivers/thunderbolt/eeprom.c
index 2a13fa6888ba1..2acfe83928b6d 100644
--- a/drivers/thunderbolt/eeprom.c
+++ b/drivers/thunderbolt/eeprom.c
@@ -324,7 +324,7 @@ int tb_drom_read_uid_only(struct tb_switch *sw, u64 *uid)
 }
 
 static int tb_drom_parse_entry_generic(struct tb_switch *sw,
-		struct tb_drom_entry_header *header)
+		const struct tb_drom_entry_header *header)
 {
 	const struct tb_drom_entry_generic *entry =
 		(const struct tb_drom_entry_generic *)header;
@@ -360,7 +360,7 @@ static int tb_drom_parse_entry_generic(struct tb_switch *sw,
 }
 
 static int tb_drom_parse_entry_port(struct tb_switch *sw,
-				    struct tb_drom_entry_header *header)
+				    const struct tb_drom_entry_header *header)
 {
 	struct tb_port *port;
 	int res;
@@ -386,11 +386,13 @@ static int tb_drom_parse_entry_port(struct tb_switch *sw,
 	type &= 0xffffff;
 
 	if (type == TB_TYPE_PORT) {
-		struct tb_drom_entry_port *entry = (void *) header;
+		const struct tb_drom_entry_port *entry =
+			(const struct tb_drom_entry_port *)header;
+
 		if (header->len != sizeof(*entry)) {
 			tb_sw_warn(sw,
 				"port entry has size %#x (expected %#zx)\n",
-				header->len, sizeof(struct tb_drom_entry_port));
+				header->len, sizeof(*entry));
 			return -EIO;
 		}
 		port->link_nr = entry->link_nr;
@@ -421,9 +423,16 @@ static int tb_drom_parse_entries(struct tb_switch *sw, size_t header_size)
 	int res;
 
 	while (pos < drom_size) {
-		struct tb_drom_entry_header *entry = (void *) (sw->drom + pos);
-		if (pos + 1 == drom_size || pos + entry->len > drom_size
-				|| !entry->len) {
+		const struct tb_drom_entry_header *entry;
+
+		if (drom_size - pos < sizeof(*entry)) {
+			tb_sw_warn(sw, "DROM buffer overrun\n");
+			return -EIO;
+		}
+
+		entry = (const struct tb_drom_entry_header *)(sw->drom + pos);
+		if (entry->len < sizeof(*entry) ||
+		    entry->len > drom_size - pos) {
 			tb_sw_warn(sw, "DROM buffer overrun\n");
 			return -EIO;
 		}
-- 
2.53.0

