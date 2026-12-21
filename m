Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874186;
	b=DbYbul8ljcICE4KqpJI9Xo5MIIwIRGzsSwmRhU9DmG5PDMcKkDUWrduJl/x2AwQYXFyI
	 9ecfb3KrJRZwmQCpnCJLKmyuuyEDWUMOfN8kcCc3gjulfYNNtpSW21/N9egcdC5OL0/dz
	 T5M2UPlH2hxhXInLOeOiknBV+6XjhcEUKL7UfMereDRAp8IxhdNsfFIQTe3u2lKclNrhv
	 Ur1gxpRX/DsSNUDT1j0vebfgJDYviBBsDOrYBbcY+m/AeLWg6/eOqomQe2qQtuKw/PXgu
	 ZvmBHlB1ezx93oeodmx1rxShb/taJSV2j832CGMV3i92Odadurh7mFC5in5CDMxqfWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874186;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=sgxPBAvbkx/yvwzGcxpMOHACKXC7Qrl4fMvMJnldQV8=;
	b=PqudhOOi8wN63TcILKSlFop3YG4Aikn9zcKGc9R/jisTRt++gFA5hwUwyZIhN4HQZNgk
	 Hye2FJLk1goXp2sypKduNDrY+DmF++GGh82lm/T+enR3K+49IF3mT8IouKLgqboQ3Vxk2
	 Q7GI/4P1djd1DrSB9Dq9Bp9PNyd/ZC2BTorXOOmf1VJILo2xZ6MSHtOEIG8AD+2U+4Ty9
	 MHkMEKtGsCCRjZpnoxlbeLdlTbBIfpNgfrTjYVYz5mVL4WsjspAgHmkWbUk3dhg42HIrB
	 bk2Un1nG1nALeXYkchj6XV80WwYTwLpolK60KrPal6LacPPjSP1Kctt8cK0NiPDkfHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="E7PTwHF/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB4960F2741;
	Mon, 21 Dec 2026 17:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7PTwHF/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F4121F000DE;
	Mon, 21 Dec 2026 17:29:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874186;
	bh=sgxPBAvbkx/yvwzGcxpMOHACKXC7Qrl4fMvMJnldQV8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E7PTwHF/Z7GEbhz++vJLR7WvjN8qHOCagoG6pFSata5dCLofMK/Nr8DYpmZlloll4
	 lj1wvfPRkseS7mVLoP92MI+HopI0FrbGxJUnIJzgaOik74X40aaQvvAJbKZI1vBGca
	 2JBg2BuqEw+0XMmwVpC1Bw4OAuowzJv67/Z5AetceMzukweBVtlqorYD/A7HaePXzj
	 9H2XFccrLN5Yg+9M/BSc/33sz3tUC8mDPRjBuF58Q6urefzdZrseAXiUAh08MmOSb4
	 zjTXOnxKD/CMkkpGmbfaqZKsL2sMkf+v4mz83o2Xmlv6NttEPQxFiXHZrFyfQtyL2D
	 a7mcsCFYBwUKQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Tapio Reijonen <tapio.reijonen@vaisala.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Jerry Ray <Jerry.Ray@microchip.com>,
	Tristram Ha <Tristram.Ha@microchip.com>,
	Linus Walleij <linusw@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	woojung.huh@microchip.com,
	UNGLinuxDriver@microchip.com,
	andrew@lunn.ch,
	f.fainelli@gmail.com,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] net: dsa: microchip: enable the SGMII port of the KSZ9897S
Date: Mon, 21 Dec 2026 11:57:20 -0500
Message-ID: <20261221171316.1184659-525-sashal@kernel.org>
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

From: Tapio Reijonen <tapio.reijonen@vaisala.com>

[ Upstream commit 3037c2f6a9de3af9775427059546e705237f6723 ]

The KSZ9897 has an SGMII/1000BASE-X capable port 7, but its chip_info
entry never set .sgmii_port. ksz_has_sgmii_port() is therefore false,
ksz9477_pcs_create() is never called and ksz9477_phylink_mac_select_pcs()
returns NULL for port 7, so a phy-mode = "sgmii" or "1000base-x" link on
that port cannot come up.

Only the KSZ9897S has that port; the KSZ9897R has a second RGMII port
instead. Both report chip ID 0x00989700, so the port cannot be enabled
from the chip ID alone, and enabling it unconditionally breaks the
KSZ9897R badly: ksz9477_setup() propagates the failure of
xpcs_create_pcs_mdiodev() on a part without an XPCS, so the switch as a
whole stops probing.

The variants do differ in the read-only bit 7 of the port 7 XMII control
0 register, which reads one on the KSZ9897S and zero on the KSZ9897R.
Compare the KSZ9897S data sheet DS00002394C section 5.2.4.1 with the
KSZ9897R data sheet DS00002330D section 5.2.3.1.

Read that bit in ksz_switch_register() and use it to select a KSZ9897S
chip_data entry, which is the KSZ9897 one plus .sgmii_port = 7, with
port 7 no longer marked as supporting MII, RMII and RGMII. On the
KSZ9897S that port is permanently an SGMII port and only its
differential pairs are brought out, so advertising the xMII modes on it
would let phylink accept a mode the driver never programs:
ksz_phylink_need_config() skips the XMII control registers for the SGMII
port. The KSZ9477, which also has SGMII on port 7, is described the same
way. See DS00002394C section 4.11.

KSZ9897S_CHIP_ID selects that chip_data entry and nothing else.
dev->chip_id keeps the KSZ9897 chip ID that both parts report, so no
other chip ID comparison has to know about the variant,
ksz_check_device_id() is unchanged, and a device tree naming the KSZ9897
keeps matching whichever part is fitted. No binding change is needed and
existing device trees keep working.

Tested on a KSZ9897S with a 1000BASE-LX fibre SFP on port 7: bit 7 of
the port 7 XMII control 0 register reads one, the switch is identified
as a KSZ9897S and the PCS is created. The port advertises
1000baseX/Full, clause 37 in-band autonegotiation completes against the
link partner, and the link comes up at 1Gbps/full duplex and passes
traffic.

Suggested-by: Nicolai Buchwitz <nb@tipi-net.de>
Suggested-by: Jerry Ray <Jerry.Ray@microchip.com>
Suggested-by: Tristram Ha <Tristram.Ha@microchip.com>
Signed-off-by: Tapio Reijonen <tapio.reijonen@vaisala.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Link: https://patch.msgid.link/20260904-ksz9897-sgmii-port-v5-1-9bd4a0381aa8@vaisala.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `3037c2f6a9de` to the checked-out **Linux v7.3.6** tree. Its
driver already has the code to operate the KSZ9897S serial port, but its
chip table prevents that code from running. The patch applies cleanly
and the patched driver builds. The author’s hardware test demonstrated
the user-visible result: a 1000BASE-LX link on port 7 negotiated at 1
Gb/s full duplex and passed traffic.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `net: dsa: microchip`. Action `enable`. The
  stated intent is to make physical port 7 usable on the KSZ9897S while
  preserving the KSZ9897R’s second parallel MAC interface.
- **1.2 Record:** `Suggested-by` Nicolai Buchwitz `<nb@tipi-net.de>`,
  Jerry Ray `<Jerry.Ray@microchip.com>`, and Tristram Ha
  `<Tristram.Ha@microchip.com>`. `Signed-off-by` Tapio Reijonen
  `<tapio.reijonen@vaisala.com>`. `Reviewed-by` Linus Walleij
  `<linusw@kernel.org>`. `Signed-off-by` Jakub Kicinski
  `<kuba@kernel.org>`. The commit has one `Link` trailer. It has no
  `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or stable `Cc`
  trailer. The author describes the hardware test in the body. [Link
  trailer — v5
  submission](https://patch.msgid.link/20260904-ksz9897-sgmii-
  port-v5-1-9bd4a0381aa8@vaisala.com)
- **1.3 Record:** Both variants report `0x00989700`. The shared
  descriptor leaves `sgmii_port` zero, so switch setup skips PCS
  creation and phylink cannot select a PCS for port 7. The symptom is
  loss of the S variant’s SGMII/1000BASE-X link. Unconditionally setting
  the field would introduce a different failure on the R variant: a
  failed XPCS probe would abort setup of the whole switch. The message
  names no affected kernel release.
- **1.4 Record:** The word *enable* describes a hardware capability
  correction. The driver already recognizes the switch and implements
  both serial modes. The missing piece is identifying which port
  hardware is fitted.

### Phase 2 — Diff

- **2.1 Record:** `drivers/net/dsa/microchip/ksz_common.c` changes by
  `+60/−1`, `drivers/net/dsa/microchip/ksz_common.h` by `+5/−0`, and
  `include/linux/platform_data/microchip-ksz.h` by `+1/−0`. Total
  `+66/−1`. `ksz_switch_register()` is the only function changed.
- **2.2 Record:** The six hunks add the S descriptor, declare a lookup
  ID, replace the direct chip-ID lookup with a conditional register
  read, add the S model index, define the register and bit, and add the
  synthetic lookup ID. Comparing the descriptors field by field, only
  the ID, name, `sgmii_port`, and port 7’s MII/RMII/RGMII flags differ.
  Port 6 retains its parallel modes.
- **2.3 Record:** This is a hardware identification and capability bug.
  At address `0x7300`, read-only bit 7 is one on S and zero on R. The S
  data sheet also identifies port 7 as permanently serial. The patch
  uses the bit to select driver data and retains the physical ID in
  `dev->chip_id`, which is what `ksz_check_device_id()` compares against
  firmware or platform data. [S data sheet, §§4.11 and 5.2.4.1](https://
  www.microchip.com/content/dam/mchp/documents/OTH/ProductDocuments/Data
  Sheets/KSZ9897S-Data-Sheet-DS00002394C.pdf) · [R data sheet, §5.2.3.1]
  (https://www.microchip.com/content/dam/mchp/documents/OTH/ProductDocum
  ents/DataSheets/KSZ9897R-Data-Sheet-DS00002330D.pdf)
- **2.4 Record:** The new read is confined to KSZ9897 registration. A
  read error aborts probe, and a subsequent PCS initialization error
  aborts setup on an identified S. On a successful read of an R, the
  original descriptor remains selected. The patch changes neither packet
  handling nor locking.

### Phase 3 — Git history

- **3.1 Record:** `45316818371d` introduced generic KSZ9897 support in
  v4.19. Blame traces the common table and lookup to `462d525018f0` and
  the parallel-mode flags to `65ac79e18120`, both first present in
  v5.19. The relevant PCS omission dates to `e8c35bfce4c1` in v6.16: it
  introduced `sgmii_port` and the PCS path, enabling KSZ9477 and LAN9646
  while leaving KSZ9897 unset. These are provenance dates, not separate
  backport verdicts.
- **3.2 Record:** There is no `Fixes` target to follow. I inspected the
  introducing diffs and verified the PCS prerequisite is an ancestor of
  local `HEAD`.
- **3.3 Record:** Recent local changes include KSZ8765 fiber detection,
  KSZ8463 PTP work, and KSZ9477 setup refactoring. `7c494a10f937`, which
  placed the PCS creation check in `ksz9477_setup()`, is in this tree.
  The candidate is a single patch.
- **3.4 Record:** A path-limited author search found no earlier
  Microchip DSA commit by Tapio Reijonen at local `HEAD`. Upstream
  history also shows his later, separate IRQ mutex fix, `ba1dc196502f`.
  The KSZ section of `MAINTAINERS` names Woojung Huh and Microchip’s
  driver group.
- **3.5 Record:** The required port helpers, capability callback, XPCS
  creation function, phylink selector, and Kconfig selection of
  `PCS_XPCS` are all present. No prerequisite backport was identified.

### Phase 4 — Mailing list and hardware evidence

- **4.1 Record:** `b4 dig` matched v5 by patch ID. `b4 dig -a` returned
  v2–v5, and the archived thread supplied v1. V1 was reposted after
  queue overflow. Buchwitz identified the R probe problem in v2, and
  Reijonen requested its withdrawal. V3 distinguished S from R. V4
  removed invalid parallel modes from S port 7. V5 incorporated Ha’s
  suggestion to preserve the physical chip ID. V5 was the latest
  revision found. [V2 discussion](https://lore.kernel.org/r/462378b275d6
  0c704bd0d97d6383c528@tipi-net.de) · [V5 revision
  history](https://lore.kernel.org/r/20260904-ksz9897-sgmii-
  port-v5-1-9bd4a0381aa8@vaisala.com)
- **4.2 Record:** `b4 dig -w` confirmed both listed KSZ maintainers, the
  DSA and networking reviewers, Russell King, `netdev`, and `linux-
  kernel` were recipients. Linus Walleij explicitly reviewed v5. The v5
  review bot raised one valid caveat: board code supplying the new
  synthetic ID as `ksz_platform_data.chip_id` would fail the physical-ID
  check with `-ENODEV`. Existing board descriptions using the shared ID
  continue to match. I found no human rejection of v5. [V5 review
  thread](https://lore.kernel.org/netdev/20260904-ksz9897-sgmii-
  port-v5-1-9bd4a0381aa8@vaisala.com/T/)
- **4.3 Record:** The author tested an S with a 1000BASE-LX SFP,
  observed PCS creation and Clause 37 negotiation, and passed traffic.
  He also relayed Microchip’s confirmation that `0x7300` reads `0xf8` on
  S and `0x78` on R. He explicitly said he had no R sample. I found one
  documented S-board test and no independent count of affected users.
  [Vendor confirmation relayed by the author](https://lore.kernel.org/r/
  e2feeb88-8e4d-4b00-93db-2305a59b77ce@vaisala.com)
- **4.4 Record:** V1–v5 are revisions of one patch. The v3 review also
  identified a pre-existing PCS teardown omission, verified against the
  local code in Phase 8. [V3 review](https://lore.kernel.org/r/178836911
  986.3394541.10513395709262597554@kernel.org)
- **4.5 Record:** The stable-list search for `KSZ9897*` and `SGMII` in
  the subject returned no matches. A broader `KSZ9897S` search found
  unrelated IRQ mutex and EEE traffic. I found no stable-specific
  technical objection or nomination for this port fix.

### Phase 5 — Code semantics

- **5.1 Record:** `ksz_switch_register()` changes. `ksz_switch_chips[]`
  provides the new data consumed by existing setup and phylink
  functions.
- **5.2 Record:** The direct callers are `ksz_spi_probe()`,
  `ksz9477_i2c_probe()`, and `ksz8863_smi_probe()`. The SPI and I²C
  tables match `microchip,ksz9897`. The added read executes in device
  probe context. [SPI match](./drivers/net/dsa/microchip/ksz_spi.c#L268)
  · [I²C match](./drivers/net/dsa/microchip/ksz9477_i2c.c#L99)
- **5.3 Record:** Registration detects the hardware ID, reads the
  discriminator through `ksz_read8()`, looks up the descriptor, checks
  the expected ID, and registers the DSA switch. `ksz9477_setup()` calls
  `ksz9477_pcs_create()` when `sgmii_port > 0`. That function creates
  the MDIO-backed XPCS and stores the returned PCS on the port. [Local
  PCS creation](/home/sasha/linux-
  cve/drivers/net/dsa/microchip/ksz9477.c:321) · [Local setup
  gate](/home/sasha/linux-cve/drivers/net/dsa/microchip/ksz9477.c:1696)
- **5.4 Record:** The verified path is bus probe → switch registration →
  DSA tree setup → `ksz9477_setup()`. During port configuration, DSA
  obtains the interface capabilities and phylink calls
  `ksz9477_phylink_mac_select_pcs()`. That callback returns the port PCS
  for SGMII or 1000BASE-X on the designated port. The user observes the
  result as Ethernet connectivity. [DSA port
  configuration](/home/sasha/linux-cve/net/dsa/port.c:1617) · [PCS
  selection](/home/sasha/linux-
  cve/drivers/net/dsa/microchip/ksz9477.c:2176)
- **5.5 Record:** The local KSZ9477 entry already combines `.sgmii_port
  = 7` with disabled parallel modes on port 7. LAN9646 also uses the
  existing PCS path, although its parallel-mode flags differ. The
  KSZ9477 entry is the closer precedent. [Local KSZ9477
  descriptor](/home/sasha/linux-
  cve/drivers/net/dsa/microchip/ksz_common.c:1380)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, commit
  `1a0388846138e`; the Makefile independently reports 7.3.6. The local
  KSZ9897 entry advertises parallel modes on port 7 and omits
  `sgmii_port`. Registration looks up only the shared chip ID. [Local
  descriptor](/home/sasha/linux-
  cve/drivers/net/dsa/microchip/ksz_common.c:1455) · [Local
  lookup](/home/sasha/linux-
  cve/drivers/net/dsa/microchip/ksz_common.c:3936)
- **6.2 Record:** The upstream diff passed `git apply --check` on this
  checkout and applied unchanged to an isolated copy. Against the
  candidate’s parent, the local `ksz_common.c`, `ksz9477.c`, and
  platform-data header are identical. The common header differs only in
  an unrelated KSZ8 register value. The patched Microchip driver, SPI
  and I²C front ends, and XPCS object compiled successfully for x86-64
  with DSA enabled.
- **6.3 Record:** Local source inspection and path-limited history
  searches found no equivalent S/R discriminator or alternate fix for
  the missing PCS. No backport adjustment is required.

### Phase 7 — Subsystem

- **7.1 Record:** **Peripheral, hardware-specific.** This is the
  Microchip DSA Ethernet switch driver. The functional benefit applies
  to KSZ9897S users; both KSZ9897 variants execute the new probe read.
- **7.2 Record:** The last 20 local Microchip DSA commits show active
  development, including IRQ operations, PTP, fiber detection, and setup
  changes. The descriptor and PCS mechanisms used by this patch predate
  that recent work.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is systems using KSZ9897S port
  7 for a serial Ethernet link. A board using the R variant needs its
  existing parallel-port behavior preserved.
- **8.2 Record:** The omission takes effect whenever the driver sets up
  an S. Link loss is observable when the board uses port 7 in SGMII or
  1000BASE-X mode. The failure is deterministic. The traced path starts
  at hardware probe; no unprivileged-user trigger was identified.
- **8.3 Record:** **High functional impact for the affected port.** A
  physical Ethernet interface cannot carry traffic. The whole-switch
  probe failure discussed during review was a defect in the earlier
  unconditional proposal.
- **8.4 Record:** **High benefit for affected boards, low-to-moderate
  regression risk.** The added probe read can fail, and enabling PCS
  creation also exposes S boards to an existing teardown leak. Local
  XPCS creation allocates a `dw_xpcs` and takes an MDIO-device
  reference. The KSZ teardown path has no matching `xpcs_destroy_pcs()`
  call, so a successful creation followed by unbind leaves those
  resources unreleased. This is a per-teardown cost, while the missing
  capability prevents every affected link from operating. [XPCS
  ownership](/home/sasha/linux-cve/drivers/net/pcs/pcs-xpcs.c:1509) ·
  [KSZ teardown](/home/sasha/linux-
  cve/drivers/net/dsa/microchip/ksz_common.c:2567)

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for inclusion is the local defect, existing
  PCS implementation, documented variant bit, successful S-board traffic
  test, clean application, and successful build. Evidence against is the
  additional probe failure point, the misleading platform-data constant,
  and the teardown leak newly reachable on S. **Unverified:** a full v5
  probe and traffic test on R, an SGMII-mode traffic test distinct from
  the fiber test, and a hardware run on the locally built kernel.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | Both data sheets support the
discriminator. The author passed traffic on S, and the local patched
driver compiled. |
| 2. Real user-visible bug | PASS | The local descriptor prevents PCS
creation for a physical serial port. |
| 3. Important issue | PASS | Complete loss of connectivity on that
port. |
| 4. Small and contained | PASS | 67 changed lines, one function, one
driver family. The default three-line-context diff spans 103 hunk-body
lines, just over the documented 100. The identical edits with two
context lines span 91 and also apply cleanly. |
| 5. No new feature or userspace API | PASS | Corrects the descriptor
for existing hardware using existing PCS operations and DT bindings. The
new enum constant is in a kernel platform-data header. |
| 6. Applies to this tree | PASS | Unmodified apply check and targeted
patched build both succeeded. |

- **9.3 Record:** The applicable exception is a **hardware-specific
  capability correction**. The synthetic lookup ID distinguishes
  variants inside an existing driver.
- **9.4 Record:** For v7.3.6, restoring a tested physical link outweighs
  the probe and teardown risks. The final revision includes the
  discriminator needed to protect R boards.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject in upstream history reachable from
`v7.4-rc1` after the older local `master` returned no match. Read the
full commit and trailers. |
| 2 | Read every hunk, ran `git show --numstat` and `git diff-tree
--check`, and compared both descriptors field by field. Verified the
register and port capabilities against both Microchip data sheets. |
| 3 | Blamed the descriptor, flags, lookup, hardware ID, helpers, and
setup gate. Read the introducing commits. Used tag-boundary and `HEAD`
ancestry checks plus path-limited file, author, and function history. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Direct web access to lore
failed; the downloaded mbox and `lei` recovered all five revisions and
their replies. Repeated the stable search restricted to the stable
archive. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and function-body
reads to verify all three registration callers, the two applicable bus
matches, DSA setup, port capabilities, PCS selection, and sibling
descriptors. |
| 6 | Verified tag, SHA, Makefile, preimage differences, and clean
application. Enabled DSA, XPCS, SPI, and I²C in an isolated build
configuration. Checked the resulting ELF objects, archive membership,
and compiler dependencies on the patched headers. The reviewed files in
the checkout remained clean. |
| 7 | Read the KSZ and networking `MAINTAINERS` entries, driver Kconfig,
and the 20 most recent subsystem commits. |
| 8 | Traced the probe error returns, XPCS allocation and reference
acquisition, KSZ port and switch teardown, and `phylink_destroy()`.
Hardware runtime evidence is limited to the tests and register
observations identified above. |
| 9 | Read the checked-out stable rules, counted default and reduced-
context hunks, and verified that both representations apply. The verdict
concerns only `1a0388846138e`. |

**YES**

 drivers/net/dsa/microchip/ksz_common.c      | 61 ++++++++++++++++++++-
 drivers/net/dsa/microchip/ksz_common.h      |  5 ++
 include/linux/platform_data/microchip-ksz.h |  1 +
 3 files changed, 66 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/microchip/ksz_common.c b/drivers/net/dsa/microchip/ksz_common.c
index 9bae6b87a1f88..93bc0ea678dd7 100644
--- a/drivers/net/dsa/microchip/ksz_common.c
+++ b/drivers/net/dsa/microchip/ksz_common.c
@@ -1486,6 +1486,41 @@ const struct ksz_chip_data ksz_switch_chips[] = {
 		.gbit_capable	= {true, true, true, true, true, true, true},
 	},
 
+	[KSZ9897S] = {
+		.chip_id = KSZ9897S_CHIP_ID,
+		.dev_name = "KSZ9897S",
+		.num_vlans = 4096,
+		.num_alus = 4096,
+		.num_statics = 16,
+		.cpu_ports = 0x7F,	/* can be configured as cpu port */
+		.port_cnt = 7,		/* total physical port count */
+		.port_nirqs = 2,
+		.num_tx_queues = 4,
+		.num_ipms = 8,
+		.ops = &ksz9477_dev_ops,
+		.switch_ops = &ksz9477_switch_ops,
+		.phylink_mac_ops = &ksz9477_phylink_mac_ops,
+		.phy_errata_9477 = true,
+		.mib_names = ksz9477_mib_names,
+		.mib_cnt = ARRAY_SIZE(ksz9477_mib_names),
+		.reg_mib_cnt = MIB_COUNTER_NUM,
+		.regs = ksz9477_regs,
+		.masks = ksz9477_masks,
+		.shifts = ksz9477_shifts,
+		.xmii_ctrl0 = ksz9477_xmii_ctrl0,
+		.xmii_ctrl1 = ksz9477_xmii_ctrl1,
+		.supports_mii	= {false, false, false, false,
+				   false, true, false},
+		.supports_rmii	= {false, false, false, false,
+				   false, true, false},
+		.supports_rgmii = {false, false, false, false,
+				   false, true, false},
+		.internal_phy	= {true, true, true, true,
+				   true, false, false},
+		.gbit_capable	= {true, true, true, true, true, true, true},
+		.sgmii_port = 7,
+	},
+
 	[KSZ9893] = {
 		.chip_id = KSZ9893_CHIP_ID,
 		.dev_name = "KSZ9893",
@@ -3897,6 +3932,7 @@ int ksz_switch_register(struct ksz_device *dev)
 	struct device_node *ports;
 	phy_interface_t interface;
 	unsigned int port_num;
+	u32 lookup_chip_id;
 	int ret;
 	int i;
 
@@ -3934,7 +3970,30 @@ int ksz_switch_register(struct ksz_device *dev)
 	if (ret)
 		return ret;
 
-	info = ksz_lookup_info(dev->chip_id);
+	lookup_chip_id = dev->chip_id;
+
+	/* The KSZ9897S and the KSZ9897R report the same chip ID and differ
+	 * only in chip_data: only the S has the SGMII port 7, the R has a
+	 * second RGMII port instead. Bit 7 of the port 7 XMII control 0
+	 * register is read-only and tells them apart; it reads one on the S.
+	 * Compare the KSZ9897S data sheet DS00002394C section 5.2.4.1 with
+	 * the KSZ9897R data sheet DS00002330D section 5.2.3.1.
+	 *
+	 * Only the chip_data entry differs, so dev->chip_id keeps the shared
+	 * chip ID and nothing else has to know about the variant.
+	 */
+	if (dev->chip_id == KSZ9897_CHIP_ID) {
+		u8 val;
+
+		ret = ksz_read8(dev, KSZ9897_REG_PORT7_XMII_CTRL_0, &val);
+		if (ret)
+			return ret;
+
+		if (val & KSZ9897_PORT7_SGMII_SEL)
+			lookup_chip_id = KSZ9897S_CHIP_ID;
+	}
+
+	info = ksz_lookup_info(lookup_chip_id);
 	if (!info)
 		return -ENODEV;
 
diff --git a/drivers/net/dsa/microchip/ksz_common.h b/drivers/net/dsa/microchip/ksz_common.h
index f6104f714a8d1..bb75eebba9203 100644
--- a/drivers/net/dsa/microchip/ksz_common.h
+++ b/drivers/net/dsa/microchip/ksz_common.h
@@ -284,6 +284,7 @@ enum ksz_model {
 	KSZ9477,
 	KSZ9896,
 	KSZ9897,
+	KSZ9897S,
 	KSZ9893,
 	KSZ9563,
 	KSZ9567,
@@ -874,6 +875,10 @@ static inline bool ksz_is_sgmii_port(struct ksz_device *dev, int port)
 #define SKU_ID_KSZ8563			0x3c
 #define SKU_ID_KSZ9563			0x1c
 
+/* KSZ9897 specific register: port 7 XMII control 0 */
+#define KSZ9897_REG_PORT7_XMII_CTRL_0	0x7300
+#define KSZ9897_PORT7_SGMII_SEL		BIT(7)
+
 /* Driver set switch broadcast storm protection at 10% rate. */
 #define BROADCAST_STORM_PROT_RATE	10
 
diff --git a/include/linux/platform_data/microchip-ksz.h b/include/linux/platform_data/microchip-ksz.h
index 028781ad40593..fe8df1774289c 100644
--- a/include/linux/platform_data/microchip-ksz.h
+++ b/include/linux/platform_data/microchip-ksz.h
@@ -34,6 +34,7 @@ enum ksz_chip_id {
 	KSZ9477_CHIP_ID = 0x00947700,
 	KSZ9896_CHIP_ID = 0x00989600,
 	KSZ9897_CHIP_ID = 0x00989700,
+	KSZ9897S_CHIP_ID = 0x00989701,
 	KSZ9893_CHIP_ID = 0x00989300,
 	KSZ9563_CHIP_ID = 0x00956300,
 	KSZ8567_CHIP_ID = 0x00856700,
-- 
2.53.0

