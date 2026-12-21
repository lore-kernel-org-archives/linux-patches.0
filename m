Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875253;
	b=FyIZbhq9zdFxFSZNwVzSbRd4B+1aKGRdLQ7c3b17uPHsN4zvTrOYd72RnhxIXf/4FJy6
	 54wjp32giNDYM7ILSWs+ud1ZQvu5RqfeoQrCEVQU0J8IqTHUXEeZpGB1UVMnOIWNw4FOY
	 gcrDZ/yK1HhTTyzHqsF8TXFdUxO35DSOJ/5rDaU/7CftB8IHYYXwWUhKpPXpBwc45Qd1s
	 q65iPHTwdvtWZaHMa/6JpVp3o/qgsqR5tfoNy2VdghNHzYqsbzufM2ZJBxZSspd6mqmxR
	 7neSM2b+Acz3DIUIDc70ezAZY7hUxksMOiwlsweB1gUpQ5ztDxyCQzgYcs80IcG2Png==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875253;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=GUvFNwxZUeOhGv86tE2Xa9KKSIyJOnC7pSjFedmbsik=;
	b=xgyY+ZvJXLutzAEOexFRJn48wda0++x84kllvq9rVFOspck5OtP7hSSAcYl8VxanRLeS
	 hWHW6ymD8loAwJqPbU2ejlTK5mfaXpnS0IfCkZV5PsLuyixBcMzujmF65KE7XFm9wswyP
	 /qc/aGVN+wh0g2qHT+AAbs7B9qQk4YkpR3HuPpJ0eGil5VibdMbAK8jJBXrN+gp8+IxLG
	 DOxhL9OfjKf4CJQERjgE0mbmoRYXmPGm1mw+YZ4ahDnq4LBFauZSjcnlKe+fxULjuxs8c
	 N5Aevixpt4k0iZA28tqHH5iIjc1DVLU4xlRiR9gAY0ld5/BMjzHE17WyPJBGJWasWqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mP+ywTPv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B3B60D31C8;
	Mon, 21 Dec 2026 17:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mP+ywTPv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CC8D1F000E4;
	Mon, 21 Dec 2026 17:47:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875253;
	bh=GUvFNwxZUeOhGv86tE2Xa9KKSIyJOnC7pSjFedmbsik=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mP+ywTPvBi60LymtK6hAP9BjEHyF9kFnfqSlNVKF4pvKx338fICtqDtIVzN3CsFx/
	 j7pL7llCXmgXn44bcd/j7G8aDlmABveTtq4U4Hf0OOnvivwFKiRhMyp3jmAGO/wBKe
	 WUbhbxxrJAAdqIs4PHQfRg+nbgrmn3mtiGuzwqi89/Btxahgn3Fdo6c7YmewDzYpRW
	 MJrxyEMVECVkvP2GdPMsl5K86BLUJXeqHZqHCcyzbi3sbLJFCQ30zaZyTAhmuuX+B+
	 PzfgNEP4KztTrEfDpDqNEvgIVBMwuxdoeq4+OwUl1EwPmBbyzJkyoOBdch37V+lxpc
	 m7p4R4KUbz3yw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Patryk Pilichowski <pat.pilichowski@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] platform/x86: msi-ec: Add MSI Katana 15 B13VFK EC firmware
Date: Mon, 21 Dec 2026 12:07:16 -0500
Message-ID: <20261221171316.1184659-1121-sashal@kernel.org>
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

From: Patryk Pilichowski <pat.pilichowski@gmail.com>

[ Upstream commit c61adb22fef8a6ba16fa2c040ca45479877ff124 ]

Add the EC firmware string '1585EMS1.115' to ALLOWED_FW_10. This
enables battery charge thresholds on the MSI Katana 15 B13VFK
(MS-1585).

The out-of-tree msi-ec driver groups this firmware with 1582EMS1.107
and 1583EMS1.109, which are already in ALLOWED_FW_10. An independent
report for the same model and firmware confirms the same charge
control encoding.

Tested on MSI Katana 15 B13VFK with EC firmware 1585EMS1.115:
writing charge_control_end_threshold updates EC register 0xd7 as
expected (80 -> 0xd0, 100 -> 0xe4). With AC connected and the
battery at 87%, the battery was charging with the threshold at 100;
writing 80 stopped charging ("Not charging"). Charging resumes 10%
below the end threshold, which matches charge_control_start_threshold.
Keyboard backlight (0xd3) and cooler boost (0x98) also match this
configuration.

Link: https://github.com/BeardOverflow/msi-ec/issues/185
Signed-off-by: Patryk Pilichowski <pat.pilichowski@gmail.com>
Link: https://patch.msgid.link/20260925125628.69826-1-pat.pilichowski@gmail.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Should c61adb22fef8a ("platform/x86: msi-ec: Add MSI Katana 15 B13VFK
EC firmware") go into 7.3.6?

Yes. It adds one firmware string to an existing match list, which works
like a new device ID. It applies cleanly here, and two earlier msi-ec
firmware additions of the same kind already went to stable.

### Phase 1: Commit message
- **1.1** Subsystem `platform/x86: msi-ec`, verb "Add". It adds an EC
  firmware ID so the Katana 15 B13VFK is supported.
- **1.2** Tags: `Link:` to the out-of-tree msi-ec GitHub issue #185,
  author SoB (Patryk Pilichowski), `Link:` to the patch.msgid,
  `Reviewed-by:` and SoB from Ilpo Järvinen (pdx86 maintainer). There is
  no Reported-by, Tested-by, Fixes or Cc: stable.
- **1.3** The driver refuses to load for unknown EC firmware. This
  laptop's string `1585EMS1.115` is missing, so it gets no battery
  charge thresholds, keyboard backlight or cooler boost. The author
  tested it on the hardware: register 0xd7 encoding (80 -> 0xd0, 100 ->
  0xe4), charging stops at the threshold, and keyboard backlight (0xd3)
  and cooler boost (0x98) match CONF10.
- **1.4** This is not a hidden fix. It is the "new device ID for an
  existing driver" exception.

### Phase 2: Diff
- **2.1** One line added to `ALLOWED_FW_10[]` in
  `drivers/platform/x86/msi-ec.c`. No function changes.
- **2.2** Before: `load_configuration()` finds no match, prints
  "Firmware version is not supported", and `msi_ec_init()` returns
  -EOPNOTSUPP. After: CONF10 is used and the battery hook is registered.
- **2.3** Category: hardware enablement (ID/allowlist entry).
- **2.4** The change is obviously correct. The string appears in no
  other list in this tree, so it cannot steal a match from another
  config. Only machines that report exactly this firmware string see any
  change.

### Phase 3: Git history
- **3.1** The match logic (`match_string()` over
  `CONFIGS[i]->allowed_fw`) dates from the driver's introduction,
  392cacf2aa10d. CONF10 is in the `CONFIGS[]` array at line 1225 here.
- **3.2** No Fixes: tag to follow.
- **3.3** Since v7.3, mainline has three sibling firmware additions
  (81eb2b361ebf8 GL65, c61adb22fef8a, 68f1b80d34d3a Creator Z16) and
  a102207eaf4a1. That last one is already here as df9025ae12811. This
  commit stands alone.
- **3.4** The author is a one-off contributor. The pdx86 maintainer
  reviewed and applied it.
- **3.5** No prerequisites.

### Phase 4: Mailing list
- **4.1** `b4 dig -a` finds only v1, which is the version applied. The
  thread has the patch plus Ilpo's b4-ty "applied" reply. There were no
  objections and no stable discussion.
- **4.2** Sent to teackot (msi-ec author), Hans de Goede and Ilpo, with
  platform-driver-x86 and LKML on Cc.
- **4.3** I did not fetch the GitHub issue.
- **4.4** Single patch, not part of a series.
- **4.5** Stable history: ~/stable-queue `releases/` shows earlier msi-
  ec firmware additions shipped in stable:
  - "Add support for MSI Pulse GL66" went into 6.12.111 and 6.18.53.
  - "Add MSI Katana GF76 11UEK EC firmware" went into 6.12.117 and
    6.18.61.

### Phase 5: Semantics
- **5.1–5.4** The only affected code is the `__init` path
  `msi_ec_init()` -> `load_configuration()` -> `match_string()`. It runs
  at module load, and only on machines whose EC reports this exact
  string.
- **5.5** The pattern is the same as every other `ALLOWED_FW_*` entry.

### Phase 6: This tree
- **6.1** The tree is v7.3.6. `ALLOWED_FW_10` has `1582EMS1.107` and
  `1583EMS1.109` but not `1585EMS1.115`.
- **6.2** `git apply --check` of the upstream patch succeeds cleanly.
- **6.3** No other fix for this model is present.

### Phase 7: Subsystem
- PERIPHERAL: one x86 laptop platform driver. It is actively maintained
  and regularly gets firmware ID additions.

### Phase 8: Impact and risk
- **8.1–8.2** Affects owners of the MSI Katana 15 B13VFK (MS-1585) with
  this EC firmware, every time the module loads.
- **8.3** Today the driver refuses to load on this laptop, so there is
  no charge-threshold control (battery longevity), keyboard backlight
  control or cooler boost. That is a hardware-enablement gap, not a
  crash.
- **8.4** Benefit is moderate for affected users. Risk is close to zero:
  one string, inert on all other machines, and the register layout was
  confirmed on hardware.

### Phase 9: Synthesis
- **For:** device-ID-style exception, a one-line addition to an existing
  driver, tested on real hardware, maintainer-reviewed, clean apply, and
  stable has taken the same kind of change before.
- **Against:** it fixes no crash or corruption.
- **Stable rules:**
  1. Obviously correct and tested: PASS
  2. Real user issue: PASS (the driver does nothing on this model)
  3. Important issue: PASS under the ID/quirk exception
  4. Small and contained: PASS (+1 line)
  5. No new features or APIs: PASS (no new interfaces, only a new
     matched firmware)
  6. Applies to this tree: PASS
- **Exception category:** device ID / hardware allowlist entry for an
  existing driver.

### Verification
- [Phase 1] Parsed tags: Reviewed-by and SoB from Ilpo Järvinen, two
  Link: tags, no Fixes or Reported-by.
- [Phase 2] Diff is +1 line in `ALLOWED_FW_10[]`. `grep` shows
  `1585EMS1.115` appears nowhere else in msi-ec.c here.
- [Phase 3] Read `load_configuration()` and `msi_ec_init()` (lines
  1399–1442): an unmatched firmware returns -EOPNOTSUPP and the battery
  hook is not registered. `&CONF10` is in `CONFIGS[]`.
- [Phase 3] `git log origin/master` gives upstream c61adb22fef8a, first
  in next-20261016. The siblings are independent.
- [Phase 4] `b4 dig -a`: only v1, at patch.msgid
  20260925125628.69826-1-pat.pilichowski@gmail.com. Read the mbox: the
  only reply is the maintainer's "applied". Recipients include the msi-
  ec author and the pdx86 maintainers.
- [Phase 4] ~/stable-queue releases contain the earlier msi-ec firmware
  additions in 6.12.111/117 and 6.18.53/61.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check`
  succeeds cleanly.
- UNVERIFIED: the contents of GitHub issue #185 (not fetched). The
  decision does not depend on it.

**YES**

 drivers/platform/x86/msi-ec.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/msi-ec.c b/drivers/platform/x86/msi-ec.c
index 268b24c781c9d..86d4880474ad6 100644
--- a/drivers/platform/x86/msi-ec.c
+++ b/drivers/platform/x86/msi-ec.c
@@ -826,6 +826,7 @@ static struct msi_ec_conf CONF9 __initdata = {
 static const char * const ALLOWED_FW_10[] __initconst = {
 	"1582EMS1.107", // GF66 11UC
 	"1583EMS1.109", // Pulse GL66 12UEK
+	"1585EMS1.115", // Katana 15 B13VFK
 	NULL
 };
 
-- 
2.53.0

