Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873216;
	b=hlXUzkafBPa2O430mt2wZiATafdGIeLPQT0vhDNbmXGNBMTZDbIDMQG8yEHUIjt6RYM5
	 dT2kkA6BzZ/+/UqGt8lEkk2NnDO/wnI7GJ3XYBykUlQj439q6qB9hM18rMHLq/5A7Bie+
	 qS0HFwJfrz18N4SUONuKa3Vic3cd4asNy8+FeawEIu0jW9fQF8aMBkIQ2stUtTPLh73/A
	 i3XdcuGe9TwzSjkFptCBnkgedCJC2mSy1cH4UnITd2gxMt68i0vv2D1PQ5g5lI8eAHYhO
	 G5IYZHOea+WOHioMMBiJi1oeJhE+Vrf0XJ9r/pLHeq66ivH1sNh3iMBDOPfHLi8trwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873216;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=m2OSuf62u9ixEaTPAB2Ik0Kx/tZvj/ESPGelWR69UjY=;
	b=1tYh3IGEXD+FbfMpdUXgNsMhldYduux25HMMpFLyDabmxhIh8HfdmNT7dXfIKQSpSXKk
	 nQaI2EFp5Rht6b9fIjvOWvrHAbuImnJh2zpUAvMtk6p5MTYDT9wbQyV3py5tXJ3aRIXpM
	 WIl2Rbvy+XjJQ0shvqmJxseEOuEe2SjZw2GbCOg2dirdKjoXg/iL6orqHD1cBwB8HkJX9
	 yJT973qJ2vR9Jnb811By0w5lDtB5Xx4twr74ajicQBseO078dbmUptDuGEtPXCer7jVvO
	 2VWh8k5VMrOPOCUtfKWznVvnT1wMBl+HQQ8GwmmPbukBtEspU+W5qXzfrR/REDVPjiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oaWA5IvX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 339EB606A685;
	Mon, 21 Dec 2026 17:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oaWA5IvX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C41D1F000DD;
	Mon, 21 Dec 2026 17:13:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873216;
	bh=m2OSuf62u9ixEaTPAB2Ik0Kx/tZvj/ESPGelWR69UjY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oaWA5IvXjuVCxbuRTOQGUkTHA4PGzTLEt9TppSjaeNQWC4cmlhbEPhZnYrG22791W
	 EQlN3EiIsMufaSqbcHoTT3W+phmGYYSrIfcJgV8rJ83MpdaTu1TAo7PE9LipjuZHbP
	 R2KGimXXYHsKLSdHA5F2zWWdgTjF9VFFgh1ftYkOMnnOwYrwWVATDqR5jyix1CDuk4
	 JC7F0WDlTgup2uJvHjf2xy8gA2ILmOMYYPjV4E+80Z21iYRrV8oefsEi8CbIsqTzpa
	 /dicl+hDFMiwXCcj1XP/o0ahNqYNiIF/1cGgOQqB3lFg+wp0ExP2jwBb3kQ6Y8Evc5
	 zA+9YvGTeOZOQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Sasha Levin <sashal@kernel.org>,
	a.zummo@towertech.it,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] rtc: pcf85063: use devm_of_clk_add_hw_provider() for clkout
Date: Mon, 21 Dec 2026 11:48:47 -0500
Message-ID: <20261221171316.1184659-12-sashal@kernel.org>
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

From: Alexander Sverdlin <alexander.sverdlin@siemens.com>

[ Upstream commit a451b6bb922ede877b141beb09c3d2eb3cc9edfe ]

pcf85063_clkout_register_clk() registered the OF clock provider with the
deprecated of_clk_add_provider() and never removed it, so the provider
kept pointing at freed data after unbind, leading to a use-after-free the
next time the device-tree clock was resolved.

Switch to devm_clk_hw_register() and devm_of_clk_add_hw_provider(): both
the clock and its OF provider are managed resources now, and the provider
is torn down before the clock on unbind.

Register the clock on the parent i2c device instead of the rtc device.
devm_of_clk_add_hw_provider() must use the parent, which owns the
of_node, and the clkout_hw it points at lives in the driver data
allocated on the parent. Tying both to the parent releases them together
on unbind, before the driver data is freed, and keeps their teardown
ordering guaranteed by a single devres list. Registering the clock on the
rtc device instead could defer its unregistration past unbind (e.g. while
a /dev/rtcN fd is open), after clkout_hw has already been freed.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
Link: https://patch.msgid.link/20260828164445.3907839-2-alexander.sverdlin@siemens.com
Signed-off-by: Alexandre Belloni <alexandre.belloni@bootlin.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `a451b6bb922ed` to the checked-out v7.3.6 tree.** After the
PCF85063 driver unbinds, its device-tree clock provider can remain
registered with a pointer to a freed `struct clk`. The patch removes the
provider before unregistering the clock and freeing its backing storage.
It applies cleanly, the affected driver code compiles, and the fix
stands on its own as patch 1 of 4. [Local driver](/home/sasha/linux-
cve/drivers/rtc/rtc-pcf85063.c:498) · [Upstream patch](https://patch.msg
id.link/20260828164445.3907839-2-alexander.sverdlin@siemens.com)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `rtc: pcf85063`. Action verb `use`. The
  subject describes switching CLKOUT to managed OF clock-provider
  registration.
- **1.2 Record:** The complete trailers, in order, are `Signed-off-by:
  Alexander Sverdlin <alexander.sverdlin@siemens.com>`, `Link: https://p
  atch.msgid.link/20260828164445.3907839-2-
  alexander.sverdlin@siemens.com`, and `Signed-off-by: Alexandre Belloni
  <alexandre.belloni@bootlin.com>`. There are no `Fixes`, `Reported-by`,
  `Tested-by`, `Reviewed-by`, `Acked-by`, or stable `Cc` trailers.
- **1.3 Record:** The author describes an OF provider surviving driver
  unbind and a later clock lookup using freed data. The message also
  describes a possible lifetime mismatch between the RTC child and its
  parent-owned `clkout_hw`. It gives no affected version, crash trace,
  or runtime test result. The open-file example has a local-tree
  qualification in Phase 5.
- **1.4 Record:** The API-conversion subject understates the change. The
  body explicitly identifies a use-after-free, and the diff adds the
  missing provider teardown. [Original
  submission](https://lkml.iu.edu/2608.3/10332.html)

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/rtc/rtc-pcf85063.c`, with **10
  additions and 9 deletions**. Only `pcf85063_clkout_register_clk()`
  changes.
- **2.2 Record:** Hunk 1 takes the parent device once and changes the
  helper’s return type to `int`. Hunk 2 returns `0` after dropping the
  fixed-clock child reference, preserving that bypass. Hunk 3 registers
  `clkout_hw` on the parent, stops if registration fails, then adds the
  managed provider on the same parent. The sole caller continues to
  ignore the helper’s result, so an optional CLKOUT failure still allows
  RTC probe to proceed. [Probe call site](/home/sasha/linux-
  cve/drivers/rtc/rtc-pcf85063.c:622)
- **2.3 Record:** The bug is an object-lifetime error. The old provider
  stores the clock pointer without taking ownership of it. Clock
  unregistration frees that pointer, while the provider entry and its OF
  node reference survive. The fix puts the provider, hardware clock, and
  containing allocation on one device’s reverse-order cleanup list.
  [Provider registration](/home/sasha/linux-cve/drivers/clk/clk.c:5105)
  · [Clock unregistration](/home/sasha/linux-cve/drivers/clk/clk.c:4659)
  · [Devres release order](/home/sasha/linux-
  cve/drivers/base/devres.c:540)
- **2.4 Record:** The fix is small and preserves the clock operations,
  rates, name override, and fixed-clock bypass. One compatibility detail
  merits attention. If the RTC node lacks `#clock-cells`, the managed
  helper can select its parent’s OF node when that node has `#clock-
  cells`. None of 29 sampled in-tree board DTs had that property on the
  RTC’s direct DT parent. [Provider-node selection](/home/sasha/linux-
  cve/drivers/clk/clk.c:5194)

### Phase 3 — Git history

- **3.1 Record:** Blame and release-tag ancestry separate two dates.
  `8c229ab6048b7` introduced CLKOUT registration with the unmanaged
  provider in **v5.7**. `03531606ef4cd` switched registration from the
  RTC child’s normally null OF node to the bus device’s node in
  **v5.13**, enabling the stale-provider lookup on the node used today.
  Both commits are ancestors of local `HEAD`.
- **3.2 Record:** There is no `Fixes` trailer to follow. I inspected
  both originating diffs identified by blame.
- **3.3 Record:** Intervening changes added the fixed-clock bypass
  (`4c8a7b80d5f3c`), converted rate determination (`ad853657d7913`), and
  initialized `clk_init_data` (`5ef3d51a3aaae`). The local driver still
  has the original teardown defect.
- **3.4 Record:** Alexander Sverdlin authored this four-patch RTC
  series. Alexandre Belloni is the listed RTC maintainer and committed
  the patch. The later patches address alarm interrupt handling, alarm-
  flag preservation, and 1 Hz update interrupts. [RTC maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:22957)
- **3.5 Record:** All three required interfaces exist locally:
  `devm_clk_hw_register()`, `devm_of_clk_add_hw_provider()`, and
  `of_clk_hw_simple_get()`. Patch 1 uses none of the changes in patches
  2–4. [Clock provider interfaces](/home/sasha/linux-
  cve/include/linux/clk-provider.h:1709)

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` identified **v3 1/4**, and a subsequent
  lookup matched its patch ID. The broader update-interrupt work had v1
  and v2 submissions. V3 split out the lifetime fix. Sashiko’s reply to
  patch 1 reported no issues, and Belloni’s reply identifies the exact
  upstream commit. I found no objection, newer revision of patch 1, or
  stable nomination in the retrieved thread. [V1](https://lkml.rescloud.
  iu.edu/hypermail/linux/kernel/2608.0/13415.html) ·
  [V2](https://lists.openwall.net/linux-kernel/2026/08/20/895) · [V3
  cover letter](https://lists.openwall.net/linux-kernel/2026/08/28/1627)
  · [Maintainer reply](https://lists.openwall.net/linux-
  kernel/2026/10/29/1156)
- **4.2 Record:** `b4 dig -w` listed Alexander Sverdlin, `linux-rtc`,
  Alexandre Belloni, and `linux-kernel`. Belloni’s sign-off establishes
  maintainer handling. The patch carries no independent testing or
  formal human review trailer.
- **4.3 Record:** The cover letter credits Sashiko with finding the pre-
  existing bug during review. The earlier discussion specifically
  identifies the missing provider removal. I found no field crash,
  sanitizer report, or affected-user count. [Original review
  discussion](https://lore-kernel.gnuweeb.org/linux-
  rtc/202608260642.ydlr9qYE-lkp%40intel.com/T/)
- **4.4 Record:** The cover letter distinguishes this pre-existing use-
  after-free from the alarm fixes and new interrupt feature. Only the
  first patch is needed for this backport. [Series
  description](https://lists.openwall.net/linux-kernel/2026/08/28/1627)
- **4.5 Record:** Indexed searches found no separate stable-specific
  rationale or objection. Direct stable-archive queries returned HTTP
  403, including on retry, so the stable-list history is **unverified**.

### Phase 5 — Code semantics

- **5.1 Record:** `pcf85063_clkout_register_clk()` is the only modified
  function.
- **5.2 Record:** Its sole caller is `pcf85063_probe()` under
  `CONFIG_COMMON_CLK`. Both `pcf85063_i2c_probe()` and the RV8063 SPI
  probe call that common function with their bus device. The parent
  ownership chosen by the patch therefore fits both transports. [I²C
  call site](/home/sasha/linux-cve/drivers/rtc/rtc-pcf85063.c:702) ·
  [SPI call site](/home/sasha/linux-cve/drivers/rtc/rtc-pcf85063.c:772)
- **5.3 Record:** The parent owns the `devm_kzalloc()` allocation
  containing `clkout_hw`. The managed provider’s release callback calls
  `of_clk_del_provider()`, which removes the entry and drops its node
  reference. The subsequently released clock resource calls
  `clk_hw_unregister()`. Both operations run while the containing
  allocation is valid. [Driver allocation](/home/sasha/linux-
  cve/drivers/rtc/rtc-pcf85063.c:552) · [Managed
  clock](/home/sasha/linux-cve/drivers/clk/clk.c:4778) · [Provider
  release](/home/sasha/linux-cve/drivers/clk/clk.c:5183)
- **5.4 Record:** A device-tree consumer’s `clk_get()` reaches
  `of_clk_get_hw()`. In the old provider path, `of_clk_src_simple_get()`
  returns the saved pointer and `__clk_get_hw()` reads `clk->core->hw`.
  That establishes the stale access after clock teardown. On this
  checkout, normal RTC removal also calls `cdev_device_del()`, and
  `device_del()` releases the child’s devres even if an open descriptor
  retains a reference. **The use-after-free requires no open RTC
  descriptor.** [Consumer lookup](/home/sasha/linux-
  cve/drivers/clk/clkdev.c:100) · [Legacy provider
  lookup](/home/sasha/linux-cve/drivers/clk/clk.c:5349) · [RTC
  removal](/home/sasha/linux-cve/drivers/rtc/class.c:339) · [Device
  deletion](/home/sasha/linux-cve/drivers/base/core.c:3982)
- **5.5 Record:** The local MAX31335 RTC driver uses the same managed
  clock-then-provider sequence. The local AC100 history also includes
  `fcf0b58e976e8`, a fix for a clock provider outliving its backing
  storage in a different RTC driver. [MAX31335
  registration](/home/sasha/linux-cve/drivers/rtc/rtc-max31335.c:655)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, at
  `1a0388846138`. The old child-owned clock and unmanaged provider are
  present at lines 527–530. [Local registration](/home/sasha/linux-
  cve/drivers/rtc/rtc-pcf85063.c:527)
- **6.2 Record:** The complete local driver blob matches the candidate’s
  parent blob, `8cb9ffc73f6d9`. `git apply --check --index` succeeded.
  No adjustment is needed.
- **6.3 Record:** The path-limited history and current source show no
  equivalent provider cleanup. The nearby CLKOUT fixes concern rate
  handling and output control.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL** — a device-specific RTC driver exposing
  a clock through the common clock framework.
- **7.2 Record:** The last 20 commits under `drivers/rtc/` include fixes
  for power-off handling, alarms, locking, and clock-resource lifetime.
  The subsystem is active, and the affected registration code has
  persisted across releases.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure is hardware- and configuration-specific. It
  requires this driver, common-clock support, and successful OF provider
  registration. The fixed-clock child path skips registration. The
  checkout’s current `.config` disables the driver, OF, and common
  clocks, but v7.3.6 supports affected configurations. [Driver
  Kconfig](/home/sasha/linux-cve/drivers/rtc/Kconfig:1017) · [Fixed-
  clock bypass](/home/sasha/linux-cve/drivers/rtc/rtc-pcf85063.c:505)
- **8.2 Record:** Unbind leaves the stale entry. A later lookup for that
  provider reaches the freed clock. Without a later lookup, the provider
  entry and its node reference still leak. The standard manual unbind
  attribute is owner-write-only. Trigger frequency and an independent
  unprivileged route are unverified. [Unbind
  attribute](/home/sasha/linux-cve/drivers/base/bus.c:251)
- **8.3 Record:** **HIGH** — verified kernel use-after-free by source
  inspection. A runtime crash or privilege escalation was not
  demonstrated.
- **8.4 Record:** **High benefit for affected configurations, low
  backport risk.** The change removes a dangling kernel pointer with a
  single-function fix. Residual uncertainty concerns hardware testing
  and downstream DT layouts that could exercise the parent-node
  fallback.

### Phase 9 — Synthesis

- **9.1 Record:** The decisive evidence is the surviving provider, the
  verified lookup of its freed clock, and the cleanly applicable
  ownership fix. The limitations are narrow hardware exposure,
  incomplete stable-archive visibility, and the absence of an on-device
  teardown test.
- **9.2 Record:** The six requested stable criteria evaluate as follows.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Reverse release order verified
  in source. The patched driver object compiled, and five focused tests
  of the patched helper passed with mocked registration calls. |
  | Fixes a real bug | PASS | A registered provider retains a clock
  pointer after `clk_unregister()` frees it. |
  | Important issue | PASS | A subsequent lookup can read freed kernel
  memory. |
  | Small and contained | PASS | One helper, one file, +10/−9. |
  | No new feature or API | PASS | Uses existing internal clock
  interfaces and preserves the optional CLKOUT probe behavior. |
  | Applies to this tree | PASS | Identical preimage and successful
  indexed apply check. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  memory-safety fix.
- **9.4 Record:** Recommend taking `a451b6bb922ed` alone for this
  checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the upstream commit with a file-limited subject search.
`git show` verified the author, committer, message, and complete
trailers. |
| 2 | Inspected the three diff hunks, `--numstat`, helper, and caller.
`git diff --check` and `checkpatch.pl` reported no issues. |
| 3 | Ran line-range blame, inspected both originating commits, and
checked ancestry against `HEAD` and the release boundaries. File-limited
and author-limited logs verified the intervening changes and series
order. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the 11-message thread
and checked earlier submissions, the original report, and Belloni’s
reply. Some lore requests returned 503 or 403. The retrieved thread
verified patch review, while separate stable-list discussion remains
unverified. |
| 5 | With no semcode tool available, used `git grep` and direct source
reads across RTC, CCF, devres, device core, and character-device code.
Verified both bus callers, the legacy lookup, release order, RTC child
deletion, and sibling-driver precedent. |
| 6 | Matched `git describe HEAD`, the Makefile version, and the driver
blob. Checked recent file history and ran `git apply --check --index`
successfully. The driver worktree was left unchanged. |
| 7 | Read `MAINTAINERS`, driver Kconfig and Makefile entries, and the
last 20 path-limited RTC commits. |
| 8 | Checked the binding, config guards, unbind permissions, and
provider-node selection. Compiled 29 sample board DTs covering the 29
RTC-compatible source declarations found. None of those RTC nodes or
their direct DT parents declared `#clock-cells`. Downstream DTs and
deployment frequency remain unverified. |
| 9 | Built the patched object against local v7.3.6 headers with the
clock, OF, and bus paths enabled for the compile. `nm` confirmed
references to the managed helpers. Five host-side tests covered
registration ownership and order, name override, clock failure, provider
failure, and the fixed-child bypass. These tests used mocks. Hardware
teardown was not exercised. |

**YES**

 drivers/rtc/rtc-pcf85063.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/rtc/rtc-pcf85063.c b/drivers/rtc/rtc-pcf85063.c
index 8cb9ffc73f6d9..ac9ab1c376c0b 100644
--- a/drivers/rtc/rtc-pcf85063.c
+++ b/drivers/rtc/rtc-pcf85063.c
@@ -495,12 +495,13 @@ static const struct clk_ops pcf85063_clkout_ops = {
 	.set_rate = pcf85063_clkout_set_rate,
 };
 
-static struct clk *pcf85063_clkout_register_clk(struct pcf85063 *pcf85063)
+static int pcf85063_clkout_register_clk(struct pcf85063 *pcf85063)
 {
-	struct clk *clk;
+	struct device *dev = pcf85063->rtc->dev.parent;
 	struct clk_init_data init = {};
-	struct device_node *node = pcf85063->rtc->dev.parent->of_node;
+	struct device_node *node = dev->of_node;
 	struct device_node *fixed_clock;
+	int ret;
 
 	fixed_clock = of_get_child_by_name(node, "clock");
 	if (fixed_clock) {
@@ -510,7 +511,7 @@ static struct clk *pcf85063_clkout_register_clk(struct pcf85063 *pcf85063)
 		 * registered automatically when being referenced.
 		 */
 		of_node_put(fixed_clock);
-		return NULL;
+		return 0;
 	}
 
 	init.name = "pcf85063-clkout";
@@ -524,12 +525,12 @@ static struct clk *pcf85063_clkout_register_clk(struct pcf85063 *pcf85063)
 	of_property_read_string(node, "clock-output-names", &init.name);
 
 	/* register the clock */
-	clk = devm_clk_register(&pcf85063->rtc->dev, &pcf85063->clkout_hw);
-
-	if (!IS_ERR(clk))
-		of_clk_add_provider(node, of_clk_src_simple_get, clk);
+	ret = devm_clk_hw_register(dev, &pcf85063->clkout_hw);
+	if (ret)
+		return ret;
 
-	return clk;
+	return devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get,
+					   &pcf85063->clkout_hw);
 }
 #endif
 
-- 
2.53.0

