Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875360;
	b=cUqfz+PnvojXDo3M5xPaF9jkXaHvDwiMNNJyx+++912Zkl5xbZF9hArd/je5sEVrS22c
	 K8Lmw26PWBA5SqirIIQFrYEzJLLXTdUnDdiTFWMXr7/Uy4HtOuVFFIOvqoccgoTWbaud2
	 jxAyle6NI6KXaMHVP8fZjYhdH4YDmRrBBqSabNxBmIYsO0fu5ubyS6CkkOwVB82hiGK76
	 subOo6jD6zYmXQ2S76dsgLGspplrvNKBz9lwdbYam48UFXeGLO6SwTrMvuQX7QL2OXaAQ
	 tIsXjPUZsRGRullEdODlg7WJC/EvZTSGwXCHfNy2Xvlt5V2xH1ACSxcCGwZGoAaNJRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875360;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=NQfoVwLSG9u24e8rTicx9wXljBOfyRiA6569al0KqxQ=;
	b=i5LY4Mddcp/v/HFtpbRhsTFO6QrgypW3XUwp3ATR2YNjCNdtm8duzM2BesnxNjLXApDp
	 E97qmGHCc8UPkiwfKDw9K3XH4SLEl/J1/Y4Y/sYxxvJlpsY1mbhOsLRxj6dkHBjW58Jyo
	 bI6UYxvPRyZDL2XGFbuLGqobMgflwPtQIygQKJXPgD658ezC599uKx6nFgQhaZQloNqqf
	 1bHF62Z4Xp2doA8vzemSUt/3wuOdIX/1M36VUZ0UP5ZUYXafLJXkESEmjr1KTs4ooQMvl
	 EFr4wTPBU7pphGk9hW+DUUQDbUApfA2MyH3tyLQifQwuIhAz1KYdUqBAhliA29c2HNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uh1iVfBF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D67E6075ADA;
	Mon, 21 Dec 2026 17:49:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uh1iVfBF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 704581F000DA;
	Mon, 21 Dec 2026 17:49:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875359;
	bh=NQfoVwLSG9u24e8rTicx9wXljBOfyRiA6569al0KqxQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Uh1iVfBFoMnUwjDhAeCJWGPiEaW7IBK0AYmtTbhOpLkGauqZwJBS/hj+xMQK/Jd2B
	 4ZxxHWgu5dt33FTKmApsXmPRngMlTK1xC5PLTTtHHrfOiiREkmDi/ufVjuqyzdORui
	 cEN/HXB+XFuQD4IHPWY5Nl1GqVcm50Xt2gJgzmrhS/oRpP2rHjiAI+h3G7xKUzjE5l
	 s/d7+o9a5206K4hNrdWiQCd4whXsj8WxNZtyGy60MoyNZ+eG25kvBXw+HF+5+Fvv1x
	 vMhQ5YYT49NpfwGmvyaHj5pLDiWsC0cWqY8OVs5K7aaZZhx5ydAj8BT1Z1tH4RF/el
	 kAOyi5JZytQMQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Heiko Schocher <hs@nabladev.com>,
	Xu Yilun <yilun.xu@intel.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	mdf@kernel.org,
	hao.wu@intel.com,
	michal.simek@xilinx.com,
	linux-fpga@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] fpga: xilinx-selectmap: control CSI_B and RDWR_B during configuration
Date: Mon, 21 Dec 2026 12:08:13 -0500
Message-ID: <20261221171316.1184659-1178-sashal@kernel.org>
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

From: Heiko Schocher <hs@nabladev.com>

[ Upstream commit 4e3ca7189455e17295fc7c4966c18379dea786a1 ]

The driver requests the optional CSI_B and RDWR_B GPIOs with
GPIOD_OUT_HIGH and never touches them again. That flag carries a
logical value, so both signals end up asserted from probe on, whatever
polarity the device tree states, and they stay asserted for the
lifetime of the device.

Neither signal belongs to the driver's lifetime. CSI_B (Chip Select)
selects the device on the SelectMAP port, RDWR_B (Read/Write) selects
the transfer direction, so both belong to the data transfer. A device
that is never deselected never lets go of the port, and a port pinned
to write mode cannot be read back.

Keep the two descriptors in the driver private data, request them
deasserted, and assert them only around the configuration data
transfer. RDWR_B is asserted first, UG470 describes in chapter
"SelectMAP ABORT" that changing it while the device is selected aborts
the configuration on the next CCLK.

Signed-off-by: Heiko Schocher <hs@nabladev.com>
Reviewed-by: Xu Yilun <yilun.xu@intel.com>
Link: https://lore.kernel.org/r/20260909112200.13256-1-hs@nabladev.com
Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport the GPIO sequencing fix to the checked-out v7.3.6 tree, with
a small adjustment to the GPIO writes.** The local driver leaves every
GPIO-selected FPGA selected from probe onward. The author encountered
this on a board with two FPGAs sharing one bus. Programming one
independently requires deselecting the other. The candidate fixes that
defect and applies cleanly. For stable, I would use
`gpiod_set_value_cansleep()` and propagate GPIO errors. In a test of the
submitted callback, a failed direction change still led to all three
data bytes being written and a success return. [Local
driver](/home/sasha/linux-cve/drivers/fpga/xilinx-selectmap.c:58) ·
[Author’s hardware report](https://lore.kernel.org/r/fb783b51-d5cb-c2ae-
9d26-11df39e40aa8@nabladev.com)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | `fpga: xilinx-selectmap`, verb **control**. Limit chip selection
and write direction to configuration transfers. |
| 1.2 | `Signed-off-by: Heiko Schocher <hs@nabladev.com>` · `Reviewed-
by: Xu Yilun <yilun.xu@intel.com>` · `Link:
https://lore.kernel.org/r/20260909112200.13256-1-hs@nabladev.com` ·
`Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>`. These are all the
trailers. |
| 1.3 | The message identifies a lifetime error. `GPIOD_OUT_HIGH`
requests logical assertion, and the driver never changes either line
afterward. The FPGA stays selected and its port stays in write mode. The
message gives no affected version, crash trace, or test result. |
| 1.4 | This is a functional fix despite the neutral subject. The
existing binding already describes both control pins. The change makes
them perform their documented roles. [SelectMAP
binding](/home/sasha/linux-
cve/Documentation/devicetree/bindings/fpga/xlnx,fpga-selectmap.yaml:52)
|

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, `drivers/fpga/xilinx-selectmap.c`, **30 additions and
9 deletions**. It changes the private structure,
`xilinx_selectmap_probe()`, and `xilinx_selectmap_write()`. |
| 2.2 | The private structure gains two descriptor pointers. Probe
stores each optional descriptor and requests it deasserted. The write
callback asserts `RDWR_B`, asserts `CSI_B`, writes the bytes, deasserts
`CSI_B`, then deasserts `RDWR_B`. Probe still propagates acquisition
errors. |
| 2.3 | This is a hardware-protocol correctness bug. On a shared clock
and data bus, permanently selected devices can both sample a write
intended for one. The new order also respects the 7-series ABORT rule
governing a direction change while selected. [Author’s explanation](http
s://lore.kernel.org/r/6a489d2b-b5d1-0455-793f-f4100fd3b3d1@nabladev.com)
· [AMD UG470, chapter 2](https://docs.amd.com/api/khub/documents/FOs3lXm
lcWxBhTIFxVKyGA/content) |
| 2.4 | The normal sequence is correct and narrowly scoped. Two details
matter on v7.3.6. `gpiod_set_value()` warns for a GPIO controller that
can sleep, and it returns errors that the candidate discards. A failed
direction assertion therefore does not stop the byte loop. [Local GPIO
implementation](/home/sasha/linux-cve/drivers/gpio/gpiolib.c:4037) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame attributes both probe requests and the byte-write loop to
Charles Perry’s `104712a0866f7`, the original driver. Ancestry checks
place its first mainline release at **v6.10**. It is an ancestor of this
checkout. |
| 3.2 | The candidate has no `Fixes:` trailer. Blame and inspection of
the introducing commit establish the origin independently. |
| 3.3 | The local file history contains the driver introduction and
`995832b2cebe6`, an include-file change. Neither changed the GPIO
behavior after introduction. |
| 3.4 | The author-filtered FPGA history found this candidate on the
upstream branch and no earlier match under Heiko Schocher’s name in the
local FPGA history. The local `MAINTAINERS` lists reviewer Xu Yilun as
an FPGA manager maintainer. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:10279) |
| 3.5 | No prerequisite commit was identified. The callbacks, descriptor
API, and private data already exist. The local driver blob exactly
matches the candidate’s parent. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched v5 by patch ID. `-a` found v5 under its final
subject. A broader author and subsystem search recovered **v1 through
v5** under both subjects. Review corrected raw versus logical GPIO use
and the explanation of polarity. Xu reviewed v5. The retrieved final
thread contains no objection or stable nomination. [v5 submission and ch
angelog](https://lore.kernel.org/r/20260909112200.13256-1-
hs@nabladev.com) · [Xu’s
review](https://lore.kernel.org/r/aq1270NA95AERKQp@yilunxu-
OptiPlex-7050) |
| 4.2 | `b4 dig -w` confirmed that the FPGA maintainers, GPIO reviewers,
Michal Simek, and the FPGA, GPIO, ARM, and kernel mailing lists were
included. Xu supplied the formal review. |
| 4.3 | The author reported testing earlier revisions on an **AM625
board with two Xilinx FPGAs on GPMC**. In later discussion he confirmed
that two FPGAs were how he encountered the defect. The tested revisions
differ from v5. I found no explicit hardware retest of v5 or independent
tester report. [v3 test report](https://lore.kernel.org/r/20260727052218
.4079979-1-hs@nabladev.com) · [Author’s follow-up](https://lore.kernel.o
rg/r/fb783b51-d5cb-c2ae-9d26-11df39e40aa8@nabladev.com) |
| 4.4 | This was one patch revised five times. Reviewers discussed
simultaneous programming by separate managers. Xu asked the author to
keep the fix focused on permanent assertion. The patch adds no shared-
port lock. [Maintainer’s scope
decision](https://lore.kernel.org/r/aqEAImnHDYWcOdc0@yilunxu-
OptiPlex-7050) |
| 4.5 | Direct lore HTML requests returned 403. Archive searches through
`b4` recovered 23 submission and review messages. None had a stable
recipient. Stable-list-specific queries returned no matches. I found no
stable-specific technical objection. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | The two modified functions are `xilinx_selectmap_probe()` and
`xilinx_selectmap_write()`. |
| 5.2 | The platform driver invokes probe. Probe installs the write
callback. `xilinx_core_write()` calls it for image data, and
`xilinx_core_write_complete()` calls it again for one-byte `0xff`
padding writes while checking DONE. The proposed sequencing covers both
paths. [Xilinx core](/home/sasha/linux-cve/drivers/fpga/xilinx-
core.c:117) |
| 5.3 | Probe allocates private state, maps the port, acquires the
optional GPIOs, and registers the FPGA manager. The write callback
brackets its existing `writeb()` loop with four logical GPIO operations.
Gpiolib treats an absent optional descriptor as a successful no-op.
[Descriptor validation](/home/sasha/linux-
cve/drivers/gpio/gpiolib.c:385) |
| 5.4 | A verified path is a device-tree FPGA-region overlay with
`firmware-name` → `fpga_region_program_fpga()` → `fpga_mgr_load()` →
Xilinx write callback. The manager supports a contiguous buffer or
successive scatterlist chunks. UG470 permits pausing by deselecting the
device. I did not establish a direct unprivileged userspace trigger.
[Region notifier](/home/sasha/linux-cve/drivers/fpga/of-fpga-
region.c:340) · [Manager write paths](/home/sasha/linux-
cve/drivers/fpga/fpga-mgr.c:361) · [AMD UG470](https://docs.amd.com/api/
khub/documents/FOs3lXmlcWxBhTIFxVKyGA/content) |
| 5.5 | The sibling Xilinx serial driver delegates transfers to SPI. The
Altera passive-serial FPGA driver uses `gpiod_set_value_cansleep()` for
its control GPIO. The local SelectMAP binding places no non-sleeping
restriction on the optional pins. [Altera driver](/home/sasha/linux-
cve/drivers/fpga/altera-ps-spi.c:114) · [SelectMAP
binding](/home/sasha/linux-
cve/Documentation/devicetree/bindings/fpga/xlnx,fpga-selectmap.yaml:52)
|

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6** at `1a0388846138`. The
Makefile agrees. Both permanent assertions are present in the checkout.
[Local probe](/home/sasha/linux-cve/drivers/fpga/xilinx-selectmap.c:58)
|
| 6.2 | The upstream diff passed `git apply --check`. The patched driver
object also compiled against this tree with the GPIO API enabled for
that translation unit. The checkout’s default `.config` disables FPGA
and GPIOLIB, so this was an object build. |
| 6.3 | The local write callback only emits bytes. File history and a
targeted search found no equivalent pin sequencing fix. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** under the requested classification. The runtime
change is confined to the Xilinx SelectMAP transport. The binding lists
Spartan-7, Artix-7, Kintex-7, and Virtex-7 compatibles. |
| 7.2 | The latest 20 local FPGA-subsystem commits show active
maintenance, including fixes in Altera and Stratix drivers. The
SelectMAP GPIO code itself traces unchanged to driver introduction. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is boards using
`CONFIG_FPGA_MGR_XILINX_SELECTMAP` with software-controlled selection or
direction. The demonstrated failure concerns a shared bus.
[Kconfig](/home/sasha/linux-cve/drivers/fpga/Kconfig:70) · [Board report
](https://lore.kernel.org/r/20260721114258.3324794-1-hs@nabladev.com) |
| 8.2 | Probe asserts the pins deterministically. Once both devices are
selected, an ordinary programming operation for one exposes the other to
the same bus cycles. This failure requires no concurrent programming or
timing race. |
| 8.3 | **HIGH for the affected board.** The operator loses the ability
to target one FPGA independently. The evidence establishes a device-
programming failure. It does not establish a kernel crash, persistent
damage, or a security impact. |
| 8.4 | **High benefit on affected boards, low implementation scope,
concrete GPIO-access risk.** In a host test of the exact v5 write
function, all 16 combinations of descriptor presence and polarity
produced the expected sequence and bytes. When the simulated direction
setter returned `-EIO`, the callback still issued three MMIO writes and
returned zero. That finding supports checking the setter results in the
backport. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 | **For:** a reported two-device failure, a verified local cause,
vendor-documented signal order, maintainer review, and a clean apply.
**Against taking the diff verbatim:** four unchecked GPIO operations and
a verified warning condition on sleeping controllers. **Unresolved:**
hardware testing of final v5, deployment count, and direct unprivileged
reachability. |
| 9.2 | **1. Correct and tested — FAIL for the verbatim diff.** Normal
sequencing passed the host test, but the injected GPIO failure produced
false success. **2. Real user bug — PASS.** The author encountered it on
hardware. **3. Important issue — PASS.** It prevents independent FPGA
programming. **4. Small and contained — PASS.** One driver, +30/−9. **5.
No new feature or API — PASS.** It corrects existing control pins and
adds no readback interface. **6. Local applicability — PASS.** Exact
preimage, clean apply, successful object build. |
| 9.3 | No exception is needed. This is a correctness fix for an
existing hardware interface. |
| 9.4 | The technical merit supports backporting to **v7.3.6**. Preserve
the proposed pin order, use the sleep-capable setter in this programming
path, and report failed pin transitions so a failed setup cannot proceed
to data writes. |

### Verification

- **Phase 1:** Located upstream commit
  `4e3ca7189455e17295fc7c4966c18379dea786a1` by path and subject. Read
  its complete message and trailers.
- **Phase 2:** Compared both Git blobs and `git show --numstat`. Checked
  probe flags, active-low inversion, optional-descriptor handling,
  setter return type, and the sleeping-controller warning in local
  gpiolib.
- **Phase 3:** Ran line-limited blame, inspected the introducing commit,
  checked release and `HEAD` ancestry, and searched path-limited file,
  author, and function history. Checked Xu’s role in `MAINTAINERS`.
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the v5 mbox
  and the earlier revision threads. Compared their GPIO operations and
  test claims. Direct HTML access failed. The archive searches supplied
  the review evidence.
- **Phase 5:** Traced platform probe, both `core->write` callers, mapped
  and scatterlist loading, the overlay notifier, and the manager lock.
  Checked sibling drivers, the DT binding, and UG470’s selection,
  direction, and non-continuous-loading rules.
- **Phase 6:** Checked the tag, Makefile, local configuration, preimage
  hash, clean application, and file history. Built an isolated patched
  object and confirmed it references the real GPIO setter.
- **Phase 7:** Read the driver’s Kconfig and match table, then inspected
  the latest 20 path-limited FPGA commits.
- **Phase 8:** Compiled and ran the exact candidate write callback
  against simulated GPIO and MMIO operations. Verified the 16 normal
  cases and the ignored `-EIO`. These were host tests. Final-v5 board
  testing remains unverified.
- **Phase 9:** Compared those results with the checked-out stable rules.
  The recommendation rests on the local defect and reported board
  impact. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7)

**YES**

 drivers/fpga/xilinx-selectmap.c | 39 +++++++++++++++++++++++++--------
 1 file changed, 30 insertions(+), 9 deletions(-)

diff --git a/drivers/fpga/xilinx-selectmap.c b/drivers/fpga/xilinx-selectmap.c
index d0cbb5fdfe3ac..ff167b23fdeda 100644
--- a/drivers/fpga/xilinx-selectmap.c
+++ b/drivers/fpga/xilinx-selectmap.c
@@ -19,6 +19,8 @@
 struct xilinx_selectmap_conf {
 	struct xilinx_fpga_core core;
 	void __iomem *base;
+	struct gpio_desc *csi_b;
+	struct gpio_desc *rdwr_b;
 };
 
 #define to_xilinx_selectmap_conf(obj) \
@@ -30,16 +32,28 @@ static int xilinx_selectmap_write(struct xilinx_fpga_core *core,
 	struct xilinx_selectmap_conf *conf = to_xilinx_selectmap_conf(core);
 	size_t i;
 
+	/*
+	 * Select this device and put its SelectMAP port into write mode.
+	 *
+	 * RDWR_B is set before CSI_B. UG470 describes in chapter
+	 * "SelectMAP ABORT" that changing RDWR_B while the device is
+	 * selected aborts the configuration on the next CCLK.
+	 */
+	gpiod_set_value(conf->rdwr_b, 1);
+	gpiod_set_value(conf->csi_b, 1);
+
 	for (i = 0; i < count; ++i)
 		writeb(buf[i], conf->base);
 
+	gpiod_set_value(conf->csi_b, 0);
+	gpiod_set_value(conf->rdwr_b, 0);
+
 	return 0;
 }
 
 static int xilinx_selectmap_probe(struct platform_device *pdev)
 {
 	struct xilinx_selectmap_conf *conf;
-	struct gpio_desc *gpio;
 	void __iomem *base;
 
 	conf = devm_kzalloc(&pdev->dev, sizeof(*conf), GFP_KERNEL);
@@ -55,16 +69,23 @@ static int xilinx_selectmap_probe(struct platform_device *pdev)
 				     "ioremap error\n");
 	conf->base = base;
 
-	/* CSI_B is active low */
-	gpio = devm_gpiod_get_optional(&pdev->dev, "csi", GPIOD_OUT_HIGH);
-	if (IS_ERR(gpio))
-		return dev_err_probe(&pdev->dev, PTR_ERR(gpio),
+	/*
+	 * Request both signals deasserted, so a device sharing the SelectMAP
+	 * bus with others stays off that bus until its bitstream is written.
+	 *
+	 * The value in the gpiod flags is logical, gpiolib drives the line
+	 * high for GPIOD_OUT_LOW when the firmware describes it active low.
+	 */
+	conf->csi_b = devm_gpiod_get_optional(&pdev->dev, "csi",
+					      GPIOD_OUT_LOW);
+	if (IS_ERR(conf->csi_b))
+		return dev_err_probe(&pdev->dev, PTR_ERR(conf->csi_b),
 				     "Failed to get CSI_B gpio\n");
 
-	/* RDWR_B is active low */
-	gpio = devm_gpiod_get_optional(&pdev->dev, "rdwr", GPIOD_OUT_HIGH);
-	if (IS_ERR(gpio))
-		return dev_err_probe(&pdev->dev, PTR_ERR(gpio),
+	conf->rdwr_b = devm_gpiod_get_optional(&pdev->dev, "rdwr",
+					       GPIOD_OUT_LOW);
+	if (IS_ERR(conf->rdwr_b))
+		return dev_err_probe(&pdev->dev, PTR_ERR(conf->rdwr_b),
 				     "Failed to get RDWR_B gpio\n");
 
 	return xilinx_core_probe(&conf->core);
-- 
2.53.0

