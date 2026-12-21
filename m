Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873797;
	b=bkAzwetrwooYbpdTlaMoBw9UHpTN8w85uaxbnrXkpqcRxEphwjeDXZwUGaqHLAj+qEtA
	 xDlcos3oP2D7iJz9NMrGXXFKYWBszS9op9g4pYmsLmqwMCCFwT59OFTLM5Usg0XyFBfu+
	 VKjDyNgcKmX+404hEx6bjqq4ZxwUkEyc3Rhcdx9FVdLMKIN6iG5liPGZ88Y/sjG4At91p
	 PABS24b7pD74WiXYOufacCv0k8vQTQc0tQrINJ/Hr+skIArHbpeqBYN6AZSZ5T9wHW6np
	 810Ynjdxqc7J66i23OjnNOJIcA+lqbzJqI2Pqw+6I/g9Pz94VyHU6NPOGOdP7aPjHBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873797;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=mwDl8m25C7YHMBPvMQ+W54s1UslvdsoxYAtDW0rZ0x0=;
	b=W1jhkYU3sTU1/PjKCrCH7qizqdQeGWOfJeSg3t5TqpTjcpO/DMjV+HQyOUh5Dd3N4hzS
	 xZLrIYYOqz+A39nqAWb8yT8vcA3AlmxYTyaMxjep+vJmeHRckpz+374l1d/EMP7TLXcyX
	 8OQhXET5w6HJeALQX/8qPNXOmqVozpIbNGmk7lGt1w6ezUzv1Ih4g3MPxIRxRciRHJRjD
	 8RmvLGBIlnIWvLm2UjLLVfZ7Yt9hypSxDNl+qw8ayDUYk3+hRDW3lnClE9pVqMSTebGzT
	 5lVJmJoaeme1gCBBILa+e9MetyFaF43BzgdFB3OuY5ndQURinswdxAGzIbMhcXrMKJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qjinq6pd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 724926072060;
	Mon, 21 Dec 2026 17:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qjinq6pd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2073E1F000DB;
	Mon, 21 Dec 2026 17:23:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873797;
	bh=mwDl8m25C7YHMBPvMQ+W54s1UslvdsoxYAtDW0rZ0x0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qjinq6pdaNBMa9b53Ej4VyZns+RzhH5MYrL3rCo0/OmIKrEUTktYsinVN2lk6htly
	 SPoYzbZ+e5viZ56j5H/yWrKpygP19dCdlWha9Z1iiGTK+jNLas5Lfk3xeqrqP2aoCq
	 DuB2gAFGbVVdsexgly6JkgsvGF524Dor+imzCRiDHGlZct+s7CtXAP07UCZkxiEiNi
	 mE7mIj9Nt+S+kUURl9hRKIJfqBiDuIO/2bvL2FIrTyqfEQm6rkXzN57MCd4OfwSsu2
	 x/qTA0UH4xHnkGqq7xxueL1LNrLjbJgMgB3b8dc/7M8TqE19jJJNZGkCTvCOWk3QTq
	 4kp39lwHcvqzQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: FUJITA Tomonori <fujita.tomonori@gmail.com>,
	Zigit Zo <zig@iorw.io>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	richard@nod.at,
	anton.ivanov@cambridgegreys.com,
	johannes@sipsolutions.net,
	linux-um@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] rust: arch/um: Fix loading Rust modules
Date: Mon, 21 Dec 2026 11:54:02 -0500
Message-ID: <20261221171316.1184659-327-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: FUJITA Tomonori <fujita.tomonori@gmail.com>

[ Upstream commit b2010b3a0dbe7da9a1bccce1a78440f8083c69b7 ]

Rust modules fail to load on x86_64 UML:

  # insmod rnull_mod.ko
  subarch: rnull_mod: Unknown rela relocation: 9
  insmod: can't insert 'rnull_mod.ko': invalid module format

arch/um/Makefile adds -Crelocation-model=pie to KBUILD_RUSTFLAGS. This
comes after -Crelocation-model=static in the top-level Makefile, so all
Rust code on UML, both built-in code and modules, is built as PIE. In
PIE mode, rustc accesses statics in other crates through the GOT and
emits R_X86_64_GOTPCREL (9) relocations. UML uses the x86 module loader,
and it does not handle them.

Remove the flag. Rust code, both built-in code and modules, then uses
the static relocation model, the same as C code.

Modules still fail to load with a larger mem=, such as mem=512M,
because Rust code uses the small code model while C code uses
-mcmodel=large. This is a separate problem.

Tested with clang 20 and rustc 1.90: vmlinux builds and boots, and
rnull_mod.ko loads with mem=32M.

Reported-by: Zigit Zo <zig@iorw.io>
Link: https://lore.kernel.org/rust-for-linux/62F5EEA0B866E9E0+20240903130606.292935-1-zig@iorw.io/
Assisted-by: LLM
Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
Link: https://patch.msgid.link/20261004121230.373216-1-tomo@flapping.org
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The pie relocation flag in this 7.3 tree makes every Rust module on
x86_64 User-Mode Linux fail to load. Removing it is a one-line fix, the
reason that flag existed is already gone from this tree, and the UML
maintainer took the change.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [rust / arch/um] [Fix] [Rust modules fail to load
on x86_64 UML because `-Crelocation-model=pie` emits `R_X86_64_GOTPCREL`
relocations the module loader rejects].

**Step 1.2.** Tags present:
- Reported-by: Zigit Zo <zig@iorw.io>
- Link: https://lore.kernel.org/rust-for-
  linux/62F5EEA0B866E9E0+20240903130606.292935-1-zig@iorw.io/ (original
  report, September 2024)
- Assisted-by: LLM
- Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>
- Link:
  https://patch.msgid.link/20261004121230.373216-1-tomo@flapping.org
- Signed-off-by: Johannes Berg <johannes.berg@intel.com> (UML
  maintainer)
- No Fixes: tag and no Cc: stable. That absence is expected for a commit
  under review.

**Step 1.3.** Record: Rust `insmod` fails with `Unknown rela relocation:
9` and `invalid module format`. `arch/um/Makefile` appends
`-Crelocation-model=pie` after the top-level `-Crelocation-
model=static`, so all UML Rust code is PIE. PIE rustc emits
`R_X86_64_GOTPCREL` (type 9) for cross-crate statics. UML uses the x86
module loader, which does not handle that type. The author also says
modules still fail with a large `mem=` (for example `mem=512M`) because
Rust stays on the small code model while C uses `-mcmodel=large`. That
is called out as a separate problem. Tested with clang 20 and rustc
1.90: vmlinux builds and boots, and `rnull_mod.ko` loads with `mem=32M`.

**Step 1.4.** Record: This is an explicit bug fix, not a disguised
cleanup.

## Phase 2: Diff analysis

**Step 2.1.** Record: `arch/um/Makefile` only. One line deleted:
`KBUILD_RUSTFLAGS += -Crelocation-model=pie`. No function bodies change.
Scope: single-file build-flag fix.

**Step 2.2.** Record: Before, that later flag overrode the top-level
`-Crelocation-model=static` in `Makefile` (line 623), so built-in Rust
and Rust modules were both PIE. After, only `static` remains, which is
what C objects already use. The affected path is the UML Rust compile of
both vmlinux and modules.

**Step 2.3.** Record: Logic/correctness fix in the build. PIE codegen
produces relocation type 9. The x86 loader's `default` arm rejects
unknown types with `-ENOEXEC`. Static codegen stops emitting that
relocation. This is not a leak, race, refcount, or hardware-quirk
change.

**Step 2.4.** Record: The deletion is obviously the right edit for the
stated mechanism. Regression risk is that built-in Rust might again fail
to link, which is why the flag was added in 2023. That risk is addressed
in Phase 3: vmlinux is already linked with `-no-pie`. The author tested
build, boot, and `insmod`. The remaining large-`mem=` failure is pre-
existing and not made worse.

## Phase 3: Git history

**Step 3.1.** Record: The buggy line was introduced by `905a770775730`
("rust: arch/um: Use 'pie' relocation mode under UML", 2023-02-10, David
Gow). It is an ancestor of this tree. Blame of the surrounding Makefile
shows the line sat between the C flags and `KBUILD_AFLAGS` until this
change. The parent of the fix still contains `KBUILD_RUSTFLAGS +=
-Crelocation-model=pie`.

**Step 3.2.** Record: No Fixes: tag. The introducing commit's message
says UML wanted PIE objects or libcore produced relocations it could not
link. The follow-up on the list (Phase 4) ties that to clang linking
vmlinux as PIE.

**Step 3.3.** Record: `git log -S '-Crelocation-model=pie' --
arch/um/Makefile` shows exactly two commits: the 2023 addition and this
removal. Not part of a numbered series. Prerequisite for removing it
safely is `846cfbeed09b4` ("um: Fix adding '-no-pie' for clang",
2024-01-28), which is an ancestor. This tree now has
`LINK-$(CONFIG_LD_SCRIPT_DYN) += -no-pie` at `arch/um/Makefile:118`.
`LD_SCRIPT_DYN` defaults on unless `STATIC_LINK` is selected. Minimum
rustc here is 1.85.0 (`scripts/min-tool-version.sh`); the patch was
tested with 1.90. The change does not need a newer rustc feature. It
drops an override so the existing static model applies.

**Step 3.4.** Record: FUJITA Tomonori has a run of Rust fixes in this
tree, including UML-specific ones (`rust: bug: fix warn_on macro build
error on UML`). Johannes Berg, a UML maintainer in `MAINTAINERS`, signed
off and applied it.

**Step 3.5.** Record: No other commit is required for the deletion. The
top-level static flag and the `-no-pie` link line are both already in
this tree. A separate, unmerged `-Ccode-model=large` change would be
needed to fix the large-`mem=` case. This patch does not depend on it.

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 dig` found one revision, v1, which is the
applied patch:
https://patch.msgid.link/20261004121230.373216-1-tomo@flapping.org.
Miguel Ojeda asked whether removing the flag would revive the 2023
libcore relocation failures from `905a77077573`. The author replied that
those failures came from clang linking vmlinux as PIE, and that since
`846cfbeed09b` ("um: Fix adding '-no-pie' for clang") both compilers
pass `-no-pie`, so the Rust PIE model is no longer needed and breaks
modules. No NAK. No Cc: stable suggestion. Johannes Berg: "I'll pick it
up now."

**Step 4.2.** Record: `b4 dig -w` recipients include the UML maintainers
(Johannes Berg, Richard Weinberger, Anton Ivanov), Miguel Ojeda, David
Gow (author of the original flag), `linux-um` and `rust-for-linux`.

**Step 4.3.** Record: The 2024 report is cited and the failure text is
quoted in the patch. Fetching that message directly from lore returned
HTTP 403, so the report body beyond the quoted `insmod` error was not
re-read. The quoted error matches the loader in this tree (Phase 5).

**Step 4.4.** Record: Standalone v1. On 5 Nov 2026 the author noted
Zigit Zo's 2024 `-Ccode-model=large` patch was never merged and asked if
the missing Signed-off-by was why. Johannes said he would not remember a
patch dropped for that mechanical reason. That follow-up is not part of
this commit.

**Step 4.5.** Record: A lore stable search also returned HTTP 403. No
stable discussion was available to read. Nothing in the saved thread
says the patch should be kept out of stable.

## Phase 5: Code semantics

**Step 5.1.** Record: No C function is modified. The flag feeds every
UML Rust compile.

**Step 5.2.** Record: Callers are the kbuild Rust invocations for
vmlinux and `*.ko` when `ARCH=um` and `CONFIG_RUST=y`. `arch/um/Kconfig`
selects `HAVE_RUST`, and `init/Kconfig` `CONFIG_RUST` depends on that.

**Step 5.3.** Record: The runtime failure is in
`arch/x86/kernel/module.c` `__write_relocate_add()`. Handled types are
`R_X86_64_NONE`, `64`, `32`, `32S`, `PC32`, `PLT32`, and `PC64`.
Anything else, including `R_X86_64_GOTPCREL` (9) from
`arch/x86/include/asm/elf.h`, hits:

```143:146:arch/x86/kernel/module.c
                default:
                        pr_err("%s: Unknown rela relocation: %llu\n",
                               me->name, ELF64_R_TYPE(rel[i].r_info));
                        return -ENOEXEC;
```

UML links that file in: `arch/x86/um/Makefile` has
`subarch-$(CONFIG_MODULES) += ../kernel/module.o`. `insmod` turns
`-ENOEXEC` into "invalid module format".

**Step 5.4.** Record: Reachable from a normal `insmod` of a Rust module
on x86_64 UML. Any module that touches a static in another crate (the
kernel crate) gets a GOT relocation under PIE. That is the usual Rust
module, not an obscure error path.

**Step 5.5.** Record: LoongArch had the same GOT-versus-direct-access
issue and kept PIE while adding `-Zdirect-access-external-data`
(`0d3a6322021b8`). UML does not need that. C is already non-PIE, and
`-mcmodel=large` is only on `KBUILD_CFLAGS` (`arch/um/Makefile:34`).
`arch/x86/Makefile`'s `-Ccode-model=kernel` is not the UML arch
makefile, which matches the commit's statement that Rust stays on the
small code model.

## Phase 6: This tree

**Step 6.1.** Record: `git describe HEAD` is
`v7.3.6-9106-gd1461b6bd0c5b`. Makefile is `VERSION=7`, `PATCHLEVEL=3`,
`SUBLEVEL=6`. Before this change, the pie line is present. The 2023 bug
and the 2024 `-no-pie` fix are both ancestors. The bug is in this tree.

**Step 6.2.** Record: Clean apply. The deleted line is the only hunk,
and it matches the pre-change `arch/um/Makefile`.

**Step 6.3.** Record: `git log --grep` was not run tree-wide. A path-
limited `-S` search shows no other pie-flag fix. No `-Ccode-model=large`
line exists under `arch/um`. The large-`mem=` problem is still unfixed
here, and this commit does not claim to fix it.

## Phase 7: Subsystem

**Step 7.1.** Record: User-Mode Linux, architecture support, with the
failure in the x86 module loader. Criticality: peripheral. It affects
UML built with `CONFIG_RUST` and `CONFIG_MODULES`, not every kernel
user.

**Step 7.2.** Record: `arch/um/Makefile` is still changing (2024 through
2026). UML is maintained, not frozen or staging.

## Phase 8: Impact and risk

**Step 8.1.** Record: Config-specific. x86_64 UML with Rust modules.
Default UML RAM is 64MB (`physmem_size = 64 * 1024 * 1024` in
`arch/um/kernel/um_arch.c`).

**Step 8.2.** Record: Trigger is `insmod` of a Rust module. It fails for
every such load, including `mem=32M`, because the relocation type is
rejected before any range check. Unprivileged users who can load modules
can hit it. It is not a timing race.

**Step 8.3.** Record: Failure is a hard module-load failure
(`-ENOEXEC`), not a panic, corruption, or privilege escalation. Severity
is high for that configuration because Rust modules do not load at all.
With a large `mem=` such as 512M they still fail afterward, for the
separate code-model reason. Default 64MB was not the configuration the
author tested. They tested 32MB, which works, against 512MB, which does
not.

**Step 8.4.** Record: Benefit is restoring Rust module loading on the
memory sizes where the small code model already fits. Risk is low: one
obsolete flag removed, link mode is already `-no-pie`, maintainer
applied it, build and boot were tested. The incomplete large-`mem=`
behavior is the status quo, not a new regression.

## Phase 9: Synthesis

**Step 9.1.** For: a real `insmod` failure, a matching loader path in
this tree, a one-line fix, the original PIE requirement explained and
obsolete because `-no-pie` is already here, a user report, and sign-off
from the UML maintainer after the Rust maintainer's question was
answered.

Against: narrow audience (UML plus Rust), not a crash or security bug,
and large `mem=` still cannot load Rust modules until a different code-
model change lands. That second bug is documented and is not a
dependency of this one.

Unresolved: the 2024 bug-report body and any stable-list discussion
could not be fetched (lore returned 403). The `subarch:` prefix on the
quoted error line is not a printk prefix in this tree. The error text
itself matches `arch/x86/kernel/module.c`.

**Step 9.2.** Stable rules:
1. Obviously correct and tested? PASS. One-line removal, mechanism
   checked against the loader, tested build/boot/`insmod`, maintainer
   applied it.
2. Fixes a real bug that affects users? PASS. Rust modules cannot be
   inserted on x86_64 UML.
3. Important? PASS, as an "oh, that's not good" functional break of a
   supported config. It is not an oops, hang, or corruption bug.
4. Small and contained? PASS. One line, one file.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. The flag and the `-no-pie` prerequisite
   are both in this 7.3 tree.

**Step 9.3.** Record: Not a device ID, quirk, DT update, or
documentation fix. It is a build-flag correction that makes an existing
feature work.

**Step 9.4.** The GOT relocation failure blocks every Rust module load
on x86_64 UML, including the small-memory case the author verified. This
tree still has the flag that causes it, and it already links vmlinux
with `-no-pie`, so dropping the override is safe here. The leftover
code-model limit is a separate bug and does not make this change wrong.

Verification:
- [Phase 1] Parsed subject and body. Tags: Reported-by Zigit Zo, two
  Link tags, SOB FUJITA Tomonori and Johannes Berg. No Fixes: and no Cc:
  stable.
- [Phase 2] Diff is the deletion of `KBUILD_RUSTFLAGS += -Crelocation-
  model=pie` from `arch/um/Makefile`. Top-level `Makefile:623` still
  sets `-Crelocation-model=static`.
- [Phase 3] `git blame` and `git log -S '-Crelocation-model=pie' --
  arch/um/Makefile`: added by `905a770775730` (2023-02-10), removed only
  by this fix. Parent of the fix still has the line. `905a770775730` and
  `846cfbeed09b4` are ancestors (`git merge-base --is-ancestor`).
  Current tree has `LINK-$(CONFIG_LD_SCRIPT_DYN) += -no-pie`.
- [Phase 3] `scripts/min-tool-version.sh`: rustc minimum 1.85.0 on this
  arch. Author tested rustc 1.90.
- [Phase 4] `b4 dig -c 5047c3a5043da`: v1 only, lore thread saved to an
  mbox. Miguel Ojeda questioned the 2023 flag. Author pointed at
  `846cfbeed09b`. Johannes Berg said he would pick it up.
- [Phase 4] `b4 dig -w`: UML and Rust maintainers were on the patch.
- [Phase 4] Direct lore fetch of the 2024 report and of
  lore.kernel.org/stable returned HTTP 403. UNVERIFIED beyond the quoted
  error and the saved review thread.
- [Phase 5] `arch/x86/include/asm/elf.h`: `R_X86_64_GOTPCREL` is 9.
  `arch/x86/kernel/module.c` default arm prints `Unknown rela
  relocation` and returns `-ENOEXEC`. `arch/x86/um/Makefile:36` links
  that file when `CONFIG_MODULES=y`.
- [Phase 5] `arch/um/Kconfig` selects `HAVE_RUST`. `arch/um/Makefile:34`
  adds `-mcmodel=large` to `KBUILD_CFLAGS` only. No UML Rust code-model
  flag.
- [Phase 6] `git describe HEAD`: `v7.3.6-9106-gd1461b6bd0c5b`. Makefile
  `7.3.6`. Buggy line present before the fix. No other fix for this flag
  in the file history.
- [Phase 7] `MAINTAINERS` USER-MODE LINUX: Johannes Berg, Richard
  Weinberger, Anton Ivanov. Status: Maintained.
- [Phase 8] `arch/um/kernel/um_arch.c`: default `physmem_size` is 64MB.
  Failure mode is `insmod` `-ENOEXEC`, confirmed from the loader, not a
  panic.

**YES**

 arch/um/Makefile | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/um/Makefile b/arch/um/Makefile
index d930c5f25fb95..f82caa40619ed 100644
--- a/arch/um/Makefile
+++ b/arch/um/Makefile
@@ -62,8 +62,6 @@ KBUILD_CFLAGS += $(CFLAGS) $(CFLAGS-y) -D__arch_um__ \
 	-Din6addr_any=kernel_in6addr_any -Dstrrchr=kernel_strrchr \
 	-D__close_range=kernel__close_range
 
-KBUILD_RUSTFLAGS += -Crelocation-model=pie
-
 KBUILD_AFLAGS += $(ARCH_INCLUDE)
 
 USER_CFLAGS = $(patsubst $(KERNEL_DEFINES),,$(patsubst -I%,,$(KBUILD_CFLAGS))) \
-- 
2.53.0

