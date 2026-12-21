Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873687;
	b=aHr0cAOv1JVJh7rR1hx/oi8/CIkpQYQ7/rkz7KtujBDXarEQuw/XJaY19gdfosOPFIt1
	 b8YZiqzowiN5ysuyqKZrNNmz2jog4v77pVaty+hC8xvzm0FrpSGnCvFWrkV++Tm3JSMDJ
	 YE69Ozogspb4htXmseNGeb8t6EjwWnlozVaBJUQcTMRB1xfieBrPxRpEGZnF323mxPl/A
	 O8xwGfccbp4JNXnau4J9iDHsnelETs5xn4ydMxbB4gGRTPwLhskMdJXu5uiUnxpykMSBe
	 6i9X0rizzRK/XkEoWKMlYptlXIqFFlLKTjxRrWXS5BkFBMEpkbwNDhHsZx2nwHgfmpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873687;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=Wgc1TbO011aXZlAoxrlhk9/9JhngmKuvNrsUWo/ky00=;
	b=U+SfpddIzzkzMWWFAO8saT7hzmX8IhtXLApYtTmSwFhr3e7tC7TyX7HUmDN5pE4WfIqW
	 44dmlYXwsfvUK8WJ8e0rIBs5OQajeVa3iG7PaVtzFM/5VGWLI+YBAJXQYBp4gRSL3sP25
	 Yb2UuFkt1vf+7+CSl9DQnhxlBQPos+AEDBO7qc+33b9Qo8N4sgg/ftUv/RR4QMLfDWtU4
	 sq0fbSmc9UnUpWHZWbbkeGh+3BpTwjs5u8jAMVcfY7anTje2t/UxawIbAmPH9W9fLmYd4
	 3yFBSfps6FtccDdBjdeK4oWf9Tk3XFZ1GADkImD/tb22KKN7K7UTANBlefeikdgROBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acOqva9J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2DC2606F165;
	Mon, 21 Dec 2026 17:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acOqva9J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F4F51F000D9;
	Mon, 21 Dec 2026 17:21:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873687;
	bh=Wgc1TbO011aXZlAoxrlhk9/9JhngmKuvNrsUWo/ky00=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=acOqva9J9cqEF1bMkroqLWFEUDyuvr5d/52iR3wbcrvcuqco/ybhBuLAA67hBFmsG
	 MttitZUVlzyqKyAa+6DH/grO5kDY9g9BGBcL3gnnMj9BAaF0l0Z1ZAKn5zQfcwwmSs
	 o5ekV7n9rYyRQEuyNaZqp/+aiAW6VT3PU9Akdv507U6EnToA/uoCMRz3nvCRxREaYF
	 i9crHapzpVzqc0GbNKnq2h4017pSc2N+Y/PWsQP/seoM3H7W6IMoew4A0ryvPz/RGL
	 XabzQzMYynnih9rSb1i1NCMA2ICH1dcT3L3aXJahFNT+EgEYMezieLmpTNIw4zVG9m
	 JDSL5zRIgjQpA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Daasaradhi Mannava <daasaradhimannava@gmail.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] platform/x86: msi-ec: Add MSI GL65 Leopard 9SCXK EC firmware
Date: Mon, 21 Dec 2026 11:53:01 -0500
Message-ID: <20261221171316.1184659-266-sashal@kernel.org>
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

From: Daasaradhi Mannava <daasaradhimannava@gmail.com>

[ Upstream commit 81eb2b361ebf86463a0829d569b046219db5985f ]

Add the firmware string '16U8EMS2.100' to the ALLOWED_FW_1 array.
This enables Embedded Controller support, including battery charge
thresholds, for the MSI GL65 Leopard 9SCXK (MS-16U8) laptop.

The EC memory layout of this firmware matches the existing config:
the CPU and GPU temperatures at 0x68 and 0x80 agree with coretemp and
the NVIDIA driver, the fan mode at 0xf4 reads 0x0d (auto), and the
charge control register is at 0xef.

Tested on MSI GL65 Leopard 9SCXK with EC firmware 16U8EMS2.100 and
BIOS E16U8IMS.504: with AC connected and the battery at 18%, writing 10
to charge_control_end_threshold stops charging ("Not charging", 0 A),
and writing 100 resumes it.

Assisted-by: LLM
Signed-off-by: Daasaradhi Mannava <daasaradhimannava@gmail.com>
Link: https://patch.msgid.link/20260916174830.11620-1-daasaradhimannava@gmail.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This is a one-line firmware ID added to the allow-list of a driver that
7.3.6 already has. It applies cleanly, and two earlier msi-ec firmware-
ID additions have gone to 6.12.y and 6.18.y, so I recommend YES.

## Phase 1: Commit message

**1.1 Subject.** Subsystem `platform/x86: msi-ec`, verb "Add". It adds
the EC firmware string for the MSI GL65 Leopard 9SCXK to the supported
list.
Record: [platform/x86 msi-ec] [add] [hardware enablement by adding a
firmware ID to an allow-list]

**1.2 Tags.**
- Assisted-by: LLM
- SoB: Daasaradhi Mannava (author)
- Link:
  patch.msgid.link/20260916174830.11620-1-daasaradhimannava@gmail.com
- Reviewed-by and SoB: Ilpo Järvinen, the pdx86 maintainer

There is no Fixes:, Reported-by:, Tested-by: or Cc: stable.
Record: reviewed and applied by the subsystem maintainer.

**1.3 Body.** The driver accepts an EC only if its firmware string is in
one of its `ALLOWED_FW_*` lists. Firmware `16U8EMS2.100` is not in any
list, so on this laptop msi-ec does not load and battery charge
thresholds are unavailable. The author checked by hand that the EC
layout matches CONF1:
- CPU and GPU temperatures at 0x68 and 0x80 agree with coretemp and the
  NVIDIA driver.
- The fan mode register at 0xf4 reads 0x0d (auto).
- The charge control register is at 0xef.

They also tested the charge threshold on the real hardware: writing 10
stops charging and writing 100 resumes it.
Record: [the driver is unusable on this laptop] [no charge-threshold
control] [no version info given]

**1.4 Hidden bug fix?** No. This is hardware enablement of the device-
ID/quirk type, not a disguised fix.

## Phase 2: Diff

**2.1** One file, +1/-0, in the `ALLOWED_FW_1[]` `__initconst` array.
Single-line surgical change.

**2.2** Before: `load_configuration()` falls through to
`pr_warn("Firmware version is not supported")` and returns
`-EOPNOTSUPP`, so the module fails to init. After: `match_string()`
finds the string, CONF1 is copied into `conf`, and the driver binds.

**2.3** Category (h), a hardware ID / allow-list entry. Its only effect
is to make the driver match this one EC firmware string.

**2.4** It is obviously correct as a string-table edit, and it only
affects machines that report exactly this firmware string. The real risk
is a wrong register map that pokes the wrong EC registers. That is
mitigated by the author's hardware test of the temperatures, fan mode
and charge control registers, plus the maintainer's review.

## Phase 3: Git history

**3.1** `git blame` shows the `ALLOWED_FW_1` array unchanged since
392cacf2aa10d ("platform/x86: Add new msi-ec driver", 2023, v6.4 era).

**3.2** There is no Fixes: tag, which is expected for an ID addition.

**3.3** File history shows a steady run of standalone firmware-ID
additions:
- 0b30e6e583b29 Katana GF76 11UEK
- 27ef0cdcdc208 Raider A18 HX A9WJG
- ab7be7ed91308 Pulse GL66 12th Gen
- Upstream also has the later c61adb22fef8a (Katana 15 B13VFK) and
  68f1b80d34d3a (Creator Z16 A11UE).

The candidate is standalone (v1, single patch).

**3.4** The same author's sibling patch a102207eaf4a ("Report valid
charge thresholds when unset") was submitted 18 seconds earlier and was
tested on this same GL65 with firmware 16U8EMS2.100. It is already in
7.3.6 as df9025ae12811.

**3.5** No dependencies. The candidate only needs the array.

## Phase 4: Mailing list

- **4.1** `b4 dig -c 81eb2b361ebf8 -a`: a single v1, `[PATCH]
  platform/x86: msi-ec: Add MSI GL65 Leopard 9SCXK EC firmware`
  (2026-09-16). The applied version is the only version.
- **4.2** Ilpo Järvinen (maintainer) gave Reviewed-by and sent the
  "applied" thank-you on 2026-10-05.
- **4.3** No bug report beyond the author's own hardware.
- **4.4** No series. The related a102207eaf4a is a separate standalone
  patch.
- **4.5** The saved thread has no NAKs, objections or stable discussion.
  `~/stable-queue/releases` shows the earlier msi-ec ID additions
  shipped in stable: Pulse GL66 in 6.12.111 and 6.18.53, Katana GF76
  11UEK in 6.12.117 and 6.18.61.

## Phase 5: Code semantics

- **5.1** No function is changed, only the data table read by
  `load_configuration()`.
- **5.2** `msi_ec_init()` (module init, `__init`) calls
  `load_configuration()`, which matches the string. The driver only
  loads on MSI machines through `msi_dmi_table`.
- **5.3** `ec_get_firmware_version()` → `ec_read_seq()` →
  `match_string()`.
- **5.4** The change matters only at module load on an MSI laptop whose
  EC reports `16U8EMS2.100`.
- **5.5** `grep 16U8` finds no existing entry, so there is no duplicate
  in another config.

## Phase 6: Local tree

- **6.1** `git describe` gives v7.3.6. `ALLOWED_FW_1`/CONF1 exist at
  msi-ec.c:120-129, and upstream 81eb2b361ebf8 is NOT an ancestor of
  HEAD.
- **6.2** The blob is identical: `HEAD:drivers/platform/x86/msi-ec.c` =
  1762551e072ad, the same as the patch's preimage index. `git apply
  --check` succeeds.
- **6.3** Nothing equivalent is present. The sibling threshold fix
  df9025ae12811 is present, which completes this laptop's support once
  the ID is added.

## Phase 7: Subsystem

- **7.1** platform/x86 laptop EC driver. PERIPHERAL, limited to MSI
  laptops.
- **7.2** Active, with regular ID additions merged through pdx86.

## Phase 8: Impact and risk

- **8.1** Only owners of this laptop model with this exact EC firmware
  are affected.
- **8.2** Without the patch, msi-ec never binds on this laptop: battery
  charge thresholds, the webcam toggle, fan mode, LEDs and the other EC
  features are unavailable.
- **8.3** Missing hardware support. Severity is MEDIUM for those users
  (battery longevity control), with no crash.
- **8.4** Benefit: real hardware enablement, tested on the device. Risk:
  very low, a one-line `__initconst` string that affects no other
  machine. The ratio is favourable.

## Phase 9: Synthesis

**9.1 Evidence.**
- For: device-ID-class addition to a driver already in this tree; one
  line; clean apply; tested on hardware; reviewed by the maintainer;
  established precedent of msi-ec firmware IDs in stable; the companion
  threshold fix is already in 7.3.6.
- Against: not a crash or corruption fix; small user population.
- Unresolved: none material.

**9.2 Stable rules.**
1. Obviously correct and tested: PASS (one string; the author tested on
   the hardware)
2. Real issue for users: PASS (the driver does not work on this laptop)
3. Important: PASS under the device-ID/quirk exception
4. Small: PASS (+1 line)
5. No new feature or API: PASS (no new interface; the driver's existing
   sysfs only appears on one more machine)
6. Applies: PASS (identical preimage blob)

**9.3** Exception category: adding a device/firmware ID to an existing
driver.

**9.4** YES.

## Verification
- [Phase 1] `git show 81eb2b361ebf8`: the message and tags match the
  candidate. Reviewed-by and SoB are from Ilpo Järvinen.
- [Phase 2] The diff adds one line `"16U8EMS2.100"` to `ALLOWED_FW_1[]`.
  I read `load_configuration()` at msi-ec.c:1399-1430: without a match
  it returns `-EOPNOTSUPP`.
- [Phase 3] `git blame -L 115,127`: the array dates from 392cacf2aa10d
  (2023). `git log` on the file lists the earlier ID additions.
- [Phase 3] `git show df9025ae12811`: the sibling fix ([Upstream
  a102207eaf4a]) is in v7.3.6 and was tested on the same GL65 and
  firmware.
- [Phase 4] `b4 dig -a`: only a v1 exists. `b4 dig -m`: the thread has
  the maintainer's "applied" reply and no NAKs.
- [Phase 4] `grep` of `~/stable-queue/releases`: msi-ec Pulse GL66 and
  Katana GF76 ID additions shipped in 6.12.y and 6.18.y.
- [Phase 5] `grep 16U8` in msi-ec.c finds no existing entry.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git merge-base --is-
  ancestor 81eb2b361ebf8 HEAD`: not in the tree. The blob hash matches
  the patch preimage (1762551e072ad). `git apply --check` succeeds.
- UNVERIFIED: whether the CONF1 register map is right for every EC field
  on this laptop beyond the ones the author checked (temperatures, fan
  mode, charge control).

**YES**

 drivers/platform/x86/msi-ec.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/msi-ec.c b/drivers/platform/x86/msi-ec.c
index 1762551e072ad..268b24c781c9d 100644
--- a/drivers/platform/x86/msi-ec.c
+++ b/drivers/platform/x86/msi-ec.c
@@ -122,6 +122,7 @@ static const char * const ALLOWED_FW_1[] __initconst = {
 	"17F2EMS1.104",
 	"17F2EMS1.106",
 	"17F2EMS1.107",
+	"16U8EMS2.100", // MSI GL65 Leopard 9SCXK
 	NULL
 };
 
-- 
2.53.0

