Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873199;
	b=gThL0VVmj4TKZAvTo5M/G44wd9/TXX9FAdwfQwdFyycTDsSlNbYkThqKL8221cj+ww3V
	 /VuBpstIz0ivGxsrBvYS5ZuqT0nVam7CAqenBEgd5efzrKkG/anVI8VXymUBDV7wLHmnZ
	 geF/nEDgYukOVVWeo81ARDX12DjuV0pvbDoHVuHM8y3UnT+G9F2SWBnkT1B7c6c5eq+zh
	 TykBvmkiGr58nv1GO0rOdcez0s6PYywcSYOpWThOAoQF5amZJ1myZw3mI2eKjlhlrVfji
	 TstS1D9/p47WA607MMGJneMidTsll2czucu6IyebCltIcHxCH0KJ/WuaVs5+Rbz3MBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873199;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-stable:X-Patchwork-Hint:X-stable-base:Content-Type:
	 Content-Transfer-Encoding;
	bh=XeOyuzRcINyEUARTefjGTwpH25+QcNusslSaopdUChM=;
	b=T0MHOWbO/dNzI/5MYQaDFd2PEGEeWhDd8ad79L0QgWXMxxBhv2fF+tgcizpVqDpOPapA
	 LosIxerh0VH518jeek1VhiufOtMjQdF9rW8UGySXf+4coks8sGhnKQf3Q8mufDzVieZpn
	 eP1EF+BaDAmx5OnHthSJNn7Zn5ghUdY6s2TkmBdWM5h35vh3hhPtHMvvmNfP95IT/0tMn
	 9j0eSG8urFRqMl803+sYAjp4WFrLyi9n8GGW4UlteAGHZ9Gh9K9TUdf7KcCJQ1r6cghh/
	 IvZmlDR6AM38x9xJIbNpVuThN2LWqaO9ea/eKZrJL0caTb1/WMXBZBr8LxbYN62Bpvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ql67WQPJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E04C606A31A;
	Mon, 21 Dec 2026 17:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ql67WQPJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1021E1F000D9;
	Mon, 21 Dec 2026 17:13:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873199;
	bh=XeOyuzRcINyEUARTefjGTwpH25+QcNusslSaopdUChM=;
	h=From:To:Cc:Subject:Date;
	b=Ql67WQPJuVwGdXWftXVD3MX8wwdRplN8B7tiBW6Hnd3sZwqyyvwsDJYjfqIYcxlwt
	 4ZG/eRY9R2LozP+OA/mksqPb/LGUvl8ysA9T9UZbIUzE+FHyFzx+mO6hz/is8YEL+/
	 2Ondw1XiWNWcEJvCT8x/stRPQEEROJqTvFkHS8/PIIpyJgG+SbVr0KALaFz02AbVqX
	 NTWeRGfrjQubFDTg8prHYHZTwd0Iay0g05Oxxdvyli+6Th+vs3xhDWQ+/OiiyqwtLc
	 CFKoaM3/+c/MJCGOizq6JJK4I6e9WZq+YV+EApYZyMtPyc12dhBH7xfGAaURVMdd06
	 9OA+sHbZz/8cg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	qiang.zhao@nxp.com,
	leoyang.li@nxp.com,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-usb@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] soc: fsl: qe: drop GPIOD_FLAGS_BIT_NONEXCLUSIVE
Date: Mon, 21 Dec 2026 11:48:36 -0500
Message-ID: <20261221171316.1184659-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

[ Upstream commit 31d42d67c6eb66efc058069f426d69abb48ec0dd ]

The GPIOD_FLAGS_BIT_NONEXCLUSIVE flag for gpiod_get() is deprecated. For
actually shared GPIOs, it should be replaced by using the functionality
provided by gpio-shared-proxy. The Freescale QUICC Engine GPIO driver
uses it as a workaround to access the GPIO descriptor already requested
by the caller of qe_pin_request() in order to access the private GPIO
chip data.

As the existing comment itself states, the user already requested this
GPIO and the only user in tree is the FHCI USB driver which does in fact
request it, we can safely modify the function to take the *exclusive*
GPIO descriptor as argument and stop using the deprecated flag.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Acked-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Link: https://lore.kernel.org/r/20260908-usb-fhci-drop-gpio-nonexclusive-v1-1-8e405dc67874@oss.qualcomm.com
Signed-off-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `31d42d67c6eb` to the checked-out v7.3.6 tree, retaining the
existing null-chip check.** FHCI acquires three GPIO lines that it later
drives during USB port reset. On this tree, QE’s second, nonexclusive
lookup returns the same descriptors without acquiring another reference.
QE then calls `gpiod_put()`, releasing FHCI’s reservations while the
driver still uses them. Managed cleanup later puts each descriptor
again. Passing the descriptors directly fixes that ownership error.
[FHCI probe](/home/sasha/linux-cve/drivers/usb/host/fhci-hcd.c:624) ·
[QE lookup and release](/home/sasha/linux-
cve/drivers/soc/fsl/qe/gpio.c:224) · [gpiolib busy
path](/home/sasha/linux-cve/drivers/gpio/gpiolib.c:4863)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `soc: fsl: qe`. Action `drop`. The stated
intent is to remove `GPIOD_FLAGS_BIT_NONEXCLUSIVE` from QE pin lookup. |
| 1.2 Tags | `Signed-off-by: Bartosz Golaszewski
<bartosz.golaszewski@oss.qualcomm.com>` · `Acked-by: Greg Kroah-Hartman
<gregkh@linuxfoundation.org>` · `Signed-off-by: Christophe Leroy (CS
GROUP) <chleroy@kernel.org>` · [`Link:` original
submission](https://lore.kernel.org/r/20260908-usb-fhci-drop-gpio-
nonexclusive-v1-1-8e405dc67874@oss.qualcomm.com). These are all four
trailers. |
| 1.3 Body | The author explains that FHCI already owns the GPIO and QE
only needs the controller and pin offset. The message gives no affected
version, runtime symptom, crash trace, or reproduction. |
| 1.4 Hidden fix | The diff removes a `gpiod_put()` for which the busy-
line lookup acquired no reference. That is a concrete lifetime fix
independent of the flag’s deprecation. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | `drivers/soc/fsl/qe/gpio.c` **+7/−22**,
`drivers/usb/host/fhci-hcd.c` **+1/−1**, `include/soc/fsl/qe/qe.h`
**+4/−2**. Total **+12/−25**. One exported helper, its sole in-tree
caller, and its declaration and stub change together. |
| 2.2 Hunks | In QE, `qe_pin_request()` takes a descriptor instead of an
index, removes the second get/put pair, and derives the same chip-
relative offset from the borrowed descriptor. In FHCI, the probe passes
`fhci->gpiods[j]`. The header forward-declares `struct gpio_desc` and
updates both signatures. The disabled-config stub still returns
`-ENOSYS`. |
| 2.3 Mechanism | An already-requested line makes
`gpiod_request_commit()` return `-EBUSY`. `gpiod_request()` takes a
GPIO-device reference only on success. The nonexclusive fallback returns
the descriptor anyway. QE’s put clears the requested bit and drops the
GPIO-device reference. FHCI’s registered devres action subsequently
calls `gpiod_put()` again on teardown. [Request and free
paths](/home/sasha/linux-cve/drivers/gpio/gpiolib.c:2595) · [Managed
release](/home/sasha/linux-cve/drivers/gpio/gpiolib-devres.c:22) |
| 2.4 Quality and risk | Borrowing is correct for all three pins. One
detail merits a backport adjustment. The original guard tests `gc`. The
candidate tests `gdev`, then passes `gc` unchecked to
`gpiochip_get_data()`, which dereferences it. Gpiolib can clear
`gdev->chip` during provider removal. Retaining the `!gc` check
preserves the existing `-ENODEV` path. Concurrent provider removal
during FHCI probe was not established. [Chip
accessor](/home/sasha/linux-cve/drivers/gpio/gpiolib.c:337) ·
[Dereference](/home/sasha/linux-cve/drivers/gpio/gpiolib.c:1123) ·
[Provider removal](/home/sasha/linux-cve/drivers/gpio/gpiolib.c:1432) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `66310b5a0fc1` introduced the nonexclusive lookup and
immediate put. It first appeared in the v6.2 development cycle and is an
ancestor of this HEAD. Blame attributes FHCI’s prior managed acquisition
to `a4efdb8a423b`. |
| 3.2 Introducing change | The candidate has no `Fixes:` trailer.
Inspection of the blame-identified commit showed that it worked around
an earlier exclusive second request that failed because FHCI had already
reserved the pins. |
| 3.3 File history | Recent local changes include QE GPIO interrupt
support and `get_direction()`. Neither changes descriptor ownership. The
upstream parent also has `5af2ccc8ec74`, a sparse-warning fix affecting
saved registers. The candidate applies without it. |
| 3.4 Author | `MAINTAINERS` lists Bartosz Golaszewski as a GPIO
maintainer. His earlier QE changes include `52ccf19527fd` and
`12702f0c3834`, both GPIO callback conversions. |
| 3.5 Prerequisites | The descriptor array and both GPIO accessors are
present locally. The change is standalone. No shared-proxy driver or
prerequisite cherry-pick is needed. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched the exact patch ID.
`-a` found one revision, v1. In the four-message thread, Christophe
Leroy requested Greg Kroah-Hartman’s acknowledgment for the USB change,
and Greg supplied it. The thread contains no objection, revision
request, or stable nomination. [Original
thread](https://lore.kernel.org/r/20260908-usb-fhci-drop-gpio-
nonexclusive-v1-1-8e405dc67874@oss.qualcomm.com) |
| 4.2 Recipients | `b4 dig -w` confirmed that the QE, USB, and GPIO
maintainers were addressed, along with linuxppc-dev, linux-arm-kernel,
linux-kernel, linux-usb, and linux-gpio. Greg supplied the explicit
acknowledgment. [Review exchange](https://lists.openwall.net/linux-
kernel/2026/09/08/1398) |
| 4.3 Bug report | The linked thread is the patch submission. It
contains no field report, sanitizer finding, hardware test result, or
count of affected users. |
| 4.4 Series | The submission was one patch. The archived acknowledgment
identifies it as `[1/1]`. [Archived
discussion](https://patchew.org/linux/20260908-usb-fhci-drop-gpio-
nonexclusive-v1-1-8e405dc67874%40oss.qualcomm.com/) |
| 4.5 Stable history | Targeted searches did not establish a separate
stable discussion. Direct stable-archive queries returned errors, so the
existence of discussion elsewhere remains **unverified**. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The changed implementations are `qe_pin_request()` and
`of_fhci_probe()`, plus the config-disabled inline stub for
`qe_pin_request()`. |
| 5.2 Callers | A tree-wide C/header symbol search found exactly one
call to `qe_pin_request()`, in `of_fhci_probe()`. The platform driver
registers that function as its probe callback. [Driver
registration](/home/sasha/linux-cve/drivers/usb/host/fhci-hcd.c:779) |
| 5.3 Callees | FHCI requests the descriptors with
`devm_gpiod_get_index()`. QE allocates a `qe_pin`, obtains chip-private
data, computes the offset, and verifies the controller’s firmware
compatibility. `qe_pin_free()` frees only that wrapper. [QE
helper](/home/sasha/linux-cve/drivers/soc/fsl/qe/gpio.c:205) · [Wrapper
cleanup](/home/sasha/linux-cve/drivers/soc/fsl/qe/gpio.c:269) |
| 5.4 Reachability | Platform probe reaches the faulty put before host
registration. Later, the USB root-hub port-reset path drives those same
three descriptors. The enum order and the MPC836x RDK device tree both
identify them as USBOE, USBTP, and USBTN. [Pin
ordering](/home/sasha/linux-cve/drivers/usb/host/fhci.h:223) · [Port
reset](/home/sasha/linux-cve/drivers/usb/host/fhci-hub.c:127) · [Board
wiring](/home/sasha/linux-cve/arch/powerpc/boot/dts/mpc836x_rdk.dts:231)
|
| 5.5 Similar patterns | The nearby Freescale SoC and USB host sources
contain no second use of the flag. Gpiolib’s managed helper explicitly
avoids registering duplicate release actions for repeated managed
nonexclusive gets. QE uses an unmanaged second get, so that safeguard
does not cover it. [Managed acquisition](/home/sasha/linux-
cve/drivers/gpio/gpiolib-devres.c:94) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Checked-out tree | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. The Makefile agrees. Both the second lookup and its
matching source-level `gpiod_put()` are present in this checkout. |
| 6.2 Backport difficulty | `git apply --check --verbose` passed for all
three files. The two QE hunks were offset by five lines. Both changed
objects cross-compiled for 32-bit PowerPC from a temporary copy of this
HEAD. The variant retaining the chip guard also compiled. |
| 6.3 Equivalent fixes | Local source inspection and path-limited
history found no equivalent ownership fix. The current `gpiod_free()`
calls `gpio_device_put()` even when the requested bit was already clear,
which makes the later managed put significant on this tree. [Local free
implementation](/home/sasha/linux-cve/drivers/gpio/gpiolib.c:2700) |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL.** The affected path is the Freescale
QUICC Engine GPIO interface used by the FHCI USB host controller.
`USB_FHCI_HCD` depends on PowerPC, `QE_GPIO`, and `QUICC_ENGINE`. [FHCI
Kconfig](/home/sasha/linux-cve/drivers/usb/host/Kconfig:611) |
| 7.2 Activity | The local QE history shows active maintenance,
including GPIO direction and IRQ support and interrupt-controller fixes.
Blame independently establishes that the ownership error predates those
changes. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Users of matching PowerPC boards with FHCI
enabled. The MPC836x RDK is a concrete in-tree example. The optional
speed and power GPIOs lie outside the three-pin loop. |
| 8.2 Trigger | Every FHCI probe that reaches and completes the three QE
pin requests releases all three reservations prematurely. No timing race
or userspace action is required. A direct unprivileged probe trigger was
not established. |
| 8.3 Severity | **HIGH on affected systems.** FHCI continues using
lines that gpiolib now considers available to another consumer. On
unbind or a later probe failure, devres drops a GPIO-device reference
again for each affected line. The ownership loss and reference imbalance
follow directly from the code. A resulting crash on hardware is
unverified. |
| 8.4 Trade-off | High benefit for the affected driver and low in-tree
backport risk with the guard retained. The exported helper’s argument
type changes, so an external caller using the old index signature would
need an update. The sole in-tree caller is updated in the same patch. |

### Phase 9 — Synthesis

**9.1 Record:** The decisive evidence is the unmatched reference release
on the normal probe path, followed by continued use and managed cleanup.
The fix applies cleanly, builds for the target architecture, and has the
USB maintainer’s acknowledgment. The limitations are the exported
signature change, the moved null check, and the absence of a verified
hardware run.

**9.2 Record:** The six stable criteria assess as follows. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9)

| Criterion | Assessment |
|---|---|
| 1. Obviously correct and tested | **PASS for the ownership fix with
the chip guard retained.** The get/put accounting was traced and both
variants were cross-compiled. Hardware behavior was not tested. |
| 2. Fixes a real user-affecting bug | **PASS.** Probe releases three
GPIOs the USB controller continues to drive. |
| 3. Important issue | **PASS.** The checked-out tree loses exclusive
ownership and drops excess GPIO-device references during cleanup. |
| 4. Small and contained | **PASS.** 12 additions, 25 deletions, 89 hunk
lines including context, across the helper, caller, and header. |
| 5. No new feature or API | **PASS.** It changes an existing in-kernel
function signature and adds no userspace interface or feature. |
| 6. Applies locally | **PASS.** Clean apply check and successful
PowerPC object builds. |

**9.3 Record:** No exception category is needed. This qualifies as a
resource-ownership fix.

**9.4 Record:** Backport the descriptor handoff to v7.3.6 and preserve
the existing `-ENODEV` handling for a null GPIO chip.

### Verification

- **Phase 1.** Located the commit by exact subject and affected path on
  `origin/master`. `git show` confirmed the body and all four trailers.
- **Phase 2.** Inspected each diff hunk and `--numstat`. Read the local
  request, busy-fallback, free, device-reference, chip-accessor, and
  devres implementations.
- **Phase 3.** Blamed all three affected files, inspected
  `66310b5a0fc1`, and checked ancestry against v6.1, v6.2-rc1, v6.2, and
  HEAD. Reviewed path-limited file, author, function, and later history.
  Checked maintainer roles in `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read all four
  recovered messages. Direct web and stable-archive queries failed or
  returned no independently verifiable stable discussion. The recovered
  mbox verified the original review.
- **Phase 5.** Used `git grep` and direct source inspection because
  semcode was unavailable. Checked the platform callback, GPIO and pin
  enums, port-reset calls, board wiring, managed cleanup, and nearby
  uses of the flag.
- **Phase 6.** Checked the tag, Makefile, HEAD, ancestry, parent diff,
  and clean patch application. After supplying missing build inputs in
  the temporary source copy, built `gpio.o` and `fhci-hcd.o` with Clang
  21 and `CONFIG_USB_FHCI_HCD=y`. `file` confirmed 32-bit big-endian
  PowerPC objects, and `llvm-nm` confirmed the expected helper
  references. Rebuilt with the chip guard restored. The checkout’s three
  tracked files stayed clean.
- **Phases 7–9.** Checked Kconfig and the last 20 QE subsystem commits.
  Traced the probe, port-reset, failed-probe, and unbind paths. Compared
  the verified scope and impact against the local stable rules. Hardware
  outcomes, installed population, and a separate stable-list discussion
  remain **unverified** and do not determine the decision.

**YES**

 drivers/soc/fsl/qe/gpio.c   | 29 +++++++----------------------
 drivers/usb/host/fhci-hcd.c |  2 +-
 include/soc/fsl/qe/qe.h     |  6 ++++--
 3 files changed, 12 insertions(+), 25 deletions(-)

diff --git a/drivers/soc/fsl/qe/gpio.c b/drivers/soc/fsl/qe/gpio.c
index 5cd59cfbf22fa..5a3a1d5df669b 100644
--- a/drivers/soc/fsl/qe/gpio.c
+++ b/drivers/soc/fsl/qe/gpio.c
@@ -196,18 +196,17 @@ struct qe_pin {
 /**
  * qe_pin_request - Request a QE pin
  * @dev:	device to get the pin from
- * @index:	index of the pin in the device tree
+ * @gpiod:	GPIO descriptor associated with this pin
  * Context:	non-atomic
  *
  * This function return qe_pin so that you could use it with the rest of
  * the QE Pin Multiplexing API.
  */
-struct qe_pin *qe_pin_request(struct device *dev, int index)
+struct qe_pin *qe_pin_request(struct device *dev, struct gpio_desc *gpiod)
 {
+	struct gpio_device *gdev;
 	struct qe_pin *qe_pin;
 	struct gpio_chip *gc;
-	struct gpio_desc *gpiod;
-	int gpio_num;
 	int err;
 
 	qe_pin = kzalloc_obj(*qe_pin);
@@ -216,34 +215,20 @@ struct qe_pin *qe_pin_request(struct device *dev, int index)
 		return ERR_PTR(-ENOMEM);
 	}
 
-	/*
-	 * Request gpio as nonexclusive as it was likely reserved by the
-	 * caller, and we are not planning on controlling it, we only need
-	 * the descriptor to the to the gpio chip structure.
-	 */
-	gpiod = gpiod_get_index(dev, NULL, index,
-			        GPIOD_ASIS | GPIOD_FLAGS_BIT_NONEXCLUSIVE);
-	err = PTR_ERR_OR_ZERO(gpiod);
-	if (err)
-		goto err0;
-
-	gc = gpiod_to_chip(gpiod);
-	gpio_num = desc_to_gpio(gpiod);
-	/* We no longer need this descriptor */
-	gpiod_put(gpiod);
-
-	if (WARN_ON(!gc)) {
+	gdev = gpiod_to_gpio_device(gpiod);
+	if (WARN_ON(!gdev)) {
 		err = -ENODEV;
 		goto err0;
 	}
 
+	gc = gpio_device_get_chip(gdev);
 	qe_pin->controller = gpiochip_get_data(gc);
 	/*
 	 * FIXME: this gets the local offset on the gpio_chip so that the driver
 	 * can manipulate pin control settings through its custom API. The real
 	 * solution is to create a real pin control driver for this.
 	 */
-	qe_pin->num = gpio_num - gc->base;
+	qe_pin->num = desc_to_gpio(gpiod) - gc->base;
 
 	if (!fwnode_device_is_compatible(gc->fwnode, "fsl,mpc8323-qe-pario-bank")) {
 		dev_dbg(dev, "%s: tried to get a non-qe pin\n", __func__);
diff --git a/drivers/usb/host/fhci-hcd.c b/drivers/usb/host/fhci-hcd.c
index 71e785f445a30..d572f0c1dffaf 100644
--- a/drivers/usb/host/fhci-hcd.c
+++ b/drivers/usb/host/fhci-hcd.c
@@ -643,7 +643,7 @@ static int of_fhci_probe(struct platform_device *ofdev)
 	}
 
 	for (j = 0; j < NUM_PINS; j++) {
-		fhci->pins[j] = qe_pin_request(dev, j);
+		fhci->pins[j] = qe_pin_request(dev, fhci->gpiods[j]);
 		if (IS_ERR(fhci->pins[j])) {
 			ret = PTR_ERR(fhci->pins[j]);
 			dev_err(dev, "can't get pin %d: %d\n", j, ret);
diff --git a/include/soc/fsl/qe/qe.h b/include/soc/fsl/qe/qe.h
index 8f967d15e4797..7f0e4165c3b0c 100644
--- a/include/soc/fsl/qe/qe.h
+++ b/include/soc/fsl/qe/qe.h
@@ -24,6 +24,7 @@
 #include <linux/types.h>
 
 struct device;
+struct gpio_desc;
 
 #define QE_NUM_OF_SNUM	256	/* There are 256 serial number in QE */
 #define QE_NUM_OF_BRGS	16
@@ -193,12 +194,13 @@ static inline int par_io_data_set(u8 port, u8 pin, u8 val) { return -ENOSYS; }
  */
 struct qe_pin;
 #ifdef CONFIG_QE_GPIO
-extern struct qe_pin *qe_pin_request(struct device *dev, int index);
+extern struct qe_pin *qe_pin_request(struct device *dev, struct gpio_desc *gpiod);
 extern void qe_pin_free(struct qe_pin *qe_pin);
 extern void qe_pin_set_gpio(struct qe_pin *qe_pin);
 extern void qe_pin_set_dedicated(struct qe_pin *pin);
 #else
-static inline struct qe_pin *qe_pin_request(struct device *dev, int index)
+static inline struct qe_pin *
+qe_pin_request(struct device *dev, struct gpio_desc *gpiod)
 {
 	return ERR_PTR(-ENOSYS);
 }
-- 
2.53.0

