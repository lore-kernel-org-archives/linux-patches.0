Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873338;
	b=eoXpHgrS8prd3OuDDnXPNNi4ATuwzOqFP8GZtgxNAAddMf/wunJa+VJNq96g//bb5J/U
	 KAYsA5Rv5osrygRNAc+DWHCHfWZO1kSZmGYtRV6zNS9A9YpaiQYqk4jlIcc16TTaNPL+H
	 NcpKup692s42Nh780mDAVbOQTHzd+Q/o5mH7mctaCiT2FHeh4oTtOhsowQGSRTyf6XyGU
	 Z1HTWDgdMgDPkFNk3uFAQdlkIyfScfG2D2mKbLiTZVdjjW9A3jiY8xYH9juEr6TDD5+jD
	 c6VAR0HOAzCj6p9wC73FQ6sH9wCzdKYibyD73FYfRXjPW+6BVZBR7q/g78CRTjnfC4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873338;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=fRy5ra02V7dD8WDXP1NBazfG9CFJwNXk5b3ZSv2dJLE=;
	b=QIksHs9O7O4asRW2ZOfY1IB8ZIsH+dRCp7bTEH7+YUr1Mw/L2Hn1iKldBGqImd7dJM5w
	 7OsuBmxNzd7atggVN15P/dDRl13wTeVEWDVMuwGFWDy6jDArIc0tYiQnGac5VYeETk1Xb
	 henVYMUY7Uehdv+qIEUjc+imVV1D412PeJ2JxmfzaiH2ohV5mCrCdvl0I2C/j6otBVhzC
	 jJI/6Ic40bAYSXPgWcIQBlHAyjVsLZOjF4L+Cbgfb6yBcBYe/PR7BEXZ5mH1pZrbM5KyF
	 XE2r/pEKDt/h35gwD24Jz4xAi87R6nNs/8zAxYcZtkaURUKXlsnEFNtiyM5sL/t9hZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Phz4+yva;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BCDD606B9A0;
	Mon, 21 Dec 2026 17:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Phz4+yva
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 962871F000DE;
	Mon, 21 Dec 2026 17:15:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873338;
	bh=fRy5ra02V7dD8WDXP1NBazfG9CFJwNXk5b3ZSv2dJLE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Phz4+yvacBf2BStJIr2MVx6F++y/SjbJlWGzuAGS5zUYpYFuIaLYZlZPguQQiY9ge
	 kx8ilklLeZAeDeWnyFIh29orPScLjw+Njh4jfQVF9FZ8PNXN/4Oye26ofeNvmsLqd1
	 RiEiOtitvOhnKawBsWkJdqHMZkfKyk/SlcwAF+QLg1XhNtxm3Z1+x2e/fGvoHi+HQm
	 ysncmHavKQkNv8OQ8OQkDJ3f4LG63ebWVpUtaIIFPUvB0NR1GPqOuVM3Aoysm4Km9w
	 UyfDwaAYB3dBM/8kz4HMAd7dxQwaNCavjDHQ7XCe5dU4NtfQjqM+ZoSSwEHYbhdbuY
	 zqsD8BYgxATlA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
	Huacai Chen <chenhuacai@loongson.cn>,
	Sasha Levin <sashal@kernel.org>,
	chenhuacai@kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] LoongArch: Set NX compat flag in PE/COFF efi header
Date: Mon, 21 Dec 2026 11:49:52 -0500
Message-ID: <20261221171316.1184659-77-sashal@kernel.org>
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

From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>

[ Upstream commit 21e3af1bc639c4bd2376d155def53fe0e9ea1264 ]

The flag IMAGE_DLLCHARACTERISTICS_NX_COMPAT informs the firmware that
the EFI stub binary does not rely on pages that are both executable and
writable.

As the Linux kernel neither has RWX sections nor needs RWX pages for
relocation we should set the flag.

Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Signed-off-by: Huacai Chen <chenhuacai@loongson.cn>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend **YES** for 7.3.6. It's a one-line PE/COFF header change
that applies cleanly and matches the same change already taken into
stable for arm64, RISC-V and zboot. The main caveat: no user has
reported a failure on LoongArch.

## Phase 1: Commit message

- **1.1 Subject:** `LoongArch:` with the verb "Set". It sets the NX-
  compatible flag in the EFI PE/COFF header.
- **1.2 Tags:** only two Signed-off-by lines (Heinrich Schuchardt of
  Canonical, the author, and Huacai Chen, the LoongArch maintainer).
  There is no Fixes:, Reported-by:, Tested-by:, Reviewed-by:, Link: or
  Cc: stable.
- **1.3 Body:** `IMAGE_DLLCHARACTERISTICS_NX_COMPAT` tells the firmware
  or loader that the image never needs memory that is both writable and
  executable. The kernel has no RWX sections and needs no RWX pages to
  relocate, so the flag should be set. No crash or reproducer is
  described. The practical effect comes from the identical RISC-V commit
  by the same author (d41373a4b9109): "The flag is used by some distro
  versions of GRUB to decide if the EFI binary may be executed."
- **1.4 Hidden bug fix?** Partly. Leaving the flag at 0 under-declares
  the image, so loaders or firmware that require NX compatibility (for
  example under Secure Boot policies) can refuse to load it or relax
  protections. Upstream treated the same omission as a stable-worthy bug
  on RISC-V (Fixes: + Cc: stable) and on arm64 (Cc: stable).

## Phase 2: Diff

- **2.1** One file, `arch/loongarch/kernel/efi-header.S`: one line
  added, one removed. It changes data in the header macro only; no code.
- **2.2** Before, the DllCharacteristics field was `0`. After, it is
  `IMAGE_DLLCHARACTERISTICS_NX_COMPAT` (0x0100). Nothing changes in the
  kernel at run time; only how the firmware or loader treats the image.
- **2.3** Category: firmware compatibility metadata, like a quirk. The
  real question is whether the claim it makes is true. I checked:
  - The PE `.text` section, from `.Lefi_header_end` to `__inittext_end`,
    is marked CODE|READ|EXECUTE. It holds head, text and init/exit text.
  - The PE `.data` section, from `__initdata_begin` to `_end`, is marked
    DATA|READ|WRITE.
  - The stub is built with `--prefix-alloc-sections=.init`. Its globals
    land in `INIT_DATA_SECTION`/`.init.bss`, which sit in the RW region,
    and `.got` is also in the RW region.
  - So no section is RWX.
- **2.4** The change is trivially correct as written. The only possible
  regression is firmware changing its policy because the flag is set;
  Phase 8 covers that.

## Phase 3: Git history

- **3.1 Blame:** the `.short 0` line comes from ead384d956345
  ("efi/loongarch: Add efistub booting support", 2022, the v6.1 cycle).
  It has never been changed since.
- **3.2 Fixes:** there is no Fixes: tag. The logical origin is
  ead384d956345, which is in this tree.
- **3.3 File history:** 7b2afeafaf9c2, 46550e2b878d6 (which renamed the
  macro to `IMAGE_DLLCHARACTERISTICS_NX_COMPAT`, v6.16 cycle),
  414cefc798a30 and ead384d956345. The renamed macro exists in this tree
  (`include/linux/pe.h:150`). The patch is standalone; it is not part of
  a series.
- **3.4 Author:** Heinrich made the RISC-V equivalent and many other
  RISC-V/EFI commits. The maintainer, Huacai Chen, applied this one.
- **3.5 Dependencies:** none beyond the macro, which is present.

## Phase 4: Mailing list

- **4.1** `b4 dig` found a single version: "[PATCH 1/1] loongarch: efi:
  Set NX compat flag in PE/COFF header", 2026-09-20,
  <20260920091237.136637-1-heinrich.schuchardt@canonical.com>. The
  thread is two messages. The only reply is Huacai's "Applied, thanks."
  There were no objections and no stable discussion.
- **4.2** Huacai's reply was Cc'd to WANG Xuerui, Arnd Bergmann, Jiaxun
  Yang, Ard Biesheuvel, loongarch@lists.linux.dev and LKML, so the EFI
  maintainer (Ard) saw it.
- **4.3** No bug report is linked.
- **4.4** Siblings on other architectures, all upstream:
  - x86: 24b72bb12e84c (2022)
  - zboot: c7d9e628b8ff4, "Cc: stable # v6.2+"
  - arm64: 3c66bb1918c26, Cc: stable
  - riscv: d41373a4b9109, Cc: stable + Fixes:, acked by Ard
- **4.5** A `lei` search for NX_COMPAT + LoongArch found no stable
  discussion.

## Phase 5: Code semantics

- **5.1–5.3** The changed field is read by UEFI firmware and PE loaders
  (GRUB, shim) when they load `vmlinux.efi`. The LoongArch stub then
  copies the kernel into an `EFI_LOADER_DATA` allocation
  (`efi_relocate_kernel`) and jumps to it after ExitBootServices
  (`efi_boot_kernel`).
- **5.4** Both LoongArch defconfigs set `CONFIG_EFI_ZBOOT=y`, so the
  default image is `vmlinuz.efi`. The zboot header
  (`drivers/firmware/efi/libstub/zboot-header.S:66`) already sets
  NX_COMPAT, and zboot reaches the same `efi_stub_common` →
  `handle_kernel_image` → relocate-and-jump path. That path has been
  booting with the flag declared since 2023. This patch only affects
  users who boot the uncompressed `vmlinux.efi` (EFI_ZBOOT=n).
- **5.5** Every other EFI-stub architecture in this tree already sets
  the flag: arm64, riscv, x86 and zboot. LoongArch was the only one
  missing it.

## Phase 6: This tree

- **6.1** The tree is v7.3.6. The buggy line exists here, unchanged
  since v6.1.
- **6.2** The file blob here (6df56241cb95a) is identical to the
  upstream parent's blob, and `git apply --check` passes. It applies
  cleanly.
- **6.3** No other fix for this is present.

## Phase 7: Subsystem

- **7.1** This is LoongArch EFI boot, which is architecture-specific:
  important for LoongArch users, peripheral overall.
- **7.2** The file rarely changes (five commits since 2022).

## Phase 8: Impact and risk

- **8.1 Who is affected:** LoongArch systems that boot `vmlinux.efi`
  through UEFI.
- **8.2 Trigger:** a loader or firmware policy that requires or honours
  NX_COMPAT. Without the flag, the image can be refused or loaded with
  weaker protections. I did not verify which LoongArch distro GRUB or
  shim builds enforce this.
- **8.3 Severity:** if a loader refuses the image, the kernel does not
  boot (high, but only under that policy). Otherwise the effect is
  reduced hardening (low/medium).
- **8.4 Benefit vs risk:** the benefit is moderate (bootability and
  consistency with every other architecture). The risk is very low: a
  one-line metadata change whose claim holds for the section layout, and
  whose boot path is already exercised by zboot images that set the
  flag.

## Phase 9: Synthesis

**For backporting:**
- It's one line, applies cleanly and has no dependencies.
- The same change was taken as a stable fix on arm64, RISC-V (with
  Fixes:) and zboot.
- The section layout shows no RWX.
- The default zboot images have run the same stub path with the flag
  declared for years.

**Against backporting:**
- No reported failure.
- No stable tag from the maintainer.
- It only affects non-zboot images.

**Stable rules checklist:**

| # | Criterion | Result |
|---|---|---|
| 1 | Obviously correct | PASS (section flags checked) |
| 2 | Fixes a real problem | PASS, weak (wrong capability declaration;
enforcement by specific loaders not verified) |
| 3 | Important | PASS, borderline (bootability under NX-enforcing
loaders) |
| 4 | Small | PASS (1 line) |
| 5 | No new features | PASS (header metadata; the same class as the
stable-tagged siblings) |
| 6 | Applies | PASS |

**Exception category:** firmware compatibility workaround, similar to a
quirk.

## Verification

- [Phase 1] Read the upstream commit 21e3af1bc639c (`git describe
  --contains`: v7.4-rc1); its only tags are two SoBs.
- [Phase 2] `efi-header.S:70-96`: `.text` is CODE|READ|EXECUTE and
  `.data` is DATA|READ|WRITE. `vmlinux.lds.S:44-112` puts
  `.init.data`/`.init.bss`/`.got` after `__initdata_begin`. Stub section
  prefixing is at `drivers/firmware/efi/libstub/Makefile:154`.
- [Phase 3] `git blame -L54`: the line comes from ead384d956345 (v6.1
  cycle). The macro is at `include/linux/pe.h:150`.
- [Phase 3] `git show` of 3c66bb1918c26 (arm64), c7d9e628b8ff4 (zboot)
  and d41373a4b9109 (riscv): all carry Cc: stable. 24b72bb12e84c (x86)
  is in this tree.
- [Phase 4] `b4 dig -a`: v1 only. The mbox has two messages; the only
  reply is Huacai's "Applied, thanks."
- [Phase 4] `lei` search: no stable-list discussion found.
- [Phase 5] `loongarch-stub.c:39-123` and `loongarch.c:60-104`:
  relocation into `EFI_LOADER_DATA`, then a jump after ExitBootServices.
- [Phase 5] `zboot-header.S:66` sets NX_COMPAT;
  `loongson32/64_defconfig` have `CONFIG_EFI_ZBOOT=y`.
- [Phase 6] `git describe`: v7.3.6. The file blob matches the upstream
  parent exactly; `git apply --check` passes.
- UNVERIFIED: which LoongArch GRUB/shim/firmware builds actually refuse
  images without NX_COMPAT. I also don't know whether LoongArch UEFI
  firmware enforces NX on `EFI_LOADER_DATA` depending on this flag; that
  risk is the same one the zboot path already carries.

**YES**

 arch/loongarch/kernel/efi-header.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/loongarch/kernel/efi-header.S b/arch/loongarch/kernel/efi-header.S
index 6df56241cb95a..c041dad5bbb6c 100644
--- a/arch/loongarch/kernel/efi-header.S
+++ b/arch/loongarch/kernel/efi-header.S
@@ -51,7 +51,7 @@
 	.long	.Lefi_header_end - _head		/* SizeOfHeaders */
 	.long	0					/* CheckSum */
 	.short	IMAGE_SUBSYSTEM_EFI_APPLICATION		/* Subsystem */
-	.short	0					/* DllCharacteristics */
+	.short	IMAGE_DLLCHARACTERISTICS_NX_COMPAT	/* DllCharacteristics */
 	.quad	0					/* SizeOfStackReserve */
 	.quad	0					/* SizeOfStackCommit */
 	.quad	0					/* SizeOfHeapReserve */
-- 
2.53.0

