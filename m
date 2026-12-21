Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873521;
	b=AWxvP4lcn8hpXeJvFOLSRL/isgcsGBpZHZ1MA+7LCsJHEUkwpOw8tWnlGKjZ1yNFfCs2
	 p3xols9r6s9hSKNT6cx+hfvWhZy6lI5fQEE57n2r1nGXKsOmitmKmVQpshTKRkOxhIfKL
	 4Mb53OBxjKkX9KW+eVYUpuOFdqgqZBZVEp9VqYJ1/Abh0PdXAcjF9cUkByRA8Y0Al0Le/
	 e0LPOWyLSY7Mbjeb2aIBjJSX14pqYcltyqK/vOcDn5fALVEV7dx0aIRekywwMbvKxPjvQ
	 f1JlOX1YfCdYuwv1Id0Ju9+WWpyt40msyWfhzI44atKwZgfE1QYMhAfxw2JRFvIjNzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873521;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=bDriP35Yf6QIQ01rl0R9AJgp6zJ40/LcTXEj1R29s2s=;
	b=ACwMaKEdv+iiFDpQuJnYdGI3QNaucolz1H6apSqXP0gsDAarzjNrIF1EhFM6tbUakvjc
	 c8V4o5ku3YrPEgHhlvefpJVlgeX6kM73FqCj+OLq7eqBLf5N7lQOHxh0UMBBCATaJzFdK
	 TUEg7wBABRLrvZFlgDClFdBKgKpMjC1Kd4TmQMvJYuYk9gYyTDFYzi8dhUUwv/+pVT/3p
	 OKOJRncKQfbyxyioMxU+ZHdsad5pW/zaBRMtBjYNyAUOzwYRACaj8B70qLtPiUHloE6ej
	 h0qAL5ePYtWpB061ahxATwJQi4IWxlz9uHQDZURTNFLO+GitlqTTjlRpKEmlJ8Vbu6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c03VgTbh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C3B6074F83;
	Mon, 21 Dec 2026 17:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c03VgTbh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB20E1F000DC;
	Mon, 21 Dec 2026 17:18:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873521;
	bh=bDriP35Yf6QIQ01rl0R9AJgp6zJ40/LcTXEj1R29s2s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c03VgTbhEvtXG5nGBmiiUPQWwFardNjuDqw2gOo7M5WuAD8DswG8y5Bs7hLi64GZ1
	 BnGB6uPPaaJxe9U024tD0QA541EFbL2jt1N3CzWrvRyiloDIGmVT0kW+c7y2/OrHxY
	 yn7oaFfSraFVcP/n5WbJCN3cyyNuHAWgP+ZGp/dAO+xCAXK84sBihWH6xkoDgc6pqX
	 y89YF33Abc4dDle2Kaq+lWcwmpMJl3bwsk7jI/OMhaqXGpcmLCCJmO0ESftgHQS98U
	 ldglodjZ27+PiL/qMgKzX9oX+zT74Ze9orlL1cX1qy0CayoChGiq0cftEwzkUlWbCp
	 2mm45ocvaG0mg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Asad Malik <asad.malik@arm.com>,
	Raveendra Talabattula <raveendra.talabattula@arm.com>,
	Liviu Dudau <liviu.dudau@arm.com>,
	Sasha Levin <sashal@kernel.org>,
	james.qian.wang@arm.com,
	mihail.atanassov@arm.com,
	brian.starkey@arm.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/komeda: Set display/writeback clone masks
Date: Mon, 21 Dec 2026 11:51:30 -0500
Message-ID: <20261221171316.1184659-175-sashal@kernel.org>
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

From: Vincenzo Frascino <vincenzo.frascino@arm.com>

[ Upstream commit dc2f9f7fed1a8ea5290f9f60c6310d497e85e666 ]

Since commit 41b4b11da0215 ("drm: Add valid clones check"),
all encoders attached to the same CRTC must advertise
each other through possible_clones.

Komeda creates one writeback connector per CRTC. Allow the writeback
encoder to be cloned only with encoders that can drive the same CRTC,
and update those encoders reciprocally.

Signed-off-by: Asad Malik <asad.malik@arm.com>
Signed-off-by: Vincenzo Frascino <vincenzo.frascino@arm.com>
Co-developed-by: Raveendra Talabattula <raveendra.talabattula@arm.com>
Signed-off-by: Raveendra Talabattula <raveendra.talabattula@arm.com>
Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
Signed-off-by: Liviu Dudau <liviu.dudau@arm.com>
Link: https://patch.msgid.link/20260803142122.4127851-3-raveendra.talabattula@arm.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The writeback-plus-display path on Komeda is rejected in this 7.3.6
tree, and the patch is a small mask fix that restores it. It should be
backported.

This checkout is Linux 7.3.6 (`VERSION`/`PATCHLEVEL`/`SUBLEVEL` in the
Makefile, `git describe` reports `v7.3.6`). The commit is not in this
history. The bug it fixes is.

## Phase 1: Commit message forensics

**Step 1.1.** Record: `[drm/komeda] [Set] display/writeback clone masks
so encoders on one CRTC advertise each other.`

The subject is not worded as “fix”, but the body describes a requirement
the driver fails to meet.

**Step 1.2.** Tags in the commit text:

- Signed-off-by: Asad Malik, Vincenzo Frascino, Raveendra Talabattula,
  Liviu Dudau
- Co-developed-by: Raveendra Talabattula
- Reviewed-by: Liviu Dudau (Komeda maintainer, `MAINTAINERS`)
- Link: `https://patch.msgid.link/20260803142122.4127851-3-
  raveendra.talabattula@arm.com`

No `Fixes:`, no `Cc: stable`, no `Reported-by`, no `Tested-by`. That
absence is expected for this review and is not a reason to reject the
patch. No syzbot report.

The lore copy is `[PATCH v2 2/2]`. The `-3` message id is the cover
(`-1`) plus patch 1 (`-2`) plus this patch.

**Step 1.3.** Record: Since `41b4b11da0215` (“drm: Add valid clones
check”), encoders attached to the same CRTC must list each other in
`possible_clones`. Komeda has one writeback connector per CRTC and never
sets those masks. Symptom: the core clone check rejects a display
encoder and its writeback encoder on that CRTC. No stack trace, no
version range, no reproduction steps in the message. Root cause, as
stated by the author: the reciprocal clone mask is missing.

**Step 1.4.** Record: This is a bug fix written as a setup change, not a
disguised cleanup. It fills in a bitmask the atomic check now requires.

## Phase 2: Diff analysis

**Step 2.1.** Record: One file,
`drivers/gpu/drm/arm/display/komeda/komeda_wb_connector.c`. About +33
lines in `komeda_wb_connector_add()`. No other functions. Single-file,
init-path only.

**Step 2.2.** Record: Before, writeback init allocates the connector,
calls `drm_writeback_connector_init()` with `possible_crtcs =
BIT(drm_crtc_index())`, and leaves `possible_clones` at 0. After, it
sets the writeback encoder’s `possible_clones` to its own bit, then for
every other encoder whose `possible_crtcs` includes this CRTC, ORs that
encoder into the writeback mask and ORs both bits into that encoder’s
mask. Display scanout without writeback is unchanged except that the
display encoder’s mask gains the writeback bit.

**Step 2.3.** Record: Logic/correctness fix. Category is a missing
hardware capability advertisement, not a leak, race, or memory-safety
bug.

What is broken in this tree:

1. `drm_atomic_check_valid_clones()`
   (`drivers/gpu/drm/drm_atomic_helper.c`) returns `-EINVAL` when
   `possible_clones` is non-zero and does not cover every encoder in
   `crtc_state->encoder_mask`. A zero mask is skipped.
2. `drm_mode_config_validate()` runs from `drm_dev_register()` because
   `komeda_kms_driver` has no `.load`. `fixup_encoder_possible_clones()`
   turns a 0 mask into “self only”.
3. The display encoder is created in `komeda_crtc_add()` with
   `possible_crtcs = drm_crtc_mask(crtc)` and `possible_clones` left 0.
   `__drm_encoder_init()` does not clear `possible_crtcs` (the `memset`
   is in `drm_encoder_cleanup()`).
4. `set_best_encoder()` puts every attached connector’s encoder into
   `crtc_state->encoder_mask`. Display plus writeback on one CRTC is two
   bits. After the fixup, neither mask contains the other, so the check
   fails.
5. `komeda_kms_check()` always calls
   `drm_atomic_helper_check_modeset()`, which calls the clone check
   whenever `drm_atomic_crtc_needs_modeset()` is true (mode, active, or
   connectors changed). Enabling writeback changes the connector set.

`komeda_wb_encoder_atomic_check()` already rejects writeback on an
inactive CRTC, so the useful case is writeback of an active display
pipeline. That is the case this check rejects.

**Step 2.4.** Record: The fix matches the rule in
`validate_encoder_possible_clones()`: non-zero masks must include the
encoder itself, and the relationship must be reciprocal. Komeda has one
display encoder per CRTC (`komeda_kms_setup_crtcs()` /
`komeda_crtc_add()`), so the loop does not have to make two display
encoders clones of each other. It runs after
`drm_writeback_connector_init()`, so `drm_encoder_mask()` is valid, and
before `drm_dev_register()`, so the later fixup will not overwrite a
non-zero mask. Regression risk is low: normal single-encoder scanout
still passes, and cross-CRTC encoders are skipped because their
`possible_crtcs` do not overlap.

## Phase 3: Git history

**Step 3.1.** Record: `git blame` on `komeda_wb_connector_add()` shows
the writeback connector path from `5d51f6c0da1b5` (2019-05-23, James
Qian Wang). `possible_crtcs` for the writeback encoder was narrowed to
one CRTC in `57b8280a0a416` (2022). The clone check that makes the
missing mask fatal is `41b4b11da0215` (2025-01-08). `git merge-base
--is-ancestor 41b4b11da0215 HEAD` succeeds, so that check is in this
tree.

**Step 3.2.** Record: No `Fixes:` tag. The commit the message cites,
`41b4b11da0215`, is present. It only adds the check; it does not update
Komeda.

**Step 3.3.** Record: Recent Komeda history includes the sibling
`ffe01b8069f01` (“drm/komeda: Fix bits parsing of GLB_CORE_ID”), already
in this tree, plus older writeback and logging fixes. Nothing else sets
`possible_clones` under `drivers/gpu/drm/arm/display/komeda/`. The same
class of fix is already in this tree for VKMS: `934452cbb16e1`
(“drm/vkms: Add writeback encoders as possible clones”), an ancestor of
HEAD. Its message says writeback capture broke when `41b4b11da0215`
landed because `possible_clones` was left as self-only. Komeda is the
same shape.

**Step 3.4.** Record: Author of the committed text is Vincenzo Frascino,
with Raveendra Talabattula as co-developer. Liviu Dudau, the listed
Komeda maintainer, reviewed it and applied it. Talabattula’s other
Komeda commit in this tree is the unrelated `GLB_CORE_ID` parse fix.

**Step 3.5.** Record: Standalone. Series patch 1/2 only changes
`MALIDP_CORE_ID_*` in `malidp_product.h` and is already applied here as
`ffe01b8069f01`. This patch does not depend on it. `drm_crtc_mask`,
`drm_encoder_mask`, and `drm_for_each_encoder` all exist. The
surrounding function still uses `kzalloc_obj()`, so the patch context
matches this tree.

## Phase 4: Mailing list

`b4 dig -c <sha>` was not run: this commit object is not in HEAD, so
there is no local SHA to digest. The thread was taken from the lore raw
mbox for `20260803142122.4127851-1-raveendra.talabattula@arm.com`.

**Step 4.1.** Record: https://lore.kernel.org/dri-
devel/20260803142122.4127851-1-raveendra.talabattula@arm.com/ (v2, 3 Aug
2026). Cover letter: “DRM clone-mask validation can reject Komeda
display + writeback configurations.” v2 changes, from the cover: drop a
global encoder walk in favor of per-CRTC setup, and include each
encoder’s own bit. Liviu Dudau replied the same day, asked to drop one
paragraph that referred to unmerged code, gave `Reviewed-by`, and said
he would push it to drm-misc-next. Vincenzo Frascino agreed. No NAK. No
`Cc: stable` suggestion. The committed message matches that edit.

**Step 4.2.** Record: Recipients on the cover include Liviu Dudau,
Maarten Lankhorst, Maxime Ripard, Thomas Zimmermann, David Airlie,
Simona Vetter, and the Komeda authors. The maintainer reviewed this
patch.

**Step 4.3.** Record: No bugzilla, syzbot, or `Reported-by` link. The
report is the authors’ description of the check rejecting
display+writeback. No user count is available.

**Step 4.4.** Record: v2 is two independent patches. Patch 1 is already
in this tree. Patch 2 is this commit. v1 itself was not retrieved; the
cover letter is the record of what review changed.

**Step 4.5.** Record: No stable-list discussion was retrieved (lore HTML
search is blocked by the anti-bot page; the raw thread has no stable
nomination).

## Phase 5: Call chain

**Step 5.1.** Record: Only `komeda_wb_connector_add()` is modified.

**Step 5.2.** Record: Caller is `komeda_kms_add_wb_connectors()`, called
once from `komeda_kms_attach()` during probe, only when
`kcrtc->master->wb_layer` is set. Not an interrupt or syscall hot path.
The masks are then read on later atomic commits by
`drm_atomic_check_valid_clones()`.

**Step 5.3.** Record: The new code calls `drm_crtc_mask()`,
`drm_encoder_mask()`, and `drm_for_each_encoder()`. The existing
function still calls `drm_writeback_connector_init()` and
`drm_connector_helper_add()`.

**Step 5.4.** Record: Reachable from userspace. `DRM_IOCTL_MODE_ATOMIC`
goes through `komeda_kms_check()` → `drm_atomic_helper_check_modeset()`
→ `drm_atomic_check_valid_clones()`. Attaching the writeback connector
to an active CRTC that already has the pipeline encoder sets both bits
in `encoder_mask`. Needs DRM master (the compositor), not an arbitrary
unprivileged process.

**Step 5.5.** Record: VKMS in this tree already does the same reciprocal
writeback/display clone setup (`vkms_output.c`, `vkms_writeback.c`). No
other Komeda encoder sets `possible_clones`.

## Phase 6: This tree

**Step 6.1.** Record: The buggy code is here.
`komeda_wb_connector_add()` does not set `possible_clones`. The clone
check and the zero-mask fixup are both in this tree. The bug has been
live here since the clone check was merged (January 2025), on writeback
support that dates to 2019. `CONFIG_DRM_KOMEDA` is the Arm Komeda/D71
driver (`drivers/gpu/drm/arm/display/Kconfig`).

**Step 6.2.** Record: Clean apply expected. The function body matches
the patch context, including `kzalloc_obj()`.

**Step 6.3.** Record: `git log --grep='writeback clone' --
drivers/gpu/drm/arm/display/komeda/komeda_wb_connector.c` is empty. No
other fix for this bug is in the file.

## Phase 7: Subsystem

**Step 7.1.** Record: DRM KMS, Arm Komeda. Criticality: PERIPHERAL (one
display IP), but it is a real modeset driver, not staging.
`CONFIG_DRM_KOMEDA` depends on `DRM && OF && COMMON_CLK`.

**Step 7.2.** Record: Still maintained. This tree has Linlon-D6 support
and the November 2026 `GLB_CORE_ID` backport. Not a dead driver.

## Phase 8: Impact and risk

**Step 8.1.** Record: Driver-specific. Users of Komeda pipelines that
expose a writeback layer (`wb_layer`). Primary scanout without writeback
keeps working.

**Step 8.2.** Record: Deterministic, not a race. Any modeset that places
the pipeline encoder and the writeback encoder on the same CRTC fails.
That is the normal screenshot/capture-while-scanning-out case. Writeback
alone, with only one encoder in the mask, still passes the self-only
check. A session with DRM master can trigger it; it is not an
unprivileged privilege-escalation bug.

**Step 8.3.** Record: Failure mode is
`drm_atomic_helper_check_modeset()` returning `-EINVAL`. The commit is
rejected. No oops, hang, corruption, or info leak. Severity: MEDIUM as a
kernel bug class, and a hard break of an existing hardware feature.

**Step 8.4.** Record: Benefit is restoring writeback-plus-display on
this hardware. Risk is low: one function, bitmask only, maintainer-
reviewed, same pattern as the VKMS fix already in this tree. Benefit
outweighs risk.

## Phase 9: Synthesis

For backporting:

- The failure is deterministic and present in 7.3.6.
- It breaks the writeback use the driver itself requires an active CRTC
  for.
- The same regression was already fixed for VKMS in this tree.
- The patch is small, local, and matches the core’s own clone-mask
  rules.
- The Komeda maintainer reviewed it. The series partner patch is
  unrelated and already applied. The code applies as written.

Against:

- Not a crash, deadlock, corruption, or security bug.
- No user `Reported-by` and no `Tested-by`.
- Only Komeda writeback users hit it. Display without writeback still
  works.
- `possible_clones` is visible to userspace; the change corrects that
  advertisement rather than adding an API.

Unresolved: the mainline SHA of this patch was not located in HEAD (the
sibling upstream commit `ec902de02217` is in the object store but is not
an ancestor). v1 mail was not fetched. No stable-list thread was found.

Stable rules checklist:

1. Obviously correct and tested? PASS on inspection against
   `drm_atomic_check_valid_clones()` and
   `validate_encoder_possible_clones()`. Maintainer reviewed. No
   separate `Tested-by`.
2. Fixes a real bug that affects users? PASS. Display plus writeback
   atomic commits fail with `-EINVAL`.
3. Important? PASS as an “oh, that’s not good” functional break of
   existing hardware behavior, not as a panic or security fix.
4. Small and contained? PASS. About 33 lines, one function.
5. No new features or APIs? PASS. Sets an existing encoder field.
6. Applies to this tree? PASS. The function and helpers are here; the
   cited clone check is here.

Not a device-id, quirk, DT, build, or documentation exception. It
qualifies as a straight bug fix.

**YES**

 .../arm/display/komeda/komeda_wb_connector.c  | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/gpu/drm/arm/display/komeda/komeda_wb_connector.c b/drivers/gpu/drm/arm/display/komeda/komeda_wb_connector.c
index 41cc3e080dc9c..4872253a24498 100644
--- a/drivers/gpu/drm/arm/display/komeda/komeda_wb_connector.c
+++ b/drivers/gpu/drm/arm/display/komeda/komeda_wb_connector.c
@@ -143,12 +143,17 @@ static int komeda_wb_connector_add(struct komeda_kms_dev *kms,
 	struct komeda_wb_connector *kwb_conn;
 	struct drm_writeback_connector *wb_conn;
 	struct drm_display_info *info;
+	struct drm_encoder *encoder;
+	struct drm_encoder *wb_encoder;
 	u32 *formats, n_formats = 0;
+	u32 crtc_mask;
 	int err;
 
 	if (!kcrtc->master->wb_layer)
 		return 0;
 
+	crtc_mask = drm_crtc_mask(&kcrtc->base);
+
 	kwb_conn = kzalloc_obj(*kwb_conn);
 	if (!kwb_conn)
 		return -ENOMEM;
@@ -176,6 +181,34 @@ static int komeda_wb_connector_add(struct komeda_kms_dev *kms,
 		return err;
 	}
 
+	wb_encoder = &wb_conn->encoder;
+
+	/*
+	 * The writeback connector is associated with a single CRTC. Make its
+	 * encoder clone-compatible only with encoders that can drive that CRTC.
+	 *
+	 * possible_clones must contain the encoder's own bit whenever it is
+	 * non-zero. Add both the encoder itself and the writeback encoder when
+	 * updating the reciprocal clone relationship.
+	 */
+	wb_encoder->possible_clones = drm_encoder_mask(wb_encoder);
+
+	drm_for_each_encoder(encoder, &kms->base) {
+		u32 encoder_mask;
+
+		if (encoder == wb_encoder)
+			continue;
+
+		if (!(encoder->possible_crtcs & crtc_mask))
+			continue;
+
+		encoder_mask = drm_encoder_mask(encoder);
+
+		wb_encoder->possible_clones |= encoder_mask;
+		encoder->possible_clones |= encoder_mask |
+					    drm_encoder_mask(wb_encoder);
+	}
+
 	drm_connector_helper_add(&wb_conn->base, &komeda_wb_conn_helper_funcs);
 
 	info = &kwb_conn->base.base.display_info;
-- 
2.53.0

