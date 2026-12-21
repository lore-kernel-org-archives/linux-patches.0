Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874738;
	b=MsJHiRAQMX01Zf1Q+UFRhDTZRbRv/ydaVFldqSaNojVkYpKuTnMfZe+O4j2ZxU+xohZZ
	 Z7aKFvv18UlhRCOWjPWAr58rRkPv1lA0S/9f9S9teA+w/FKjYOyd2+W4v0IA/iLjDAs3M
	 7vFvhQkZmtiNgjuRmETEZcWyrO/mSU+Gn4aZHO0/jlSCmg0Qvlmw4Q+BZ4OtqIXIdXH78
	 O4Cqn8506oRHnTJDSARQk6o8W8rC03CHZHwDh+a+JwpqJweRV3CGtIeCwqNxB503pZM20
	 KstHknBKGEzgMHpeHFk0S3h4xsT/tRZlp7wLt5Lx9CJcj+BHMqB2iie0QGYPKzp6iJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874738;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=m9apWecMERxbUQHeOnU1Jos3iSfTrzoXs1R6eazi47M=;
	b=IdX3gIFP2K/hsH/Tn5rUop0zfVo+QltPzMQqgoXlUu5+zBbf5x5gG3WabWdUZnAN7tg5
	 aRVCuYuY0rL3RicpD2fvJOnl1NKrwKkdx+HT5mY146zJustVSb5d5d1HlhpnlKYSN2CPO
	 d6iBw9as5o2Sk+f4nOpLgVQBcCZ8ywI2FyZlq3xnPV1DkNqWevj1RZk8QCLMn+p2+c0lo
	 N5mp0R8Aah6V7DthHqXtr2FJoc88MWS2ANrZtcAVpLeGTSBr3SRoBW8phD3aXXWi594B1
	 NIYZIYAjGITbJJqunrx2/koA+D2PIEzf2AqyMrbBI/p2xltPFp40dDNU7Wv3VE2Hkvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UvwB5Za/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 615146071CB3;
	Mon, 21 Dec 2026 17:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvwB5Za/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F07A1F000DA;
	Mon, 21 Dec 2026 17:38:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874738;
	bh=m9apWecMERxbUQHeOnU1Jos3iSfTrzoXs1R6eazi47M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UvwB5Za/xfNzDgEjVL6kDgP6t8ci4y2pxc3jJN3qQ5KEAvu2lUbPtC7gr/mwNLKDs
	 jchBZGG37S4y9JZZ3Em1E0jEDPwiVqD3yzcjM6/KyVNrG5xSA3/aR6wc8FB6DFLPRI
	 uV9gQS/I8XZDO7pRtdxyICBseqdyZnaiJ42NXjQB8azshcOE/ZMerXk5UNx5BTbFAI
	 62bqAPRt84g3+fFLqsO5F8SncBUrK2mzCLwlJ9LM8RsEXe3O52D18zTGFZjFY9d+iC
	 YOCmS5WfuKjb68PuTRCmrZ1uikTjHXEjJpvdscpqthdqXbXYzn1VgJ+Q9eBJ3+kNXK
	 v831OvyntpKWg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Robert Killick <robert@killick.dev>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Sasha Levin <sashal@kernel.org>,
	sre@kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] power: supply: sysfs: Ratelimit "unavailable enum value" warning
Date: Mon, 21 Dec 2026 12:02:28 -0500
Message-ID: <20261221171316.1184659-833-sashal@kernel.org>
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

From: Robert Killick <robert@killick.dev>

[ Upstream commit 4d49915df53ddde71556e507bdc49b81cd4609c8 ]

power_supply_show_enum_with_available() warns every time a driver
reports a value that is not in its declared set of available values.
For usb_type this happens on every sysfs read and on every uevent, so a
driver that reports such a value and calls power_supply_changed()
frequently can flood the kernel log.

This can happen with drivers that pass a firmware-provided value
through unchanged, as qcom_battmgr does for usb_type. On a OnePlus 10
Pro (SM8450), whose firmware reports a vendor-specific usb_type, this
produced ~128 warnings per second and kept systemd-journald at ~30% CPU.

The bug that causes the bad value needs fixing in the driver itself,
but one misbehaving driver should not be able to flood the kernel log.
Use dev_warn_ratelimited(), as power_supply_show_property() already
does for its own errors, so the problem is still reported, just not on
every read.

Signed-off-by: Robert Killick <robert@killick.dev>
Link: https://patch.msgid.link/20261005-ratelimit-enum-warn-v1-1-b77b48de3c47@killick.dev
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Backport analysis: power: supply: sysfs: Ratelimit "unavailable enum
value" warning (upstream 4d49915df53dd)

**Verdict for the local v7.3.6 tree: YES.** The one-line change stops a
misbehaving power-supply driver from flooding the kernel log, which the
commit reports at ~128 warnings/s on real hardware. The patch applies
cleanly here and carries essentially no risk.

### Phase 1: Commit message

- **1.1 Subject.** Record: subsystem `power: supply: sysfs`; verb
  "Ratelimit"; intent is to stop log flooding from a repeated warning.
- **1.2 Tags.** Record:
  - Signed-off-by: Robert Killick (author) and Sebastian Reichel (power-
    supply maintainer).
  - Link: patch.msgid.link/20261005-ratelimit-enum-
    warn-v1-1-b77b48de3c47@killick.dev.
  - No Reported-by, Tested-by, Reviewed-by, Fixes: or Cc: stable tags.
- **1.3 Body.** Record:
  - **Bug:** `power_supply_show_enum_with_available()` calls
    `dev_warn()` every time the driver value is not in the available
    set. For `usb_type` this happens on every sysfs read and every
    uevent.
  - **Concrete case:** `qcom_battmgr` passes the firmware value through
    unchanged. On a OnePlus 10 Pro (SM8450) this produced about 128
    warnings per second and kept systemd-journald at about 30% CPU.
  - **Scope:** the author says the driver itself still needs a fix, and
    that this change only stops the core from flooding the log.
- **1.4 Hidden fix?** Record: this is openly a fix for log flooding and
  the CPU load that follows. It is not a cleanup.

### Phase 2: Diff

- **2.1 Inventory.** Record: one file, +2/−1, in
  `power_supply_show_enum_with_available()`. Surgical.
- **2.2 Code flow.** Record: `dev_warn()` becomes
  `dev_warn_ratelimited()` with the same message. The `-EINVAL` return
  and everything else are unchanged.
- **2.3 Bug class.** Record: log flood. An unbounded `printk` sits on a
  path that userspace or the driver can trigger at a high rate.
- **2.4 Quality.** Record: obviously correct. The only behaviour change
  is that repeated warnings are suppressed. The same function already
  uses `dev_err_ratelimited()` / `dev_dbg_ratelimited()` for its own
  errors (lines 374 and 378). Regression risk is essentially zero.

### Phase 3: Git history

- **3.1 Blame.** Record: the `dev_warn` line comes from 322900ac7d82be
  (Hans de Goede, 2024-08-31), first contained around v6.12-rc1 (`hid-
  for-linus-2024092601`). It is present in this tree.
- **3.2 Fixes: tag.** Record: none, so nothing to follow. In effect the
  issue goes back to 322900ac7d82be, which routed `usb_type` through
  this helper.
- **3.3 File history.** Record: recent changes to the file are new enum
  values and properties. There is no conflicting refactor, and this is a
  standalone single patch.
- **3.4 Author.** Record: this is the author's first contribution to the
  subsystem. The patch was applied by maintainer Sebastian Reichel.
- **3.5 Dependencies.** Record: none. `dev_warn_ratelimited` is long-
  standing, and the patch applies standalone.

### Phase 4: Mailing list

- **4.1 Thread.** Record: `b4 dig` found a single v1 posting
  (2026-10-05) and no later revisions. The only reply is the
  maintainer's "Applied, thanks!" (2026-10-17), with no objections and
  no stable nomination.
- **4.2 Reviewers.** Record: the patch went to sre@kernel.org, linux-pm
  and LKML, and the maintainer applied it.
- **4.3 Bug report.** Record: there is no separate report; the case is
  the author's own device, described in the commit message.
- **4.4 Series.** Record: none; this is a standalone patch.
- **4.5 Stable discussion.** Record: my `lei` search returned unrelated
  results, so I could not check this.

### Phase 5: Code semantics

- **5.1 Function.** Record: `power_supply_show_enum_with_available()`.
- **5.2 Callers.** Record:
  - `power_supply_format_property()` for `POWER_SUPPLY_PROP_USB_TYPE`.
    This runs on both the sysfs-show path and the uevent path, because
    the `usb_type` case has no `if (uevent)` bypass.
  - `power_supply_charge_behaviour_show()` (exported).
  - `power_supply_charge_types_show()` (exported).
- **5.3 Callees.** Record: `sysfs_emit_at()`,
  `power_supply_escape_spaces()`, and the warning itself.
- **5.4 Reachability.** Record: the sysfs attributes have mode
  `S_IRUSR|S_IRGRP|S_IROTH` (line 470), so they are world-readable. An
  unprivileged user can therefore trigger the warning at will by reading
  `usb_type` in a loop. Every `power_supply_changed()` call also
  triggers it through uevent generation.
- **5.5 Similar patterns.** Record: the neighbouring error paths in the
  same file are already ratelimited.

### Phase 6: Local tree

- **6.1 Code present?** Record: the tree is v7.3.6 (`git describe`). The
  identical `dev_warn` is at line 304.
- **6.2 Backport difficulty.** Record: `git apply --check` of the
  upstream patch succeeds, so it applies cleanly.
- **6.3 Related fixes already here?** Record: none.
  `qcom_battmgr.c:1544` still stores the firmware `usb_type` unchanged
  (`le32_to_cpu(resp->intval.value)`), so the trigger exists in this
  tree.

### Phase 7: Subsystem

- **7.1 Subsystem.** Record: power-supply core class code, criticality
  IMPORTANT. Every laptop and phone battery or charger goes through it.
- **7.2 Activity.** Record: the subsystem is active, with steady
  additions of new enum values.

### Phase 8: Impact and risk

- **8.1 Who is affected.** Record: users of any power-supply driver that
  reports an enum value outside its declared mask. `qcom_battmgr` is the
  documented case; it covers Snapdragon phones and Qualcomm laptops.
- **8.2 Trigger.** Record: it happens continuously on affected hardware
  (every uevent), and any unprivileged local user can trigger it by
  reading sysfs.
- **8.3 Failure mode.** Record:
  - Kernel log flood: the reported ~128 lines/s and ~30% CPU in
    journald.
  - Real messages get pushed out of the ring buffer.
  - Unprivileged users can force the flood on demand.
  - Severity: MEDIUM-HIGH.
- **8.4 Risk vs benefit.** Record: benefit is moderate-to-high for
  affected systems. Risk is near zero for a two-line printk-to-
  ratelimited change. The ratio is strongly favourable.

### Phase 9: Synthesis

- **9.1 Evidence.**
  - **For:**
    - It is a real, measured user-visible problem: CPU load and journal
      spam.
    - Unprivileged users can trigger it.
    - The buggy code and the trigger (`qcom_battmgr`) both exist in this
      tree.
    - The fix is trivial, matches sibling code, was applied by the
      maintainer and applies cleanly.
  - **Against:** it does not fix the driver's bad value itself. That fix
    is separate and not required here.
  - **Unresolved:** whether the patch was discussed on the stable list.
- **9.2 Stable rules.**

  | # | Criterion | Result | Evidence |
  |---|---|---|---|
  | 1 | Obviously correct | PASS | Trivially correct, merged upstream |
  | 2 | Fixes a real bug | PASS | Reproduced on real hardware |
  | 3 | Important issue | PASS | Log flood and CPU use, unprivileged
  trigger (moderate) |
  | 4 | Small and contained | PASS | +2/−1 |
  | 5 | No new features or APIs | PASS | |
  | 6 | Applies to this tree | PASS | `git apply --check` succeeds |

- **9.3 Exception category.** Record: none. It qualifies on its own
  merits, like the usual "ratelimit a log-flooding message" fixes.
- **9.4 Decision.** Record: YES.

### Why it matters for stable users

On affected hardware, stable users get a kernel log that is flooded
continuously and a measurable CPU cost in journald. Any local user can
also make it happen on demand. The change cannot alter functional
behaviour: the same message is printed and the same `-EINVAL` is
returned, only rate-limited. It has no dependencies and applies cleanly
to v7.3.6.

### Verification

- [Phase 1] Read the upstream commit 4d49915df53dd on `origin/master`
  with `git show`. The tags are as listed above: SoBs from the author
  and Sebastian Reichel, plus a Link:.
- [Phase 2] Diff confirmed as one file, +2/−1, `dev_warn` →
  `dev_warn_ratelimited` in `power_supply_show_enum_with_available()`.
- [Phase 3] `git blame` shows line 304 came from 322900ac7d82be
  (2024-08-31). `git describe --contains` places it around v6.12-rc1.
- [Phase 3] `git log` of the file shows no conflicting refactors and no
  prerequisites.
- [Phase 4] `b4 dig -c`: found the v1 thread.
- [Phase 4] `b4 dig -a`: v1 is the only revision.
- [Phase 4] Thread mbox: the only reply is the maintainer's "Applied",
  with no objections and no stable nomination.
- [Phase 5] `power_supply_format_property()`: the `USB_TYPE` case calls
  the helper on both the sysfs and uevent paths.
- [Phase 5] Sysfs mode at line 470 is `S_IRUSR|S_IRGRP|S_IROTH`, so the
  files are world-readable.
- [Phase 5] Same file, lines 374/378: `dev_dbg_ratelimited` and
  `dev_err_ratelimited` are already used.
- [Phase 6] `git describe HEAD` gives v7.3.6. The unchanged `dev_warn`
  is at line 304.
- [Phase 6] `git apply --check` of the upstream patch succeeds.
- [Phase 6] `qcom_battmgr.c:1544` passes the firmware `usb_type` through
  unchanged, so the trigger is present in this tree.
- UNVERIFIED: the ~128 warnings/s and ~30% journald CPU figures come
  from the commit message; I did not reproduce them.
- UNVERIFIED: whether the patch was discussed on the stable list. The
  `lei` search returned unrelated results.

**YES**

 drivers/power/supply/power_supply_sysfs.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/power/supply/power_supply_sysfs.c b/drivers/power/supply/power_supply_sysfs.c
index 9d6b24856c8b0..b53135a6115bc 100644
--- a/drivers/power/supply/power_supply_sysfs.c
+++ b/drivers/power/supply/power_supply_sysfs.c
@@ -301,7 +301,8 @@ static ssize_t power_supply_show_enum_with_available(
 	}
 
 	if (!match) {
-		dev_warn(dev, "driver reporting unavailable enum value %d\n", value);
+		dev_warn_ratelimited(dev, "driver reporting unavailable enum value %d\n",
+				     value);
 		return -EINVAL;
 	}
 
-- 
2.53.0

