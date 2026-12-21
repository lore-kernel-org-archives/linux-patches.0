Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873284;
	b=kkc0W2qrPo+UZWjfcpufgu/2eIHDNHSQtVU6FV3U1ACyu5IqGC/se6m3rhIZfkjgFeWO
	 LIXJpXqZOx9kKJ1QV7FSFjfegBmreNVKpRCkmhqle7nSc53ZNsrv2K3jyHvHRLZk/CiV6
	 AaWS9AQZLIsZfXwnaSRxDILM6u5kzTxp67DnIheEHKqXoNkXAz8bkJIG4J0ngmhJYOwuf
	 u/IPvHEdizvbFe1hG6kgnpvAZI7plPdip7M/TNFWLfLzUx+UPko/IUY63eL5mEqpby5gx
	 X1iZIUFZyPhXOMPphbTT6S4ZnT78Z+DnYmboVX5/fNhZKoNgwEvctG08lydZj2DOEUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873284;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=BF8qNayPED9iKxuNQKiRR0tquHwDy64J1ydwos3+rb4=;
	b=YVyui8keYHZ6UuYDqSZCabcvlbX3vgUHXoiT12gVTsvN198AIevNbX57sKZjeg11yOPi
	 Xjufu8aCnDJRAxR7OQO4aotAkBGR0UGw0cvRs/hE+HtErfHTnNO2SAH5eyt40s2Ys/30p
	 etkjfu0EHcmiGYEQ5hgVG3MCdt4odT5aNnQF23ouROoaCDYfVA1S176QINMawRYfvqKxJ
	 CGetuRlVCvEBGaDN/Rd7LgEv7ygTIX3erM7bIEjKWeyqrGh/bYHcxVAdaWVJ31fwf0oGP
	 RaioBAk/csJAGr6F5VbdEDMXJsbwCVOjEoBHuMxFYTQ/uFWxRbmLkCHRc3dlA84Trrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+n0+WJY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8516606F649;
	Mon, 21 Dec 2026 17:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+n0+WJY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 751BC1F000E4;
	Mon, 21 Dec 2026 17:14:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873284;
	bh=BF8qNayPED9iKxuNQKiRR0tquHwDy64J1ydwos3+rb4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N+n0+WJYVPtyfxMpIyvTxp2PDH3hIF8THugUnEVReypThroRW5INMKLVKinYdE45o
	 TaPASjW5EvyS3ruCG1cNrFxyd3O8AExC8TcR1JE8T17VztRIPLGP8FxEMy6x8Y72aI
	 JG45fB1CgTqUZ7Gfboh8n1FohbhUFf8oE4mUCGs+dUIK6MHSqMOj9AqU5rJ13MUMcJ
	 c1UDsCn3YVUAt9cyKAv9wHrYCIWY65e6WyCxG+ay54ZimBHxZecGqkN3/bBh1RyI44
	 oJ6E+tHwKSA5WJbI14og4IIju4JMe0WUKgkS5JJbMeUkAVvSMLQeZtKJCIkQkUEy6D
	 T1tDsKuyAEcFQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Randy Dunlap <rdunlap@infradead.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Sasha Levin <sashal@kernel.org>,
	michal.simek@xilinx.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] firmware: zynqmp: use literal blocks for commands
Date: Mon, 21 Dec 2026 11:49:22 -0500
Message-ID: <20261221171316.1184659-47-sashal@kernel.org>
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

From: Randy Dunlap <rdunlap@infradead.org>

[ Upstream commit 227c6bd8d3639f10375f557e611d56183e2e46b6 ]

Use literal blocks for 'cat' and 'echo' commands to separate them from
the surrounding text. Otherwise the lines run together, without any
clear break before or after the commands.

Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
Signed-off-by: Jonathan Corbet <corbet@lwn.net>
Message-ID: <20260914060615.1398531-1-rdunlap@infradead.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `227c6bd8d3639` to the checked-out **v7.3.6**
tree under the documentation-fix exception. I rendered the affected ABI
entries with this tree’s Sphinx extension. Before the patch, all 20
examples ran into prose. Afterward, all 26 command lines appeared
verbatim in 20 literal blocks, and all 10 expected results appeared in
separate paragraphs. The patch applies cleanly.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **`firmware: zynqmp` · `use`**. Mark the existing `cat` and
`echo` examples as literal blocks. |
| 1.2 | `Signed-off-by: Randy Dunlap <rdunlap@infradead.org>`, `Signed-
off-by: Jonathan Corbet <corbet@lwn.net>`, `Message-ID:
<20260914060615.1398531-1-rdunlap@infradead.org>`. These are all the
commit trailers. |
| 1.3 | The author describes a rendering defect. Command lines lack a
visible break from the instructions before them and the expected results
after them. The message names no affected version and reports no
firmware failure. |
| 1.4 | The stated intent accounts for the whole diff. It fixes
documentation output directly. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One ABI documentation file, **50 insertions and 20 deletions**.
The two affected entries are `feature_config_id` and
`feature_config_value`. No function changes. [Local ABI
file](/home/sasha/linux-cve/Documentation/ABI/stable/sysfs-driver-
firmware-zynqmp:117) |
| 2.2 | The first entry separates eight examples for selecting and
reading four configuration IDs. The second separates twelve examples for
setting and checking over-temperature and external-watchdog values. Each
instruction gains `::` and a blank line before its command. Each
readback gains a blank line before its expected result. |
| 2.3 | ReStructuredText paragraph parsing caused the defect. The local
HTML build placed commands inside ordinary paragraphs before the patch
and in `<pre>` blocks afterward. |
| 2.4 | The rendered command text and ordering match all 26 source
command lines after the fix. The change is confined to markup, so
regression exposure is limited to documentation rendering. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame attributes both example sections to Ronak Jain’s
`de8512339520a`, *firmware: zynqmp: Add documentation for runtime
feature config*. It first appeared in v5.18. Both entries also declare
`KernelVersion: 5.18`. |
| 3.2 | There is no `Fixes:` trailer to follow. Independently, ancestry
checks placed the introducing commit in v5.18 and local `HEAD`, and
outside v5.17. |
| 3.3 | File history shows no intervening change from `de8512339520a` to
local `HEAD`. The earlier `002a9c2f99c77` corrected ReST syntax
elsewhere in the file before these entries existed. |
| 3.4 | `MAINTAINERS` lists Randy Dunlap as a documentation reviewer and
Jonathan Corbet as documentation maintainer. Dunlap’s path-limited
history includes ABI rendering fixes such as `b056f21a38276` and
`72f4d6fca699a`. |
| 3.5 | The candidate references no prerequisite commit. Local `HEAD`
contains the exact preimage blob, and the local renderer supports the
markup. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` recovered the submission by author and subject after
its patch-ID query failed. `-a` found only v1. Corbet questioned whether
the unindented commands would render correctly, then confirmed that
Sphinx handled them. Dunlap confirmed he had tested and inspected the
output. The four-message thread contains no NAK or stable nomination.
[Original thread](https://lore.kernel.org/all/20260914060615.1398531-1-
rdunlap@infradead.org/T/) |
| 4.2 | `b4 dig -w` listed Michal Simek, Ronak Jain, Greg Kroah-Hartman,
Jonathan Corbet, Shuah Khan, and the `linux-kernel`, `linux-arm-kernel`,
and `linux-doc` lists. Corbet’s reply provides direct review evidence.
[Maintainer
reply](https://lore.kernel.org/all/87ik469wd4.fsf@trenco.lwn.net/) |
| 4.3 | The commit has no `Reported-by:` or bug-report link. The
author’s report and the local render establish the symptom. The number
of affected readers is unknown. |
| 4.4 | The archive identifies a standalone `[PATCH]`. No companion
patch appeared in the thread or revision results. |
| 4.5 | **Unverified:** separate stable-list discussion. Direct archive
searches returned HTTP 403, and the b4 search backend returned HTTP 404
for both subject and symptom queries. This uncertainty carries no weight
in the verdict. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | No function is added or modified. Both changes are inside ABI
`Description` fields. |
| 5.2 | Runtime callers are inapplicable. The consumer is the admin
guide’s `kernel-abi:: stable` directive. [Admin guide
source](/home/sasha/linux-cve/Documentation/admin-guide/abi-
stable.rst:15) |
| 5.3 | The directive obtains ReST from `AbiParser.doc()` and passes it
to Sphinx for parsing. The local render exercised that path. [Sphinx
extension](/home/sasha/linux-cve/Documentation/sphinx/kernel_abi.py) |
| 5.4 | Readers encounter the defect by viewing the generated ABI
documentation. The sysfs attributes and their show/store handlers exist
in the local firmware driver and are outside the diff. [Local
driver](/home/sasha/linux-cve/drivers/firmware/xilinx/zynqmp.c:2075) |
| 5.5 | Earlier entries in the same file already use literal blocks for
`ggs0`, `pggs0`, `shutdown_scope`, and `health_status` commands.
[Existing example](/home/sasha/linux-cve/Documentation/ABI/stable/sysfs-
driver-firmware-zynqmp:15) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **`v7.3.6`**, commit
`1a0388846138e`. Both affected entries are present, and the before-patch
render reproduced the defect. |
| 6.2 | **Clean apply.** Local `HEAD` and the candidate’s parent both
have blob `c3fec3c835af3` for this file. `git apply --check --verbose`
passed without adjustments. |
| 6.3 | File history, the matching preimage, and the local HTML output
establish that the checkout still has the original formatting. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 | **Peripheral scope:** platform-specific firmware ABI
documentation. The administrative interfaces described are specific to
ZynqMP. |
| 7.2 | Path-limited history shows ongoing work in
`Documentation/ABI/stable`, including formatting corrections. This
particular file has had no local history changes since the examples were
added in 2022. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected users are readers consulting the ZynqMP feature-
configuration examples. |
| 8.2 | The trigger is deterministic. Building and viewing the
documentation exposes the issue without hardware, privileges, or timing
conditions. |
| 8.3 | **Low severity.** Instructions, commands, and expected values
visually run together. The verified failure is readability. |
| 8.4 | **Modest benefit, very low risk.** The patch makes twenty
operational examples readable, preserves every command, applies
directly, and changes no executable file. |

### Phase 9 — Decision

| Step | Record: |
|---|---|
| 9.1 | **For:** reproduced reader-visible defect, verified correction,
maintainer and author inspection, exact preimage, standalone patch.
**Against:** low severity and a conventional diff exceeding the local
rules’ nominal 100-line limit with context. **Unresolved:** separate
stable-list discussion and readership count. |
| 9.2 | **1. Correct and tested — PASS.** Author, maintainer, and local
rendering checks agree. **2. Real user-visible bug — PASS.** The
generated HTML demonstrates it. **3. Serious failure — FAIL.** Severity
is low. **4. Small and contained — PASS on scope.** Two documentation
entries, 20 instructions. The separate literal 100-line-with-context
test **fails** at 134 hunk-body lines, including 64 unchanged lines.
**5. No new feature or API — PASS.** **6. Applies to this tree — PASS.**
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:10) |
| 9.3 | **Documentation-fix exception.** The rendered difference
provides a concrete reader benefit beyond source whitespace cleanup. |
| 9.4 | The documentation exception, verified output, and clean
application favor backporting to v7.3.6. The contextual line count is
the only mechanical qualification. |

### Verification

- **Phase 1:** Read the original git commit and compared its subject,
  body, and complete trailers with the supplied candidate.
- **Phase 2:** Inspected the commit stat, both blobs, both diff regions,
  and the contextual line count. `git diff --check` passed.
- **Phase 3:** Ran targeted blame, file and author logs, `git show` on
  the introducing commit, release-blob comparisons, and ancestry checks.
  Checked the documentation roles in `MAINTAINERS`.
- **Phase 4:** Ran `b4 dig` in default, revision, recipient, and mailbox
  modes. Read all four archived messages. Direct web access failed; the
  downloaded b4 mailbox supplied the thread. Separate stable-list
  searches remained unverified.
- **Phase 5:** Read the admin-guide directive, Sphinx extension, ABI
  parser, nearby examples, and driver attribute definitions. Built
  isolated before-and-after HTML pages with Sphinx 9.2.0 and the
  checkout’s extension.
- **Phase 6:** Verified the tag, Makefile version, `HEAD`, preimage
  identity, path history, and clean patch application. The tracked ABI
  file remained unchanged.
- **Phase 7:** Checked recent history for both the individual ABI file
  and its containing stable ABI directory.
- **Phase 8:** Compared generated HTML elements. Command-containing
  paragraphs fell from **20 to 0**, literal command blocks rose from **0
  to 20**, and standalone expected-result paragraphs rose from **0 to
  10**. All **26** rendered command lines matched the source in order.
- **Phase 9:** Checked the local stable rules against the diff and
  render results. The initial sandbox launch failed because `/tmp` had
  exhausted its inodes. The local verification completed through
  approved commands, and every command finished before this verdict.

**YES**

 .../ABI/stable/sysfs-driver-firmware-zynqmp   | 70 +++++++++++++------
 1 file changed, 50 insertions(+), 20 deletions(-)

diff --git a/Documentation/ABI/stable/sysfs-driver-firmware-zynqmp b/Documentation/ABI/stable/sysfs-driver-firmware-zynqmp
index c3fec3c835af3..214e9ed4564e5 100644
--- a/Documentation/ABI/stable/sysfs-driver-firmware-zynqmp
+++ b/Documentation/ABI/stable/sysfs-driver-firmware-zynqmp
@@ -141,32 +141,44 @@ Description:
 
 		Usage:
 
-		Select over temperature config ID to enable/disable feature
+		Select over temperature config ID to enable/disable feature::
+
 		# echo 1 > /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_id
 
-		Check over temperature config ID is selected or not
+		Check over temperature config ID is selected or not::
+
 		# cat /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_id
+
 		The expected result is 1.
 
-		Select over temperature config ID to configure OT limit
+		Select over temperature config ID to configure OT limit::
+
 		# echo 2 > /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_id
 
-		Check over temperature config ID is selected or not
+		Check over temperature config ID is selected or not::
+
 		# cat /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_id
+
 		The expected result is 2.
 
-		Select external watchdog config ID to enable/disable feature
+		Select external watchdog config ID to enable/disable feature::
+
 		# echo 3 > /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_id
 
-		Check external watchdog config ID is selected or not
+		Check external watchdog config ID is selected or not::
+
 		# cat /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_id
+
 		The expected result is 3.
 
-		Select external watchdog config ID to configure time interval
+		Select external watchdog config ID to configure time interval::
+
 		# echo 4 > /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_id
 
-		Check external watchdog config ID is selected or not
+		Check external watchdog config ID is selected or not::
+
 		# cat /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_id
+
 		The expected result is 4.
 
 Users:		Xilinx
@@ -205,52 +217,70 @@ Description:
 
 		Usage:
 
-		Enable over temperature feature
+		Enable over temperature feature::
+
 		# echo 1 > /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_id
 		# echo 1 > /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_value
 
-		Check whether the over temperature feature is enabled or not
+		Check whether the over temperature feature is enabled or not::
+
 		# cat /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_value
+
 		The expected result is 1.
 
-		Disable over temperature feature
+		Disable over temperature feature::
+
 		# echo 1 > /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_id
 		# echo 0 > /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_value
 
-		Check whether the over temperature feature is disabled or not
+		Check whether the over temperature feature is disabled or not::
+
 		# cat /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_value
+
 		The expected result is 0.
 
-		Configure over temperature limit to 50 Degree Celsius
+		Configure over temperature limit to 50 Degree Celsius::
+
 		# echo 2 > /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_id
 		# echo 50 > /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_value
 
-		Check whether the over temperature limit is configured or not
+		Check whether the over temperature limit is configured or not::
+
 		# cat /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_value
+
 		The expected result is 50.
 
-		Enable external watchdog feature
+		Enable external watchdog feature::
+
 		# echo 3 > /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_id
 		# echo 1 > /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_value
 
-		Check whether the external watchdog feature is enabled or not
+		Check whether the external watchdog feature is enabled or not::
+
 		# cat /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_value
+
 		The expected result is 1.
 
-		Disable external watchdog feature
+		Disable external watchdog feature::
+
 		# echo 3 > /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_id
 		# echo 0 > /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_value
 
-		Check whether the external watchdog feature is disabled or not
+		Check whether the external watchdog feature is disabled or not::
+
 		# cat /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_value
+
 		The expected result is 0.
 
-		Configure external watchdog timer interval to 500ms
+		Configure external watchdog timer interval to 500ms::
+
 		# echo 4 > /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_id
 		# echo 500 > /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_value
 
-		Check whether the external watchdog timer interval is configured or not
+		Check whether the external watchdog timer interval is configured or not::
+
 		# cat /sys/devices/platform/firmware\:zynqmp-firmware/feature_config_value
+
 		The expected result is 500.
 
 Users:		Xilinx
-- 
2.53.0

