Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874467;
	b=OKjREYzt39e2moUGU2wWoWlGCcoL3MBFeVBxVkn0sqLSFMy6OpLa19NP7K4GvtiFeNff
	 kkilEvEBI3YnEIfNWOOZiu/W3KvrRtVU/GCc1AFKJNNZHaQd2q6v4UsdrEg/VI72avx+o
	 4lL2B92c+NZ1vdhWGngzo1qVg/avna2z9GUt+MeSJlhZyQyIHwo/c8EfxqBTdd6FbPCnO
	 9YXQD/zZ/aiGSh2j8XZYEb2E3wvnZiXGum2CBOHutumAUhb9ZUMgioAFJ7lLF+Q3Ohjjg
	 AvijbOS44PmsaxCXaUH33N2G9FOvL0WW5lqizT3wBksXEBJuocIIwZNHLSISO20jCcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874467;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=F9YKKkEIybtA0wywAvZL5+xxa2XDZrztyf93CbNdgOY=;
	b=RUcLOvUl+0jxEC08i09l32h/UEIb3PUW8cIXCI/Ai1mLzuGuxyJgeB3Gj+1hoKPEmKw3
	 E5FaNY8Ytj1Fa+31+3cfXS5kwoiu3PeDG/qWG78iyauSVOxAKsxoDR4ETVFQXkuLpoWkD
	 t7sbdANVZ13RnnCI7Ov8Yvfl6E/dvZp4MCUyYzGt2Paq8RJrTHAIpBiMvgjG1lM1qDGn7
	 /37XDwDVn8yybNOq7ankYENSPG4UM2H3gA8Owq3w9a2cQWKzdj68cDPWN4h9eHZBFEIDH
	 t7Cl9S7OrT5HywowF3O/IqAC8TgIgWaYfjB5v2uW2HIQJ6bRk4bhwNL/0EeoRe92qtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxP8YPBK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41C8E60A86D6;
	Mon, 21 Dec 2026 17:34:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RxP8YPBK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0EDE1F000DB;
	Mon, 21 Dec 2026 17:34:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874466;
	bh=F9YKKkEIybtA0wywAvZL5+xxa2XDZrztyf93CbNdgOY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RxP8YPBKqYlmQwGZxQL/3CupHMqsAbxFuSFP5YJSCSFrXXNmxZRSt4ZPdFfKv2U7w
	 4WtHiRZOFYyC4bQeak+zD0ynhJjLmNDSvaia27p72yiirjcTvPjGhjI5DMbQ6yq33j
	 iKTM2BK10RailM7Q+4FXbuYKm97kaH3Jpclwb5VomoAVQB55nAfXhWKYeq4BYEexMs
	 VGE/wDEaHddNcPy8UGLNsetGNCaN2uCRU73upJ4icVVQf3vdMBxMAqSHWxc8zUIFKg
	 0o3gjqCEaP2ibqcwhlbPBrcDt1HSMFCClsO13KfHR4fLV2KNFOWJTTDKdVPypHHJu8
	 z/T6xwB7+1DoQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Sasha Levin <sashal@kernel.org>,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] MIPS: boot: compressed: fix the vmlinuz link with ld.lld
Date: Mon, 21 Dec 2026 11:59:56 -0500
Message-ID: <20261221171316.1184659-681-sashal@kernel.org>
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

[ Upstream commit 960bb0eea66a5ce3828a83212357c17a430f432f ]

ld.lld cannot link a 32-bit executable at a sign-extended address. With
a sign-extended ZBOOT_LOAD_ADDRESS, such as the BCM47XX default of
0xffffffff80400000, the vmlinuz link fails:

  ld.lld: error: section .text at 0xffffffff80400000 of size 0x35a4
  exceeds available address space

arch/mips/Makefile already avoids this for vmlinux by linking at
LINKER_LOAD_ADDRESS, which drops the upper 32 bits on 32-bit kernels.
Do the same for vmlinuz. The address computed by calc_vmlinuz_load_addr
is already derived from LINKER_LOAD_ADDRESS, which is why only an
explicit ZBOOT_LOAD_ADDRESS is affected.

Assisted-by: LLM
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Signed-off-by: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `960bb0eea66a` to the checked-out **Linux v7.3.6** tree. I
reproduced the BCM47XX compressed-image link failure with LLD 21.1.8.
Applying only this patch made the same link succeed. The resulting MIPS
ELF32 image had both its entry point and `.text` at the intended
address, `0x80400000`.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `MIPS: boot: compressed`. Action `fix`. The patch
corrects the address passed to `ld.lld` when linking `vmlinuz`. |
| 1.2 | All trailers were `Assisted-by: LLM`, `Signed-off-by: Rosen
Penev <rosenp@gmail.com>`, and `Signed-off-by: Thomas Bogendoerfer
<tsbogend@alpha.franken.de>`. There were no `Fixes`, `Reported-by`,
`Tested-by`, `Reviewed-by`, `Acked-by`, `Link`, or `Cc` trailers. |
| 1.3 | The author reports that a 32-bit link fails because the BCM47XX
default supplies the sign-extended address `0xffffffff80400000`. LLD
reports that `.text` exceeds the available address space. The body
identifies the existing `vmlinux` workaround and gives no affected
release range. |
| 1.4 | This is an explicit build fix. The diagnostic identifies the
failing target, address, and linker. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 | One file, `arch/mips/boot/compressed/Makefile`, with 9
insertions and 1 deletion. The changes add a make variable and edit
`cmd_zld`. No C or assembly function changes. |
| 2.2 | The first change derives `VMLINUZ_LINK_ADDRESS` from the load
address. A 64-bit build passes the value through. A 32-bit build removes
the literal `0xffffffff` prefix when present. The second change passes
this value to `-Ttext` on the normal `vmlinuz` link. |
| 2.3 | The bug is an address-width mismatch. The configured BCM47XX
address reaches the ELF32 linker directly. The calculated-address path
already starts from `LINKER_LOAD_ADDRESS`. |
| 2.4 | The fix uses the same expression as the local `vmlinux` build
and confines it to the linker argument. uImage and FIT metadata still
use `VMLINUZ_LOAD_ADDRESS`. The before-and-after link test and address
checks support a low regression risk. [Compressed-image
rule](/home/sasha/linux-cve/arch/mips/boot/compressed/Makefile:87) ·
[Existing MIPS conversion](/home/sasha/linux-cve/arch/mips/Makefile:311)
|

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | `b76a4c1ae192` introduced the platform-supplied decompressor
address in v4.1. `6507831f0e00` enabled BCM47XX ZBOOT with this exact
sign-extended address in v4.16. `79876cc1d7b8` moved that value into
Kconfig in v5.17. These dates establish the code history. The linker
failure itself was verified on v7.3.6. |
| 3.2 | The candidate has no `Fixes` target. Blame, commit diffs, and
ancestry checks independently confirm that the fixed-address path and
BCM47XX default are in this checkout. |
| 3.3 | `ff487d410360` normalized the `vmlinux` link address and passed
it to the compressed-image address calculator. The explicit-address
branch bypasses that calculator. The candidate’s immediate parent,
`07cd3ed41539`, changes orphan-section placement in `ld.script`. |
| 3.4 | Rosen Penev has prior MIPS commits, including `aeaa898780a4` and
`e5d64f868e48`, and authored the companion linker-script fix.
`MAINTAINERS` lists Thomas Bogendoerfer, the candidate’s committer and
second signatory, as the MIPS maintainer. [MIPS maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:18207) |
| 3.5 | The companion commit is absent from local `HEAD`. The patched
link succeeded with the original v7.3.6 `ld.script`, establishing that
the companion is independent of this address fix. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the submission by patch ID. `-a` found one
revision, v1, posted October 9, 2026. The sole reply was Bogendoerfer’s
November 5 confirmation that he applied it to `mips-fixes`. The thread
contained no objection, requested revision, or stable nomination.
[Submission](https://lore.kernel.org/linux-
mips/20261009232923.655907-1-rosenp@gmail.com/) · [Maintainer
reply](https://lore.kernel.org/linux-
mips/auyfuLr4Vdc40uzt@alpha.franken.de/) |
| 4.2 | `b4 dig -w` and the message headers show that Penev sent the
patch to `linux-mips` and copied Bogendoerfer and `linux-kernel`. The
maintainer replied. No independent testing or formal review trailer was
recorded. |
| 4.3 | An archive search for the configuration symbol and linker
diagnostic returned the submission and reply. The author supplied the
build failure. The number of affected users is unknown. |
| 4.4 | The orphan-section fix was a separate, unnumbered submission. It
addresses excess image size and section placement, a distinct issue also
visible in the test image. [Companion
submission](https://lore.kernel.org/linux-
mips/20261009232857.655265-1-rosenp@gmail.com/) |
| 4.5 | Searches of the stable archive for the patch subject and for
`ZBOOT_LOAD_ADDRESS` with `ld.lld` returned no matches. A control query
against the same archive returned results. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | The affected executable rule is `cmd_zld`.
`VMLINUZ_LINK_ADDRESS` is a make variable. The host helper
`calc_vmlinuz_load_addr` is relevant to the alternative address path. |
| 5.2 | The `$(objtree)/vmlinuz` recipe invokes `cmd_zld`. The
architecture Makefile dispatches compressed-image targets to this
directory and adds `vmlinuz` to the default build when
`CONFIG_SYS_SUPPORTS_ZBOOT=y`. [Target selection](/home/sasha/linux-
cve/arch/mips/Makefile:85) · [Build dispatch](/home/sasha/linux-
cve/arch/mips/Makefile:408) |
| 5.3 | `cmd_zld` invokes `$(LD)` with `-Ttext`, `ld.script`, and the
decompressor objects, including `piggy.o`. A successful link is followed
by `$(STRIP)`. On the calculated path, the host helper reads the payload
size and computes the load address. [Link recipe](/home/sasha/linux-
cve/arch/mips/boot/compressed/Makefile:103) · [Address
calculator](/home/sasha/linux-
cve/arch/mips/boot/compressed/calc_vmlinuz_load_addr.c:15) |
| 5.4 | The verified path is `bcm47xx_defconfig` → 32-bit kernel with
ZBOOT enabled → `make vmlinuz` → compressed-image link. It runs as part
of an ordinary user’s build. There is no running-kernel call path
involved. |
| 5.5 | The sibling `vmlinux` path already uses the same substitution,
and its linker script consumes `LINKER_LOAD_ADDRESS`. [MIPS linker
script](/home/sasha/linux-cve/arch/mips/kernel/vmlinux.lds.S:60) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6`, at `1a0388846138e`. The
local BCM47XX default is `0xffffffff80400000`, and local `cmd_zld`
passes it directly to `-Ttext`. [Kconfig default](/home/sasha/linux-
cve/arch/mips/Kconfig:2104) · [Affected command](/home/sasha/linux-
cve/arch/mips/boot/compressed/Makefile:104) |
| 6.2 | `git apply --check --verbose` passed. The only Makefile
difference between local `HEAD` and the candidate’s parent was an
unrelated `+` on the compression recipe. The patch needs no adjustment.
|
| 6.3 | The earlier `ff487d410360` fix is present. The direct-address
branch still failed in the local before-test, confirming that the
earlier change did not cover it. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **Peripheral** in tree-wide scope. This is MIPS compressed boot-
image construction. For the affected platform configuration, it is part
of the default build. |
| 7.2 | The last 20 path-limited `arch/mips` commits show active
maintenance, including build, platform, and MM fixes. File-specific
history and blame establish that this particular fixed-address path is
longstanding. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected users include people building 32-bit BCM47XX compressed
kernels with LLD. The generated defconfig selected `CONFIG_32BIT=y`,
`CONFIG_SYS_SUPPORTS_ZBOOT=y`, `CONFIG_LD_IS_LLD=y`, and the failing
address. |
| 8.2 | The failure occurs at the final compressed-image link with those
settings. It requires neither special privileges nor a timing condition.
|
| 8.3 | **High for the affected build.** The unmodified linker exited
with an error and could not produce `vmlinuz`. The observed failure is
at build time. |
| 8.4 | **High benefit for affected builders, low backport risk.** The
same decompressor objects linked after the one-file fix. Make expansion
also preserved the already-short 32-bit address, the calculated 32-bit
address, and the tested 64-bit address. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is a reproducible failure
on a shipped defconfig, a successful link after the isolated change, an
existing same-tree precedent, and a clean application. The benefit is
limited to affected builds. The companion section-layout issue remains
relevant to image size. The test used a small ELF payload with the real
kernel decompressor objects. Full-kernel bootability and hardware
behavior were unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Before-and-after link with LLD
21.1.8. `llvm-readelf` confirmed ELF32, entry point, and `.text`
address. |
| Fixes a real user bug | PASS | The local BCM47XX configuration
produces the failing linker argument. |
| Important issue | PASS | The failure prevents production of the
compressed image. The local stable rules explicitly include build
errors. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15) |
| Small and contained | PASS | One Makefile, 9 insertions and 1
deletion. |
| No new feature or API | PASS | One internal make variable changes the
existing linker invocation. |
| Applies to this tree | PASS | Clean apply check and successful patched
link against v7.3.6 sources. |

**9.3 Record:** The build-fix exception applies.

**9.4 Record:** The candidate independently fixes the demonstrated local
link failure and meets the stable criteria.

### Verification

| Phase | Verification action and result |
|---|---|
| 1 | Located `960bb0eea66a5ce3828a83212357c17a430f432f` by path-limited
subject search. `git show` confirmed the message, author, committer, and
complete trailer list. |
| 2 | `git show --numstat` and the parent diff confirmed the line counts
and both edits. Read the local Makefiles, Kconfig, calculator, and
linker script to verify each address consumer. |
| 3 | Ran line-limited `git blame`, inspected the historical diffs, and
checked ancestry against `HEAD` and adjacent release tags. Path-limited
file, author, and dependency searches identified the earlier
normalization and the companion commit. |
| 4 | Ran `b4 dig` with `-a`, `-w`, and `-m` and read both archived
messages. Direct web fetches were inaccessible. The b4/public-inbox
interface recovered the thread, related submission, and search results.
An initial archive API call needed configuration initialization and
succeeded on retry. |
| 5 | Semcode was unavailable. `git grep` and direct reads traced target
selection, the sole `cmd_zld` invocation, the calculator, the metadata
consumers, and the sibling linker rule. |
| 6 | Checked the tag, Makefile version, local file history, preimage
difference, and clean patch application. The first out-of-tree
configuration attempt encountered existing build artifacts. A temporary
source view allowed testing without cleaning the checkout. |
| 7 | Read `MAINTAINERS` and the 20 most recent path-limited MIPS and
compressed-Makefile history entries. |
| 8 | Generated `bcm47xx_defconfig`, ran `prepare`, and built the
compressed wrapper around the test payload. Before the patch, LLD
rejected `.text` at `0xffffffff80400000`. Afterward, link and strip
succeeded, and `llvm-readelf` showed `.text` and entry at `0x80400000`.
Compared make expansion for explicit, calculated, and 64-bit addresses.
|
| 9 | Checked the results against the local stable rules. The source
checkout’s affected files remained unchanged. No full kernel or hardware
boot test was performed. |

**YES**

 arch/mips/boot/compressed/Makefile | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/arch/mips/boot/compressed/Makefile b/arch/mips/boot/compressed/Makefile
index e0b8ec9a95162..ee554eaaa18f4 100644
--- a/arch/mips/boot/compressed/Makefile
+++ b/arch/mips/boot/compressed/Makefile
@@ -96,12 +96,20 @@ VMLINUZ_LOAD_ADDRESS = $(shell $(obj)/calc_vmlinuz_load_addr \
 endif
 UIMAGE_LOADADDR = $(VMLINUZ_LOAD_ADDRESS)
 
+# Like LINKER_LOAD_ADDRESS in arch/mips/Makefile: ld.lld cannot link a
+# 32-bit executable at a sign-extended address, so drop the upper 32 bits.
+ifdef CONFIG_64BIT
+VMLINUZ_LINK_ADDRESS = $(VMLINUZ_LOAD_ADDRESS)
+else
+VMLINUZ_LINK_ADDRESS = $(subst 0xffffffff,0x,$(VMLINUZ_LOAD_ADDRESS))
+endif
+
 vmlinuzobjs-y += $(obj)/piggy.o
 
 targets += ../../../../vmlinuz
 
 quiet_cmd_zld = LD      $@
-      cmd_zld = $(LD) $(KBUILD_LDFLAGS) -Ttext $(VMLINUZ_LOAD_ADDRESS) -T $< $(vmlinuzobjs-y) -o $@
+      cmd_zld = $(LD) $(KBUILD_LDFLAGS) -Ttext $(VMLINUZ_LINK_ADDRESS) -T $< $(vmlinuzobjs-y) -o $@
 quiet_cmd_strip = STRIP   $@
       cmd_strip = $(STRIP) -s $@
 
-- 
2.53.0

