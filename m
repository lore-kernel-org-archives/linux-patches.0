Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874720;
	b=cN/9PRGstd6OPfDhDGAbMHJpmDhEBg1tfNDb7GwZKFH1RYYQ2N82vrG+vsJmQEQzoCRW
	 IkeG4oVPJ8YHQE8J7LiYCxhW93uKGATO6YBmim7lQuPUcuBoSCs7rLnmm3XhEWKyyqw4V
	 BAFyb8oR8CxJp3cdjDZg07eELJxM866YwGOZbyP35ICHQp2/KFZDooKL6YdH7Wn7swriF
	 9zIXjdASIGBD9fMXDWXXulR/+D0JpCQEhs2pmlsL6kzGnaVt/LEBMHtSrLOLzBnbWYQCT
	 Ts5LJ12KesaizdK0wJestd0PthcThNHir/aUtR+9YGbGQ+C3uPBrE3KqN+GbwVWhGGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874720;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=E3a8c04f7XdCg77dZmHLRzlksxb0qQhT5WeMx7OCdvU=;
	b=DySWYZ+IQ5C3/aariLU7EQKW9c/uloTUa596ZmNXBpvbvkDyoU+9PYuNoaE3tJT5yc8+
	 /2I5W0xBkmE+Aid3pEvXKL4Xfr6dLgFS37ZX6Yd/BIeOFXg83LQ0xJVS5f4OeZW5asAbd
	 qxt0DSjt/bKgw9CtnthZVRjlz5Yg+0AGGpcCf9L1C5gGrAm/LpouHVAdaa7cqCRW/h9mS
	 HLOtaASLDBvO8uaJfCCSTSEkcvHpgk7VrIRFpPkbCe6+37oJBnRT1LTZSK+2eRUx0NBGZ
	 lQq1Zok5aVqg3yijJmHLKSHmooGrq3a8SxQZHxmjlv7T9A/QdDGL4LjCEOvc30GQ00Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbWP6oRd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 273B56081BB3;
	Mon, 21 Dec 2026 17:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbWP6oRd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F00E11F00AC4;
	Mon, 21 Dec 2026 17:38:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874720;
	bh=E3a8c04f7XdCg77dZmHLRzlksxb0qQhT5WeMx7OCdvU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZbWP6oRdi2zTnoK2b6I8emcq/fMv/S3Al8CDGYuP+cTsNZtfznjshXuNyzrJG5LHN
	 jv9NuwAYtaJHkwqemKPvxAnjYx7gKJyoXns3n/MvlhuaAnMMmArDAIDManp0KgkEYt
	 tb76Vy/m5mS+NvJuh3r5tsWs5BgIxtRcR6MA4znZAy+cqd7iGX01DALD025x4pAnO/
	 i0gKKcghXAlNPaHjXIUhJsdkT99sGQZPJ9OUE7/8YEhqrEzwM4pyWsGaNjCaBGBO07
	 9H2bYNQx4l5JHGKRg+GGnEgOtHluYKbFqXWLh/pS6aZZ0fTg5JqLT2LN+HPsrBAesE
	 YtTCLQS2OMYZQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alban Bedel <alban.bedel@lht.dlh.de>,
	Mika Westerberg <westeri@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	linus.walleij@linaro.org,
	brgl@bgdev.pl,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] gpiolib: acpi: Fix GPIO lookup using relative path
Date: Mon, 21 Dec 2026 12:02:18 -0500
Message-ID: <20261221171316.1184659-823-sashal@kernel.org>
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

From: Alban Bedel <alban.bedel@lht.dlh.de>

[ Upstream commit 3fd4bf93d586cb07304cdcb5e8b3c51ac1d8284f ]

ACPI allow to use relative path in resources, pass the device handle
to acpi_get_gpiod() to allow resolving such path.

Signed-off-by: Alban Bedel <alban.bedel@lht.dlh.de>
Acked-by: Mika Westerberg <westeri@kernel.org>
Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The answer is **YES** for this tree (v7.3.6). The patch is a 6-line fix
that lets firmware with relative GPIO controller paths work, and it
leaves absolute-path lookups exactly as they were.

## What the commit fixes

For each GpioIo/GpioInt resource, `acpi_get_gpiod()` resolves the GPIO
controller path from the resource with `acpi_get_handle(NULL, path,
...)`. ACPICA rejects a relative path when the parent is NULL; its own
comment says "Relative path with null prefix is disallowed" and it
returns `AE_BAD_PARAMETER`. So a resource naming its controller as
`"^GP01"` or `"GPO0"` always fails with `-ENODEV`. The fix passes the
handle of the device whose `_CRS` is being walked as the parent. I2C
(since 2015) and serdev already resolve ResourceSource this way.

Consequences on this tree today:
- **`_CRS` fallback lookups:** the `-ENODEV` reaches the driver.
  `gpiod_not_found()` only treats `-ENOENT` as "not found", so even
  `gpiod_get_optional()` fails and the driver's probe fails.
- **GpioInt interrupts:** `acpi_dev_gpio_irq_wake_get_by()` returns the
  same error, so the device gets no IRQ.
- **`_DSD`-named GPIOs:** the GPIO is silently missing.

## Phase walkthrough

**Phase 1: commit message**
- Record: subsystem `gpiolib: acpi`; verb "Fix"; intent is to let
  relative ResourceSource paths resolve.
- Record: tags are the author's SoB (Alban Bedel), `Acked-by: Mika
  Westerberg` (the ACPI GPIO maintainer), and a SoB from Andy Shevchenko
  (maintainer, applied it). There is no Reported-by, Tested-by, Link,
  Fixes or Cc: stable.
- Record: the body says ACPI allows relative paths and the fix passes
  the device handle so they can be resolved. It names no symptom and no
  affected kernel versions.
- Record: it is labelled a fix outright; nothing is disguised.

**Phase 2: the diff**
- Record: one file, +6/−4. `acpi_get_gpiod()` gains an `acpi_handle
  parent` argument, and its only caller, `acpi_populate_gpio_lookup()`,
  passes `acpi_device_handle(info->adev)`. The kernel-doc is updated
  too.
- Record: before, any relative path gave `AE_BAD_PARAMETER` and then
  `-ENODEV`. After, the path resolves against the device's scope.
- Absolute paths (`\...`) are unaffected: ACPICA starts from the root
  and ignores the parent.
- Record: this is a logic/firmware-compatibility bug.
- Record: the fix is obviously correct and minimal. `info->adev` is
  already dereferenced unconditionally a few lines later
  (`&info->adev->dev`), so it can't be NULL here. If the handle were
  NULL, behaviour would simply be the same as before.

**Phase 3: history**
- Record: blame shows `acpi_get_handle(NULL, path, ...)` dates from
  `e29482e848795` (Mathias Nyman, Nov 2012, about v3.8). The limitation
  has existed in every tree since then, including this one.
- Record: there is no Fixes: target to follow.
- Record: upstream it is `3fd4bf93d586c`, first in v7.4-rc1. It is a
  standalone v1 patch with no prerequisites.
- Record: the author is not a regular contributor here. The same day he
  sent the SPI counterpart, `4825287f6d234` ("spi: Fix ACPI SPI
  resources using relative path"), which is upstream but not in 7.3.6.
  It is independent and not needed by this commit.

**Phase 4: mailing list**
- Record: `b4 dig -a` finds a single revision, v1 (msgid
  `20261001152343.1995157-1-alban.bedel@lht.dlh.de`).
- Record: the thread has Mika's Ack, then Andy asking "do you have IRL
  case, or is it for the to be productised platform?" There is no reply
  from the author in the thread. Andy applied it on 2026-10-15.
- Record: there were no NAKs and nobody nominated it for stable.
  Searching lore for the subject found no stable discussion.
- Record: the recipients were the right people: linux-gpio, linux-acpi,
  Mika, Andy, Linus Walleij and Bartosz.

**Phase 5: code reach**
- Record: the only caller is `acpi_populate_gpio_lookup()`, reached from
  `acpi_gpio_resource_lookup()`.
- Record: that is reached from `acpi_find_gpio()` (every `gpiod_get*()`
  on an ACPI device) and `acpi_dev_gpio_irq_wake_get_by()` (GpioInt
  IRQs, including I2C client IRQs). Both run during device probe.
- Record: ACPICA's `acpi_get_handle()` explicitly supports "Parent +
  Relative pathname". I2C and serdev pass `lookup->device_handle`. SPI
  and int3472 still pass NULL.

**Phase 6: this tree**
- Record: `git describe` gives v7.3.6. The pre-image blob
  `220f0ac4204ef` is identical to this tree's file, and `git apply
  --check` succeeds, so it applies cleanly.
- Record: no other fix for this is already in the tree.

**Phase 7: subsystem**
- Record: GPIO ACPI glue is IMPORTANT tier, used by every x86/ARM64 ACPI
  system with GPIO-described devices.
- Record: the file is actively maintained; there were recent bounds-
  checking fixes.

**Phase 8: impact and risk**
- Record: only systems whose firmware (or user-loaded SSDT overlays)
  uses relative controller paths are affected. How common that is in
  shipped firmware is unknown.
- Record: the trigger is deterministic at probe time, not a race, and
  not triggerable by an unprivileged user.
- Record: the failure is a device that doesn't work (probe failure,
  missing IRQ or GPIO). Severity is MEDIUM: there is no crash or
  corruption.
- Record: risk is very low. Only lookups that previously always failed
  change outcome.
- The one behaviour change is that a GPIO which was silently missing may
  now be requested and driven, which is what the firmware asked for.
- Overall the benefit outweighs the risk.

**Phase 9: decision**
1. Obviously correct and tested: PASS. It is trivially verifiable
   against `acpi_get_handle()` semantics and was acked by the
   maintainer.
2. Fixes a real bug: PASS. Spec-legal firmware fails GPIO lookup with a
   hard `-ENODEV`.
3. Important issue: PASS, at a moderate level. It is the
   hardware/firmware enablement kind of failure (device unusable).
4. Small and contained: PASS (+6/−4, one function signature, one call
   site).
5. No new feature or API: PASS. The function is static and the only
   behavioural change is in error cases.
6. Applies to this tree: PASS (clean).
- Exception category: closest to a firmware-compatibility workaround.

**Evidence against:**
- No affected shipping platform is named.
- Andy's "IRL case?" question went unanswered.
- The limitation is about 14 years old rather than a regression.

These are outweighed by how small the fix is, the near-zero risk, the
maintainer ack, and the fact that I2C and serdev already behave this
way.

## Verification
- [Phase 1] Read the commit text: Acked-by Mika Westerberg, applied by
  Andy Shevchenko; no Fixes, Reported-by or stable tags.
- [Phase 2] Diff read: +6/−4 in `drivers/gpio/gpiolib-acpi-core.c`.
  Confirmed `info->adev` is dereferenced unconditionally in the same
  block.
- [Phase 2] Read `drivers/acpi/acpica/nsxfname.c`: a NULL parent plus a
  relative path returns `AE_BAD_PARAMETER`; absolute paths ignore the
  parent.
- [Phase 3] git blame: `acpi_get_handle(NULL, ...)` dates from
  `e29482e848795` (2012) and is present in this tree.
- [Phase 3] Upstream commit `3fd4bf93d586c` is first contained in
  v7.4-rc1.
- [Phase 3] SPI counterpart `4825287f6d234` is upstream and not in
  7.3.6. It is independent and not a prerequisite.
- [Phase 3] I2C precedent `166c2ba398640` (2015) introduced
  `acpi_get_handle(lookup->device_handle, ...)`.
- [Phase 4] `b4 dig -a`: a single v1. Fetched the thread with `lei`:
  Mika's Ack, Andy's unanswered IRL question, the b4 thank-you on
  2026-10-15. No NAKs.
- [Phase 4] lore subject search found no stable-list discussion.
- [Phase 5] `__acpi_find_gpio()` returns the `-ENODEV` to callers;
  `gpiod_get_index_optional()` only swallows not-found errors
  (`gpiod_not_found()`), so the error is fatal to probe;
  `acpi_dev_gpio_irq_wake_get_by()` also returns it.
- [Phase 6] `git rev-parse HEAD:<file>` equals the upstream pre-image
  blob `220f0ac4204ef`; `git apply --check` succeeds.
- UNVERIFIED: the exact ACPI spec wording that ResourceSource may be
  relative. I relied on the commit's claim and on ACPICA explicitly
  supporting parent plus relative path.
- UNVERIFIED: whether any shipping firmware uses relative GPIO
  controller paths. The author's platform was not identified.

**YES**

 drivers/gpio/gpiolib-acpi-core.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpiolib-acpi-core.c b/drivers/gpio/gpiolib-acpi-core.c
index 220f0ac4204ef..f94f456dbe5f3 100644
--- a/drivers/gpio/gpiolib-acpi-core.c
+++ b/drivers/gpio/gpiolib-acpi-core.c
@@ -116,7 +116,8 @@ static int acpi_gpiochip_find(struct gpio_chip *gc, const void *data)
 
 /**
  * acpi_get_gpiod() - Translate ACPI GPIO pin to GPIO descriptor usable with GPIO API
- * @path:	ACPI GPIO controller full path name, (e.g. "\\_SB.GPO1")
+ * @parent:	parent ACPI handle to resolve relative path
+ * @path:	ACPI GPIO controller path name, (e.g. "\\_SB.GPO1" or "^GP01")
  * @pin:	ACPI GPIO pin number (0-based, controller-relative)
  *
  * Returns:
@@ -128,12 +129,12 @@ static int acpi_gpiochip_find(struct gpio_chip *gc, const void *data)
  * controller does not have GPIO chip registered at the moment. This is to
  * support probe deferral.
  */
-static struct gpio_desc *acpi_get_gpiod(char *path, unsigned int pin)
+static struct gpio_desc *acpi_get_gpiod(acpi_handle parent, char *path, unsigned int pin)
 {
 	acpi_handle handle;
 	acpi_status status;
 
-	status = acpi_get_handle(NULL, path, &handle);
+	status = acpi_get_handle(parent, path, &handle);
 	if (ACPI_FAILURE(status))
 		return ERR_PTR(-ENODEV);
 
@@ -733,7 +734,8 @@ static int acpi_populate_gpio_lookup(struct acpi_resource *ares, void *data)
 		if (info->quirks & ACPI_GPIO_QUIRK_ABSOLUTE_NUMBER)
 			desc = gpio_to_desc(agpio->pin_table[pin_index]);
 		else
-			desc = acpi_get_gpiod(agpio->resource_source.string_ptr,
+			desc = acpi_get_gpiod(acpi_device_handle(info->adev),
+					      agpio->resource_source.string_ptr,
 					      agpio->pin_table[pin_index]);
 		lookup->desc = desc;
 		info->pin_config = agpio->pin_config;
-- 
2.53.0

