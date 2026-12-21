Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875053;
	b=LQbDPc6X78LlxKp+CECGqJKgoZuszi1MJmS2Cb6ylHk8KALzA3dPopSQ62UAH0x1iCos
	 +hfTFMgK6FL81YVT+ag6/KQbwQP3AtP59ubrzgX5qcx0DqVdLGG4CUWaCFaRWplf+Z33d
	 7WDHLZOZpqH5ilUe4v11JV1avDlGQ/tr7dEG87mRDhpftmNjn6o/P0sOJ5mIBlvsWUjMt
	 LVMlB6ytaiyflDNryni+T53bzOqusOdTin4gIRjmjKRihnvc5C8pMGZ7EOUC9ANtCYIFD
	 bPfSrNAmIFkoI3082KfO8tknXz7hyZjyCW9CVx0rcmw/EQPKtt5KDSKdC+lKAqS5bNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875053;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=9Pvs7bdVdX13jMzDXjs4x/noxpMPOyDP4WtjPaagkQ4=;
	b=gW6yhdbH+ycsagj58PZzHROlTmIbQKQbDhZxAUDv9Wnv5WfLOSJAOXYN7HF0BdbaQonK
	 QA+gjZx1+avB/YC1SFIzLhUxlSAPRGZp14pUoY8xwkdaUB8qL/VsKhmzFCdDaKQi1B8VD
	 rB3q403jbSTgGOL2uU58MH6HfGhbB72aB+YOJ4zm7VjM6y2PuPMT46r8WiWud5Bh1HdqM
	 4ZiuhMeK212KlwrItgB1O02SVA3yqTlGkN0keGmGelXgecZAWj5Z1e5YoyUjSTkQwTnxE
	 sKHG/gSSmiUvgnljI1SfKf+V3nMKgQBDqhCsiWkhxkDXd5paVS8lNN8cyZcDcyD0eSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKNe71Pe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC6EA60C9C7C;
	Mon, 21 Dec 2026 17:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKNe71Pe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA4611F000DB;
	Mon, 21 Dec 2026 17:44:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875052;
	bh=9Pvs7bdVdX13jMzDXjs4x/noxpMPOyDP4WtjPaagkQ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HKNe71PeefUycJ2pxEEimzpi/5kliqEnmgqZxD3S3JHTG+o/hSt1IA3oxeNMOcaum
	 RqobSowU1XAj+ackmZTJcCbOAInM90OVst3Ri77QKv325GklYW85C5tyv+8d7FiucN
	 CRf2YCSGAC9/b5YgjgR8fbjotFMG3jtn7+7OFH0Je0W6PAg3XLumOCmemd7p2efIUY
	 5mYn8JM9RnvI8Q11YnPDDC0RYiffIGdUaQuiwcAskN5QzANEofDbLHuUN7XUvFoIpY
	 OOpsns+SZ3aMNf7XNleEh2yCy3HgRfUC9wNsg2x67xvV4A7I+ffwTgmIEwoxIMaGBr
	 luMdFujLsdilA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] usb: typec: mux: ps883x: add a delay after writing config regs
Date: Mon, 21 Dec 2026 12:05:29 -0500
Message-ID: <20261221171316.1184659-1014-sashal@kernel.org>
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

From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

[ Upstream commit d9eadbba6663a5361699310959422a85e128e416 ]

The connection-status registers need time to propagate through the
analog front-end (PLLs, lane training) after they are written. A 30 ms
delay after ps883x_configure() brings DisplayPort Alt Mode hotplug on
the Lenovo 40B0 to a reliable success rate.

Tested with T14s G6 and IdeaCentre Mini with the 40B0 dock on the HDMI
port with a Type-C host cable. Qualcomm firmware that programs this
retimer from an MCU uses a similar post-config delay.

Assisted-by: Grok(xAI):4.6
Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Link: https://patch.msgid.link/20260922-ps883x-disable-usb4-v5-2-02c0414978e6@oldschoolsolutions.biz
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# ps883x: 30 ms delay after the config register writes (d9eadbba6663a):
backport to 7.3.6?

**Verdict: YES.** The patch is a 10-line hardware timing workaround. It
applies cleanly to this tree. Without it, DisplayPort over USB-C on
Snapdragon X laptops sometimes fails when a dock is plugged in.

## Phase 1: Commit message

- **1.1 Subject.** Subsystem is `usb: typec: mux: ps883x`. The verb is
  "add a delay", so this is a hardware settle-time workaround.
- **1.2 Tags.**
  - Present: `Assisted-by: Grok(xAI):4.6`, Acked-by Heikki Krogerus
    (Type-C maintainer), the author's SoB (Jens Glathe), `Link:` to the
    v5 2/3 posting, Greg KH's SoB.
  - Absent: no Reported-by, Tested-by or Fixes:.
  - The v5 cover letter Cc'd stable@vger.kernel.org, but no patch
    carries a `Cc: stable` tag.
- **1.3 What the body says.**
  - The connection-status registers need time to propagate through the
    analog front end (PLLs, lane training).
  - Without the delay, DP Alt Mode hotplug on the Lenovo 40B0 dock is
    unreliable.
  - Tested on a ThinkPad T14s G6 and an IdeaCentre Mini.
  - Qualcomm's MCU firmware, which programs this chip on other
    platforms, uses a similar delay.
- **1.4 Hidden fix?** No. It is openly a workaround for unreliable
  hardware timing that shows up to the user.

## Phase 2: The diff

- **2.1 Size.** One file, +10 lines: `#include <linux/delay.h>` and
  `fsleep(30000)` with a comment, at the end of `ps883x_configure()`.
- **2.2 Behaviour change.**
  - Before: the function writes CONN_STATUS_0/1/2 and returns straight
    away.
  - After: it writes them, sleeps 30 ms, then returns.
  - The reset path (`reset == true`) returns earlier and is not
    affected.
- **2.3 Category.** Hardware workaround (timing adjustment).
- **2.4 Quality.** The change is trivially correct as code. The only
  cost is 30 ms of extra latency on each retimer mode change.

## Phase 3: Git history

- **3.1 Blame.** `ps883x_configure()` dates from 257a087c8b520 (driver
  added in v6.15). Later reworks: 21b1aea451b27, f83cb615cb7a6, and
  b38fa168a848b (v7.1, power-off when unused).
- **3.2 Fixes: tag.** None. No delay has ever followed the config
  writes, so the timing problem has existed since the driver was added
  in v6.15.
- **3.3 Series.** This is patch 2 of a 3-patch v5 series:
  - 1/3: 42411ff1a7bbd, handle `TYPEC_DP_STATE_F`.
  - 3/3: 647f31f34d401, reject USB4 on X1E/X1P.

  Neither sibling is in this tree. Patch 2 does not depend on either: it
only touches `ps883x_configure()`, they touch `ps883x_set()` and probe.
- **3.4 Author.** Jens Glathe is a regular X1E platform contributor, not
  the maintainer.
- **3.5 Prerequisites.** None. `fsleep()` and `linux/delay.h` already
  exist in this tree.

## Phase 4: Mailing list

- **4.1 Revisions.** b4 dig shows v1 (2026-07-18, 5 patches including a
  DT property) through v5 (2026-09-22, 3 patches). The applied version
  is v5.
- **4.2 Reviewers.**
  - On v1, Heikki objected that "20ms - 30ms is a bit more than a few
    ms" and asked for `fsleep()` plus a comment explaining the delay.
    Both were done in v2.
  - Konrad Dybcio (Qualcomm) gave R-b on v1 and noted: "I learned our
    firmware (which drives the retimer on Glymur, instead of the OS)
    does that as well". That is independent confirmation that the
    hardware needs it.
  - Abel Vesa (original driver author) gave R-b on v1.
  - Heikki Acked v3 and v4.
  - No NAKs or objections to the delay.
- **4.3 Bug report.** There is no separate report. The cover letter and
  the v1 thread describe the 40B0 dock on X1E giving "working USB but no
  DisplayPort output". On v1 the author said the delay brought the
  hotplug success rate "to 100%".
- **4.4 Series context.** The series as a whole fixes the 40B0 dock.
  Patch 2 is the generic piece: it affects every DP alt-mode
  configuration through this retimer, not just that dock.
- **4.5 Stable list.** No stable discussion of this series. An earlier
  fix to this driver (b229b22b0a945, "Fix DP+USB3 configuration") went
  to 7.1 stable ("[PATCH 7.1 329/518]").

## Phase 5: Code reach

- **5.1 Function changed.** `ps883x_configure()`.
- **5.2 Callers.**
  - Its only caller is `ps883x_set()`, called from
    `ps883x_retimer_set()` with `retimer->lock` (a mutex) held.
  - That is reached through `typec_retimer_set()`, called from the
    `pmic_glink_altmode` worker (a workqueue, so sleeping is allowed).
  - The same path already sleeps 60 ms after taking the chip out of
    reset.
- **5.3 Callees.** `regmap_write` over I2C; it already sleeps.
- **5.4 Trigger.** Plugging in any USB-C device that changes mode (DP,
  USB3, TBT, USB4) on an X1E/X1P laptop.
- **5.5 Similar delays.** The probe and power-on paths already have
  `msleep(60)` and `usleep_range`, so delays are an established pattern
  in this driver.

## Phase 6: This tree (v7.3.6)

- **6.1** The code being changed is present. This tree has every ps883x
  commit up to b229b22b0a945.
- **6.2** `git apply --check` of the upstream patch: clean, rc=0.
- **6.3** No other or earlier delay fix is present.

## Phase 7: Subsystem

- **7.1** USB Type-C retimer driver; peripheral, but used by every
  Snapdragon X Elite/Plus laptop.
- **7.2** In this tree, 15 DT files instantiate the chip: T14s, XPS 13
  9345, Yoga Slim 7x, Zenbook A14, Vivobook S15, Omnibook X14, Surface
  devices, CRD, devkit, IdeaCentre Mini and others.
- The driver is actively developed, with roughly 12 commits since v6.15.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Users of X1E/X1P laptops.
- **8.2 Trigger.** Hotplugging a DP alt-mode dock or monitor. This is
  common, but whether it fails depends on timing.
- **8.3 Severity.** MEDIUM. External display output fails, with no crash
  and no data loss.
- **8.4 Benefit vs. risk.**
  - Benefit: moderate. External displays on a popular laptop platform
    work reliably.
  - Risk: very low. One sleep in a context that can already sleep, plus
    30 ms of latency on mode changes.

## Phase 9: Decision

**Stable rules checklist:**

| # | Rule | Result | Basis |
|---|------|--------|-------|
| 1 | Obviously correct and tested | PASS | Trivial code; tested on two
machines; R-b from Konrad and Abel on v1, Ack from Heikki |
| 2 | Fixes a real bug | PASS | DP output unreliable on hotplug |
| 3 | Important issue | Borderline PASS | Functional hardware failure;
covered by the hardware quirk/workaround exception |
| 4 | Small and contained | PASS | +10 lines, one function |
| 5 | No new features or APIs | PASS | |
| 6 | Applies to this tree | PASS | Clean apply |

**Exception category:** hardware timing workaround.

**For backporting:**
- It is a simple workaround for real hardware, and Qualcomm's own
  firmware does the same thing.
- The Type-C maintainer and two Qualcomm engineers reviewed it.
- It applies cleanly, has no prerequisites, and carries almost no risk.
- Stable already takes functional fixes for this driver.

**Against:**
- Only one dock model is cited.
- The 30 ms figure was found empirically.
- Greg did not add `Cc: stable` even though the cover letter Cc'd
  stable.
- The full 40B0 fix needs patches 1/3 and 3/3 as well, but this delay
  helps on its own because it applies to every mode change.

**Open questions:**
- I could not quantify how often the failure happens without the patch.
  The 100% figure is the author's claim on v1, and the v5 changelog says
  only "reliable".

## Verification

- [Phase 1] Read the full upstream commit d9eadbba6663a; all tags listed
  as above.
- [Phase 2] Diff: +10 lines in `ps883x_configure()`, sleep after the
  three `regmap_write`s; the reset path returns before it.
- [Phase 3] `git blame`: the function comes from 257a087c8b520 (v6.15)
  plus later reworks, all in this tree. `git merge-base --is-ancestor`
  shows 42411ff1a7bbd (patch 1/3) is not in the tree, and the patch does
  not need it. The commit is in v7.4-rc1.
- [Phase 4] `b4 dig -a` found v1–v3. `lei q` pulled the v5 thread (8
  messages, no replies) and all 83 ps883x mails since July. I read
  Heikki's, Konrad's and Abel's replies on the delay patch, and the
  cover-letter discussion with Sebastian Reichel, Dmitry Baryshkov and
  David Gilbert. No NAKs.
- [Phase 4] Stable history: the only stable hit is the 7.1 review of
  b229b22b0a945. ~/stable-queue has no ps883x patch queued for 7.3.
- [Phase 5] `git grep`: `typec_retimer_set` is called from the
  `pmic_glink_altmode` worker functions (lines 204, 262, 300) and from
  cros_ec. `ps883x_retimer_set` holds a mutex around `ps883x_set`, so
  the context can sleep.
- [Phase 6] `git describe` gives v7.3.6. `git apply --check` of the
  format-patch: rc=0.
- [Phase 7] `git grep 'parade,ps88'` in the arm64 dts: 15 board files.
- UNVERIFIED: how often DP fails without the delay on docks other than
  the 40B0.

**YES**

 drivers/usb/typec/mux/ps883x.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883x.c
index a5696aef054ee..15aee1d613b1a 100644
--- a/drivers/usb/typec/mux/ps883x.c
+++ b/drivers/usb/typec/mux/ps883x.c
@@ -7,6 +7,7 @@
 
 #include <drm/bridge/aux-bridge.h>
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/gpio/consumer.h>
 #include <linux/i2c.h>
 #include <linux/kernel.h>
@@ -184,6 +185,15 @@ static int ps883x_configure(struct ps883x_retimer *retimer, int cfg0,
 		return ret;
 	}
 
+	/*
+	 * The retimer needs time after the connection-status registers are
+	 * written for the analog front-end (PLLs, lane training) to settle.
+	 * Without this, DisplayPort Alt Mode hotplug is unreliable on some
+	 * docks (e.g. Lenovo 40B0). Qualcomm firmware on platforms that
+	 * program this chip from an MCU uses a similar post-config delay.
+	 */
+	fsleep(30000);
+
 	return 0;
 }
 
-- 
2.53.0

