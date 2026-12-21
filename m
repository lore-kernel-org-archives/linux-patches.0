Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873527;
	b=CSPppgGs6Y6SZgD8PSyzhfdCWEqk2W9jorSoVm7XMCUh6x+tbUG1x88VaKbcEswH4nxu
	 kjSLlS4HjLMQ8DTFQyOaGGyGuUVgWYHPPDzyNxuFdqY7UE+sWbzBeUWDyuUBRDwoonfsB
	 q6MLor3xd2HZhKTl4YQ4vUlxMM0T76L3bg0glF1BGLI5kqo8jy3RbQl69/gJCE9kTHQyd
	 AW0V+LmlnxLf0cDPXeQjA/PcuvaTBmUopmqwwUmPlnGfGlVAD2rOsrTHIqu5AgE6tmJxo
	 MCVb+djz5LaqPVJZwMjoHW/BKX0VGcnoBynQk7TXkMxmdkmroYHxnnUUoDwc7sVjXpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873527;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=uV/pevmZwyzrC/hvZmtpVHuHl2FBRuerhM8M5HlSLgE=;
	b=OB+C0ZHgK4uJesYgdMLJahRadtCSgc9ZzCd3/wF+a7emhaLEod2kFo38IJKzr5Sb1KYj
	 LJb31716xdyx+C3I+XgjDM1WYQcjcOGrb/Vd66DgHxAtW4EL0kt0g2qCwbc9wZSwuVK8i
	 ozRJY5yFcmDX8rRIQ4mHibqvcDkzxJ8gmznf2/0srFxFBauPeRpAitk+1YY8vZwuYDRKW
	 4xPmoB2TtINVTVXLYqQjSnOrJ+3p729wXgAsgekyCXoGM07FnVnOJ13jpoym1W+1jpCLu
	 AbcZua/Hs3nX3WMo7K8teA/nLbl800tqhfvfsEIFlcWDAS7ggMH39mS18hjyrdBGsAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNaHy1In;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A5E608DA83;
	Mon, 21 Dec 2026 17:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNaHy1In
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCF0B1F000E7;
	Mon, 21 Dec 2026 17:18:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873526;
	bh=uV/pevmZwyzrC/hvZmtpVHuHl2FBRuerhM8M5HlSLgE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oNaHy1In7NQKby4CQG/q0FsxGot5y/4ZJ29jDG6u3k7m5IImxmL/r8+9KOljV3CEM
	 M6IPYpENsPqCyluJwD4Vd8JPCATG7q8x57UolX5+haaIrzelX4WXfP5WEf0h+SkQ1n
	 ZpkwE/oUI2/Zkxi5kGzYSWAB+2zISREiZoNvdglM0g7t7ToqafHNwzC2Q1VdOiI5eT
	 yyjUoSTOagrS+CGJv2UOJE/OKfyiaGKKm5QgE2NsgWdccHz2ECI+Fwug2ONUSpo+z4
	 KrvwygOEf3h9W8HlPpWQFQEoji+RLll6CiKZ/U8W1iJCcdw+sOeKts4pSjTKBMI8kH
	 4Nh7isKvvjPuA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ridham Khurana <khurana.ridham222@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	t.scherer@eckelmann.de,
	linus.walleij@linaro.org,
	brgl@bgdev.pl,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] gpio: siox: normalize return value of gpio_get()
Date: Mon, 21 Dec 2026 11:51:33 -0500
Message-ID: <20261221171316.1184659-178-sashal@kernel.org>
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

From: Ridham Khurana <khurana.ridham222@gmail.com>

[ Upstream commit 209fcf625880cd1128bc98ca835d4cb5c3b8e136 ]

gpio_siox_get() returns the masked bit from the cached input or output
byte, so for most lines a high level reads back as a value between 2
and 128 instead of 1. The GPIO get callback is expected to return 0 or
1 (or a negative error code).

Since commit 86ef402d805d ("gpiolib: sanitize the return value of
gpio_chip::get()"), gpiolib rejected such values with -EBADE and reads
of a high line failed. Commit ec2cceadfae7 ("gpiolib: normalize the
return value of gc->get() on behalf of buggy drivers") made gpiolib
clamp the value instead, but it now warns on every such read.

Normalize the value returned by gpio_siox_get() to the [0, 1] range.

Signed-off-by: Ridham Khurana <khurana.ridham222@gmail.com>
Link: https://patch.msgid.link/20260922211702.1480614-1-khurana.ridham222@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `209fcf625880` to the checked-out Linux 7.3.6 tree.** On this
tree, reading a high level on 17 of the 20 SIOX GPIO lines makes gpiolib
log a warning before returning the correct value. Polling one of those
lines repeats the warning on every high read. The two-line fix corrects
the driver’s return value and applies cleanly. The historical `-EBADE`
read failure is already resolved in this tree. [SIOX
callback](/home/sasha/linux-cve/drivers/gpio/gpio-siox.c:141) · [GPIO
core read path](/home/sasha/linux-cve/drivers/gpio/gpiolib.c:3414)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `gpio: siox:` is the subsystem prefix. The verb is
*normalize*. The intent is to return a GPIO level from
`gpio_siox_get()`. |
| 1.2 Tags | `Signed-off-by: Ridham Khurana
<khurana.ridham222@gmail.com>` · `Link: https://patch.msgid.link/2026092
2211702.1480614-1-khurana.ridham222@gmail.com` · `Signed-off-by: Bartosz
Golaszewski <bartosz.golaszewski@oss.qualcomm.com>`. These are the
complete trailers. |
| 1.3 Body | The driver returns the selected bit’s numeric weight. The
message identifies `86ef402d805d` as the change that rejected values
above `1`, and `ec2cceadfae7` as the change that warns and clamps them.
It gives no release number, crash trace, or SIOX field report. |
| 1.4 Hidden fix | *Normalize* describes a correctness fix. The GPIO
callback contract explicitly requires `0` for low, `1` for high, or a
negative error. [Callback contract](/home/sasha/linux-
cve/include/linux/gpio/driver.h:346) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/gpio/gpio-siox.c`, one hunk, one
function, two additions and two removals. |
| 2.2 Before and after | On output offsets 12–19, the callback now
converts the selected `setdata[0]` bit to `0` or `1`. On input offsets
0–11, it does the same for the selected `getdata[]` bit. Both changes
are on the normal read path. |
| 2.3 Mechanism | A set bit at position 7 previously returned `128`.
`!!` converts it to `1`. A clear bit still returns `0`. Only offsets 3,
11, and 19 already returned `1` for high. |
| 2.4 Quality | The hunk preserves the byte index, mask, and mutex
scope. Both operands are masked cached bytes, so there is no negative
error to lose through conversion. A compiled comparison passed all 5,120
offset/byte combinations. [Changed function](/home/sasha/linux-
cve/drivers/gpio/gpio-siox.c:141) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Both assignments date to `be8c8facc707d`, the original
SIOX GPIO driver. Ancestry checks place it after v4.19 and in v4.20-rc1,
making v4.20 the first release with the code. It is an ancestor of local
`HEAD`. |
| 3.2 Cited commits | The candidate has no `Fixes:` trailer. I inspected
both commits cited in the body and verified both are ancestors of
`HEAD`. The later commit replaced `-EBADE` with a warning followed by
`!!ret`. |
| 3.3 File history | Recent driver changes renamed the setter
(`d9d87d90cc0b1`, `d5297b0f861a1`) and converted the IRQ chip
(`5ff8240e47de3`). The getter’s two assignments survived those changes.
|
| 3.4 Author | Ridham Khurana also authored GPIO fixes for Xilinx and
Zynq. `MAINTAINERS` lists Linus Walleij and Bartosz Golaszewski for
GPIO, and Thorsten Scherer for SIOX. [GPIO
maintainers](/home/sasha/linux-cve/MAINTAINERS:11245) · [SIOX
maintainers](/home/sasha/linux-cve/MAINTAINERS:25127) |
| 3.5 Prerequisites | The candidate uses only the existing expressions
and C logical negation. The local driver matches the candidate’s parent
blob exactly. No prerequisite or adaptation is needed. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched by exact patch ID. `-a` found one
revision, v1. The retrieved thread contains the submission and Bartosz
Golaszewski’s acceptance, with no objection, change request, or stable
nomination. [Submission](https://patch.msgid.link/20260922211702.1480614
-1-khurana.ridham222@gmail.com) · [Maintainer
reply](https://lists.openwall.net/linux-kernel/2026/09/23/944) |
| 4.2 Review | `b4 dig -w` confirmed that both GPIO maintainers, the
SIOX maintainer, the Pengutronix Kernel Team, `linux-gpio`, and `linux-
kernel` were recipients. Bartosz replied. The thread contains no
independent review or testing endorsement. |
| 4.3 Report and testing | The author reported an arm64 module build
with `CONFIG_GPIO_SIOX=m` on `next-20260922` and explicitly said
hardware testing was not performed. The bug search found the patch and
reply. The number of affected installations is unverified. [Author’s
test note](https://lists.openwall.net/linux-kernel/2026/09/22/3107) |
| 4.4 Series | The maintainer identified it as `[1/1]`. The revision and
author/subject searches found no companion patch. |
| 4.5 Stable discussion | Stable-list searches for the SIOX subject and
diagnostic found no matching discussion. The earlier generic core
workaround carried a stable nomination of its own. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Function | `gpio_siox_get()` is the only modified function. |
| 5.2 Callers | `gpio_siox_probe()` registers it as `gc->get` on a
sleep-capable, 20-line chip. Gpiolib invokes it through `gpiochip_get()`
for single reads and for array reads using the per-line fallback. SIOX
registers no `get_multiple` callback. [Registration](/home/sasha/linux-
cve/drivers/gpio/gpio-siox.c:217) · [Array fallback](/home/sasha/linux-
cve/drivers/gpio/gpiolib.c:3473) |
| 5.3 Callees | The getter calls `gpiochip_get_data()`, locks
`ddata->lock`, reads the cache, and unlocks. It performs no bus
transaction. |
| 5.4 Userspace path | `GPIO_V2_LINE_GET_VALUES_IOCTL` →
`linereq_get_values()` → `gpiod_get_array_value_complex()` →
`gpio_chip_get_multiple()` → `gpiochip_get()` → `gpio_siox_get()`. The
ioctl permits reads of requested input and output lines. [Ioctl
dispatch](/home/sasha/linux-cve/drivers/gpio/gpiolib-cdev.c:1450) ·
[Read implementation](/home/sasha/linux-cve/drivers/gpio/gpiolib-
cdev.c:1256) |
| 5.5 Similar patterns | `cgbc_gpio_get()` also returns `!!(val &
BIT(offset))`. Within SIOX, the interrupt-processing code uses raw masks
only as truth tests, where their numeric weight does not affect the
result. [CGBC getter](/home/sasha/linux-cve/drivers/gpio/gpio-cgbc.c:36)
· [SIOX interrupt handling](/home/sasha/linux-cve/drivers/gpio/gpio-
siox.c:38) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected tree | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The Makefile agrees. Both original masked returns are
present. The workspace `.config` disables GPIOLIB and SIOX, so this
configuration cannot exercise the driver. The source-tree decision
covers supported builds that enable it. |
| 6.2 Application | `git apply --check --verbose` passed. The local file
and the candidate parent both have blob ID `958034b9f3f33`. |
| 6.3 Existing mitigation | Local `gpiochip_get()` emits
`gpiochip_warn()` and then clamps values above `1`. This protects the
returned level but leaves the repeated diagnostic. The local driver
history contains no equivalent getter fix. [Core
mitigation](/home/sasha/linux-cve/drivers/gpio/gpiolib.c:3421) |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this change. It affects the SIOX
fixed-direction GPIO driver. `CONFIG_GPIO_SIOX` depends on `SIOX`.
[Driver configuration](/home/sasha/linux-cve/drivers/gpio/Kconfig:703) |
| 7.2 Activity | The latest 20 local `drivers/gpio/` commits include
core and driver fixes through November 23, 2026. The latest change to
`gpio-siox.c` itself was the August 2025 setter rename. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using the SIOX GPIO driver and hardware.
Kernel GPIO consumers can reach the getter, as can userspace with GPIO
character-device support and access to a requested line. |
| 8.2 Trigger | A read of a cached high level on any of the 17 affected
offsets. It is deterministic. A process holding a valid line-request
file descriptor can issue the read without a capability check in the
get-values handler. |
| 8.3 Severity | **MEDIUM** for repeated kernel warnings during ordinary
polling. `gpiochip_warn()` expands to ordinary `dev_warn()` with no
once-only or rate-limit guard at this call site. Local gpiolib still
returns the correct physical level. [Warning macro](/home/sasha/linux-
cve/drivers/gpio/gpiolib.h:300) |
| 8.4 Trade-off | **Moderate benefit for affected systems, very low
regression risk.** Correcting the callback eliminates a warning on each
qualifying read while preserving the level reported to consumers. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | In favor are the verified contract violation,
repeatable warning, normal userspace read path, clean application, build
report, and exhaustive value test. The limiting factors are the narrow
hardware population and the core’s existing correction of the returned
level. Physical-device behavior and field prevalence remain unverified.
|
| 9.2 Stable rules | **1 PASS** — the conversion is correct by
inspection, build-tested by the author, and value-tested locally. **2
PASS** — ordinary reads trigger the diagnostic. **3 PASS** — repeated
kernel warnings during valid polling are a concrete operational issue of
medium severity. **4 PASS** — two assignments in one function. **5
PASS** — no feature or API addition. **6 PASS** — verified clean
application to v7.3.6. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9) |
| 9.3 Exceptions | None needed. This is a driver correctness fix. |
| 9.4 Decision basis | Fixing the return value at its source removes the
confirmed local symptom with two independently verifiable expression
changes. |

### Verification

- **Phase 1** — Path-limited subject searches located the exact commit
  on `origin/master`. `git show` verified the subject, body, author,
  committer, and all three trailers. The local GPIO header verified the
  return contract.
- **Phase 2** — `git show --numstat -p` verified the sole hunk and
  `+2/−2` scope. I compiled the original and patched callback bodies
  with data-access and mutex stubs. Across 20 offsets and all 256 values
  of the selected byte, 2,176 original results exceeded `1`, spanning 17
  offsets. Every patched result matched the expected bit value.
- **Phase 3** — Line-limited `git blame`, inspection of the introducing
  commit, and `git merge-base --is-ancestor` established provenance and
  release bounds. Both cited core diffs and their local ancestry were
  checked. Path-limited file, function, and author histories plus
  `MAINTAINERS` verified related changes and roles.
- **Phase 4** — `b4 dig -c`, `-a`, `-w`, and `-m` verified patch
  identity, revisions, recipients, and the two-message thread. Direct
  lore web fetches failed and direct search requests returned HTTP 403.
  The b4 archive retrieval and public mailing-list mirror supplied the
  messages. After initializing b4’s configuration, the archive subject
  and diagnostic searches completed, with no SIOX-specific stable match.
- **Phase 5** — `git grep`, source inspection, and the GPIO ioctl
  documentation verified callback registration, sleepable single reads,
  array fallback, userspace dispatch, output readback, and the
  comparison with sibling code.
- **Phase 6** — `git describe`, the Makefile, and tag resolution
  verified the checkout. Blob comparison, `git apply --check`, `git diff
  --check`, and local file history verified applicability. The source
  and `.config` checks distinguished supported configurations from the
  current build.
- **Phase 7** — Kconfig, `MAINTAINERS`, and the latest path-limited GPIO
  and SIOX histories verified the subsystem scope and activity.
- **Phase 8** — The callback test, `ret > 1` branch, logging macro
  expansion, and line-request ioctl verified the trigger, repeated
  warning, and access conditions. Hardware execution and field frequency
  remain unverified.
- **Phase 9** — I checked the six requested criteria against the local
  stable rules and verified the candidate is in mainline ancestry. The
  recommendation rests on the behavior of the checked-out tree.

**YES**

 drivers/gpio/gpio-siox.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-siox.c b/drivers/gpio/gpio-siox.c
index 958034b9f3f33..d60680ace144d 100644
--- a/drivers/gpio/gpio-siox.c
+++ b/drivers/gpio/gpio-siox.c
@@ -148,11 +148,11 @@ static int gpio_siox_get(struct gpio_chip *chip, unsigned int offset)
 	if (offset >= 12) {
 		unsigned int bitpos = 19 - offset;
 
-		ret = ddata->setdata[0] & (1 << bitpos);
+		ret = !!(ddata->setdata[0] & (1 << bitpos));
 	} else {
 		unsigned int bitpos = 11 - offset;
 
-		ret = ddata->getdata[bitpos / 8] & (1 << (bitpos % 8));
+		ret = !!(ddata->getdata[bitpos / 8] & (1 << (bitpos % 8)));
 	}
 
 	mutex_unlock(&ddata->lock);
-- 
2.53.0

