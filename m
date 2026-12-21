Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874516;
	b=jE9QC+zzErO+oqIlYcABY+Zfeti1O1/NmLVxx5XGmQH1uPnmWntCWcuhVvznss2DWSDE
	 RxTHxJ72+sNZGXEu+LZLCVRG+JBdraUol0SBAZulZejSRNGDvbNzrVf82z/DapKb1hvAv
	 B5oiMwxotfRqhZZmKD5Bt7xNHb3Orj7OVmAAmnvXKvSn+i+LeEQ2UE5m71RnKlYLXCQOn
	 2KP4D13yarafZaXG4NASrpQVT1vO2Iw/QdPzmRgPMtNjtCafwf0P6vI+mEomu61ezPHBb
	 BagrAhPqqRWAwgu42i5BnBac5QoYvuSxJdmYV0zPs1tIVzM/CwLwQDYxTtzhCodJy7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874516;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=uOe30dFs8zsmuAidIZs1I2Ds30/QIh8OMm+A9i6t/eE=;
	b=J4rwnThVEA4PXnhycQ2gkUsTrwNaBwYjZyVjsqtx5a06wGB+7A+DNVQb+doAj83EAxzG
	 nu1NmVSp3/q7/fnASGIjGtqIsDY1iEaI1yVOCcj3e6RLIoB/Eg35+fXAYaDrYE6uboQjm
	 N2EfPs+hM36wCsrTJF3JsI6cgu5ckUc2mrE9lMrD6/hRAN9DKIeb/ygz0E1a8ai5Os+Mc
	 IjttndThnIwPISdGEMIuqC76psTlzJ+OUlixW891k0HEvG6kNpk1BZcrtOoZiUPzHsMGj
	 MsjpA5AGrqXfVDmQnyh0Zzg+VdliSjUnNk/PZ5U2cWLq8pqJe/AEn07Jp7tgEbAVEbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xv3uyuhq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0DC607F3BC;
	Mon, 21 Dec 2026 17:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xv3uyuhq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D24891F000D9;
	Mon, 21 Dec 2026 17:35:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874516;
	bh=uOe30dFs8zsmuAidIZs1I2Ds30/QIh8OMm+A9i6t/eE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xv3uyuhqIvpfxe6+LvhZ0ZB4EhoGK5Tqo3fM7HfySHiuN5OpZVlVfDhaFZJCXaBjU
	 WQETlaig2ajjas64h403hcRYtE8yzrYK1Q5xy2uRYh/y82XrrNSOH1/Bi4SMUN70c0
	 UINwcmTVDVie5oMu0obp2qF5TVDvtAW+SRIXyEfi94DXtQnx8mxNdhlsYXNId1sKs0
	 RcTM2lk/KRlYwD7KDuoakd7SIio+tdm5C4guhK8pQaBOGfZY9iy3Cqb6sbbQgw17+0
	 hXGRdiEiUcFoAyD/8hsyijsUm5wdh8CiyXc0B893DH3PnSjOCCh2vRDlvuWWZN90hN
	 J8Kn6MVB2s++g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Steffen Dirkwinkel <s.dirkwinkel@beckhoff.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	rafael@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	jirislaby@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] serial: 8250_dw: Add device HID for AMDI0021 AMD UART controller
Date: Mon, 21 Dec 2026 12:00:27 -0500
Message-ID: <20261221171316.1184659-712-sashal@kernel.org>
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

From: Steffen Dirkwinkel <s.dirkwinkel@beckhoff.com>

[ Upstream commit 22a4e56a37c8b8badb325a55e72d626399070ffe ]

This ID is found on AMD V1202B.
Like the AMDI0022 [1] this one works with the same match and the existing driver.
Tested with a loopback cable.

[1] commit 3c35d2a960c0 ("serial: 8250_dw: Add device HID for new AMD UART controller")

Signed-off-by: Steffen Dirkwinkel <s.dirkwinkel@beckhoff.com>
Link: https://git.kernel.org/torvalds/c/3c35d2a960c0 [1]
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Acked-by: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Link: https://patch.msgid.link/20260813-b4-raven-ridge-uart-v1-1-fae442416ba1@beckhoff.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `22a4e56a37c8` to the checked-out Linux `v7.3.6` tree.** Both
local tables lack `AMDI0021`, and both already contain the descriptors
this UART needs. The author tested the port with a loopback cable on an
AMD V1202B. The two-line patch applies cleanly, and both patched objects
compiled with the relevant configuration enabled.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `serial: 8250_dw` · **Add** · Recognize the ACPI
hardware ID `AMDI0021` for an AMD UART supported by the existing driver.
|
| 1.2 Tags | `Signed-off-by` Steffen Dirkwinkel
`<s.dirkwinkel@beckhoff.com>` and Greg Kroah-Hartman
`<gregkh@linuxfoundation.org>`; `Reviewed-by` Andy Shevchenko
`<andriy.shevchenko@linux.intel.com>`; `Acked-by` Shyam Sundar S K
`<Shyam-sundar.S-k@amd.com>`. Both `Link` values are recorded here. The
commit has no `Fixes`, `Reported-by`, `Tested-by`, or stable `Cc`
trailer. [AMDI0022 precedent, marked
\[1\]](https://git.kernel.org/torvalds/c/3c35d2a960c0) · [Original
submission](https://patch.msgid.link/20260813-b4-raven-ridge-
uart-v1-1-fae442416ba1@beckhoff.com) |
| 1.3 Body | The author identified `AMDI0021` on a V1202B and reported a
successful cable loopback using the same match data as `AMDI0022`. The
message gives no kernel version, pre-patch error log, or crash report.
[Author’s report](https://lists.openwall.net/linux-
kernel/2026/08/13/1900) |
| 1.4 Hidden fix | The subject describes the change accurately. The
functional defect is a missing hardware match for a tested UART. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | `drivers/acpi/acpi_apd.c` **+1/−0** and
`drivers/tty/serial/8250/8250_dw.c` **+1/−0**. Two constant-table
entries change. No function changes. |
| 2.2 Before and after | In `acpi_apd_device_ids`, `AMDI0021` gains
`cz_uart_desc`, which supplies the 48 MHz clock and UART properties. In
`dw8250_acpi_match`, it gains `dw8250_dw_apb`, which allows the platform
driver to match this HID and retrieve its standard DesignWare UART data.
Both hunks affect normal device enumeration and probe. |
| 2.3 Mechanism | Each table performs a distinct job. Generic ACPI
enumeration can create a platform device, but that alone supplies
neither the AMD APD descriptor nor a DesignWare driver match for
`AMDI0021`. |
| 2.4 Quality | Both additions exactly mirror the adjacent AMD UART
entries. The change introduces no new clock value, register operation,
probe logic, or API. Regression exposure is limited to devices
presenting the newly matched ID. |

Local definitions: [AMD UART descriptor and
properties](/home/sasha/linux-cve/drivers/acpi/acpi_apd.c:127) · [ACPI
platform-device IDs](/home/sasha/linux-cve/drivers/acpi/acpi_apd.c:248)
· [DesignWare ACPI IDs](/home/sasha/linux-
cve/drivers/tty/serial/8250/8250_dw.c:908)

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | The adjacent APD entries blame to `78d5e9e299e3`, and the
serial entries to `cd16044d7c38`, both from 2022. The earlier
`3c35d2a960c0` added `AMDI0022` to both tables and was in mainline
v5.13. These dates establish the history of the precedent. A first
affected release for the omitted `AMDI0021` was not established. |
| 3.2 `Fixes` target | No `Fixes` trailer applies. I inspected the cited
`3c35d2a960c0` and verified it is an ancestor of local `HEAD`. It
enabled a sibling HID using the same two-table approach. |
| 3.3 File history | Recent changes include `4226911d7296` converting
fixed clock rates to `HZ_PER_MHZ` and `6d2d46274855` adding an unrelated
I²C clock entry. The UART candidate is standalone. |
| 3.4 Author | The author-filtered history through the candidate
returned only this commit in `drivers/acpi/` and
`drivers/tty/serial/8250/`. `MAINTAINERS` lists Ilpo Järvinen as
DesignWare 8250 maintainer and Andy Shevchenko as reviewer. |
| 3.5 Prerequisites | Both descriptors, the APD scan handler, and ACPI
match-data support already exist locally. No prerequisite backport was
identified. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched the exact patch ID.
`-a` found one revision, v1. Andy reviewed the code and suggested
formatting the precedent as a `Link` trailer, which the commit does.
Shyam checked AMD’s ACPI reservation table and acknowledged the ID. The
three-message thread contains no objection, requested code change, or
stable nomination. [Review
thread](https://patchew.org/linux/20260813-b4-raven-ridge-
uart-v1-1-fae442416ba1%40beckhoff.com/) |
| 4.2 Recipients | `b4 dig -w` confirmed that the submission included
Rafael J. Wysocki and Len Brown for ACPI, Ilpo Järvinen and Andy
Shevchenko for DesignWare, Greg Kroah-Hartman and Jiri Slaby for TTY,
AMD recipients, and the `linux-acpi`, `linux-serial`, and `linux-kernel`
lists. [Original headers](https://lists.openwall.net/linux-
kernel/2026/08/13/1900) |
| 4.3 Bug report | The hardware evidence is the author’s V1202B loopback
test. The ID-and-model archive search found the submission and its two
replies. A separate incident report and the number of affected users
remain unverified. |
| 4.4 Series | One patch comprises the change. The referenced `AMDI0022`
commit is the historical precedent. |
| 4.5 Stable discussion | The stable-list HID search returned no
matching messages through the archive client. Direct web access to the
lore search page failed. I found no stable-specific technical objection
or nomination. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Changed symbols | `acpi_apd_device_ids[]` and
`dw8250_acpi_match[]`. |
| 5.2 Consumers | `apd_handler.ids` supplies the first table to the ACPI
scanner. `dw8250_platform_driver.driver.acpi_match_table` supplies the
second to the platform bus. `MODULE_DEVICE_TABLE(acpi,
dw8250_acpi_match)` also exposes it for module matching. |
| 5.3 Callees | `acpi_apd_create_device()` invokes the descriptor’s
setup and passes its properties to `acpi_create_platform_device()`.
`dw8250_probe()` reads port properties and the clock, obtains match
data, and calls `serial8250_register_8250_port()`. |
| 5.4 Reachability | ACPI scan → `acpi_bus_attach()` → APD handler →
platform-device creation. Platform ACPI match → `dw8250_probe()` → 8250
port registration. The trigger is firmware enumeration. Userspace serial
I/O uses the resulting port. |
| 5.5 Sibling patterns | Both `AMDI0020` and `AMDI0022` use the same
pair of descriptors in this checkout. |

Call sites: [ACPI scan attachment](/home/sasha/linux-
cve/drivers/acpi/scan.c:2309) · [APD device creation](/home/sasha/linux-
cve/drivers/acpi/acpi_apd.c:209) · [Platform
matching](/home/sasha/linux-cve/drivers/base/platform.c:1436) · [UART
probe](/home/sasha/linux-cve/drivers/tty/serial/8250/8250_dw.c:624)

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local tree | `git describe HEAD` returned `v7.3.6`, commit
`1a0388846138`. The Makefile also reports `7.3.6`. Both affected files
exist, and neither table contains `AMDI0021`. |
| 6.2 Backport difficulty | **Clean apply.** Both local files are byte-
for-byte identical to their counterparts in the candidate’s parent. `git
apply --check --index` passed for both hunks. Both patched objects also
compiled in an isolated x86-64 build. |
| 6.3 Equivalent fix | The local tables and path-limited history search
for `AMDI0021` or `V1202B` found no equivalent fix. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. It touches ACPI
platform-device setup and the DesignWare 8250 serial driver, with its
effect gated by one hardware ID. |
| 7.2 Activity | Both subsystems are active. The latest 20 non-merge
commits in each local subsystem include November 2026 maintenance,
including 8250 build fixes and ACPI device-lifetime fixes. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems exposing this UART as `AMDI0021`, with AMD
ACPI platform-device support and the DesignWare 8250 driver enabled. The
V1202B is the verified hardware example. |
| 8.2 Trigger | Deterministic during ordinary enumeration when the
device relies on this HID. No unprivileged action or timing window is
required. |
| 8.3 Severity | **MEDIUM** functional impact. The affected UART lacks
automatic support through this HID. The source and report establish a
serial-port availability issue; neither documents a crash, corruption,
or security impact. |
| 8.4 Trade-off | **High benefit for the affected hardware, very low
regression risk.** The port gains a tested driver binding. Two exact-ID
entries reuse settings already used by both adjacent AMD UARTs. |

### Phase 9 — Stable decision

**9.1 Record:** The case for backporting rests on the local omission,
the physical loopback test, AMD’s ID check, subsystem review, and a
clean apply and compile. The benefit is hardware-specific. The original
failure log, first affected release, installed population, and
independent hardware retest remain unverified.

**9.2 Record:** The local stable rules explicitly admit device-ID
additions to existing drivers. [Local stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:15)

| Criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** — Matches both sibling
mappings; author tested physical loopback; both patched objects compile.
|
| Real user-facing problem | **PASS** — The local driver lacks the
direct HID match for the UART identified on the V1202B. |
| Important issue | **PASS under the device-ID provision** — Enables a
usable serial port on affected hardware. |
| Small and contained | **PASS** — Two insertions across two existing
tables. |
| No new feature or API | **PASS** — Reuses the existing driver and
descriptors. |
| Applies to this checkout | **PASS** — Exact parent blobs and
successful indexed apply check. |

**9.3 Record:** The applicable exception is a new ACPI device ID for an
existing driver.

**9.4 Record:** Backport the two entries together, without adjustment,
to this checkout.

### Verification

- **Phase 1:** A path-limited subject search located the upstream
  commit. `git show` verified its author, body, two links, and trailers.
- **Phase 2:** `git show --numstat` and the full diff verified one
  insertion per file. Reading both descriptors established the clock,
  properties, and serial match data.
- **Phase 3:** Targeted `git blame`, `git show`, release-tag ancestry
  checks, and path-limited file, author, and symbol-history searches
  established the sibling ID’s origin and the local prerequisites.
  `MAINTAINERS` verified the reviewer and maintainer roles.
- **Phase 4:** `b4 dig -c`, `-a`, `-w`, and `-m` verified the patch
  identity, revision, recipients, and all three messages. Direct lore
  web requests failed. Reading the downloaded thread and its public
  mirror recovered the discussion. An initial archive-client
  configuration error was resolved before running the report, series,
  and stable-list searches. The cited historical commit was verified
  from Git.
- **Phase 5:** Semcode was unavailable. Source searches and function-
  body reads traced both tables through ACPI matching, platform probing,
  and serial registration. They also verified the generic enumeration
  fallback and the two sibling mappings.
- **Phase 6:** `git describe`, the Makefile, blob comparison, indexed
  apply check, and local history verified the target and applicability.
  The checkout’s `.config` disables both relevant options. I enabled
  them in an isolated build. An initial temporary source copy exhausted
  available `/tmp` inodes; a smaller staging layout succeeded. Both
  output objects were x86-64 ELF files containing `AMDI0021`. The
  temporary files were removed and the two checkout files remained
  clean.
- **Phase 7:** Separate 20-commit path-limited histories verified
  activity in ACPI and 8250.
- **Phase 8:** Kconfig, exact-ID comparisons, probe code, and the
  author’s test support the population, trigger, and functional-impact
  assessment. I did not independently run the hardware loopback.
- **Phase 9:** I checked the local stable rules, confirmed the candidate
  is in mainline history, and applied the explicit device-ID provision
  to this tree.

**YES**

 drivers/acpi/acpi_apd.c           | 1 +
 drivers/tty/serial/8250/8250_dw.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/acpi/acpi_apd.c b/drivers/acpi/acpi_apd.c
index e7366fcb76eeb..9fc667d6776c8 100644
--- a/drivers/acpi/acpi_apd.c
+++ b/drivers/acpi/acpi_apd.c
@@ -256,6 +256,7 @@ static const struct acpi_device_id acpi_apd_device_ids[] = {
 	{ "AMDI0015", APD_ADDR(wt_i3c_desc) },
 	{ "AMDI0019", APD_ADDR(wt_i2c_desc) },
 	{ "AMDI0020", APD_ADDR(cz_uart_desc) },
+	{ "AMDI0021", APD_ADDR(cz_uart_desc) },
 	{ "AMDI0022", APD_ADDR(cz_uart_desc) },
 	{ "HYGO0010", APD_ADDR(wt_i2c_desc) },
 #endif
diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 51d026f20825a..4588e9cf0389d 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -910,6 +910,7 @@ static const struct acpi_device_id dw8250_acpi_match[] = {
 	{ "8086228A", (kernel_ulong_t)&dw8250_dw_apb },
 	{ "AMD0020", (kernel_ulong_t)&dw8250_dw_apb },
 	{ "AMDI0020", (kernel_ulong_t)&dw8250_dw_apb },
+	{ "AMDI0021", (kernel_ulong_t)&dw8250_dw_apb },
 	{ "AMDI0022", (kernel_ulong_t)&dw8250_dw_apb },
 	{ "APMC0D08", (kernel_ulong_t)&dw8250_apmc0d08 },
 	{ "BRCM2032", (kernel_ulong_t)&dw8250_dw_apb },
-- 
2.53.0

