Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874038;
	b=HRiYC27Cdj8Layv5K5I6P19KH8f95+96vduwcIniI4FXRoBT3aMg3Vg7bHOTuvgnNAVj
	 eYJRJWrPF2LEUqmo1M76O6JpK7oiMPuXUh5TLp7oyAwW1iQuirmfstfds4HirJ9RF54zE
	 +Nnge4Yr+9dspE3s2S4MfOQuShWPzb5J2aWqxIdv9njtwfjhqxyQyQRMonqTGqKRsXFY2
	 YeQMbYkHQ3j662GnjcOv5swsSiCSOeblCa1V0Y5H0E3YrdbbDhb3iaedA0OE7H6gGoFjJ
	 XUXu8cse6ktdtHmPaVwbb3b32j50+KpGM2gMfIPQ58YUdDtyFa3GY4h7BNhLiZsysQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874038;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=1Lg3k9ge318eB7XqH1h2e1EaAaNa9Jr8T/6FJQ60hJY=;
	b=kn7ctZ+hbUcSEHEo/94oHTj6LvgzJB/6Vphuia0/KGgMJSv3wFAosOyR0xjqt+6TnJOm
	 EDScbvVV9V7qqVlTdqxjimO1nCo9w6XS0JpY+QtpDe+RyWkC3A3+Yh3mit0AhHN0SoSk6
	 +kBaZUWuT55WdFRP6ypal79kzzXcij6suVldvUjb24EnNFD7e7kVb9dXzNnaTK8/SfLUu
	 IfcIGcWTztLbbyZ+n0XMcxpuTZyq9sShXLcDeSMOU8Qd1IgSNCQN9p1FXWkMfG6DyFDVj
	 25Ut/qZRg5V0IqMeopM3VcfZUOiQ67klpR9YXpiJy5HDSy4I/5+fJ+4m3FWM7n6Rxzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghWlkEBC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38AFE607543F;
	Mon, 21 Dec 2026 17:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghWlkEBC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DE641F000DB;
	Mon, 21 Dec 2026 17:27:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874038;
	bh=1Lg3k9ge318eB7XqH1h2e1EaAaNa9Jr8T/6FJQ60hJY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ghWlkEBCdWiQ9a7WszVCbnnoQvmbkeWp5uH7Z/EfXDa8yXmjLs1I/whD1RRqB+pMH
	 KRZQpK+7MgMwm+hMLSiZkQwcFgmRbJIxpuE/l3tkgWOhlM2zEQCy1etBhY19xNbT2V
	 J2MfP6IoelEJGPz2jCDAXmJSY7zEgGSRcJaWkK09vdXhv1n7+BwsUIrig5H8hDX7La
	 kSOxeT0BYsiZW2IRc1Fi60Bcyax/4wzFUH9kXZitpReDaGoqy9X1PBtmzOkmktQUkZ
	 f0++ui1aV0OmbVw98wgKY1ThppWtBGLgqqnHt8w+hGGGsZWm0cccR0oFS6ADxpCUwq
	 SNm8s8l7rVx9w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Sasha Levin <sashal@kernel.org>,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] MIPS: boot: compressed: place .rodata.* and discard .MIPS.abiflags
Date: Mon, 21 Dec 2026 11:56:00 -0500
Message-ID: <20261221171316.1184659-445-sashal@kernel.org>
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

From: Rosen Penev <rosenp@gmail.com>

[ Upstream commit 07cd3ed4153991cda356f24323b8ee3af8bc7c5a ]

The decompressor linker script only collects .rodata. Clang emits the
decompressor's strings in .rodata.str1.1 and also produces a
.MIPS.abiflags section. GNU ld places such orphans next to similar
sections, but ld.lld puts them after .bss:

  [ 5] .bss            NOBITS   809246c0 5346b8 402010
  [ 6] .MIPS.abiflags  ...      80d266d0 9366d0 000018
  [ 7] .rodata.str1.1  PROGBITS 80d266e8 9366e8 000164

This pulls the 4 MB of .bss (mostly the boot heap) into the file and
leaves the strings beyond _end. For BCM47XX vmlinuz grows from 5.4 MB
to 9.6 MB.

Collect .rodata.* with .rodata, and discard .MIPS.abiflags and
.gnu.attributes as arch/mips/kernel/vmlinux.lds.S does.

Assisted-by: LLM
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Signed-off-by: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `07cd3ed415399` to the checked-out **Linux v7.3.6** tree. With
this tree’s unmodified `ath79_defconfig`, changing only the linker
script reduced the stripped test image by **4,202,660 bytes** and moved
the decompressor strings inside `_end`. BCM47XX showed the same
reduction when linked at a valid 32-bit address. The patch applies
cleanly and has standalone value.

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `MIPS: boot: compressed`. The verbs
  are *place* and *discard*. The intent is to give read-only subsections
  an explicit location and remove ABI metadata from the boot image.
- **1.2 Record:** The complete trailers are `Assisted-by: LLM`, `Signed-
  off-by: Rosen Penev <rosenp@gmail.com>`, and `Signed-off-by: Thomas
  Bogendoerfer <tsbogend@alpha.franken.de>`. There are no `Fixes`,
  `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, `Link`, or `Cc`
  trailers.
- **1.3 Record:** Penev reported that LLD placed `.MIPS.abiflags` and
  `.rodata.str1.1` after `.bss`, leaving strings past `_end` and
  increasing BCM47XX `vmlinuz` from 5.4 MB to 9.6 MB. He supplied
  section addresses and sizes. He did not identify an affected release
  or report a failed boot. [Original
  submission](https://lkml.iu.edu/2610.1/04653.html)
- **1.4 Record:** This is a build-output correctness fix. The evidence
  is the file space consumed by the boot heap and the location of live
  read-only data. Both were observable in the local link tests.

### Phase 2 — Diff and fix quality

- **2.1 Record:** One file changes, with three insertions and one
  deletion in two hunks. No function changes. [MIPS decompressor linker
  script](/home/sasha/linux-cve/arch/mips/boot/compressed/ld.script:18)
- **2.2 Record:** The first hunk adds `.rodata.*` to the `.text` output
  section, ahead of the compressed payload and `.bss`. The second adds
  `.MIPS.abiflags` and `.gnu.attributes` to `/DISCARD/`. Both act during
  the normal `vmlinuz` link.
- **2.3 Record:** This fixes linker section placement. `.bss` remains
  `NOBITS` in both images. With the old script, later file-backed
  sections force the load segment’s file extent to span the intervening
  heap. The patched BCM47XX link retains the heap in memory while
  removing that padding from the file.
- **2.4 Record:** The change is surgical. The main MIPS kernel script
  already discards both metadata sections. The compressed payload bytes
  matched before and after in the BCM47XX and EcoNet tests. Residual
  risk is bootloader compatibility with the changed ELF layout, which
  the link tests cannot establish. [Main MIPS linker
  script](/home/sasha/linux-cve/arch/mips/kernel/vmlinux.lds.S:235)

### Phase 3 — Git history and dependencies

- **3.1 Record:** Blame attributes the present `*(.rodata)` line to
  `d4d9a553d7b96`. Its predecessor, `1b93b3c3e94be`, already omitted
  `.rodata.*`. Both first appeared in the v2.6.33 release and are
  ancestors of local `HEAD`. That dates the script omission. The first
  toolchain release to exhibit the reported layout is unverified.
- **3.2 Record:** There is no `Fixes` target. I checked the originating
  commits directly.
- **3.3 Record:** The most recent local script change was
  `d2e850e961835`, which placed the appended DTB in its own section in
  2020. The local script is byte-identical to the candidate’s parent
  version.
- **3.4 Record:** Penev has prior MIPS contributions, including
  `aeaa898780a4e` for ath79 and `e5d64f868e484` for CPS assembly. Thomas
  Bogendoerfer, who signed and committed this patch, is the listed MIPS
  maintainer. [MIPS maintainership](/home/sasha/linux-
  cve/MAINTAINERS:18207)
- **3.5 Record:** Penev’s separate commit `960bb0eea66a5` fixes LLD
  rejecting BCM47XX’s default sign-extended load address. It is absent
  from this checkout. I reproduced that error, then verified that the
  layout patch works independently with BCM47XX’s configurable address
  set to `0x80400000` and with unchanged `ath79_defconfig`. [Separate
  address-fix submission](https://patch.msgid.link/20261009232923.655907
  -1-rosenp@gmail.com)

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the exact patch ID and found one
  revision, v1, submitted October 9. The archived thread contains the
  patch and Bogendoerfer’s November 5 reply confirming application to
  `mips-fixes`. It contains no objection, test report, or stable
  nomination. [Original thread](https://lore.kernel.org/linux-
  mips/20261009232857.655265-1-rosenp@gmail.com/)
- **4.2 Record:** The recipients included `linux-mips`, LKML, the LLVM
  list, Bogendoerfer, Nathan Chancellor, Nick Desaulniers, Bill
  Wendling, and Justin Stitt. The thread establishes maintainer
  acceptance. It contains no individual LLVM review endorsement.
  [Submission headers](https://lists.openwall.net/linux-
  kernel/2026/10/09/2650)
- **4.3 Record:** The author’s BCM47XX measurements are the original
  report. I found no separate reporter, hardware boot result, or
  affected-user count in the thread.
- **4.4 Record:** The layout patch and the load-address fix were sent as
  separate, unnumbered submissions. The address fix changes the
  Makefile. This candidate changes the linker script.
- **4.5 Record:** Stable-archive searches for the section name and for
  `BCM47XX` with `vmlinuz` returned no matching discussion from October
  1 through November 30, 2026.

### Phase 5 — Code paths

- **5.1 Record:** No functions are added or modified. The affected
  definitions are the `.text` input-section rule and `/DISCARD/`.
- **5.2 Record:** The direct consumer is the MIPS compressed-image
  Makefile. For configurations selecting `CONFIG_SYS_SUPPORTS_ZBOOT`,
  the architecture Makefile builds `vmlinuz` through that directory.
  [Architecture target](/home/sasha/linux-cve/arch/mips/Makefile:408) ·
  [Link and strip rules](/home/sasha/linux-
  cve/arch/mips/boot/compressed/Makefile:103)
- **5.3 Record:** The script has no callees. Its runtime consumers
  explain the layout contract. `start` clears from `_edata` to `_end`,
  sets up the heap and stack, and calls `decompress_kernel`. That
  function uses `__image_begin` and `__image_end` to locate the payload.
  [Boot entry](/home/sasha/linux-
  cve/arch/mips/boot/compressed/head.S:25) ·
  [Decompressor](/home/sasha/linux-
  cve/arch/mips/boot/compressed/decompress.c:79)
- **5.4 Record:** Building the compressed image triggers the defect. The
  oversized artifact exists before boot. There is no runtime syscall or
  timing condition involved.
- **5.5 Record:** The ARM, x86, PA-RISC, and Nios II decompressor
  scripts also collect `.rodata.*`. On MIPS, the main kernel already has
  both discard rules. [ARM example](/home/sasha/linux-
  cve/arch/arm/boot/compressed/vmlinux.lds.S:58) · [MIPS discard
  rules](/home/sasha/linux-cve/arch/mips/kernel/vmlinux.lds.S:235)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138e`. The checkout contains the exact `.rodata`-only rule
  and omits both metadata discards.
- **6.2 Record:** `git apply --check --verbose` passed. The working
  file, `HEAD` blob, and upstream parent blob all hash to
  `0ebb667274d631519434f83bbcac32d561955a50`. No backport adjustment is
  required.
- **6.3 Record:** Local file history and the before-link maps show no
  equivalent fix. The separate address-handling issue does not prevent
  this tree from producing affected images, as the stock ath79 test
  demonstrates.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** under the requested classification. The
  scope is architecture-specific, and the affected artifact is the boot
  image for MIPS configurations using compressed boot.
- **7.2 Record:** MIPS is actively maintained. The last 20 local
  architecture changes include MM, Octeon, SGI, and build fixes. The
  decompressor linker script itself has had little churn, with six
  changes in its local history.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is builders and users of MIPS
  compressed boot images whose linker places file-backed sections after
  `.bss`. The local tests used real v7.3.6 decompressor objects and a
  small synthetic kernel payload. The table reports stripped ELF file
  sizes in bytes.

  | Configuration and linker | Before | After | Observed result |
  |---|---:|---:|---|
  | Stock ath79, LLD 21.1.8 | 5,332,068 | 1,129,408 | Removed 4,202,660
  bytes |
  | BCM47XX, 32-bit load address, LLD 21.1.8 | 5,331,140 | 1,128,480 |
  Removed 4,202,660 bytes |
  | BCM47XX, default load address, GNU ld 2.46 | 79,992 | 79,852 | Both
  linked. GNU ld already placed the strings before `.bss` |
  | Stock EcoNet EN751221, LLD 21.1.8 | 5,336,436 | 5,336,056 | Strings
  moved inside `_end`. Orphan `.text.*` sections still extended the file
  |

- **8.2 Record:** The trigger is deterministic for a given set of
  objects, script, and linker. An ordinary user can encounter it when
  cross-building. BCM47XX’s default address fails earlier with LLD on
  this checkout.
- **8.3 Record:** **MEDIUM** severity. The verified failure is roughly 4
  MiB of avoidable boot-image growth on two tested configurations, plus
  live strings outside the declared image end. No crash, corruption,
  failed flash, or failed hardware boot was established.
- **8.4 Record:** **High benefit for affected builds, low backport
  risk.** The stock ath79 result alone establishes a material benefit.
  The EcoNet result sets a limit on that conclusion: configurations
  emitting separate `.text.*` sections can retain padding after this
  fix.

### Phase 9 — Synthesis and stable criteria

- **9.1 Record:** Evidence for backporting includes the reproduced size
  defect, corrected string placement, unchanged compressed payload,
  maintainer acceptance, and exact preimage match. The limitations are
  the separate BCM47XX default-address error, EcoNet’s remaining text
  orphans, and the absence of a hardware boot test.
- **9.2 Record:** Applying the requested criteria to this checkout gives
  the following results. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | **PASS** | Before-and-after section
  maps, program headers, and stripped images confirm the intended
  layout. |
  | Fixes a real user-visible bug | **PASS** | The local Kbuild output
  exhibits the excess file size. |
  | Important issue | **PASS** | Removing over 4.2 million bytes from a
  compressed boot image is material even without a verified boot
  failure. |
  | Small and contained | **PASS** | One script, three insertions, one
  deletion. |
  | No new features or APIs | **PASS** | Only existing input-section
  placement changes. |
  | Applies to the local tree | **PASS** | Exact preimage match and
  successful applicability check. |

- **9.3 Record:** The applicable category is a **build fix** for the
  generated boot image. The link can succeed and still produce the
  defective artifact.
- **9.4 Record:** The candidate merits backporting on its own technical
  effect in v7.3.6. Stock ath79 demonstrates the full size correction
  without a companion patch or configuration change.

### Verification

- **Phase 1:** `git show` and `git interpret-trailers --parse` verified
  the subject, author, committer, body, and complete trailer list
  against `07cd3ed415399`.
- **Phase 2:** `git show --numstat --patch`, `git diff --check`, and
  inspection of both MIPS linker scripts verified the two hunks, scope,
  and existing metadata-discard precedent.
- **Phase 3:** Range-limited blame, path-limited file and author
  histories, original-commit inspection, and `git merge-base --is-
  ancestor` verified the line origins, release boundary, mainline
  presence, and relationship to `960bb0eea66a5`.
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then read both
  messages in the saved thread. Direct Lore web access and some initial
  archive queries failed. The retrieved mbox and successful date-bounded
  `lei` searches supplied the thread and stable-list results.
- **Phase 5:** Semcode was unavailable. `git grep` and direct inspection
  traced the Kconfig selection, Kbuild target, boot entry, heap
  allocation, decompressor, and sibling linker scripts.
- **Phase 6:** `git describe`, Makefile version fields, blob hashes,
  local history, `git apply --check`, and a scoped working-tree check
  verified the target and clean applicability. The reviewed source files
  were left untouched.
- **Phase 7:** Checked `MAINTAINERS`, the last 20 `arch/mips` commits,
  and the linker-script history for ownership and activity.
- **Phase 8:** Built the wrapper objects using Clang 21.1.8. An initial
  direct object build omitted wrapper-specific defines. Rebuilding
  through the compressed-image Makefile supplied them. Compared LLD and
  GNU ld links with `llvm-readelf`, `llvm-nm`, linker maps, `llvm-
  strip`, `llvm-objcopy`, and byte counts. The unpatched LLD links
  matched the corresponding Kbuild artifacts byte-for-byte. Compared the
  embedded BCM47XX and EcoNet payloads against the input bytes. [BCM47XX
  map before](/tmp/mips-zboot-review.WULx9Wta/before.map) · [BCM47XX map
  after](/tmp/mips-zboot-review.WULx9Wta/after.map) · [ath79 map
  after](/tmp/mips-zboot-review.WULx9Wta/ath79-after.map)
- **Phase 9:** Checked the findings against the local stable rules.
  **Unverified:** hardware boot behavior, whether a deployed device
  exceeded its flash limit, the earliest affected linker version, and
  the author’s exact full-image sizes. The decision rests on the
  independently measured local layout and file-size changes.

**YES**

 arch/mips/boot/compressed/ld.script | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/mips/boot/compressed/ld.script b/arch/mips/boot/compressed/ld.script
index 0ebb667274d63..c45be18c6f0dc 100644
--- a/arch/mips/boot/compressed/ld.script
+++ b/arch/mips/boot/compressed/ld.script
@@ -17,7 +17,7 @@ SECTIONS
 	/* . = VMLINUZ_LOAD_ADDRESS; */
 	.text : {
 		*(.text)
-		*(.rodata)
+		*(.rodata .rodata.*)
 	}: text
 	/* End of text section */
 
@@ -50,7 +50,9 @@ SECTIONS
 
 	/* Sections to be discarded */
 	/DISCARD/ : {
+		*(.MIPS.abiflags)
 		*(.MIPS.options)
+		*(.gnu.attributes)
 		*(.options)
 		*(.pdr)
 		*(.reginfo)
-- 
2.53.0

