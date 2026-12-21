Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873624;
	b=Q8keWFNx6+KNXGxs46919UdT+2tKv19qOXaxSikuYUp5Jx1Ggy0i3LPEh9eVMYXC2SJw
	 cZFIwqg+IZfPNPaLYxwtrqNhehu21R6BPGjHNOsuje2d4PK/AWhVS5ZggtsWoAjThtZMW
	 rcgsoAmx0ubXpNmRe2XFBwcaQzsPV4R0vgNgyBxhZau/pOGG5AohCqHHOcPoUWto+eidS
	 r6Ir3dw7qFBNUcDNFcHyUoNPWX3Hu4vspSJlPaKOXTjMfbxHLjAkAKwad0EnjBmVYj5dQ
	 65eIKkLDYHTmYfUt6wQ54f4CH1jzgEO4XdADrVRxilJ6PfUt+ZDFwcKaMrthVyUkYyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873624;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=+ghOTFGdiXIvuRnWM8X8VOwFA6cLwul5h4anpjdpxos=;
	b=GJ/QlJaR/OnXbuXdVlPY0wRA8sSkWK18wgvlR5vLKwcTBxA+KaI8YF15eeglTreDXm51
	 LQv3csbnkMyfhgTqh3Sw5nmupEL9LlkmRUlUUdZ6b+24yhHBp+lxs7NCUH1WLbXypf50U
	 8RnQpZmTK9gzV8Y4XvTvMXlBoOGC6bzZpSj6oXivuoRbWQljXPWHpJ9xb2ZZjhWShSQOU
	 Ujp/qsfWXEx0DhN8OEihCnk6HMiMa4UPleQ4Vz/bEwVXpqq6cmjG7EDo/LLvYq/PGEpPW
	 ks2bVBFoXYRWcbw8h+Fr//kTNE+KuY6rr68j8RseZx0knh6kWz6bIjldewyVG7omAcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ompiaU6u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C191C6099C2B;
	Mon, 21 Dec 2026 17:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ompiaU6u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 052F31F000DA;
	Mon, 21 Dec 2026 17:20:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873624;
	bh=+ghOTFGdiXIvuRnWM8X8VOwFA6cLwul5h4anpjdpxos=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ompiaU6urrny/BudHLeSBIwKQXJ6AYOTJmDY7hrgnI8pmE9p3wkgjdWFnIpuFKMta
	 51KFoT3iWvibZ1409kW7sCeHs8TTOujxvXozLhHQ443+CazsN/ev5QP1CKHE6GGZZz
	 wOf3GrkKRzxODwj197Djkov+jL2Ucw3Nqv639DuIRUfq8pd1H72j20HVRckFXWGG7Q
	 C6xu+A0mSpOjGBqER1Le7jRQVOnGIZqCJxoaG5pTxz60Mn8vItKNr7OYCWAz2Hi1cY
	 7bs3fMEc7lXX9TZ2aw905/oMYuh//Mj/UyuBH0JgIU+Vw8+8kEolPVLbd0hmnFeKfo
	 o9GxGicWVE80Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	catalin.marinas@arm.com,
	will@kernel.org,
	tglx@linutronix.de,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH AUTOSEL 7.3] irqchip/gic-v3: Add Altera SoCFPGA Agilex5 GIC600 DMA32 erratum workaround
Date: Mon, 21 Dec 2026 11:52:26 -0500
Message-ID: <20261221171316.1184659-231-sashal@kernel.org>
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

From: Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>

[ Upstream commit 0c65a1331928d0207c385f03fb5eba0cfecce0e6 ]

Agilex5 integrates GIC600 with an ACE-lite interface limited to a 32-bit
address bus, so the ITS can only access the first 4 GB of physical address
space. Register intel,socfpga-agilex5 on the existing
dma_32bit_impaired_platforms list so ITS allocations use GFP_DMA32.

The workaround is guarded by ALTERA_ERRATUM_AGILEX5_2_1_23, which is
selected by ARCH_INTEL_SOCFPGA as all Agilex5 devices are affected.

This limitation is documented as Agilex 5 ES Device Errata 2.1.23 (825514).

Signed-off-by: Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Marc Zyngier <maz@kernel.org>
Link: https://docs.altera.com/r/docs/825514/current/agilex-5-es-device-errata-and-user-guidelines/hps-gicv3-its-and-lpi-unable-to-access-physical-memory-larger-than-32-bits-causing-msi-x-interrupt-failure
Link: https://lore.kernel.org/linux-arm-kernel/372f059069a5551ea1096015f855cc306dbd7cd4.1747368554.git.adrianhoyin.ng@altera.com/ # v1
Link: https://lore.kernel.org/linux-arm-kernel/6a44509ca0edaabc17e59d2e27fef1c782183456.1751618484.git.adrianhoyin.ng@altera.com/ # v2
Link: https://lore.kernel.org/linux-arm-kernel/20260622024945.21354-1-muhammad.nazim.amirul.nazle.asmade@altera.com/ # v3 (untagged)
Link: https://lore.kernel.org/all/20260904091114.2259616-1-adrian.ho.yin.ng@altera.com/ #v4
Link: https://patch.msgid.link/fc927e43892b86200e157fa303b0d1dd344caffd.1788751033.git.adrian.ho.yin.ng@altera.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This commit should be backported to the checked-out tree, Linux 7.3.6.
Agilex5 is already supported here, and its GIC-600 ITS can only reach
the first 4 GB of physical memory. Without this workaround, MSI-X stops
working once RAM extends above that limit.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [irqchip/gic-v3] [Add] Altera SoCFPGA Agilex5
GIC-600 DMA32 erratum workaround. The verb is “Add”, and the object is a
hardware workaround for an existing ITS limitation.

**Step 1.2.** Tags in the committed patch:

- Signed-off-by: Adrian Ng Ho Yin \<adrian.ho.yin.ng@altera.com\>
  (author, Altera)
- Signed-off-by: Thomas Gleixner \<tglx@kernel.org\> (IRQ maintainer)
- Reviewed-by: Marc Zyngier \<maz@kernel.org\> (GIC maintainer)
- Link: Altera doc 825514, Agilex 5 ES errata 2.1.23, “HPS GICv3 ITS and
  LPI unable to access physical memory larger than 32 bits causing MSI-X
  interrupt failure”
- Link: lore v1, v2, v3 (untagged), v4, and the applied v5 message id

No Fixes:, Reported-by:, Tested-by:, Acked-by:, or Cc: stable. That
absence is expected for this review and is not a negative signal. Sasha
Levin’s sign-off is pipeline metadata and is ignored.

**Step 1.3.** Record: Agilex5’s GIC-600 ACE-lite port is a 32-bit
address bus, so the ITS cannot DMA above 4 GB. The fix registers
`intel,socfpga-agilex5` on the existing `dma_32bit_impaired_platforms`
list so ITS allocations use `GFP_DMA32`. The Kconfig symbol
`ALTERA_ERRATUM_AGILEX5_2_1_23` is selected by `ARCH_INTEL_SOCFPGA`
because every Agilex5 device is affected. The published symptom is MSI-X
interrupt failure. No kernel version range is named in the message.

**Step 1.4.** Record: This is a hardware erratum workaround, not a
disguised cleanup. v2 review text from Marc Zyngier calls the 32-bit
ACE-lite limit a bug that needs an erratum number.

## Phase 2: Diff analysis

**Step 2.1.** Record:

| File | Change |
|---|---|
| `Documentation/arch/arm64/silicon-errata.rst` | +3 (registry row) |
| `arch/arm64/Kconfig` | +9 (hidden bool) |
| `arch/arm64/Kconfig.platforms` | +1 (`select`) |
| `drivers/irqchip/irq-gic-v3-its.c` | +3 (compatible string) |

About 16 insertions, no deletions. Functions touched: none new. The only
code change is the `dma_32bit_impaired_platforms[]` table consumed by
existing `its_enable_dma32()`. Scope: single-purpose quirk across the
errata registry, arm64 Kconfig, and the ITS driver.

**Step 2.2.** Record:

- `irq-gic-v3-its.c`: before, the DMA32 platform list contains Renesas
  R-Car Gen4 and Rockchip RK3566/RK3568. After,
  `CONFIG_ALTERA_ERRATUM_AGILEX5_2_1_23` also inserts `"intel,socfpga-
  agilex5"`. Affected path is ITS probe, not an error path.
- `Kconfig`: new hidden `ALTERA_ERRATUM_AGILEX5_2_1_23`, placed with the
  other GIC errata, immediately before `RENESAS_ERRATUM_GEN4GICITS1`.
- `Kconfig.platforms`: `ARCH_INTEL_SOCFPGA` selects that symbol.
- `silicon-errata.rst`: documents implementor Altera, component SoCFPGA
  Agilex5, erratum 2.1.23.

**Step 2.3.** Record: [hardware workaround]. `its_enable_dma32()`
already ORs `GFP_DMA32` into `gfp_flags_quirk` when
`of_machine_compatible_match()` hits the list. `its_alloc_pages_node()`
allocates with `gfp | gfp_flags_quirk`, so ITS tables stay in the first
4 GB. The GIC-600 IIDR match (`0x0201743b`, mask `0xffffffff`) is the
existing “Broken GIC600 integration limited to 32bit PA” quirk entry;
this patch only adds the platform string.

**Step 2.4.** Record: The fix is the extension the July 2026 refactor
was written for: new platforms are added as compatible strings, with no
new quirk function. It is minimal. On any machine whose root compatible
is not `intel,socfpga-agilex5`, `its_enable_dma32()` returns false and
behavior is unchanged. On Agilex5, allocations are constrained to
`ZONE_DMA32`, which is the same tradeoff already used for RK356x and
R-Car Gen4 in this tree. The documentation cell is flush against the
column width (29 characters, no padding space). That is cosmetic.

## Phase 3: Git history

**Step 3.1.** Record: `git blame` on `dma_32bit_impaired_platforms[]`
shows `ee83126141801` (Marek Vasut, 2026-07-07) created the shared list
and `a8818827486cd` added the Renesas strings the same day.
`gfp_flags_quirk` and `its_enable_dma32()` come from `2d81e1bb625238`
(Dmitry Osipenko, 2025-02-17, Rockchip erratum 3568002). Agilex5 DT
support was added in `2d599bc43813c` (2023-08-01). All three are
ancestors of HEAD. The missing piece is the Agilex5 string; the bug is
the un-worked-around integration, present for as long as this tree has
booted Agilex5 with more than 4 GB.

**Step 3.2.** Record: No Fixes: tag. Not applicable. The mechanism it
extends is the Rockchip quirk plus the July 2026 refactor, both in this
tree (`git merge-base --is-ancestor` exit status 0).

**Step 3.3.** Record: Recent ITS history in this tree includes the
refactor `ee83126141801` (“new entries can be added purely as new
compatible strings”) and the Renesas user of that list `a8818827486cd`.
v5’s changelog says it was rebased onto that shared list. This commit is
a single patch, not patch X/Y.

**Step 3.4.** Record: Author is an Altera engineer, not the IRQ
maintainer. The GIC maintainer reviewed v5, and the IRQ maintainer
signed the commit. `git log --author` was not needed beyond that; the
review trail is in the v2–v5 threads.

**Step 3.5.** Record: The patch assumes
`dma_32bit_impaired_platforms[]`, `its_enable_dma32()`,
`of_machine_compatible_match()`, and the GIC-600 IIDR quirk entry. All
of those exist in this checkout. It applies on its own once those are
present. They are present. v2’s separate `its_enable_agilex5()` was
replaced by this list entry and is not a prerequisite.

## Phase 4: Mailing list

`b4 dig -c` cannot be used: this commit is not in the checkout, so there
is no local SHA. The message ids in the commit message were fetched with
`b4 mbox`.

**Step 4.1.** Record:

- v2 (2025-07-04): Marc Zyngier: this is a bug and should reuse the
  existing workaround rather than a new function. He also asked for an
  erratum number. v2 still had a separate quirk and a wrong `#ifdef`
  (missing `CONFIG_`).
- v3 (2026-06-22, untagged, and it said “40 bits”): Marc rejected the
  process and pointed at Marek Vasut’s in-flight Renesas series. The
  author agreed to resubmit after that landed.
- v4 (2026-09-04): rebased onto `dma_32bit_impaired_platforms`. Marc
  asked to rename the symbol to `ALTERA_ERRATUM_AGILEX5_2_1_23`, move it
  next to the other GIC errata, and `select` it from
  `ARCH_INTEL_SOCFPGA`.
- v5 (2026-09-07, msgid `fc927e43892b86200e157fa303b0d1dd344caffd.178875
  1033.git.adrian.ho.yin.ng@altera.com`): those three comments are
  implemented. Marc replied `Reviewed-by: Marc Zyngier <maz@kernel.org>`
  the same day. The committed diff matches v5.

No NAK of the v5 code. No reviewer asked for Cc: stable. Applied v5 is
the latest revision on the thread.

**Step 4.2.** Record: v5 was sent to `maz@kernel.org`,
`tglx@kernel.org`, `linux-arm-kernel`, and `linux-kernel`. Both the GIC
maintainer and the IRQ maintainer were on it. Marc reviewed it; Thomas
Gleixner’s sign-off is on the committed patch.

**Step 4.3.** Record: The bug report is the vendor erratum, not a syzbot
or bugzilla report. The linked title states MSI-X failure when physical
addresses need more than 32 bits. The HTML errata page was not fetched.
Severity is taken from that title plus the v2/v5 commit text, which
agree on a 32-bit ACE-lite limit (v3’s “40 bits” wording was abandoned).

**Step 4.4.** Record: Standalone. v2 was explicitly `1/1`. Later
versions are a single patch. The Renesas refactor it depends on is
already in this tree.

**Step 4.5.** Record: A lore HTML search for the stable list was blocked
(bot check / 404). No stable discussion was retrieved. The patch does
not nominate itself for stable. That does not change the technical case.

## Phase 5: Code semantics

**Step 5.1.** Record: No function is added or edited. The modified site
is the data table `dma_32bit_impaired_platforms[]`, read only by
`its_enable_dma32()`.

**Step 5.2.** Record: `its_enable_dma32` is the `.init` of the existing
quirk “ITS: Broken GIC600 integration limited to 32bit PA” (`iidr =
0x0201743b`). `its_enable_quirks()` calls `gic_enable_quirks()` during
`its_probe_one()`. `its_probe_one()` is called from `its_of_probe()` and
from the ACPI MADT parser. `its_init()` calls `its_of_probe()` when the
GIC node is an OF node. On Agilex5 that is boot-time ITS probe.
`socfpga_agilex5.dtsi` has `arm,gic-v3` plus an `arm,gic-v3-its` `msi-
controller` node.

**Step 5.3.** Record: `its_enable_dma32()` calls
`of_machine_compatible_match()` and then sets `gfp_flags_quirk |=
GFP_DMA32`. `its_alloc_pages_node()` passes that into
`alloc_pages_node()`. `ZONE_DMA32` is `default y if ARM64`
(`mm/Kconfig`), and `GFP_DMA32` is `__GFP_DMA32`
(`include/linux/gfp_types.h`), documented as requiring a 32-bit address.
Every `its_alloc_pages` / `its_alloc_pages_node` site in this file goes
through that helper.

**Step 5.4.** Record: Call chain is `its_init()` → `its_of_probe()` →
`its_probe_one()` → `its_enable_quirks()` → `its_enable_dma32()`. It
runs on every Agilex5 boot that probes the ITS, which the in-tree DT
does. It is not a userspace-triggered security bug. It is reached on
every normal boot of this SoC. The reference board DTs leave the memory
`reg` at `0x80000000` with size 0 for the bootloader to fill, so boards
with more than 4 GB hit the erratum as soon as the page allocator hands
the ITS a page above 4 GB.

**Step 5.5.** Record: The same list already carries Renesas `r8a779f0` /
`r8a779g0` / `r8a779h0` and Rockchip `rk3566` / `rk3568`, behind their
own Kconfig symbols. Agilex, Agilex7, and Agilex5 root compatibles are
distinct: `intel,socfpga-agilex`, `intel,socfpga-agilex72`, and
`intel,socfpga-agilex5`. `of_device_is_compatible()` matches a full
compatible string, so the other SoCFPGA families do not take the quirk.

## Phase 6: This tree

**Step 6.1.** Record: `git describe HEAD` is `v7.3.6`. Makefile is
`VERSION = 7`, `PATCHLEVEL = 3`, `SUBLEVEL = 6`. v7.3 is 2026-10-18;
v7.3.6 is 2026-11-23. The buggy integration is in this tree: Agilex5 DT
and GIC ITS node since 2023, DMA32 quirk machinery since February 2025,
shared platform list since July 2026. `ALTERA_ERRATUM_AGILEX5` and
`intel,socfpga-agilex5` inside `irq-gic-v3-its.c` are absent.
`arch/arm64/configs/defconfig` sets `CONFIG_ARCH_INTEL_SOCFPGA=y`, so
the new `select` turns the workaround on for the standard arm64
defconfig.

**Step 6.2.** Record: Clean apply. Local context matches each hunk: the
DMA32 list starts with the Renesas ifdef, `NVIDIA_OLYMPUS_1027_ERRATUM`
is immediately followed by `RENESAS_ERRATUM_GEN4GICITS1`,
`ARCH_INTEL_SOCFPGA` has no existing `select`, and `silicon-errata.rst`
has Allwinner then Ampere at the insertion point. v5 was written against
that post-Renesas list, which this tree already has.

**Step 6.3.** Record: No earlier Agilex5 ITS DMA32 workaround is in this
tree. The related commits that must already be present
(`2d81e1bb625238`, `ee83126141801`, `a8818827486cd`) are present.

## Phase 7: Subsystem

**Step 7.1.** Record: irqchip, ARM GICv3 ITS, plus arm64 errata Kconfig.
Criticality is IMPORTANT for Agilex5 users (interrupt delivery for every
MSI-X device) and PERIPHERAL for everyone else, because the compatible
check gates it.

**Step 7.2.** Record: `irq-gic-v3-its.c` is actively fixed in this
series (leaks, vPE table lifetime, the July 2026 DMA32 refactor). The
platform Kconfig is mature; Agilex5 support has been in-tree since 2023.

## Phase 8: Impact and risk

**Step 8.1.** Record: Platform-specific. Affected users are Agilex5
systems whose physical RAM extends past 4 GB. Other machines keep the
current ITS allocation behavior.

**Step 8.2.** Record: Trigger is ITS probe and later ITS table
allocation when the page allocator returns a page above 4 GB. That is
normal on a >4 GB board, not a rare race. An unprivileged user does not
need to do anything; the failure shows up as MSI-X devices that never
interrupt.

**Step 8.3.** Record: Failure mode is MSI-X interrupt failure for
devices behind this ITS (the vendor erratum’s stated effect). Severity
is HIGH for those boards: PCIe and on-chip DMA devices that use MSI-X do
not deliver interrupts. It is not described as a panic or memory
corruption.

**Step 8.4.** Record: Benefit is high for Agilex5 users on this stable
tree, which already claims to support the SoC and ships its DT. Risk is
very low: 16 lines, one compatible string, hidden Kconfig selected by
the platform option, runtime match before any flag change, same
allocation constraint already shipped for two other GIC-600
integrations. Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1.** For backporting:

- Real, documented SoC integration bug: GIC-600 ITS cannot DMA above 4
  GB, so MSI-X fails.
- Agilex5 DT, ITS node, and the shared DMA32 quirk list are all in
  v7.3.6; the workaround is the missing line.
- Same pattern as the Rockchip and Renesas quirks already in this tree.
  Marc Zyngier asked for this shape and Reviewed-by v5. Thomas Gleixner
  signed the commit.
- 16 lines, no new API, no new driver, no behavior change except on
  `intel,socfpga-agilex5`.
- Hunks match this tree and should apply cleanly.
- `silicon-errata.rst` is the registry of workarounds that are
  backported to stable.

Against:

- Only Agilex5 boards with memory above 4 GB are affected.
- No Cc: stable and no user bug tracker beyond the vendor erratum.
- v3 temporarily described the limit as 40 bits; v5 and the erratum
  title both say 32-bit / 4 GB, and v5 is what was committed.
- Stable-list search could not be completed through the lore HTML
  endpoint.

Unresolved: the errata PDF body was not opened, and no post-v5 follow-up
was found because lore HTML search was blocked. The v5 thread itself
ends at Marc’s Reviewed-by, and the committed diff is that v5 patch.

**Step 9.2.** Stable-rules checklist:

1. Obviously correct and tested? PASS. It reuses a maintainer-suggested
   mechanism, and the GIC maintainer reviewed the final patch.
   Independent hardware retest was not found in the thread.
2. Fixes a real bug that affects users? PASS. Agilex5 is supported in
   this tree; MSI-X fails when RAM exceeds 4 GB.
3. Important issue? PASS. Broken MSI-X on a supported SoC is a device-
   breaking erratum workaround, which stable rules treat as backport
   material. Severity HIGH for those systems.
4. Small and contained? PASS. 16 insertions, four files, one string in
   an existing table.
5. No new features or APIs? PASS. Hidden Kconfig and one compatible
   string. No sysfs, ioctl, or module parameter.
6. Can apply to the local tree? PASS. Prerequisites are in v7.3.6 and
   the surrounding context matches.

**Step 9.3.** Record: Hardware quirk / workaround for a broken SoC
interrupt-controller integration. Also a documentation-registry update
for that workaround. Both are stable-exception categories.

**Step 9.4.** Backport it to v7.3.6. The SoC and the ITS DMA32 framework
are already here; this only turns on the existing workaround for
Agilex5, which is what stops MSI-X from failing above 4 GB.

Verification:

- [Phase 1] Parsed subject and body: GIC-600 ACE-lite 32-bit limit,
  MSI-X failure, symbol `ALTERA_ERRATUM_AGILEX5_2_1_23` selected by
  `ARCH_INTEL_SOCFPGA`.
- [Phase 1] Tags: Reviewed-by Marc Zyngier, Signed-off-by Thomas
  Gleixner, links to errata 825514 and lore v1–v5. No Fixes: or Cc:
  stable.
- [Phase 2] Diff inventory: +3 rst, +9 Kconfig, +1 Kconfig.platforms, +3
  `irq-gic-v3-its.c`.
- [Phase 2] Local `its_enable_dma32()` sets `gfp_flags_quirk |=
  GFP_DMA32`; `its_alloc_pages_node()` ORs that into
  `alloc_pages_node()`. Quirk entry IIDR `0x0201743b` is already present
  at lines 4993–4998.
- [Phase 3] `git describe HEAD` = v7.3.6; Makefile 7.3.6. v7.3 dated
  2026-10-18, v7.3.6 dated 2026-11-23.
- [Phase 3] `git blame`: list from `ee83126141801` and `a8818827486cd`
  (2026-07-07); `gfp_flags_quirk` from `2d81e1bb625238` (2025-02-17).
  `git merge-base --is-ancestor` of both against HEAD succeeded.
- [Phase 3] Agilex5 DT introduced by `2d599bc43813c` (2023-08-01).
  `socfpga_agilex5.dtsi` contains `arm,gic-v3-its`.
- [Phase 3] Refactor commit message: new platforms are added as
  compatible strings only.
- [Phase 4] `b4 mbox` v2, v3, v4, v5. v2: Marc asked to reuse the
  existing quirk and to number the erratum. v3: Marc pointed at the
  Renesas series. v4: Marc required the `ALTERA_ERRATUM_AGILEX5_2_1_23`
  name, GIC-errata placement, and `select` from `ARCH_INTEL_SOCFPGA`. v5
  implements that and received Reviewed-by the same day. Committed diff
  matches v5.
- [Phase 4] v2 text states GIC-600 ID `0x0201743b` is not Altera-
  specific, which is why the compatible check exists. That IIDR is the
  one this tree’s shared quirk matches.
- [Phase 5] `of_machine_compatible_match()` matches the root node’s
  compatible list (`drivers/of/base.c`).
- [Phase 5] Call chain: `its_init` (line 5859) → `its_of_probe` →
  `its_probe_one` (line 5616) → `its_enable_quirks`.
- [Phase 5] Root compatibles differ: `intel,socfpga-agilex`,
  `intel,socfpga-agilex72`, `intel,socfpga-agilex5`.
- [Phase 6] Grep: `ALTERA_ERRATUM` is absent;
  `dma_32bit_impaired_platforms` exists with Renesas and Rockchip only.
  `defconfig` has `CONFIG_ARCH_INTEL_SOCFPGA=y`. `ZONE_DMA32` defaults y
  on ARM64. `GFP_DMA32` is `__GFP_DMA32`.
- [Phase 6] Hunk context compared to local `Kconfig`,
  `Kconfig.platforms`, `silicon-errata.rst`, and `irq-gic-v3-its.c`:
  matches.
- [Phase 8] Board DTs set `memory@80000000` with size 0 and the comment
  “bootloader to fill in the reg”.
- UNVERIFIED: Full text of Altera document 825514 was not fetched; the
  failure mode is taken from the link title and the v5 commit message.
- UNVERIFIED: lore HTML search for a stable@ discussion was blocked, so
  no stable-list thread was read. `b4 mbox` of the development thread
  did succeed.

**YES**

 Documentation/arch/arm64/silicon-errata.rst | 3 +++
 arch/arm64/Kconfig                          | 9 +++++++++
 arch/arm64/Kconfig.platforms                | 1 +
 drivers/irqchip/irq-gic-v3-its.c            | 3 +++
 4 files changed, 16 insertions(+)

diff --git a/Documentation/arch/arm64/silicon-errata.rst b/Documentation/arch/arm64/silicon-errata.rst
index 84fca36c1bea7..e7ce9ffdcf82e 100644
--- a/Documentation/arch/arm64/silicon-errata.rst
+++ b/Documentation/arch/arm64/silicon-errata.rst
@@ -53,6 +53,9 @@ stable kernels.
 | Allwinner      | A64/R18         | UNKNOWN1        | SUN50I_ERRATUM_UNKNOWN1     |
 +----------------+-----------------+-----------------+-----------------------------+
 +----------------+-----------------+-----------------+-----------------------------+
+| Altera         | SoCFPGA Agilex5 | 2.1.23          |ALTERA_ERRATUM_AGILEX5_2_1_23|
++----------------+-----------------+-----------------+-----------------------------+
++----------------+-----------------+-----------------+-----------------------------+
 | Ampere         | AmpereOne       | AC03_CPU_38     | AMPERE_ERRATUM_AC03_CPU_38  |
 +----------------+-----------------+-----------------+-----------------------------+
 | Ampere         | AmpereOne       | AC03_CPU_57     | N/A                         |
diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index d353c673826ce..efd760ff82b63 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -1496,6 +1496,15 @@ config NVIDIA_OLYMPUS_1027_ERRATUM
 
 	  If unsure, say Y.
 
+config ALTERA_ERRATUM_AGILEX5_2_1_23
+	bool
+	help
+	  The Altera SoCFPGA Agilex5 GIC600 SoC integration has ACE-lite
+	  addressing limited to the first 32bit of physical address space,
+	  so the ITS cannot access memory above 4GB.
+
+	  Selected by ARCH_INTEL_SOCFPGA, as all Agilex5 devices are affected.
+
 config RENESAS_ERRATUM_GEN4GICITS1
 	bool "Renesas R-Car Gen4: GIC600 can not access physical addresses above 4 GiB"
 	default y
diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index d2acfac730037..07127f7291dbf 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -361,6 +361,7 @@ config ARCH_SEATTLE
 
 config ARCH_INTEL_SOCFPGA
 	bool "Intel's SoCFPGA ARMv8 Families"
+	select ALTERA_ERRATUM_AGILEX5_2_1_23
 	help
 	  This enables support for Intel's SoCFPGA ARMv8 families:
 	  Stratix 10 (ex. Altera), Stratix10 Software Virtual Platform,
diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-its.c
index eec653f6859b8..0bb7a37f2b83d 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -4902,6 +4902,9 @@ static bool __maybe_unused its_enable_quirk_hip09_162100801(void *data)
 }
 
 static const char * const dma_32bit_impaired_platforms[] = {
+#ifdef CONFIG_ALTERA_ERRATUM_AGILEX5_2_1_23
+	"intel,socfpga-agilex5",
+#endif
 #ifdef CONFIG_RENESAS_ERRATUM_GEN4GICITS1
 	"renesas,r8a779f0",
 	"renesas,r8a779g0",
-- 
2.53.0

