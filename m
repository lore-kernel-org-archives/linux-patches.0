Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874294;
	b=PdAqqN5sQfii8dtrduAa20RV+fe1eZi4IiEzQGvQ44q5tY7Hf9dkLsEvuIeePFjHXflG
	 PUlz+q8S5gyCAET7Ou20uO+LoK0HjAR+8wFVxijP1BT7TQDvmERKSKv4kZPytNcWzczd+
	 UWhF0DMlzbF4T0xGyCon6UNdYrp3gExbZfLHfWchfIVcUSESWBxYz98eRpZq8Ewn0D5+T
	 CkmY/ClRkuuZmxKe+XNNMnjvZJ+/RE4RcIlil6WOKs9K5QaONpSWuVTUUXrwKqHb8JTKb
	 i17ctTFulDKcWjDRe7wFS4cwpmK5+uDDNBHGZXpCY1k4ikghUDx5KwGH8FiAJ/aKDEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874294;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=po9klEANMKuI7bRFS6zSyQzIcCj5aC4wDr/die91ZHA=;
	b=4d9sYV8RBQpALMxNopiYQIxzyMkapbpL0TZaG8Q8PLRLgyC7qd9OTVF7Bhxvw0QCG4tN
	 xDYJyRTFrJTtCKwz5VitrIHt4GH2ruee/fUpyUv9I1tDDq6JV/B7t4wj/TW1ixKwHM6RW
	 HZytAXul4Nnyz4FX1p4dVjj31aLs+jU/HTvjlGu6ywFMJKDwFuM/MCTeKG7m7zLGvcFok
	 OXM4a4TKdEa/segiZBL+SB2PBXoVEEAMKrYGlBpGuCH0abWtI1dldApaR4uHpkoCw+Afm
	 xz/KjwaJToYM/2CC7cE0BkwqTaST9idIh3kJMDw06PFX9cGEQG7HLUDjDNzJZgTlbcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpyBhUso;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B172C609AAEB;
	Mon, 21 Dec 2026 17:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpyBhUso
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F1861F000E7;
	Mon, 21 Dec 2026 17:31:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874294;
	bh=po9klEANMKuI7bRFS6zSyQzIcCj5aC4wDr/die91ZHA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OpyBhUsoDm4tWCpONDczXqcDS6/tWifxe3wrUND/16klftTHCn30T12A2NqeCDgUX
	 cdGKpp/tnCLVIAbVdZ2DYL+ozJIp7HKcY22BdV/UfnsHgQU2bhmXOt5322XHtdWzY2
	 QB3vuax9g61a+YQn7tWPjTHn5sjKP2WntTYAZyhbdXAo+fiatupf0nFiInL8ymViQk
	 xnZMZIFAPXcRav9H8heV3HQ9+tAUCTziIVsylMM4GEPizXvywhjRc3xiywx8X1ZyHj
	 WSXJzQC2aPBNmmoKM+wO9Jb35IOnmC1MMuWNEqoo0OP7wnNNcyY9AMIHZdst3U9BBC
	 svXoNnYlXYBTw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Akash Sukhavasi <akash.sukhavasi@gmail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	thierry.reding@gmail.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] drm/panel: samsung-s6d16d0: Use mipi_dsi_*_multi(); fix minor bugs
Date: Mon, 21 Dec 2026 11:58:20 -0500
Message-ID: <20261221171316.1184659-585-sashal@kernel.org>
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

From: Akash Sukhavasi <akash.sukhavasi@gmail.com>

[ Upstream commit 70a9079a8288dc60098536a3660d07c521fbb114 ]

The mipi_dsi_dcs_*() functions used by this driver are deprecated
in favour of their _multi() counterparts, as noted in
Documentation/gpu/todo.rst. The _multi() variants record the
first error in a context structure and skip subsequent calls once
an error is set, removing the need to check the return value
after each command. They also log failures internally, making the
per-call dev_err() calls redundant.

Convert prepare(), enable(), disable(), and unprepare() to use
mipi_dsi_dcs_*_multi().

unprepare() previously returned an error if
mipi_dsi_dcs_enter_sleep_mode() failed, skipping RESET assertion
and regulator_disable(). Because drm_panel_unprepare() does not
clear panel->prepared when the callback returns an error,
drm_panel_prepare() would then return early on the next call,
leaving the panel powered and unable to be re-initialised. The
converted code always asserts RESET, disables the regulator, and
returns 0.

Also fix a typo in a comment ("Enabe" -> "Enable").

Signed-off-by: Akash Sukhavasi <akash.sukhavasi@gmail.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Linus Walleij <linusw@kernel.org>
Link: https://patch.msgid.link/20260810-mipi-dsi-s6d16d0-multi-v2-1-8fcdfbf9bbd2@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The unprepare error path in this Samsung S6D16D0 driver is a real stuck-
panel bug on the 7.3.6 tree, and the patch that fixes it applies cleanly
here.

## Phase 1: Commit message forensics

**Step 1.1:** [drm/panel] [Use / fix] Convert `panel-samsung-s6d16d0`
from deprecated `mipi_dsi_dcs_*()` helpers to `mipi_dsi_dcs_*_multi()`,
and fix unprepare so a failed sleep command still powers the panel off.

**Step 1.2:** Tags present:
- Reviewed-by: Neil Armstrong \<neil.armstrong@linaro.org\> (DRM panel
  maintainer)
- Signed-off-by: Akash Sukhavasi \<akash.sukhavasi@gmail.com\> (author)
- Signed-off-by: Linus Walleij \<linusw@kernel.org\> (driver author;
  applied the patch)
- Link: https://patch.msgid.link/20260810-mipi-
  dsi-s6d16d0-multi-v2-1-8fcdfbf9bbd2@gmail.com
- No Fixes:, no Reported-by:, no Tested-by:, no Cc: stable. Absence of
  those tags is expected for this review and is not treated as a
  negative signal.

**Step 1.3:** The body describes two things. The bulk is a
`Documentation/gpu/todo.rst` migration: `_multi()` records the first
error in `mipi_dsi_multi_context.accum_err`, skips later commands, and
logs the failure itself. The actual bug is in `unprepare()`: if
`mipi_dsi_dcs_enter_sleep_mode()` fails, the driver returns that error
and skips reset assertion and `regulator_disable()`.
`drm_panel_unprepare()` then leaves `panel->prepared` set, so the next
`drm_panel_prepare()` bails out and the panel stays powered and cannot
be brought back. A comment typo (`Enabe` → `Enable`) is included. No
stack trace, no affected-version list, no user report.

**Step 1.4:** Yes, this is a bug fix wrapped in an API conversion. The
unprepare early return is a real power-state bug. The `_multi()`
conversion of `prepare()`, `enable()`, and `disable()`, and the comment
typo, do not change those paths' outcomes on this tree.

## Phase 2: Diff analysis

**Step 2.1:** One file, `drivers/gpu/drm/panel/panel-samsung-s6d16d0.c`,
17 insertions and 38 deletions. Functions touched: `s6d16d0_unprepare`,
`s6d16d0_prepare`, `s6d16d0_enable`, `s6d16d0_disable`. Single-file,
contained change.

**Step 2.2:**
- `unprepare()`: before, a failed enter-sleep returned immediately and
  left the regulator enabled and reset deasserted. After, enter-sleep is
  attempted, then reset is always asserted, the regulator is always
  disabled, and the function returns 0.
- `prepare()`: tearing-on and exit-sleep still run in that order. On
  `accum_err`, reset is asserted and the regulator is disabled, then the
  error is returned. That matches the `err_power_off` path already in
  this tree.
- `enable()` / `disable()`: one DCS command each. The error is still
  returned via `accum_err`. Only the `dev_err()` text moves into the
  helper.
- Comment typo only.

**Step 2.3:** Logic / resource-state bug. A failed DSI command during
unprepare skips power-off and, because the DRM panel core keeps
`panel->prepared`, blocks every later prepare. Category: error-path
failure to release a regulator and to clear panel state. Not a UAF,
race, or overflow.

**Step 2.4:** The unprepare change is obviously correct: power-off must
happen even when the sleep command fails, and returning 0 is what lets
the core clear `prepared`. `prepare()` / `enable()` / `disable()` stay
equivalent because each `_multi()` helper calls the same underlying
command, stores a negative return in `accum_err`, and returns
immediately once that is set (`drivers/gpu/drm/drm_mipi_dsi.c`).
Regression risk is low. The patch was compile-tested only; nobody tested
it on the panel.

## Phase 3: Git history

**Step 3.1:** The early return in `s6d16d0_unprepare()` comes from
`ac1d6d74884e` ("drm/panel: Add driver for Samsung S6D16D0 panel",
2018-10-24). The `prepared` flag behavior that makes the error sticky
comes from `d2aacaf07395` ("drm/panel: Check for already
prepared/enabled in drm_panel", 2023-08-01). Both are ancestors of HEAD.
`prepare()`'s power-off-on-error path was added later by `a9f950adfe21`
(2026-07-04), also in this tree. The unprepare bug was not touched by
that commit.

**Step 3.2:** No Fixes: tag. Not applicable. The introducing commit
`ac1d6d74884e` is in this tree.

**Step 3.3:** Recent history of this file is sparse (16 commits total).
The relevant neighbor is `a9f950adfe21` ("drm/panel: samsung-s6d16d0:
Power off on prepare failure"), which fixes the mirror image of this bug
on the prepare path and carries `Fixes: ac1d6d74884e`. That commit is
already in 7.3.6. This patch is standalone (v1→v2 of one patch), not
part of a multi-patch series that must land together.

**Step 3.4:** Akash Sukhavasi is a contributor, not the subsystem
maintainer. The same author landed `263728b4c4d0` ("drm/panel: tdo-
tl070wsh30: Use mipi_dsi_*_multi(); fix minor bugs", 2026-08-06) in this
tree. That commit fixes the same unprepare early-return pattern on a
different panel. Neil Armstrong reviewed this patch; Linus Walleij, who
wrote the S6D16D0 driver, applied it.

**Step 3.5:** No prerequisite commit is missing. `struct
mipi_dsi_multi_context` and `mipi_dsi_dcs_*_multi()` are already in
`include/drm/drm_mipi_dsi.h` and `drivers/gpu/drm/drm_mipi_dsi.c`. The
pre-change blob of the driver file is `54a65abf7e890`, which is the
index line of the patch, so it applies as written.

## Phase 4: Mailing list

**Step 4.1:** v2 submission: https://lore.kernel.org/dri-
devel/20260810-mipi-dsi-s6d16d0-multi-v2-1-8fcdfbf9bbd2@gmail.com/ (10
Aug 2026). v1: https://lore.kernel.org/dri-devel/20260807-mipi-
dsi-s6d16d0-multi-v1-1-c6179f6f3c98@gmail.com/. Revisions: v1 → v2. v2
is what was applied. Neil's v1 comments were readability (keep the `dsi`
local), a comment that `accum_err` is intentionally ignored in
unprepare, and a single return path in prepare. v2 did those. No NAK.
Author note on both versions: "Compile tested only, no hardware
available." Linus Walleij applied it to drm-misc-next and wrote that he
could not test it either. Nobody suggested Cc: stable.

**Step 4.2:** To: Doug Anderson (MIPI DSI `_multi()` maintainer named in
`todo.rst`), Linus Walleij, Neil Armstrong, Jessica Zhang, plus the DRM
maintainer list. Cc: dri-devel, linux-kernel. Neil gave Reviewed-by.
Doug Anderson did not reply on this thread (he did review the earlier
TL070WSH30 conversion).

**Step 4.3:** No Reported-by and no bugzilla/syzbot link. The failure
mode is from code inspection, not a filed report.

**Step 4.4:** Single patch, not a series. v1 review feedback was
addressed in v2. The earlier TL070WSH30 conversion is the same idea on
another driver and is already in this tree; this patch does not depend
on it.

**Step 4.5:** The message-id is not on the stable list (lore raw URL
returns 404). A stable-list search for `s6d16d0` shows only backports of
the prepare-path fix, `a9f950adfe21`, to 5.10, 5.15, 6.1, 6.6, 6.12,
6.18, and 7.2. That is the same driver and the same "leave the supply
on, panel state machine stuck" class. No stable discussion rejected the
unprepare fix.

## Phase 5: Code semantic analysis

**Step 5.1:** `s6d16d0_unprepare`, `s6d16d0_prepare`, `s6d16d0_enable`,
`s6d16d0_disable`. They are installed in `s6d16d0_drm_funcs` and are not
called directly anywhere else.

**Step 5.2:** Callers are the DRM panel core, then the panel bridge:
- `drm_panel_unprepare()` → `panel->funcs->unprepare`
  (`drivers/gpu/drm/drm_panel.c`)
- `panel_bridge_atomic_post_disable()` → `drm_panel_unprepare()`
  (`drivers/gpu/drm/bridge/panel.c` line 186)
- MCDE attaches this panel with `drm_panel_bridge_add_typed()`
  (`drivers/gpu/drm/mcde/mcde_dsi.c`, `mcde_drv.c`)

So the buggy callback runs from atomic post-disable: modeset off and
suspend, not from an ioctl that returns the error to userspace.

**Step 5.3:** Callees: `mipi_dsi_dcs_enter_sleep_mode` (and the `_multi`
wrapper, which calls it), `gpiod_set_value_cansleep`,
`regulator_disable`. Prepare also uses `regulator_enable`, tear-on, and
exit-sleep.

**Step 5.4:** Reachable from userspace modesetting and from
suspend/resume on a board that probes `samsung,s6d16d0`. The only in-
tree users are ST-Ericsson HREF DTs: `arch/arm/boot/dts/st/ste-href-
stuib.dtsi` and `ste-href-tvk1281618-r2.dtsi`, behind `CONFIG_DRM_MCDE`.
The trigger is not the normal path. `mipi_dsi_dcs_enter_sleep_mode()`
has to fail (DSI transfer error). When it does, the display cannot be
prepared again until the `prepared` flag is cleared, which this bug
prevents.

**Step 5.5:** The same early-return-on-sleep-failure pattern was fixed
for `panel-tdo-tl070wsh30` by `263728b4c4d0`, already in this tree.
`s6d16d0_disable()` still returns an error from set-display-off, so
`drm_panel_disable()` can leave `panel->enabled` set. This commit does
not fix that. It does not make the unprepare fix incorrect.

## Phase 6: This tree

**Step 6.1:** Local tree is Linux 7.3.6 (`git describe HEAD` → `v7.3.6`,
Makefile `VERSION = 7`, `PATCHLEVEL = 3`, `SUBLEVEL = 6`). The buggy
unprepare code is present and matches the pre-image of the patch exactly
(blob `54a65abf7e890`). `drm_panel_unprepare()` still does:

```221:226:drivers/gpu/drm/drm_panel.c
        if (panel->funcs && panel->funcs->unprepare) {
                ret = panel->funcs->unprepare(panel);
                if (ret < 0)
                        goto exit;
        }
        panel->prepared = false;
```

and `drm_panel_prepare()` returns immediately when `panel->prepared` is
already set (lines 149–152). The bug's consequence holds on this tree.
The bug dates to the 2018 driver plus the 2023 prepared-flag tracking.

**Step 6.2:** Clean apply. The file has not diverged from the patch
base. `_multi()` helpers this patch calls are already exported.

**Step 6.3:** No earlier fix of the unprepare early return is in this
tree. `a9f950adfe21` only fixed prepare. A comment-only spelling fix
(`f577f7eac5ad`) did not touch this typo (`Enabe` is still in the file).

## Phase 7: Subsystem context

**Step 7.1:** DRM panel driver for one Samsung AMOLED, used by the ST-
Ericsson MCDE display engine. Criticality: PERIPHERAL. It affects HREF
reference boards, not a common laptop or phone panel.

**Step 7.2:** The driver itself is quiet (16 commits since 2018). The
surrounding MIPI DSI helper conversion is active in 2026; this tree
already contains the TL070WSH30 conversion and the S6D16D0 prepare-path
fix.

## Phase 8: Impact and risk

**Step 8.1:** Platform-specific. In-tree compatible `samsung,s6d16d0`
appears only on ST-Ericsson HREF STUIB and TVK boards, driven by
`CONFIG_DRM_MCDE`.

**Step 8.2:** Trigger: DSI `ENTER_SLEEP_MODE` fails inside unprepare,
which runs on atomic post-disable (blank, modeset off, suspend).
Uncommon on a healthy link, realistic on a flaky DSI bus. Not an
unprivileged security boundary. After it fires once, every later prepare
is skipped, so the display stays dead across resume.

**Step 8.3:** Failure mode: regulator left enabled, reset not asserted,
`panel->prepared` stuck true, panel cannot be re-initialized. Not a
panic, not data corruption, not a privilege bug. Severity HIGH for that
board's display (stuck off until reboot or driver reload), MEDIUM as a
kernel-wide issue because the hardware is rare and the trigger is an
error path. The same class of bug on the prepare path of this driver was
accepted into stable (5.10 through 7.2).

**Step 8.4:** Benefit: restores power-off and allows the panel to be
prepared again after a failed sleep command, on hardware whose sibling
bug stable already carries. Risk: low. One file, helpers already in
7.3.6, prepare/enable/disable behavior preserved, only unprepare's error
return changes, and that return is consumed solely by the core's
`prepared` flag (`drm_panel_unprepare()` is void). Benefit outweighs
risk for this tree.

## Phase 9: Synthesis

**Step 9.1:** For: the stuck-prepared / regulator-left-on bug is real
and verified in 7.3.6; it is the unprepare twin of `a9f950adfe21`, which
stable already backported for this driver; the fix is small and the only
behavior change; `_multi()` wrappers are equivalent; the patch matches
the current blob; panel maintainer reviewed it; driver author applied
it. Against: the subject is mostly a `todo.rst` helper migration plus a
comment typo; the author called the bugs minor; compile-tested only, no
hardware, applied to drm-misc-next rather than a fixes branch; the only
users are old ST-Ericsson HREF boards; `disable()` can still stick
`panel->enabled`. Unresolved: no hardware test result exists. That does
not overturn the code-level check. The migration does not add a feature,
and dropping the real unprepare fix because it shares a patch with a
mechanical conversion would leave a bug stable already treated as worth
fixing on the prepare path.

**Step 9.2:**
1. Obviously correct and tested? PASS on correctness by inspection of
   the core and the helpers. Hardware testing is absent; review by Neil
   Armstrong and the trivial control flow are what carry it.
2. Fixes a real bug that affects users? PASS. Failed unprepare leaves
   the HREF panel powered and un-reinitializable.
3. Important issue? PASS at panel-driver severity (stuck display, leaked
   regulator enable), the same bar stable used for `a9f950adfe21`. Not a
   crash or security bug.
4. Small and contained? PASS. One file, net deletion, four functions.
5. No new features or APIs? PASS. Uses helpers already in 7.3.6. No
   userspace ABI change.
6. Can apply to the local tree? PASS. Blob `54a65abf7e890` matches;
   required symbols exist.

**Step 9.3:** Not a device-ID, quirk, DT, build, or documentation
exception. It qualifies as a normal bug fix.

**Step 9.4:** Backport it to 7.3.6. The unprepare path is wrong on this
tree, the patch fixes that without depending on anything missing here,
and stable already ships the matching prepare-path fix for this driver.

Verification:
- [Phase 1] Parsed subject and body from the supplied commit and the v2
  mbox. Tags: Reviewed-by Neil Armstrong, SOB Akash Sukhavasi, SOB Linus
  Walleij, Link to the v2 msgid. No Fixes, Reported-by, Tested-by, or
  Cc: stable.
- [Phase 2] Diff is one file,
  `s6d16d0_{unprepare,prepare,enable,disable}`. Unprepare stops
  returning early before reset and `regulator_disable`. Prepare still
  powers off when `accum_err` is set.
- [Phase 2] Read `mipi_dsi_dcs_enter_sleep_mode_multi`,
  `exit_sleep_mode_multi`, `set_tear_on_multi`, `set_display_on_multi`,
  `set_display_off_multi` in `drivers/gpu/drm/drm_mipi_dsi.c`: each
  calls the non-multi function, stores a negative return in `accum_err`,
  and no-ops if `accum_err` is already set.
- [Phase 3] `git blame` on `s6d16d0_unprepare`: early return from
  `ac1d6d74884e` (2018-10-24). `git merge-base --is-ancestor` confirms
  `ac1d6d74884e`, `d2aacaf07395`, and `a9f950adfe21` are in HEAD.
- [Phase 3] `git show a9f950adfe21`: prepare-path power-off fix, `Fixes:
  ac1d6d74884e`, already in this tree. `git log --oneline --
  drivers/gpu/drm/panel/panel-samsung-s6d16d0.c`: 16 commits, no
  unprepare fix.
- [Phase 3] `git log --author='Akash Sukhavasi' --
  drivers/gpu/drm/panel`: `263728b4c4d0` (TL070WSH30, same pattern) is
  an ancestor of HEAD.
- [Phase 4] Fetched v2 raw mbox and v1/v2 `t.mbox.gz` from
  lore.kernel.org/dri-devel. v1→v2 addressed Neil's comments. Neil
  Reviewed-by. Linus applied to drm-misc-next, untested on hardware.
  Author: compile-tested only.
- [Phase 4] Stable msgid raw URL returned 404. Stable search atom feed
  lists only backports of "Power off on prepare failure" (5.10, 5.15,
  6.1, 6.6, 6.12, 6.18, 7.2), not this unprepare patch.
- [Phase 5] Grep: the four callbacks are referenced only from
  `s6d16d0_drm_funcs`. `panel_bridge_atomic_post_disable` calls
  `drm_panel_unprepare` (`drivers/gpu/drm/bridge/panel.c:186`). MCDE
  uses `drm_panel_bridge_add_typed`.
- [Phase 5] `disable()` still returns the DCS error;
  `drm_panel_disable()` still skips `panel->enabled = false` on error
  (lines 332–337). Residual, not fixed here.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Makefile `7.3.6`. `git rev-
  parse HEAD:drivers/gpu/drm/panel/panel-samsung-s6d16d0.c` =
  `54a65abf7e890`, matching the patch index. Current `s6d16d0_unprepare`
  still returns on enter-sleep failure. `drm_panel_unprepare` /
  `drm_panel_prepare` match the commit's description.
- [Phase 6] DT compatible `samsung,s6d16d0` only in `ste-href-
  stuib.dtsi` and `ste-href-tvk1281618-r2.dtsi`. `DRM_MCDE` is the ST-
  Ericsson MCDE driver.
- [Phase 7] `Documentation/gpu/todo.rst` "Transition away from using
  deprecated MIPI DSI functions" is a Starter item; contact Doug
  Anderson. That is the migration half of the patch, not the bug.
- [Phase 8] Failure mode verified from core code: error return leaves
  `prepared` true, next prepare warns and returns. Not a crash or
  security bug. Stuck panel plus regulator left enabled.
- UNVERIFIED: no hardware run of this patch (author and applier both
  said so). No claim of a user report.

**YES**

 drivers/gpu/drm/panel/panel-samsung-s6d16d0.c | 55 ++++++-------------
 1 file changed, 17 insertions(+), 38 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-samsung-s6d16d0.c b/drivers/gpu/drm/panel/panel-samsung-s6d16d0.c
index 54a65abf7e890..e734fffa45a4e 100644
--- a/drivers/gpu/drm/panel/panel-samsung-s6d16d0.c
+++ b/drivers/gpu/drm/panel/panel-samsung-s6d16d0.c
@@ -48,14 +48,10 @@ static int s6d16d0_unprepare(struct drm_panel *panel)
 {
 	struct s6d16d0 *s6 = panel_to_s6d16d0(panel);
 	struct mipi_dsi_device *dsi = to_mipi_dsi_device(s6->dev);
-	int ret;
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = dsi };
 
-	/* Enter sleep mode */
-	ret = mipi_dsi_dcs_enter_sleep_mode(dsi);
-	if (ret) {
-		dev_err(s6->dev, "failed to enter sleep mode (%d)\n", ret);
-		return ret;
-	}
+	/* Enter sleep mode; error does not prevent power-off */
+	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
 
 	/* Assert RESET */
 	gpiod_set_value_cansleep(s6->reset_gpio, 1);
@@ -68,6 +64,7 @@ static int s6d16d0_prepare(struct drm_panel *panel)
 {
 	struct s6d16d0 *s6 = panel_to_s6d16d0(panel);
 	struct mipi_dsi_device *dsi = to_mipi_dsi_device(s6->dev);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = dsi };
 	int ret;
 
 	ret = regulator_enable(s6->supply);
@@ -83,57 +80,39 @@ static int s6d16d0_prepare(struct drm_panel *panel)
 	gpiod_set_value_cansleep(s6->reset_gpio, 0);
 	msleep(120);
 
-	/* Enabe tearing mode: send TE (tearing effect) at VBLANK */
-	ret = mipi_dsi_dcs_set_tear_on(dsi,
+	/* Enable tearing mode: send TE (tearing effect) at VBLANK */
+	mipi_dsi_dcs_set_tear_on_multi(&dsi_ctx,
 				       MIPI_DSI_DCS_TEAR_MODE_VBLANK);
-	if (ret) {
-		dev_err(s6->dev, "failed to enable vblank TE (%d)\n", ret);
-		goto err_power_off;
-	}
 	/* Exit sleep mode and power on */
-	ret = mipi_dsi_dcs_exit_sleep_mode(dsi);
-	if (ret) {
-		dev_err(s6->dev, "failed to exit sleep mode (%d)\n", ret);
-		goto err_power_off;
+	mipi_dsi_dcs_exit_sleep_mode_multi(&dsi_ctx);
+	if (dsi_ctx.accum_err) {
+		gpiod_set_value_cansleep(s6->reset_gpio, 1);
+		regulator_disable(s6->supply);
 	}
 
-	return 0;
-
-err_power_off:
-	gpiod_set_value_cansleep(s6->reset_gpio, 1);
-	regulator_disable(s6->supply);
-
-	return ret;
+	return dsi_ctx.accum_err;
 }
 
 static int s6d16d0_enable(struct drm_panel *panel)
 {
 	struct s6d16d0 *s6 = panel_to_s6d16d0(panel);
 	struct mipi_dsi_device *dsi = to_mipi_dsi_device(s6->dev);
-	int ret;
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = dsi };
 
-	ret = mipi_dsi_dcs_set_display_on(dsi);
-	if (ret) {
-		dev_err(s6->dev, "failed to turn display on (%d)\n", ret);
-		return ret;
-	}
+	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
 
-	return 0;
+	return dsi_ctx.accum_err;
 }
 
 static int s6d16d0_disable(struct drm_panel *panel)
 {
 	struct s6d16d0 *s6 = panel_to_s6d16d0(panel);
 	struct mipi_dsi_device *dsi = to_mipi_dsi_device(s6->dev);
-	int ret;
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = dsi };
 
-	ret = mipi_dsi_dcs_set_display_off(dsi);
-	if (ret) {
-		dev_err(s6->dev, "failed to turn display off (%d)\n", ret);
-		return ret;
-	}
+	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
 
-	return 0;
+	return dsi_ctx.accum_err;
 }
 
 static int s6d16d0_get_modes(struct drm_panel *panel,
-- 
2.53.0

