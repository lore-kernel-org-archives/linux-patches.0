Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873708;
	b=qOpiRe65y5sgPpe2jaOMKy4jxxh7j0vwrsC/2nVhijvuFmuz3sDXZgLvG2MfnPutExBN
	 UaITSOOtBu6WSgD5nWfg0digTNeNSpw99A6WU3rXFcsJ/4gKH46ppJbNsSA6AVQEsQ2ZV
	 XYNfd7CITH5FgsddLIn0LvDeQ5rx7QbfsgUlYCUUGbnxdaUhQ0McW/1x6hsZcdEsdBV7x
	 Tn64I0afCyMMZs3toBzCm3B9CLAAnMci64yNeuBT0nw+0UHSpQj1WbEn2OOk5wu3lCQx0
	 azlI3q3u/MDFHA5hchimFQE1Iu8IvP74uEHMZD6xHOeLz6W6bZ+0eBRjhEuynD2m4CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873708;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=noxK7hxhpd/9+hnencMuxD49KMfOwZjoir3PmbkJKQg=;
	b=JiilY9X4jDaTg/Q9a4xIGJ4vtUgw/z81XIjQVK/sRas6dcG8n5XXe/PN26okvmcQyZ6t
	 udq3FIxLWUpmeLD5uNtgllQtxaqgaKw+iE1a/q4IQ0Du5w2QosjK9VuDHvS9wo/Cms59m
	 uPZC7MkSXOQsz1Dz7F6gKy80mhrGpbAF+GVHgMrTKkGSY/h6Vzng9QuRt9Saip2CWLPTF
	 ObLXr00GcxMSyxZ0CY26g0xt9aD/Itwx0gwQgFrG+dgOY2onBVetDlaW0Zvc1C69QH08N
	 Zjb5PLgdfVK/iUC+5Nzc8GGYIn1IYiXJCqmvIf6rVeMO8Wp9UI/OlXWnnzFnZY7KwPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sp6fbSDC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDBC0607EA9F;
	Mon, 21 Dec 2026 17:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sp6fbSDC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE71B1F00ACA;
	Mon, 21 Dec 2026 17:21:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873707;
	bh=noxK7hxhpd/9+hnencMuxD49KMfOwZjoir3PmbkJKQg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Sp6fbSDC5MOybhGlcIHZkNj6cFobKt9PKylaeSxutGDC7bEoSXS4VnEhxQC5GcGu0
	 YoMwOFs9270PW1QFRhYyuEOgi4kq9w8Gx8oLgwk4RIy3cRyMmpmR8pbu802jvCJ6ut
	 zJQUcwfsp+haEitAz//26kHIinPFUI5EsrV3nm+lg27dQiSXk/EN/06+LquopG3kTg
	 cu5dKWs4IeEuAc66T2qngFy4TbP2MOgTpta0dnLQ2rGLDtu2EPqbnfgDYRpko1UFJ2
	 GZxBm66AQ1N5VHAtAmrAgJBy8RpAA7u1bjPg0NC4il2GMQP7Nna7+65zvvwKV0HeQt
	 zbVHHfVuc/N0w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sean Rhodes <sean@starlabs.systems>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	ulf.hansson@linaro.org,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] mmc: rtsx_usb_sdmmc: start card power-up at 3.3V
Date: Mon, 21 Dec 2026 11:53:12 -0500
Message-ID: <20261221171316.1184659-277-sashal@kernel.org>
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

From: Sean Rhodes <sean@starlabs.systems>

[ Upstream commit ddbf084a77740dcb8f46fcd3625d9310d47e197a ]

A UHS session can leave the SD pads and SD18 regulator configured for
1.8V. The power-off path disables card power and suspends the regulator,
but does not restore their voltage selection.

On the next power-up, this stale state remains until after the MMC core
requests its initial signal voltage. Restore the SD pads and SD18 regulator
to 3.3V before enabling card power, as the old rts5139 driver did.

Tested: StarLite ADL with an RTS5129 tray reader; repeated 1.8V UHS
        sessions, power cycles, and tray removal/reinsertion.
Tested: StarFighter MTL with an RTS5129 trayless reader; repeated 1.8V
        UHS sessions, power cycles, and card removal/reinsertion.
Tested: Both systems re-enumerated the card after every cycle.

Signed-off-by: Sean Rhodes <sean@starlabs.systems>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `ddbf084a7774` to the checked-out Linux v7.3.6 tree.** After
a 1.8 V UHS session, this driver can power the card up again while the
SD pads and SD18 regulator still select 1.8 V. The MMC core requests 3.3
V only after the driver has enabled card power. The author reported
probe timeouts from this sequence and successful re-enumeration after
every tested cycle on two RTS5129 systems. The five-line patch applies
cleanly, and the patched driver object compiled against this checkout.
[Local power sequence](/home/sasha/linux-
cve/drivers/mmc/host/rtsx_usb_sdmmc.c:972) · [MMC core
ordering](/home/sasha/linux-cve/drivers/mmc/core/core.c:1338) · [Timeout
report](https://lore.kernel.org/linux-
mmc/20260305194052.5120-3-sean@starlabs.systems/) · [Final hardware test
report](https://lore.kernel.org/linux-mmc/50fc5e8a29e3a5e9a64c64c5f775d7
58dce39b71.1787603965.git.sean@starlabs.systems/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `mmc: rtsx_usb_sdmmc`. Action verb `start`.
The intent is to establish 3.3 V before applying card power. |
| 1.2 Tags | `Signed-off-by: Sean Rhodes <sean@starlabs.systems>` and
`Signed-off-by: Ulf Hansson <ulfh@kernel.org>`. Three `Tested:` entries
in the body describe the StarLite ADL RTS5129 tray reader, the
StarFighter MTL RTS5129 trayless reader, and successful re-enumeration
after every tested cycle. The commit has no `Fixes:`, `Reported-by:`,
`Tested-by:`, `Reviewed-by:`, `Acked-by:`, `Link:`, or `Cc:` trailer. |
| 1.3 Body | The author identifies retained voltage selection across
power-off as the cause. The final message records repeated UHS sessions,
power cycles, and removal/reinsertion on both systems. It gives no
affected kernel version, numerical cycle count, or pre-fix failure rate.
|
| 1.4 Hidden fix | The subject describes the desired startup sequence.
The body and earlier submission establish its corrective purpose: an
actual probe can time out when the reader inherits 1.8 V. [Earlier
submission](https://lore.kernel.org/linux-
mmc/20260305194052.5120-3-sean@starlabs.systems/) |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/mmc/host/rtsx_usb_sdmmc.c`,
**+5/−0**. One hunk in `sd_power_on()` adds a comment and two masked
register writes. |
| 2.2 Before and after | The first command batch previously selected the
SD interface, set sharing mode, and enabled its clock. The patch
prepends writes to `SD_PAD_CTL` and `LDO_POWER_CFG`. The driver sends
that batch and checks the result before enabling pulls and issuing
`PARTIAL_POWER_ON`. [Power-up sequence](/home/sasha/linux-
cve/drivers/mmc/host/rtsx_usb_sdmmc.c:982) |
| 2.3 Mechanism | Hardware initialization ordering.
`sdmmc_switch_voltage()` sets both selectors to 1.8 V during UHS
operation. `sd_power_off()` disables the clock and outputs, cuts card
power, and suspends the regulator. Its writes leave the two voltage-
selection fields untouched. [Voltage switch](/home/sasha/linux-
cve/drivers/mmc/host/rtsx_usb_sdmmc.c:1220) · [Power-off
sequence](/home/sasha/linux-cve/drivers/mmc/host/rtsx_usb_sdmmc.c:1031)
|
| 2.4 Quality | The patch uses the exact register masks and values
already used by this driver for 3.3 V. The batch grows from three
commands to five, within its 254-command capacity. The overcurrent check
still precedes the writes, and a batch-transfer error still returns from
`sd_power_on()` before partial power is enabled. Regression risk is low.
[Command encoding and transfer](/home/sasha/linux-
cve/drivers/misc/cardreader/rtsx_usb.c:212) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | The power-on sequence, power-off writes, and voltage-
switch writes trace to `c7f6558d84afe`, Roger Tseng’s original Realtek
USB SD/MMC host driver. It entered mainline in the v3.16 merge window.
The MMC core in that release also invoked the power-up callback before
selecting the initial signal voltage. |
| 3.2 Fixes target | No `Fixes:` trailer to follow. Independently
verified that `c7f6558d84afe` is an ancestor of local `HEAD`. |
| 3.3 Related history | `9939ac6ca0f5d` added initial clocks,
`d2e6fb2c31a07` added overcurrent handling, and `7185b6d33b170`
addressed false card detection following an initialization timeout. The
last change suppresses a misleading card-present signal. It does not
program the voltage selectors. |
| 3.4 Author | Sean Rhodes also authored `7185b6d33b170` for this
driver. The checkout names Ulf Hansson, the candidate’s committer and
second signatory, as the MMC maintainer.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:18673) |
| 3.5 Prerequisites | No prerequisite identified. Every helper,
register, mask, and value is already in v7.3.6. The entire local driver
file is byte-identical to the candidate’s parent version. |

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` found the August 24 standalone
submission by exact patch ID. Earlier postings were March 5 v2 2/6,
March 12 v2 RESEND 2/6, and May 13 RFC 2/2. All four voltage patches
have the same patch ID. In March, Ulf asked about using the voltage-
switch callback and identified the core ordering constraint. In
September, he explicitly asked whether to tag the patch for stable. Sean
confirmed it was a fix. The final thread contains no NAK, and August was
the latest matching submission found. [March
review](https://lore.kernel.org/linux-
mmc/CAPDyKFq35KvzVSNJwY=JsjWKXFTt6dX4hSdMMF6QkWAW1TkSdA@mail.gmail.com/)
· [September maintainer reply](https://lore.kernel.org/linux-
mmc/CAPx+jO-TodBfjkJ6SV39LHWyTKDRj=P-Fq-VnfT=kin4VBKkvw@mail.gmail.com/)
· [Author’s reply](https://lore.kernel.org/linux-
mmc/CABtds-2y94frC+4T9nsDzO8oSBE7CjrW20=MrgiTGUoFqZFwaQ@mail.gmail.com/)
|
| 4.2 Recipients | `b4 dig -w` and the message headers identify Ulf
Hansson as the addressee, with Sean Rhodes, Greg Kroah-Hartman, `linux-
mmc`, and `linux-kernel` copied. Ulf replied. The commit records no
formal `Reviewed-by:`. |
| 4.3 Bug evidence | The March submission identifies spurious probe
timeouts after a prior 1.8 V session and names an RTS5129 with a Lexar 2
TB SDXC card. The final submission reports successful repeated re-
enumeration on the tray and trayless systems. Two tested systems are
documented. The number of affected users and the pre-fix failure
frequency are unknown. [March report](https://lore.kernel.org/linux-
mmc/20260305194052.5120-3-sean@starlabs.systems/) · [August
tests](https://lore.kernel.org/linux-mmc/50fc5e8a29e3a5e9a64c64c5f775d75
8dce39b71.1787603965.git.sean@starlabs.systems/) |
| 4.4 Series context | The March series also covered tray detection, UHS
capabilities and timing, and runtime PM. The May RFC paired voltage
setup with tray detection. The August submission isolated the same
voltage change and documented testing with a trayless reader as well.
The local code and clean-apply check establish that it stands alone.
[March series](https://lore.kernel.org/linux-
mmc/20260305194052.5120-1-sean@starlabs.systems/) · [May
RFC](https://lore.kernel.org/linux-
mmc/cover.1778672403.git.sean@starlabs.systems/) |
| 4.5 Stable discussion | Ulf’s question about stable tagging is
verified in the MMC thread. Separate stable-list searches returned HTTP
errors, so any additional nomination, objection, or rationale on that
list remains unverified. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Modified function | `sd_power_on()` is the sole modified function.
|
| 5.2 Callers | Its sole direct caller in this driver is
`sd_set_power_mode()` in the `MMC_POWER_UP` case. `sdmmc_set_ios()`
invokes it with `ucr->dev_mutex` held. The host registers
`sdmmc_set_ios` as its `.set_ios` callback. [Direct
caller](/home/sasha/linux-cve/drivers/mmc/host/rtsx_usb_sdmmc.c:1066) ·
[Locking](/home/sasha/linux-cve/drivers/mmc/host/rtsx_usb_sdmmc.c:1151)
· [Host callbacks](/home/sasha/linux-
cve/drivers/mmc/host/rtsx_usb_sdmmc.c:1300) |
| 5.3 Callees | `sd_power_on()` builds and sends the register batch,
enables the package-specific pulls, applies partial power, then proceeds
to full power and output enable. Both new writes use the existing batch
and its existing USB transfer. [Driver
implementation](/home/sasha/linux-
cve/drivers/mmc/host/rtsx_usb_sdmmc.c:972) |
| 5.4 Reachability | Card-detection work runs `mmc_rescan()` →
`mmc_rescan_try_freq()` → `mmc_power_up()` → `mmc_set_initial_state()` →
`.set_ios` → `sd_set_power_mode()` → `sd_power_on()`. Only after this
does `mmc_power_up()` call `mmc_set_initial_signal_voltage()`, which
tries 3.3 V first. Physical card reinsertion reaches this path through
normal detection without a privileged command.
[Rescan](/home/sasha/linux-cve/drivers/mmc/core/core.c:2099) · [Power-up
ordering](/home/sasha/linux-cve/drivers/mmc/core/core.c:1346) · [Initial
voltage selection](/home/sasha/linux-cve/drivers/mmc/core/core.c:1177) |
| 5.5 Similar patterns | The local driver’s 3.3 V callback provides an
exact match for both masked writes. Historical `rts5139` also selected
3.3 V during `sd_init_power()` before card power-on. Its SD18 regulator
write was conditional on `asic_code`, a detail that limits the
historical analogy. The current driver’s own callback uses both writes.
[Local 3.3 V implementation](/home/sasha/linux-
cve/drivers/mmc/host/rtsx_usb_sdmmc.c:1220) |

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 Local bug | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138e`. The Makefile confirms `7.3.6`. Local `sd_power_on()`
goes directly from command initialization to `CARD_SELECT`, leaving the
inherited voltage in place. [Version](/home/sasha/linux-cve/Makefile:2)
· [Affected code](/home/sasha/linux-
cve/drivers/mmc/host/rtsx_usb_sdmmc.c:982) |
| 6.2 Backport difficulty | **Clean apply.** Local `HEAD` and the
candidate parent both contain driver blob `bf37fab233cf0`. `git apply
--check --index --verbose` passed, and a temporary copy of the patched
driver compiled to an x86-64 object against the checkout’s v7.3.6 build
headers. No adjustments are needed. |
| 6.3 Equivalent fixes | Inspection of the local power sequence and
path-limited history found no equivalent early voltage reset. The
existing 3.3 V callback runs too late to set the voltage at initial
power application. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. It affects the
Realtek USB SD/MMC host driver. The shared MMC core establishes the call
order but requires no modification. |
| 7.2 Activity | The latest 20 local `drivers/mmc/` history entries
include active host-driver and core fixes. The Realtek driver has
received power-sequencing and detection work, while the affected
initialization lines still blame to the original driver. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of supported Realtek USB readers with
`CONFIG_MMC_REALTEK_USB` and its `MISC_RTSX_USB` dependency. RTS5129 is
the hardware directly covered by the final tests. The workspace’s
current `.config` disables MMC, so runtime evidence comes from the
author’s machines. [Driver configuration](/home/sasha/linux-
cve/drivers/mmc/host/Kconfig:990) |
| 8.2 Trigger | A card runs a 1.8 V UHS session and subsequently
undergoes another power-up while the reader retains the selectors. The
author exercised ordinary power cycles and physical removal/reinsertion.
No timing race or privileged software operation is required for that
sequence. Its frequency in the field is unknown. |
| 8.3 Severity | **MEDIUM.** An affected card can time out during
initialization and fail to enumerate on that attempt, preventing access
to the card. The evidence establishes a device-availability issue.
[Probe timeout report](https://lore.kernel.org/linux-
mmc/20260312121559.19197-3-sean@starlabs.systems/) |
| 8.4 Risk versus benefit | **High benefit for affected users, low
regression risk.** The patch restores the known starting voltage before
card power and preserves later UHS negotiation. The principal
uncertainty is hardware coverage: the driver-wide change applies beyond
the two RTS5129 systems in the final report. |

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting rests on the local register
ordering, the reported probe symptom, repeat testing on two reader
configurations, and an exact source match. The limits are the breadth of
hardware testing and the absence of a quantified pre-fix failure rate.
Neither is needed to establish the ordering error in v7.3.6.

**9.2 Record:** The six requested stable criteria all pass. [Local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:10)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Existing 3.3 V writes placed
before card power. The author tested two systems, and the patched object
compiled locally. |
| Fixes a real user-visible bug | PASS | Earlier posting identifies
probe timeouts, and the final posting records successful re-enumeration.
|
| Important issue | PASS | A failed probe prevents use of inserted
media. This qualifies as a hardware correctness fix under the local
rules. |
| Small and contained | PASS | Five added lines in one driver function.
|
| No new feature or API | PASS | The change only initializes two
existing hardware fields earlier. |
| Applies to the local tree | PASS | Identical preimage and successful
indexed apply check. |

**9.3 Record:** The applicable exception is a hardware-specific power-
sequencing fix for an existing driver.

**9.4 Record:** Take the standalone patch as written for v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject with path-limited Git history and read
the complete upstream commit. Its subject, body, test entries, and sign-
offs match the supplied candidate. |
| 2 | Inspected the Git diff, full power-on/off functions, voltage
callback, register definitions, and command encoder. Verified +5/−0,
both masks, batch capacity, the existing error check, and ordering
relative to `PARTIAL_POWER_ON`. |
| 3 | Ran line-limited `git blame`, inspected the original driver and
historical core, and checked ancestry against `HEAD` and release
boundaries. The introducing commit is absent from v3.15 and present by
v3.16-rc1. Reviewed the last 20 file commits, path-limited author and
function searches, related commit messages and diffs, and `MAINTAINERS`.
|
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the original messages
and replies from the downloaded mailboxes. Recomputed patch IDs for all
four voltage submissions, each matching `18b42a80e488`. Direct web
access failed, but `b4` retrieved the MMC threads. Stable-specific HTTP
and archive queries returned 403/404, leaving separate stable-list
correspondence unverified. |
| 5 | Used `git grep` and source inspection because semcode was
unavailable. Verified callback registration, mutex scope, delayed rescan
work, the UHS switch to 1.8 V, and the later initial-voltage callback.
Compared the current driver with historical `rts5139` source. |
| 6 | Checked `git describe HEAD`, the Makefile, driver blob IDs, and
the indexed dry-run apply. Built the patched translation unit in `/tmp`
and verified the resulting ELF object. This was a compile check. No
local hardware run or full kernel build was performed. |
| 7 | Read the MMC maintainer entry and the latest 20 path-limited MMC
history entries to assess ownership and activity. |
| 8 | Checked Kconfig, the host’s advertised UHS capabilities, USB
device matching, the local `.config`, and both hardware test reports.
Severity and risk are assessments of that evidence. Independent runtime
testing, pre-fix failure frequency, and behavior across every supported
reader remain unverified. |
| 9 | Compared the findings with the checked-out stable rules and
confirmed the candidate is in the inspected mainline history. The
recommendation rests on the technical fix and its applicability to
v7.3.6. |

**YES**

 drivers/mmc/host/rtsx_usb_sdmmc.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/mmc/host/rtsx_usb_sdmmc.c b/drivers/mmc/host/rtsx_usb_sdmmc.c
index 55fb83f29328f..b77c1ee8618ad 100644
--- a/drivers/mmc/host/rtsx_usb_sdmmc.c
+++ b/drivers/mmc/host/rtsx_usb_sdmmc.c
@@ -982,6 +982,11 @@ static int sd_power_on(struct rtsx_usb_sdmmc *host)
 	}
 	dev_dbg(sdmmc_dev(host), "%s\n", __func__);
 	rtsx_usb_init_cmd(ucr);
+	/* Start SD init at 3.3V, like the old rts5139 driver. */
+	rtsx_usb_add_cmd(ucr, WRITE_REG_CMD, SD_PAD_CTL,
+			 SD_IO_USING_1V8, SD_IO_USING_3V3);
+	rtsx_usb_add_cmd(ucr, WRITE_REG_CMD, LDO_POWER_CFG,
+			 TUNE_SD18_MASK, TUNE_SD18_3V3);
 	rtsx_usb_add_cmd(ucr, WRITE_REG_CMD, CARD_SELECT, 0x07, SD_MOD_SEL);
 	rtsx_usb_add_cmd(ucr, WRITE_REG_CMD, CARD_SHARE_MODE,
 			CARD_SHARE_MASK, CARD_SHARE_SD);
-- 
2.53.0

