Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874616;
	b=AgWtRJZ1rSRpifb0K7/kkh15uVnstd7ZC8h1Km6scTC7hXPY027YYHjxbCiziorzRHZK
	 02iYK651e2J6HKjZ75W5DRlrBNGdxCkcgQ6xRFIRBwQcO82GmOhM+B3Zb4jaub6rC5dPC
	 GALNhNJiLSs2VhmK45Aj+NmNN0Bkr31y22fGBMV/TrT/yrXeZtHpEMSB0o+R+JSvt8Rf5
	 A0SI6SePi5ztn6zExRFb61iYRWK5JKtVOTw4B9dxYW7n/onKN8ycozkZpEXAiMCCYB003
	 A7tADxHUB+00SsuAQBUv5aY79iyCdxzWf8ttNrARN785a+LOD7eYh5dF4NEhWxbQdiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874616;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=DzOJjeo9nJvoRGlwBFYRPatG7TQ2OnfLJlM0B1UFej8=;
	b=seRmK4XB5P9eZ2jMBsDGLAF/atUYjxU+k1KH9ac12vjKn8HGgfZrAz1Ykjp1jzGMi/Iy
	 5XYy9cLTRz7AWxZb3Fe27tI+RIvRtKKVOf60wvQtpKyrgHUF94nm7/KVxr/R3KU7SF6r0
	 omWMQRsS72LwjkkKeIVSdB6+6WrlwU0tg6VoWnI/sMoyexpOZKgwivn5lstfpMWan3CQl
	 vUeNLAzqvvCSbzFFDADPanLhip3L609TgYh+/p5V4hSckRnjoaIowriYPAogbGRVEkQwz
	 CvxgJFEBPuK7aLp6ApbBOI3QcV5cNoA781+NMJxyhRB3Shp3WHJpBcVk814zFzYKH/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Elcs+x+D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C2D6132175;
	Mon, 21 Dec 2026 17:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Elcs+x+D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A7351F000E4;
	Mon, 21 Dec 2026 17:36:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874616;
	bh=DzOJjeo9nJvoRGlwBFYRPatG7TQ2OnfLJlM0B1UFej8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Elcs+x+DtGaIjRmSQfOwuBoShSgMHY7MzYvzEuYH7O/KKOw21aVnYmmg5bVaepwK0
	 G/FcS1YvBL+n4lseHkQ9vUQaC7eQpd4ozz7yhHrjT+CBH2I11lXT/aKD8CeHM/Xanv
	 6aBvsNbsD1h0Y62bpKTyjbHZUrI31YFPgOlAuhXOo0N++28jYnXje9R2Zn+nQQ2hBb
	 MSJr/1addJRkUt7m+JEFYOQ7LoBSopFt+mXB9D54odgX2itAbHOJPc+bRJeIfDgqGq
	 PWjPIPKjUbrM8iKR0kidJFdRE0jRvlJhjLYxBQGHrNf17sC3nnulmYvQA/iemE2p3w
	 a5nQCqNvCuq7A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Antoniu Miclaus <antoniu.miclaus@analog.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	lars@metafoo.de,
	Michael.Hennerich@analog.com,
	jic23@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] iio: adc: ad4080: add support for AD4885
Date: Mon, 21 Dec 2026 12:01:21 -0500
Message-ID: <20261221171316.1184659-766-sashal@kernel.org>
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

From: Antoniu Miclaus <antoniu.miclaus@analog.com>

[ Upstream commit cbd8da898f426d5c8065a75dce4a538df7e039ba ]

Add support for the AD4885, a dual-channel, 16-bit, 10 MSPS SAR ADC.

The AD4885 is the dual-channel variant of the AD4085, sharing the same
register map and SPI interface as the rest of the AD4080 family. Like
the AD4884, it uses two independent ADC channels, each with its own SPI
configuration interface, but it runs at a lower maximum throughput and
therefore uses the same maximum LVDS conversion clock count as the
AD4085.

Signed-off-by: Antoniu Miclaus <antoniu.miclaus@analog.com>
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `cbd8da898f426` to the checked-out **Linux v7.3.6** tree. Its
AD4080 driver already supports the two-channel layout and clock setting
the AD4885 needs. The patch adds 18 lines of device-identification data,
applies cleanly, and passes a driver-object build and compiled match-
table checks. It qualifies under the stable rules’ explicit device-ID
exception. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `iio: adc: ad4080`. Action `add`. The stated
  intent is to let the existing driver recognize the AD4885.
- **1.2 Record:** The only trailers are `Signed-off-by: Antoniu Miclaus
  <antoniu.miclaus@analog.com>` and `Signed-off-by: Jonathan Cameron
  <jonathan.cameron@oss.qualcomm.com>`. The commit carries no report,
  test, review, link, `Fixes:`, or stable trailer.
- **1.3 Record:** The author describes a dual-channel, 16-bit, 10 MSPS
  SAR ADC with the family register map and SPI interface. Its channel
  layout follows the AD4884 and its maximum LVDS conversion clock count
  follows the AD4085. The message identifies no crash, affected kernel
  version, or regression. [Original
  submission](https://lore.kernel.org/linux-
  iio/20260907101944.9748-3-antoniu.miclaus@analog.com/)
- **1.4 Record:** This is explicit hardware enablement. The diff
  contains no hidden error-handling, synchronization, or resource-
  lifetime fix.

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/iio/adc/ad4080.c`, with 18
  additions, zero deletions, and five hunks. No function body changes.
- **2.2 Record:** The five hunks add (1) product ID `0x005D`, (2) two
  signed 16-bit channels at indices 0 and 1, (3) a chip descriptor using
  the family scale table, two channels, and LVDS count `8`, (4) the SPI
  name `ad4885`, and (5) the OF compatible `adi,ad4885`. Both match
  entries point to the new descriptor.
- **2.3 Record:** The missing match entries are what prevent normal
  binding under the device’s own identity. The product-ID read happens
  later during channel setup. A mismatch there logs an informational
  message and does not abort probe. [SPI matching](/home/sasha/linux-
  cve/drivers/spi/spi.c:558) · [Product-ID check](/home/sasha/linux-
  cve/drivers/iio/adc/ad4080.c:693)
- **2.4 Record:** Regression risk is low. The new names are exact
  matches, existing entries retain their data, and the new values have
  local precedents. The compiled object confirmed that both names select
  the intended descriptor. Physical operation remains unverified.
  [AD4884 channels](/home/sasha/linux-cve/drivers/iio/adc/ad4080.c:550)
  · [AD4085 clock setting](/home/sasha/linux-
  cve/drivers/iio/adc/ad4080.c:605)

### Phase 3 — Git history

- **3.1 Record:** There is no bug-introducing line to blame. The base
  driver came from `6b31ba1811b68` in v6.17. The dual-channel
  infrastructure came from `370461ac8d51c` in v7.2. Blame identifies
  `7853cf5b65d2b` as the source of the AD4884 channel layout and
  `419a96f82474e` as the source of the AD4085 clock value. All are
  present in this checkout.
- **3.2 Record:** No `Fixes:` target was supplied. There is no
  identified regression to trace.
- **3.3 Record:** Local history includes AD4883 support
  (`fa20007026186`), backend data-size configuration (`d39afd249d1ef`),
  and a chip-identification fix (`dcffada9bf322`). Upstream submitted
  the candidate as patch 2/2 alongside binding update `969b6583582ed`.
- **3.4 Record:** Antoniu Miclaus is the listed AD4080 driver maintainer
  and authored the dual-channel support, AD4884 support, and backend
  data-size change. Jonathan Cameron is the listed IIO maintainer.
  [Driver ownership](/home/sasha/linux-cve/MAINTAINERS:1510) · [IIO
  ownership](/home/sasha/linux-cve/MAINTAINERS:12691)
- **3.5 Record:** All runtime prerequisites are present. The companion
  patch adds the compatible to the DT schema and its two-channel branch.
  It matters for validating board descriptions. The driver builds and
  its match tables work independently of the YAML change. [Local
  binding](/home/sasha/linux-
  cve/Documentation/devicetree/bindings/iio/adc/adi,ad4080.yaml:100)

### Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig` matched the exact patch ID and found one
  revision, v1. Cameron endorsed the driver patch on September 13,
  initially waited for DT feedback, and recorded applying it upstream on
  September 21. The retrieved thread contains no driver objection or
  stable nomination. [Review](https://lore.kernel.org/linux-
  iio/20260913232155.5b8d226f@jic23-hlaptop/) · [Follow-
  up](https://lore.kernel.org/linux-
  iio/20260921031321.45893860@jic23-hlaptop/)
- **4.2 Record:** `b4 dig -w` confirmed that Cameron, IIO reviewers
  David Lechner and Nuno Sá, DT maintainers, and the IIO, Device Tree,
  and kernel lists received the patch. Cameron’s reply provides direct
  evidence of review.
- **4.3 Record:** There is no linked bug report or named reporter. The
  six-message thread supplies neither a hardware-test result nor an
  affected-user count.
- **4.4 Record:** Patch 1/2 documents two chip selects and two IIO
  backends. An automated reviewer flagged that the schema constrains the
  number of `io-backends` entries when supplied, but does not require
  the property itself. The local schema confirms that observation. The
  driver checks each backend lookup and returns its error on failure.
  [Binding submission](https://lore.kernel.org/linux-
  iio/20260907101944.9748-2-antoniu.miclaus@analog.com/) · [Schema
  review](https://lore.kernel.org/linux-
  iio/20260907102827.02AA31F00A3A@smtp.kernel.org/) · [Backend
  lookup](/home/sasha/linux-cve/drivers/iio/adc/ad4080.c:843)
- **4.5 Record:** I found no stable-specific discussion. Direct archive
  requests returned HTTP 403/503, and indexed searches produced no
  matching discussion. The broader stable-list history remains
  unverified and carries no weight in the verdict.

### Phase 5 — Code semantics

- **5.1 Record:** No functions were added or modified. The affected
  consumers are the existing SPI match and AD4080 probe paths.
- **5.2 Record:** The SPI bus uses `spi_match_device()` and
  `spi_probe()`. The latter invokes the registered `ad4080_probe()`,
  which retrieves the firmware or SPI-ID match data. [SPI bus
  callbacks](/home/sasha/linux-cve/drivers/spi/spi.c:644) · [Driver
  registration](/home/sasha/linux-cve/drivers/iio/adc/ad4080.c:906)
- **5.3 Record:** With `num_channels = 2`, probe creates the ancillary
  SPI device and regmap, obtains both backends, and calls
  `ad4080_setup()`. Per-channel setup configures the backend data width
  and, when LVDS conversion is enabled, programs the descriptor’s clock
  count. [Probe](/home/sasha/linux-cve/drivers/iio/adc/ad4080.c:807) ·
  [Channel setup](/home/sasha/linux-cve/drivers/iio/adc/ad4080.c:713)
- **5.4 Record:** The normal path is hardware enumeration → SPI match →
  driver probe → per-channel setup → IIO device registration. Userspace
  gains access after successful registration. The relevant trigger is
  device enumeration or binding. [IIO registration](/home/sasha/linux-
  cve/drivers/iio/adc/ad4080.c:865)
- **5.5 Record:** Both local AD4883 and AD4884 descriptors use the same
  two 16-bit channel definitions. The AD4085 already uses clock count
  `8`, and the local AD408X backend explicitly handles 16-bit samples.
  [Sibling layouts](/home/sasha/linux-cve/drivers/iio/adc/ad4080.c:545)
  · [Backend format handling](/home/sasha/linux-cve/drivers/iio/adc/adi-
  axi-adc.c:443)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, commit
  `1a0388846138e`. The local driver has the required structures, macros,
  and probe path. Its SPI and OF tables omit AD4885. [Local match
  tables](/home/sasha/linux-cve/drivers/iio/adc/ad4080.c:872)
- **6.2 Record:** `git apply --check --verbose` passed for the driver
  patch with line offsets only. The companion schema patch also passed
  independently. I applied the driver patch to a temporary copy and
  built `ad4080.o` for x86-64 with `CONFIG_AD4080=m`, SPI, OF, and
  `W=1`. The build passed.
- **6.3 Record:** Scoped source and history searches found no equivalent
  AD4885 support. The local address-ascension fix changes how the chip
  ID is read. It does not provide an AD4885 match. The reviewed checkout
  files remained untouched.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** for this decision. The change is
  confined to one model in one Industrial I/O ADC driver. [Driver
  configuration](/home/sasha/linux-cve/drivers/iio/adc/Kconfig:93)
- **7.2 Record:** The scoped 20-commit ADC history shows active
  maintenance, including match-data validation and sampling fixes. The
  AD4080 file history separately establishes when its dual-channel
  support arrived.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is systems with an AD4885, the
  AD4080 driver enabled, and the board resources needed for its two
  channels.
- **8.2 Record:** The limitation occurs on normal enumeration under
  `ad4885` or `adi,ad4885`. It is deterministic and hardware-specific.
  The traced path supplies no unprivileged syscall trigger. The generic
  manual bind attribute has mode `0200`. [Manual
  binding](/home/sasha/linux-cve/drivers/base/bus.c:258)
- **8.3 Record:** **MEDIUM**, confined to hardware availability. An
  AD4885 identified by its own name cannot reach normal IIO registration
  through this driver. The evidence establishes no crash, corruption, or
  security impact.
- **8.4 Record:** Benefit is high for an affected board because the
  change enables normal binding. Regression risk is low because all five
  additions describe the new part, while probe and data handling use
  existing code. The remaining uncertainty is physical ADC operation.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the exact missing
  IDs, existing runtime support, maintainer review, clean application,
  successful build, and verified compiled descriptors. The limitations
  are the lack of an on-hardware result and the local schema’s omission
  of the compatible. Companion `969b6583582ed` addresses that omission
  and also applies cleanly.
- **9.2 Record:** The six requested checks are below. The local stable
  rules explicitly allow a device ID as an alternative to a bug fix.
  [Stable acceptance criteria](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Maintainer review, `W=1` object
build, and compiled match-data checks. Test coverage stops short of
hardware. |
| Fixes a real user bug | FAIL | The submission adds recognition for a
previously unsupported part. |
| Fixes a serious fault | FAIL | The demonstrated impact is loss of
device availability. |
| Small and contained | PASS | One driver, 18 added lines, zero function
changes. |
| No new feature or API beyond device support | PASS | The new ID
selects existing SPI, IIO, and backend operations. |
| Applies to this checkout | PASS | Clean application and successful
compilation against v7.3.6. |

- **9.3 Record:** The applicable exception is **a new device ID in an
  existing driver**. The channel and timing data are necessary to
  identify this variant correctly. An AD4884 alias would select clock
  count `2` where the AD4885 descriptor specifies `8`.
- **9.4 Record:** The device-ID exception resolves the ordinary bug-fix
  criteria. The candidate is technically suitable for this checkout. Its
  companion binding is appropriate alongside it for DT validation.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the subject in path-limited upstream history. `git show`
verified the SHA, author, committer, full body, and two trailers. |
| 2 | `git show --numstat --patch`, zero-context diff, and `git show
--check` verified all five additions, the 18/0 count, and clean
whitespace. |
| 3 | Targeted `git blame`, path- and author-limited `git log`, `git
show`, tag ancestry checks, and `MAINTAINERS` verified provenance,
release boundaries, related commits, and maintainer roles. |
| 4 | Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes and read all
six archived messages. Direct web fetches failed. The recovered mailbox
verified the series and review. Separate stable-list and web searches
were inconclusive. |
| 5 | Semcode was unavailable. `git grep` and source reads traced SPI
matching, probe dispatch, ancillary SPI setup, backend lookup, register
programming, and IIO registration. Sibling descriptor and backend reads
verified the channel and timing precedents. |
| 6 | `git describe`, Makefile version fields, ancestry, local searches,
and two apply checks verified the target and applicability. The
temporary build succeeded. `nm`, `objdump`, and assertions against the
compiled object verified both match pointers, product ID `0x005D`, two
channels, the shared scales, the AD4884 channel layout, and clock count
`8`. |
| 7 | Read the ADC Kconfig and Makefile, relevant `MAINTAINERS` entries,
and the last 20 path-limited ADC commits. |
| 8 | Checked both local match tables, SPI matching, probe
prerequisites, manual-bind permissions, and the registration path. These
establish the hardware-specific availability impact. |
| 9 | Compared the evidence with the checked-out stable rules and the
companion schema diff. **Unverified:** physical sampling and timing on
AD4885 hardware, affected installation count, and exhaustive stable-list
history. |

**YES**

 drivers/iio/adc/ad4080.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/iio/adc/ad4080.c b/drivers/iio/adc/ad4080.c
index 7b3b338886b47..dbdcd4f61c055 100644
--- a/drivers/iio/adc/ad4080.c
+++ b/drivers/iio/adc/ad4080.c
@@ -137,6 +137,7 @@
 #define AD4880_CHIP_ID						0x0059
 #define AD4883_CHIP_ID						0x005B
 #define AD4884_CHIP_ID						0x005C
+#define AD4885_CHIP_ID						0x005D
 
 #define AD4080_MAX_CHANNELS					2
 
@@ -552,6 +553,11 @@ static const struct iio_chan_spec ad4884_channels[] = {
 	AD4880_CHANNEL_DEFINE(16, 16, 1),
 };
 
+static const struct iio_chan_spec ad4885_channels[] = {
+	AD4880_CHANNEL_DEFINE(16, 16, 0),
+	AD4880_CHANNEL_DEFINE(16, 16, 1),
+};
+
 static const struct ad4080_chip_info ad4080_chip_info = {
 	.name = "ad4080",
 	.product_id = AD4080_CHIP_ID,
@@ -672,6 +678,16 @@ static const struct ad4080_chip_info ad4884_chip_info = {
 	.lvds_cnv_clk_cnt_max = 2,
 };
 
+static const struct ad4080_chip_info ad4885_chip_info = {
+	.name = "ad4885",
+	.product_id = AD4885_CHIP_ID,
+	.scale_table = ad4080_scale_table,
+	.num_scales = ARRAY_SIZE(ad4080_scale_table),
+	.num_channels = 2,
+	.channels = ad4885_channels,
+	.lvds_cnv_clk_cnt_max = 8,
+};
+
 static int ad4080_setup_channel(struct ad4080_state *st, unsigned int ch)
 {
 	struct device *dev = regmap_get_device(st->regmap[ch]);
@@ -882,6 +898,7 @@ static const struct spi_device_id ad4080_id[] = {
 	{ .name = "ad4880", .driver_data = (kernel_ulong_t)&ad4880_chip_info },
 	{ .name = "ad4883", .driver_data = (kernel_ulong_t)&ad4883_chip_info },
 	{ .name = "ad4884", .driver_data = (kernel_ulong_t)&ad4884_chip_info },
+	{ .name = "ad4885", .driver_data = (kernel_ulong_t)&ad4885_chip_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(spi, ad4080_id);
@@ -899,6 +916,7 @@ static const struct of_device_id ad4080_of_match[] = {
 	{ .compatible = "adi,ad4880", &ad4880_chip_info },
 	{ .compatible = "adi,ad4883", &ad4883_chip_info },
 	{ .compatible = "adi,ad4884", &ad4884_chip_info },
+	{ .compatible = "adi,ad4885", &ad4885_chip_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, ad4080_of_match);
-- 
2.53.0

