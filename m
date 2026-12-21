Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874049;
	b=fBlytXiYa7l3Tva/nY1zLw56FAgzvBzZnjJevMuOfkHNi/N4nNWHggD78hnknyJp4gC+
	 uSc7+UNYxpFO5rNZjGF9Av+WtMraAlR5GN8vcGxs6yxJFfnu8cICBNivDL3QRbsEoHpCo
	 T/eAyJWAqXdLFcBVCUf70sc7rhA1H4TU4pJqoc7p6uH3ZhgVYhEA9mfrpid/mCtvcftRA
	 qDVCjjD2qQxvxshsUn5klPFvTDmYlro0yiu/u3ys1OHjPdIWsI3iZPtrygQykSQ63z0U+
	 dpIDUQj4IUBjlwodnmuqlCRIoduM/D70BFxTwFDQa3KyF2W1hSltllkMPd8NiHHqloA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874049;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=7Xvxw35Gs9crsvR2UjQOIO4YCtf0g6U7qGvOUnbXurg=;
	b=c0qiO1SeYI3fsN+GKt2HzEmarlDtKAgVRh9l+pWcOLXSJj9Y+0aAgTroxcins3WOyzMC
	 +DhP+vEu+BsUn46vHrG2Ezb1LYqibfc4plt7ufgv1PLXCKjR0yUoY1eR4TwFmxe6I9m+L
	 t0a3GqP51bZ8suCH4dVGdpC5zpZSqAeIOIJ2GD0onAlN04cnzHi1obHkv4hNdajXZ1Nm5
	 r6GR+qga7LC5qExM+1NVPOHgzBCO5N8pt0Psc0jG+Y1DjWDXgwlEHwzcwFjLoFyEsus5X
	 LC+aEbKDJAcvd20XbvEhc1td1kStvhfjRu4PsZ2GIhwuYM3GlUBqSzfRkEOxaBVMYEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXFabuZn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06574608F748;
	Mon, 21 Dec 2026 17:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXFabuZn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B0651F000E8;
	Mon, 21 Dec 2026 17:27:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874048;
	bh=7Xvxw35Gs9crsvR2UjQOIO4YCtf0g6U7qGvOUnbXurg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cXFabuZnoptii6lqwDTtyQHwXkoKIYPew4UiruPcWF60J4kkbhqcxTzkPB2qhhqeW
	 noQQM3r0O1GLOLt6ETPzCmzVomOeO1SfACI9qITtUKuuLj0sxIC2gAzEXH5isxp1vm
	 ToBiRqWmBkgxxvpsT3LDEDfIAjGnsCAVkNw7E4NuW0Gybg6hz6X22qzD4OKBHM0yf+
	 0UEvjHPFALL5kGrlGfhfWPtrMv2A+aRz1+j1qEq4JIrnlilJmTEEZIyIFJPgfRkDGU
	 9JELynu7hx1AdJEX4vAOIYqg/TLG6J9wHtUQzeF9FXEDfnCaHo/vD0pWptIP05Vz43
	 KGD8TxgCu+Ufw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Sasha Levin <sashal@kernel.org>,
	linus.walleij@linaro.org,
	brgl@bgdev.pl,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] docs: gpio: note lineinfo padding must be zero filled
Date: Mon, 21 Dec 2026 11:56:06 -0500
Message-ID: <20261221171316.1184659-451-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>

[ Upstream commit f0756b6ebd923d5fefe2d18a6f948fa5ce69db44 ]

GPIO_V2_GET_LINEINFO_IOCTL and GPIO_V2_GET_LINEINFO_WATCH_IOCTL reject
non-zero lineinfo.padding with -EINVAL; align the uapi comment with
gpio_v2_line_request.padding.

Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Jonathan Corbet <corbet@lwn.net>
Message-ID: <20260831143125.151360-4-ivanrwcm25@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `f0756b6ebd923` to the checked-out Linux 7.3.6 tree.** Both
GPIO v2 line-info ioctls return `EINVAL` when any byte of
`gpio_v2_line_info.padding` is nonzero. The local header tells callers
only that the field is reserved. The patch documents the missing
requirement, applies cleanly, and produces byte-identical preprocessed
C. [Local UAPI comment](/home/sasha/linux-
cve/include/uapi/linux/gpio.h:221) · [Kernel
validation](/home/sasha/linux-cve/drivers/gpio/gpiolib-cdev.c:2351)

### Phase 1 — Commit message

- **1.1 Record:** The prefix is `docs: gpio:` and the verb is “note.”
  The stated intent is to document the zero-fill requirement for line-
  info padding.
- **1.2 Record:** The complete trailers are `Signed-off-by: Iván
  Ezequiel Rodriguez <ivanrwcm25@gmail.com>`, `Reviewed-by: Bartosz
  Golaszewski <bartosz.golaszewski@oss.qualcomm.com>`, `Signed-off-by:
  Jonathan Corbet <corbet@lwn.net>`, and `Message-ID:
  <20260831143125.151360-4-ivanrwcm25@gmail.com>`.
- **1.3 Record:** The body identifies both affected ioctls, the rejected
  input, the `-EINVAL` result, and the existing
  `gpio_v2_line_request.padding` comment as the model. It gives no
  affected version, crash trace, or user report. [Original submission](h
  ttps://lore.kernel.org/all/20260831143125.151360-4-
  ivanrwcm25@gmail.com/)
- **1.4 Record:** This is an explicit documentation fix. The omission
  matters because the kernel reads and validates the padding supplied by
  the caller, even for an operation that returns line information.

### Phase 2 — Diff

- **2.1 Record:** One file, `include/uapi/linux/gpio.h`, changes by one
  insertion and one deletion. The sole hunk edits the kernel-doc for
  `struct gpio_v2_line_info`. It modifies no function.
- **2.2 Record:** The field description changes from “reserved for
  future use” to “reserved for future use, must be zero filled.” The
  declaration remains `__u32 padding[4]`.
- **2.3 Record:** The defect is an incomplete userspace API contract.
  The driver copies the structure from userspace and checks the entire
  padding array before looking up the line or installing a watch.
  [Validation and watch setup](/home/sasha/linux-
  cve/drivers/gpio/gpiolib-cdev.c:2351)
- **2.4 Record:** The wording matches the check exactly. I tested the
  documentation with `kernel-doc -Werror` before and after applying the
  patch to a copy of the local header. Only the intended field
  description changed. The C preprocessor output was identical.

### Phase 3 — Git history

- **3.1 Record:** Blame traces the incomplete comment to `b53911aa872db`
  and the original padding rejection to `aad955842d1cd`. Both first
  appeared in the v5.10 development cycle and are ancestors of this
  checkout. `e106b1dd38e72` later expressed the same test using
  `mem_is_zero()`.
- **3.2 Record:** There is no `Fixes:` trailer to follow. Inspection of
  `aad955842d1cd` independently confirmed that both ioctl variants
  originally rejected nonzero padding.
- **3.3 Record:** The local header history includes earlier
  documentation corrections, including `f61d3f0c6912c` for line-info
  flags. The candidate was submitted as patch 3 of 7. Its one-line
  change stands alone.
- **3.4 Record:** Iván Ezequiel Rodriguez also contributed the separate
  GPIO HTE error-handling change `cf176c115497b`. The local
  `MAINTAINERS` lists reviewer Bartosz Golaszewski for GPIO and
  signatory Jonathan Corbet for documentation. [GPIO
  maintainers](/home/sasha/linux-cve/MAINTAINERS:11245) · [Documentation
  maintainers](/home/sasha/linux-cve/MAINTAINERS:7793)
- **3.5 Record:** The patch references no prerequisite commit. Its
  complete header preimage matches the local `HEAD` blob, and the
  behavior it describes already exists here.

### Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig` matched patch 3/7 by patch ID. Its revision
  search found v1. A focused lore subject search returned the submission
  and Golaszewski’s review. The thread contained no objection or stable
  nomination for this hunk. [Patch and review thread](https://lore.kerne
  l.org/all/20260831143125.151360-4-ivanrwcm25@gmail.com/)
- **4.2 Record:** `b4 dig -w` confirmed that Golaszewski, Corbet,
  `linux-gpio`, `linux-doc`, and `linux-kernel` were included.
  Golaszewski explicitly supplied `Reviewed-by`. [Reviewer
  reply](https://lore.kernel.org/all/CAMRc=McKksaZxMw79fZFKjX-
  KKXknbf9Neskxd=Cp7KMjjjcaQ@mail.gmail.com/)
- **4.3 Record:** The cover letter says the author found the mismatch by
  comparing documentation with the implementation on v7.3-rc1. The
  thread supplies no separate incident report or affected-user count.
  [Cover letter](https://lore.kernel.org/all/20260831143125.151360-1-
  ivanrwcm25@gmail.com/)
- **4.4 Record:** Patches 1–6 were documentation corrections. Patch 7
  concerned an HTE error code and was submitted separately. Corbet took
  the documentation changes without patch 7, consistent with the absence
  of a dependency. [Maintainer
  reply](https://lore.kernel.org/all/87mrti70vy.fsf@trenco.lwn.net/)
- **4.5 Record:** Focused stable-archive searches for the subject and
  the combination of the padding field and watch ioctl returned no
  matches. No stable-specific objection or nomination surfaced in those
  searches.

### Phase 5 — Code semantics

- **5.1 Record:** No function changes. The implementation that
  establishes the comment’s correctness is `lineinfo_get()`.
- **5.2 Record:** `gpio_ioctl()` calls `lineinfo_get()` with `false` for
  `GPIO_V2_GET_LINEINFO_IOCTL` and `true` for
  `GPIO_V2_GET_LINEINFO_WATCH_IOCTL`. The compat handler also forwards
  to `gpio_ioctl()`. [Ioctl dispatch](/home/sasha/linux-
  cve/drivers/gpio/gpiolib-cdev.c:2428)
- **5.3 Record:** After `copy_from_user()`, `lineinfo_get()` calls
  `mem_is_zero()` over `sizeof(lineinfo.padding)`. A failed check
  returns `-EINVAL` before descriptor lookup, watch setup, or
  `copy_to_user()`. [Handler](/home/sasha/linux-
  cve/drivers/gpio/gpiolib-cdev.c:2344) · [Zero-test
  implementation](/home/sasha/linux-cve/include/linux/string.h:291)
- **5.4 Record:** Userspace reaches the check through `ioctl()` on an
  accessible `/dev/gpiochipN` file descriptor. The GPIO file operations
  register `gpio_ioctl()` as `.unlocked_ioctl`. The in-tree `lsgpio` and
  `gpio-watch` tools exercise the query and watch paths respectively.
  [File operations](/home/sasha/linux-cve/drivers/gpio/gpiolib-
  cdev.c:2737) · [Query caller](/home/sasha/linux-
  cve/tools/gpio/lsgpio.c:132) · [Watch caller](/home/sasha/linux-
  cve/tools/gpio/gpio-watch.c:42)
- **5.5 Record:** Both tools zero the structure before setting the
  offset. The sibling `gpio_v2_line_request.padding` field already
  documents the same obligation, and the request handler checks it.
  [Request documentation](/home/sasha/linux-
  cve/include/uapi/linux/gpio.h:191) · [Request
  validation](/home/sasha/linux-cve/drivers/gpio/gpiolib-cdev.c:1614)

### Phase 6 — Local applicability

- **6.1 Record:** The Makefile and release commit `1a0388846138e`
  identify this checkout as **Linux 7.3.6**. The incomplete comment and
  both enforcing ioctl paths are present. [Kernel
  version](/home/sasha/linux-cve/Makefile:2)
- **6.2 Record:** `git apply --check` passed. The local header and
  candidate parent share blob `f7cb8ae87df72`. Applying the patch to an
  isolated copy produced the exact candidate postimage. No backport
  adjustment is needed.
- **6.3 Record:** Inspection of the local field and its path-limited
  history found no equivalent correction. The GPIO userspace reference
  imports this kernel-doc, so the edit also reaches the rendered API
  reference. [Documentation inclusion](/home/sasha/linux-
  cve/Documentation/userspace-api/gpio/chardev.rst:97)

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT**, within the GPIO character-device
  userspace interface. The comment serves applications using GPIO v2
  across controllers. The build condition is `CONFIG_GPIO_CDEV`.
  [Kconfig](/home/sasha/linux-cve/drivers/gpio/Kconfig:83) · [Build
  rule](/home/sasha/linux-cve/drivers/gpio/Makefile:10)
- **7.2 Record:** GPIO is actively maintained. The last 20 local
  `drivers/gpio` commits include November 2026 fixes to event-clock
  flags, error propagation, and resource cleanup.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected readers are developers issuing GPIO v2
  line-info queries or watches. Both ioctl reference pages direct them
  to the structure and tell them to set `offset`. [Query
  documentation](/home/sasha/linux-cve/Documentation/userspace-
  api/gpio/gpio-v2-get-lineinfo-ioctl.rst:19) · [Watch
  documentation](/home/sasha/linux-cve/Documentation/userspace-
  api/gpio/gpio-v2-get-lineinfo-watch-ioctl.rst:20)
- **8.2 Record:** Once the input copy succeeds, any nonzero padding byte
  deterministically triggers rejection. A caller with access to the chip
  descriptor can reach the check without a GPIO-specific privilege
  check. Real-world frequency is unverified.
- **8.3 Record:** **LOW severity.** Userspace receives `EINVAL` and gets
  neither the requested information nor a newly installed watch. The
  driver returns before changing watch state.
- **8.4 Record:** The benefit is modest and concrete: callers can learn
  an enforced precondition from the field they must initialize.
  Regression risk is negligible given the exact preimage match, clean
  application, and identical preprocessed C.

### Phase 9 — Synthesis

- **9.1 Record:** The case for backporting is the verified API
  documentation defect, maintainer review, clean application, and
  successful documentation test. The limiting factors are low failure
  severity and the absence of a quantified incident rate. No technical
  prerequisite remains unresolved.
- **9.2 Record:** The local stable rules require user benefit and
  exclude trivial edits without it. This correction tells callers how to
  avoid a specific ioctl failure. [Local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:10)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Both ioctl paths enforce the
wording. Kernel-doc rendered the expected change with warnings treated
as errors. |
| Fixes a real user-facing bug | PASS | The public field description
omits an enforced input requirement. |
| Fixes a serious runtime issue | FAIL | The verified consequence is a
rejected query or watch, with low severity. |
| Small and contained | PASS | One comment line in one header. |
| No new feature or API | PASS | Preprocessed C is byte-identical. |
| Applies to the local tree | PASS | Clean apply and exact postimage
verified. |

- **9.3 Record:** The applicable exception in the requested rubric is
  **documentation correction**.
- **9.4 Record:** The documented requirement is accurate for Linux
  7.3.6, useful to its callers, and independently backportable.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the checkout with `git rev-parse`, the release commit,
and the Makefile. Located the candidate by a path-limited subject search
and checked the full message and trailers with `git show`. |
| 2 | Inspected the complete diff and `--numstat`. Rendered the original
and corrected structure with `kernel-doc -Werror`. Compared all 5,223
bytes of preprocessed C successfully. |
| 3 | Ran targeted blame on the header and handler, inspected the
introducing commits, and checked ancestry against v5.9, v5.10-rc1,
v5.10, and `HEAD`. Reviewed path-limited file, function, and author
histories and checked maintainer roles. |
| 4 | Ran `b4 dig -c`, `-a`, and `-w`. Direct browser opens failed.
Fetched and read the public thread mbox, then checked subject, author,
and stable-list searches with `lei`. Initial `lei` queries exhausted
`/tmp` inodes and succeeded with workspace temporary storage. |
| 5 | Used scoped source searches and direct reads to trace syscall
dispatch, native and compat GPIO handlers, validation order, sibling
checks, and in-tree callers. |
| 6 | Compared Git blobs, ran `git apply --check`, searched local header
history, and verified the kernel-doc inclusion. Initial scratch
validation attempts failed. The successful isolated run checked the
patched file against the exact Git postimage before comparing its
outputs. |
| 7–8 | Read GPIO Kconfig, the build rule, both ioctl reference pages,
and the last 20 subsystem commits. Verified reachability and the failure
result from source. No live hardware ioctl test was performed, and
incident frequency remains unverified. |
| 9 | Read the local stable rules and checked the six criteria against
the diff, source, review thread, and local validation results. |

**YES**

 include/uapi/linux/gpio.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/uapi/linux/gpio.h b/include/uapi/linux/gpio.h
index f7cb8ae87df72..5515b718886ec 100644
--- a/include/uapi/linux/gpio.h
+++ b/include/uapi/linux/gpio.h
@@ -218,7 +218,7 @@ struct gpio_v2_line_request {
  * gpio_v2_line_flag, such as %GPIO_V2_LINE_FLAG_ACTIVE_LOW,
  * %GPIO_V2_LINE_FLAG_OUTPUT etc, added together
  * @attrs: the configuration attributes associated with the line
- * @padding: reserved for future use
+ * @padding: reserved for future use, must be zero filled
  */
 struct gpio_v2_line_info {
 	char name[GPIO_MAX_NAME_SIZE];
-- 
2.53.0

