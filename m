Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873380;
	b=4DLu14J9vsKOqnMS1nSIGqQ/zC3PvnQCUjMgU+XoV7Z5DFrHULORo8sD45H6zmmIOe5L
	 Sx8lDVYJD5Qa8AVl67pCRhx3tZHh4W8ILM+FMYvHuWWtrXHbSSF52PYBRDoJFWBWwhVF/
	 G0O3ueKpNWGTmAK7UbRLqy58Uf/F68Q+62PUDP0YiGWoZSh6CDzSwm9OrQXQkLICNGQOf
	 pR5taDWfg6UXDX9Z8EzKfz1GZofOj7eZfMUfaMNYkNflzZPgDAhsKHjVhko1esdVHkjji
	 jlOaEenICU2Bhiw7mI1hoXUblBpX+BcKGv6OlNeFsw9yFb6VIJOHR4C6Famwov1rIJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873380;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=yl2vW6RVgQAM0D7/9HjS5MTGK+uaA1kF8TbBhn053ic=;
	b=qr6bmF0l29ffj9OGB4OJE7OZtuixLl3bEdcwLGPPmfjUyTuFSEzwBMaQ5yu0JsTxYRPV
	 pmLx+9sGu40ndbdflMAL7Bijaf0DvdrkStv+yfE7Bk0KDQsJURVdh9+M+Tb+BjgbBWWp6
	 bWHkDY2HeKcyDh2M0v+aXBe+PGeFDhUbewDhZekSrM19/SSla5uMjU5M9OMymN3QnN8BL
	 p3OjnVM3PUlxP+lC46Edwq/cLA1/J2cACB2qQlBHy3WEgWSJjoq6xz3f8uZBls5zah1YH
	 EEphHuwBLv2ksRntAknLvaf9UN9wbQ9Kpp8h8Vyaz8QtKgBek77zAjt9J+ngZiaQGbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+6WoRkz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC97606CBB1;
	Mon, 21 Dec 2026 17:16:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+6WoRkz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6650C1F000D9;
	Mon, 21 Dec 2026 17:16:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873380;
	bh=yl2vW6RVgQAM0D7/9HjS5MTGK+uaA1kF8TbBhn053ic=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K+6WoRkz79MNKFqYhRiI693fBVwfeZMq2mMt9Q7n+JSpA71+Km0lOYU+RVsBMiCBN
	 4QY5YG36UyNfXognnD1bcP4sQ0cRAp3TL4nbVUhHPCECrN9mIQJtoS1MA1iNKWmdzk
	 EaLO/PrPBn0CVphPnEzCUxmdzmtfeqoH4ok9dcrSzoW64UVsuppOwi1ShPwYEIMhHu
	 an6Qvboc0G9nOjM0w+OvWY5eb/kRkJVV+x5WFvNSovTREyOz5FGrfcSYctt4rrsT0S
	 WKuHTCW0e0sLPpPtsBxGLo4VlTB27aYOthdQtTyQSbnKRqnoKbt9pZzWB56lWmpHMB
	 O2C6XspwMHlog==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Vladislav Leonov <vlad@zlab.su>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	jic23@kernel.org,
	heiko@sntech.de,
	linux-iio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] iio: adc: rockchip_saradc: Add support for RV1106
Date: Mon, 21 Dec 2026 11:50:15 -0500
Message-ID: <20261221171316.1184659-100-sashal@kernel.org>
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

From: Vladislav Leonov <vlad@zlab.su>

[ Upstream commit 1c03ac89d78954799438935ccc3382e83ed9d34c ]

The Successive Approximation ADC (SARADC) in RV1106 uses the v2
controller and supports:
- 10-bit resolution
- Up to 1MS/s sampling rate
- 2 single-ended input channels

"dt-bindings: iio: adc: rockchip-saradc: Add RV1106 compatible"
documents "rockchip,rv1106-saradc" as falling back to
"rockchip,rk3588-saradc" (see Link below). The two IP blocks are not
equivalent, though: per the RV1106 TRM v0.3, chapter 20 (SAR-ADC),
RV1106 only has 2 channels at 10-bit resolution, versus 8 channels
at 12-bit on RK3588. Without a dedicated match entry, the driver
binds via the fallback compatible and uses the RK3588 channel table,
which reports 8 channels instead of 2, and an in_voltage_scale that
is off by exactly 4x (4096 vs 1024 full-scale).

Add a dedicated compatible/data pair for RV1106 with the correct
2-channel, 10-bit layout.

Tested on a custom RV1106-based board, with:

  &saradc {
	vref-supply = <&vcc_saradc>; /* 1.8V fixed regulator */
	status = "okay";
  };

Before this patch:
  # ls /sys/bus/iio/devices/iio:device0/in_voltage*_raw | wc -l
  8
  # cat /sys/bus/iio/devices/iio:device0/in_voltage_scale
  0.439453125

After this patch:
  # ls /sys/bus/iio/devices/iio:device0/in_voltage*_raw | wc -l
  2
  # cat /sys/bus/iio/devices/iio:device0/in_voltage_scale
  1.757812500

Link: https://lore.kernel.org/all/20260714131631.v2.1.0b846080833e4b836793c43fc26d1c6d817cf9b4@changeid/
Signed-off-by: Vladislav Leonov <vlad@zlab.su>
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The 7.3.6 tree already documents `rockchip,rv1106-saradc`, but the
SARADC driver still has no match entry for it. This patch supplies that
entry so RV1106 boards stop inheriting the RK3588 channel table.

## Phase 1: Commit message forensics

**Step 1.1.** Subject: `iio: adc: rockchip_saradc`. Action verb:
**Add**. Claimed intent: give the RV1106 SARADC its own compatible and
channel table.

**Step 1.2.** Tags present:
- `Link:` https://lore.kernel.org/all/20260714131631.v2.1.0b846080833e4b
  836793c43fc26d1c6d817cf9b4@changeid/ (Simon Glass’s binding patch, not
  a bug tracker)
- `Signed-off-by: Vladislav Leonov <vlad@zlab.su>` (author)
- `Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>`
  (IIO maintainer, applied the patch)
- No `Fixes:`, `Reported-by:`, `Tested-by:`, `Reviewed-by:`, `Acked-
  by:`, or `Cc: stable`. Absence of stable tags is expected for this
  review and is not treated as a negative signal.

**Step 1.3.** The binding that this tree already merged
(`bdba14f6122cb`) documents `rockchip,rv1106-saradc` as falling back to
`rockchip,rk3588-saradc`. The RV1106 TRM (v0.3, chapter 20) describes 2
single-ended channels at 10-bit, 1 MS/s. RK3588 in this driver is 8
channels at 12-bit. With only the fallback, sysfs shows 8
`in_voltage*_raw` files and `in_voltage_scale` of `0.439453125` (1.8 V /
4096). After the patch the same board shows 2 channels and `1.757812500`
(1.8 V / 1024). The author reproduced that on a custom RV1106 board with
a 1.8 V `vref-supply`.

**Step 1.4.** The subject says “Add support,” but the body is a
hardware-correctness fix: the existing fallback binds the wrong
`rockchip_saradc_data`. It is a device-ID addition to a driver that
already implements the v2 controller.

## Phase 2: Diff analysis

**Step 2.1.** One file, `drivers/iio/adc/rockchip_saradc.c`, about +16
lines. New symbols: `rockchip_rv1106_saradc_iio_channels[]`,
`rv1106_saradc_data`, and one `of_device_id` row. Scope: single-file
data-table addition.

**Step 2.2.** Before: a DT compatible list of `rockchip,rv1106-saradc`,
`rockchip,rk3588-saradc` matches `rk3588_saradc_data` (8×12-bit, v2
start/read, 1 MHz). A DT that lists only `rockchip,rv1106-saradc`
matches nothing, and `rockchip_saradc_probe()` returns `-ENODEV` from
`of_device_get_match_data()`. After: the rv1106 row is selected first
and publishes 2×10-bit channels, still using `rockchip_saradc_start_v2`
/ `rockchip_saradc_read_v2` at 1 MHz. Other compatibles are unchanged.

**Step 2.3.** Category: hardware ID / wrong platform data (logic
correctness). `rockchip_saradc_read_raw()` reports scale as
`IIO_VAL_FRACTIONAL_LOG2` with `*val2 = chan->scan_type.realbits`. For a
1.8 V reference, `uv_vref/1000 = 1800`, so 12-bit is `1800/4096 =
0.439453125` and 10-bit is `1800/1024 = 1.7578125`. Those are the
numbers in the commit message. No locks, refcounts, or allocations
change.

**Step 2.4.** The new table follows the existing per-SoC pattern
(`rk3528` is the closest: v2, 10-bit, 1 MHz, but 4 channels, so it
cannot be reused). Regression risk is limited to boards that declare
`rockchip,rv1106-saradc`. Every other match entry is untouched.

## Phase 3: Git history

**Step 3.1.** `rk3588_saradc_data` and its 8×12-bit table came from
`757953f8ec6916` (Simon Xue, 2023-06-04). `rockchip_saradc_start_v2` /
`read_v2` are the same commit. That code is in this tree. The wrong
binding of RV1106 onto that table came later, from the compatible
addition below.

**Step 3.2.** This commit has no `Fixes:` tag. The related binding fix
does: `da7c937e0abc8` fixes `bdba14f6122cb` (“dt-bindings: iio: adc:
rockchip-saradc: Add RV1106 compatible”). Both are ancestors of HEAD.
`bdba14f6122cb` (committed 2026-07-20) put `rockchip,rv1106-saradc` in
the RK3588 fallback enum. `da7c937e0abc8` (committed 2026-09-01, merged
in v7.3-rc6 via `iio-fixes-for-7.3a`) moved it to a standalone
compatible and says that matches “the dedicated match table entry added
by the driver patch.” That driver entry is not in this tree.

**Step 3.3.** Recent driver history is other SoC tables and unrelated
IIO cleanups (`rk3528` in `8a9aa0bbd615c`, `rk3562` in `1e30116da036b`).
None add RV1106. The patch is not labeled `X/Y`. The binding half is
already applied; this commit is the missing driver half and does not
need further prerequisites.

**Step 3.4.** Vladislav Leonov’s only commits reachable from HEAD are
the binding fix and `df82be40ae086` (schema enum regrouping). Jonathan
Cameron is the IIO maintainer and applied this patch. Heiko Stuebner
acked the original (incorrect) fallback binding.

**Step 3.5.** The patch uses `SARADC_CHANNEL()`,
`rockchip_saradc_start_v2`, `rockchip_saradc_read_v2`, and the existing
`of_device_id` array. All of those are in this file. It applies on its
own. `git merge-base --is-ancestor` confirms the driver change itself is
not an ancestor of HEAD.

## Phase 4: Mailing list

**Step 4.1.** `b4` retrieved the thread for
`20260714131631.v2.1.0b846080833e4b836793c43fc26d1c6d817cf9b4@changeid`
(8 messages). Simon Glass’s v2 binding claimed RV1106 is compatible with
RK3588. Krzysztof Kozlowski acked it, Heiko Stuebner reviewed it, and
Jonathan Cameron applied it on 2026-07-20. On 2026-08-10 Vladislav
replied on that thread with this driver patch
(`20260810090826.146758-1-vlad@zlab.su`). Jonathan’s 2026-08-15 reply:
the DT binding should not claim the fallback, and “looks good to me.” No
NAK. No newer revision of the driver diff; the committed text matches
that submission. Jonathan later asked for the binding change and the
driver change to be resent as one series. The binding fix went out as
`20260816113636.33635-1-vlad@zlab.su` and is what landed as
`da7c937e0abc8`.

**Step 4.2.** Original binding recipients included Jonathan Cameron,
Heiko Stuebner, the Rockchip, IIO, and devicetree lists, Krzysztof
Kozlowski, Rob Herring, and Conor Dooley. The driver patch was reviewed
by the IIO maintainer. The binding fix was reviewed by Joshua Crofts;
the committed binding also carries `Acked-by: Conor Dooley` and
`Suggested-by: Jonathan Cameron`.

**Step 4.3.** No syzbot, bugzilla, or multi-reporter thread. The bug
report is the author’s before/after sysfs capture on one RV1106 board,
and it matches the scale formula in `rockchip_saradc_read_raw()`.

**Step 4.4.** Two related patches: this driver change, and the binding
fix already in 7.3.6. No third patch is required for the driver change
to work. `of_match_device()` selects the first DT compatible that
appears in `rockchip_saradc_match[]`, so a node that still lists the
RK3588 fallback binds to the new 2×10-bit table once this entry exists.

**Step 4.5.** A direct stable-list search returned HTTP 403. In the
retrieved development thread nobody asked for `Cc: stable` and nobody
objected to the driver change. The binding fix, which has an explicit
`Fixes:` tag, was merged to v7.3-rc6 inside `iio-fixes-for-7.3a`. That
pull does not touch `rockchip_saradc.c`. The runtime fix is what is
missing from this tree.

## Phase 5: Code semantics

**Step 5.1.** No new functions. New data is consumed by existing
`rockchip_saradc_probe()` and `rockchip_saradc_read_raw()`.

**Step 5.2.** `rockchip_saradc_probe` is the platform `probe` and runs
when `of_match_table` hits. `read_raw` is registered as
`rockchip_saradc_iio_info.read_raw`, so it serves sysfs
`in_voltage*_raw` / `in_voltage_scale` and in-kernel IIO consumers
(`#io-channel-cells = <1>`). Not an interrupt handler and not a core hot
path. `CONFIG_ROCKCHIP_SARADC` is `m` in `arch/arm64/configs/defconfig`
and `arch/arm/configs/multi_v7_defconfig`, and depends on `ARCH_ROCKCHIP
|| COMPILE_TEST`.

**Step 5.3.** Probe calls `of_device_get_match_data()`, then programs
`indio_dev->channels` and `num_channels` from the matched table and sets
the converter clock to `clk_rate`. Scale uses `scan_type.realbits` from
that same table. v2 reads `SARADC2_DATA_BASE + channel * 4` (`0x120 +
ch*4`). Channel 7 is offset `0x13c`. RK3588 maps a 64 KiB window
(`rk3588-base.dtsi`), so that offset is inside an RK3588 mapping. There
is no RV1106 dts in this tree, so an out-of-window MMIO fault on a
smaller RV1106 `reg` is not established.

**Step 5.4.** Reachable when a board DT enables the SARADC node and the
module is loaded or built in. Userspace can read the resulting IIO sysfs
files. There is no in-tree RV1106 `.dts` / `.dtsi`; the users are out-
of-tree boards. The author did hit the path on real hardware.

**Step 5.5.** The same per-SoC table pattern is how RK3528, RK3562,
RK3568, and RK3588 are described. No second RV1106-shaped gap showed up
in this file. `rockchip,rk3576-saradc` remains a documented fallback to
RK3588 and has no private driver row; that is outside this patch.

## Phase 6: This tree

**Step 6.1.** HEAD is `v7.3.6` (`VERSION=7`, `PATCHLEVEL=3`,
`SUBLEVEL=6`, commit `1a0388846138e`, 2026-11-23). `v7.3` is 2026-10-18.
The driver file has the RK3588 table and no `rv1106` string. The binding
file lists `rockchip,rv1106-saradc` as its own enum entry (the rc6 fix).
From v7.3-rc1 through v7.3-rc5 the binding still had the RK3588
fallback. So both behaviors this patch corrects are relevant here:
fallback DTs still bind to 8×12-bit data, and standalone DTs that follow
the current binding do not bind at all.

**Step 6.2.** The insertion context (`rk3588_saradc_data` and the end of
`rockchip_saradc_match[]`) matches the patch hunks exactly. Expected
result: clean apply.

**Step 6.3.** `git log --grep=RV1106 --
drivers/iio/adc/rockchip_saradc.c` is empty. No earlier driver fix for
this compatible is present. The binding-only fix does not change which
`of_device_id` the driver selects.

## Phase 7: Subsystem

**Step 7.1.** IIO ADC driver under `drivers/iio/adc/`. Criticality:
peripheral, one vendor SARADC. Wrong readings matter on boards that use
those channels for voltage sensing (in-tree RK3588 boards already
consume SARADC channels).

**Step 7.2.** The file is actively extended (several SoC tables in 2025,
plus buffer and clock fixes). The v2 ops this patch reuses have been in
the tree since 2023.

## Phase 8: Impact and risk

**Step 8.1.** Affected users: RV1106 boards with this SARADC described
in DT, when `CONFIG_ROCKCHIP_SARADC` is built. Not a universal kernel
path. No in-tree board DTS turns the node on.

**Step 8.2.** Trigger is device probe plus any read of the IIO channel.
The author’s board did this at boot with the node `status = "okay"`. An
unprivileged process that can open the IIO sysfs files sees the wrong
scale and the extra channels. It is not a timing race.

**Step 8.3.** Failure mode is wrong voltage data: 4× low scale, and six
channels the hardware does not have. `SARADC_TIMEOUT` is 100 ms, so a
conversion that never completes returns `-ETIMEDOUT` rather than hanging
the system; that timeout-on-a-missing-channel outcome was not reproduced
here and is not the basis of the decision. The demonstrated failure is
the channel count and the scale. Severity: **HIGH** for those boards
(systematic measurement error), not a kernel oops.

**Step 8.4.** Benefit: RV1106 readings match the 2×10-bit converter, and
the compatible that v7.3.6 already documents actually probes. Risk: very
low. Sixteen lines of constant data, same callbacks the driver already
uses for other v2 parts, no change to other SoCs, no new userspace API,
no locking. The maintainer accepted the patch and the author tested it
on hardware.

## Phase 9: Synthesis

**For backporting**
- Real, hardware-tested bug in this tree: fallback match uses the RK3588
  8×12-bit table, so scale is off by 4× and six phantom channels are
  advertised.
- v7.3-rc6 already dropped that fallback in the binding and points at a
  driver match entry that was never merged here. Standalone
  `rockchip,rv1106-saradc` nodes currently fail probe with `-ENODEV`.
- Existing driver, new OF id plus the smallest table that makes that id
  correct. That is the device-ID exception, not a new driver.
- Obvious, contained, and the surrounding code matches, so it applies
  cleanly. v2 helpers it calls are already present.

**Against backporting**
- The subject is “Add support,” and there is no in-tree RV1106 board
  DTS. Only boards that carry this compatible are affected.
- The 7.3 fixes pull took the binding change and not this driver hunk.
  That is a routing fact, not evidence that the measurements are correct
  today.
- No crash, deadlock, or security impact was shown.

**Unresolved**
- The RV1106 TRM text was not checked independently. The sysfs numbers
  follow from `realbits` and were measured by the author; they were not
  re-run here.
- Stable-list search was blocked (HTTP 403). The development thread
  contains no stable nomination and no objection.

**Stable-rules checklist**
1. Obviously correct and tested: **PASS**. Same pattern as the other v2
   tables; maintainer applied it; author measured before/after on
   hardware; scale arithmetic matches `read_raw`.
2. Fixes a real bug that affects users: **PASS**. Wrong channel count
   and 4× scale on RV1106, and no probe at all for the compatible this
   tree’s binding now requires.
3. Important issue: **PASS**. Persistent wrong ADC data on that SoC, and
   a documented compatible that does not bind. Not a crash.
4. Small and contained: **PASS**. One file, about 16 added lines, no
   other SoC behavior changes.
5. No new features or APIs: **PASS**. New compatible and static channel
   data for hardware the binding already describes. No new syscall,
   attribute, or module parameter.
6. Applies to this tree: **PASS**. Context matches; v2 ops and the match
   table are present.

**Exception category:** OF device-ID addition to an existing driver,
required because the fallback id selects the wrong converter geometry.

This should be backported to the checked-out 7.3.6 tree. The binding
half of the fix is already in v7.3-rc6; without this driver entry,
RV1106 SARADC nodes either report RK3588’s 8×12-bit results or do not
bind.

Verification:
- [Phase 1] Parsed subject and tags from the given message. Tags: Link
  to the Glass binding msgid, SOB Leonov, SOB Jonathan Cameron. No
  Fixes/Reported-by/Cc stable.
- [Phase 1] Scale numbers checked against `rockchip_saradc_read_raw()`:
  1800/4096 = 0.439453125, 1800/1024 = 1.7578125.
- [Phase 2] Diff is +16 lines in `drivers/iio/adc/rockchip_saradc.c`:
  2×10-bit `SARADC_CHANNEL` table, `rv1106_saradc_data` using v2 ops at
  1 MHz, one `of_device_id`.
- [Phase 2] Current `rk3588` table is 8 channels at 12-bit (lines
  332–349). No existing 2×10-bit v2 table (`rk3528` is 4×10-bit).
- [Phase 3] `git blame`: RK3588 data from `757953f8ec6916`. Binding add
  `bdba14f6122cb` and binding fix `da7c937e0abc8` are ancestors of HEAD.
  Driver file has no rv1106 commit.
- [Phase 3] `git merge-base --is-ancestor da7c937e0abc8 v7.3-rc6` is
  true; it is not an ancestor of v7.3-rc5. Entered via merge
  `049094c887806` (`iio-fixes-for-7.3a`). That pull’s saradc paths are
  only the two binding commits.
- [Phase 3] `git log --author='Vladislav Leonov'` shows only the two
  binding commits. `git log --grep=RV1106 --
  drivers/iio/adc/rockchip_saradc.c` is empty.
- [Phase 4] `b4 mbox` on `20260714131631.v2.1.0b846080833e4b836793c43fc2
  6d1c6d817cf9b4@changeid`: 8-message thread; driver patch is the
  2026-08-10 reply; Jonathan wrote “looks good to me” and asked for a
  binding fix. No NAK.
- [Phase 4] `b4 mbox` on `20260816113636.33635-1-vlad@zlab.su`: binding-
  fix thread, Joshua Crofts reviewed it. Direct lore stable search
  returned HTTP 403.
- [Phase 5] `of_match_table = rockchip_saradc_match` and `probe =
  rockchip_saradc_probe`. Probe returns `-ENODEV` when match data is
  NULL (lines 474–476). `read_raw` uses `realbits` for scale (lines
  187–190).
- [Phase 5] `CONFIG_ROCKCHIP_SARADC` present in arm64 and multi_v7
  defconfigs as `=m`. No `rv1106` string under `arch/**/*.dts*`.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` = 7.3.6. Python check: patch context is
  present and `rv1106` is absent from the driver.
- [Phase 6] RK3588 `reg` size in `rk3588-base.dtsi` is `0x10000`.
  Channel-7 data offset `0x13c` sits inside that window. No RV1106 reg
  size is in-tree.
- [Phase 8] `SARADC_TIMEOUT` is `msecs_to_jiffies(100)` at line 38.
  Timeout-on-missing-channel behavior was not executed.
- UNVERIFIED: RV1106 TRM chapter 20 was not opened. Stable mailing-list
  archive search failed with HTTP 403. No claim that a missing channel
  oopses or times out is used in the verdict.

**YES**

 drivers/iio/adc/rockchip_saradc.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/iio/adc/rockchip_saradc.c b/drivers/iio/adc/rockchip_saradc.c
index 0f0bf2906af03..5c45fae118901 100644
--- a/drivers/iio/adc/rockchip_saradc.c
+++ b/drivers/iio/adc/rockchip_saradc.c
@@ -348,6 +348,19 @@ static const struct rockchip_saradc_data rk3588_saradc_data = {
 	.read = rockchip_saradc_read_v2,
 };
 
+static const struct iio_chan_spec rockchip_rv1106_saradc_iio_channels[] = {
+	SARADC_CHANNEL(0, "adc0", 10),
+	SARADC_CHANNEL(1, "adc1", 10),
+};
+
+static const struct rockchip_saradc_data rv1106_saradc_data = {
+	.channels = rockchip_rv1106_saradc_iio_channels,
+	.num_channels = ARRAY_SIZE(rockchip_rv1106_saradc_iio_channels),
+	.clk_rate = 1000000,
+	.start = rockchip_saradc_start_v2,
+	.read = rockchip_saradc_read_v2,
+};
+
 static const struct of_device_id rockchip_saradc_match[] = {
 	{
 		.compatible = "rockchip,saradc",
@@ -370,6 +383,9 @@ static const struct of_device_id rockchip_saradc_match[] = {
 	}, {
 		.compatible = "rockchip,rk3588-saradc",
 		.data = &rk3588_saradc_data,
+	}, {
+		.compatible = "rockchip,rv1106-saradc",
+		.data = &rv1106_saradc_data,
 	},
 	{ }
 };
-- 
2.53.0

