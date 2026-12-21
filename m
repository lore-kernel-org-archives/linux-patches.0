Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873456;
	b=z5R0YBqv5X2MybGX1pwHon+DYVMuydZ+J4bD31Fd2mOsY88z/116/jG6cFlt81s8MY9/
	 XMNbkOezsKLk9wmOmAT6FBYc8vGLt2uQXLYMDWLSB+KH6Wrjxb5Y44BGJOaMqPsyXck05
	 LsrMKNpVAuibWXjzcuJWMzt7cQ/LWcnDDEHl/CKOkOYj5W917+D5RJoW0veC0+VA6jZ8d
	 5JqeID7e2d3BNZNVQhaxoCD8/PUez6GZXL5exvpyIPDUhxseNsXYkZuP3DWoI+6w3j0og
	 eJJZQ5xk/6mronIMlTKwAmfHXLJOjd+uMvL/XZ3zmiNESylWtlcs2lB2N2B4Ri99JGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873456;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Sp3Z0uNIsUvLfQso8hrc6hYiHIagS3d/cOB1u1AZLJg=;
	b=eEOba+iXM/Hqt0qNo5NZ3BiC98GZ+GCfUudvsDQT0DKyNLpZzYJ3q5IKIlzMFJpo/+6o
	 s7BE+aLw6LpeFeloD5nX7nWpwnR77hoLPm6grMsg6p9W7u/OcF6CKL8/Upb8NJZAUk/E9
	 BbXHy7DrlEtZUTosFpZpq6RIC/JVqbAGk4K7JYhED2JDYQMYNleiR15SbW9lpPNkJyoSd
	 ylg3ZQKdqhxxfI0y9DDGqs0tQ/jax1tin6nRi/EjFSK/Zy8dG/Icw5+7SX7zTVjdJg0oU
	 Ko5I6ryCxEVcTaI7qmPpSwCd+wIUG4GNa17RPqwWy/fqNjv9Axk9iliL36+aVYO2R6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahybCVPW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1391A606F9EF;
	Mon, 21 Dec 2026 17:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahybCVPW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B6EE1F00AC4;
	Mon, 21 Dec 2026 17:17:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873455;
	bh=Sp3Z0uNIsUvLfQso8hrc6hYiHIagS3d/cOB1u1AZLJg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ahybCVPWwzHqITnFIVAE/lHds5ZaPEFDpNp805YPeSR3kxhBYXVYm6+GHynr1OElQ
	 U7Hofwkw48xlfqhj0xkyf6OiJbVUBPIub0fUF27BWamSP21Grp6kbyQYzJucYgi3fo
	 dSCJIcXynuJyvlYfAPFGCm21rBpYnPna/WENgG8QBFTVEq3GyZ3UD+CrgG3B7jNQ0m
	 1esXk0PYXF3jRxJGjHcYRKqRr6GDTGg+/l/cH6mOugQ+r8MUllNNCzW2WBLBw1mj+4
	 t0zeoEMUSTOPuAA4UZrfxgxU19hYbuLlbrL2RyxlTMOByle5+cQE1n6LNazc7ZNw8D
	 uWVnRdQPv0utA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Michael Ellerman <mpe@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	paul.walmsley@sifive.com,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] riscv: defconfig: Disable COMPAT_BRK
Date: Mon, 21 Dec 2026 11:50:53 -0500
Message-ID: <20261221171316.1184659-138-sashal@kernel.org>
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

From: Michael Ellerman <mpe@kernel.org>

[ Upstream commit 0d0c6a49d80669176f721403916df0b1e32afeef ]

COMPAT_BRK defaults to y, which disables brk (heap) randomisation by
default (ie. randomize_va_space=1 by default) for compatibility with
"ancient" binaries, in particular libc5 based binaries.

libc5 predates RISC-V, so there can't be any libc5 binaries for RISC-V.

COMPAT_BRK was introduced in 2008, commit 32a932332c8b
("brk randomization: introduce CONFIG_COMPAT_BRK"). But even then the
only non-libc5 binaries mentioned as being broken were ~5 year old
versions of emacs (see commit c1d171a00294 ("x86: randomize brk")).

Distro kernels for riscv64 also disable it, including Debian, Fedora,
openSUSE and Ubuntu. So even if there were riscv binaries out there
that rely on it, no mainstream distro would support them.

Most other architectures already disable COMPAT_BRK in their primary
defconfigs, including arm64, x86_64, powerpc, s390, loongarch and
sparc64, as do the riscv nommu defconfigs. It is also disabled in
kernel/configs/hardening.config.

So disable COMPAT_BRK in the riscv defconfig so that brk is randomised
by default, matching distro and other arch configs.

Signed-off-by: Michael Ellerman <mpe@kernel.org>
Link: https://patch.msgid.link/20261029-compat-brk-v1-1-5b2cf86eb453@kernel.org
Signed-off-by: Paul Walmsley <pjw@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `0d0c6a49d806` to the checked-out Linux v7.3.6 tree.** Its
RISC-V defconfig builds a kernel that skips independent `brk` heap
randomization during ordinary ELF execution. The patch corrects that
default with one line. I generated the local RV64 and RV32
configurations before and after applying it. In both, `COMPAT_BRK` was
the only symbol that changed. An existing RV64 `.config` with
`COMPAT_BRK=y` retained that choice under `olddefconfig`.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `riscv: defconfig`. Action `Disable`. The
  stated intent is to enable heap randomization by default on RISC-V.
- **1.2 Record:** The complete trailers are `Signed-off-by: Michael
  Ellerman <mpe@kernel.org>`, `Link:
  https://patch.msgid.link/20261029-compat-
  brk-v1-1-5b2cf86eb453@kernel.org`, and `Signed-off-by: Paul Walmsley
  <pjw@kernel.org>`. There are no `Fixes`, `Reported-by`, `Tested-by`,
  `Reviewed-by`, `Acked-by`, or `Cc` trailers. [Original
  submission](https://patch.msgid.link/20261029-compat-
  brk-v1-1-5b2cf86eb453@kernel.org)
- **1.3 Record:** The author identifies an inherited compatibility
  setting intended for old binaries that expect the heap immediately
  after the executable’s data. The observable symptom is a boot default
  of `randomize_va_space=1`, which skips the additional heap
  randomization provided by level `2`. The message cites the 2008 origin
  and historical Emacs behavior. It gives no affected stable release,
  RISC-V crash, or incident report.
- **1.4 Record:** The security purpose is explicit. The RISC-V
  maintainer subsequently described the compatibility setting as
  inappropriate for this architecture’s defconfig. [Maintainer’s pull
  request](https://lore-kernel.gnuweeb.org/linux-
  riscv/1a74c335-ead7-bf62-b35b-d2afd06599ca@kernel.org/)

### Phase 2 — Diff

- **2.1 Record:** `arch/riscv/configs/defconfig` is the only file
  changed, with **1 insertion and 0 deletions**. No function is
  modified. [Local defconfig at the insertion point](/home/sasha/linux-
  cve/arch/riscv/configs/defconfig:54)
- **2.2 Record:** Before the patch, omitting the symbol accepts
  Kconfig’s `default y`. The new line, `# CONFIG_COMPAT_BRK is not set`,
  explicitly selects `n`. That changes the compiled initial value of
  `randomize_va_space` from `1` to `2`. [Kconfig
  definition](/home/sasha/linux-cve/mm/Kconfig:342) · [Sysctl
  initializer](/home/sasha/linux-cve/mm/memory.c:121)
- **2.3 Record:** This is a security configuration defect. With process
  randomization enabled, the ELF loader applies the independent heap
  offset only when the sampled sysctl value exceeds `1`. Level `1` still
  provides other address randomization. [ELF loader](/home/sasha/linux-
  cve/fs/binfmt_elf.c:1332) · [Sysctl semantics](/home/sasha/linux-
  cve/Documentation/admin-guide/sysctl/kernel.rst:1208)
- **2.4 Record:** The edit is minimal, but the compatibility choice has
  a second effect. Disabling the option also allows the loader to move
  the heap of a static PIE without an interpreter to `ELF_ET_DYN_BASE`,
  and `brk(2)` then uses `start_brk` as its lower bound. Lowering the
  sysctl alone would therefore only partially reproduce the old
  behavior. An explicit `CONFIG_COMPAT_BRK=y` build retains it. [Static
  PIE handling](/home/sasha/linux-cve/fs/binfmt_elf.c:1314) · [`brk(2)`
  lower bound](/home/sasha/linux-cve/mm/mmap.c:132)

### Phase 3 — History

- **3.1 Record:** The missing override has no line to blame. `git blame`
  attributes its neighboring lines to unrelated commits `ba6cfef057e1`
  and `82b461680651`. `32a932332c8b` introduced the generic default in
  v2.6.25. The RISC-V defconfig dates to `fbe934d69eb7` in v4.15. The
  architecture selected the generic top-down layout that supplies its
  current heap randomizer in `54c95a11cc1b`, first present in v5.4. This
  distinguishes the age of the config omission from the age of the
  applicable mechanism.
- **3.2 Record:** There is no `Fixes` target. I checked both historical
  references in the body. `32a932332c8b` deliberately preserved old
  binary compatibility. `c1d171a00294` documents the old Emacs
  assumption on x86. Both are ancestors of local `HEAD`.
- **3.3 Record:** Recent file history includes GPIO enablement
  (`020e209272be`), UltraRISC enablement (`3fb29495b486`), and config
  reordering (`125c62df09a3`). None supplies a prerequisite. The
  submission was a standalone patch.
- **3.4 Record:** The author-filtered `arch/riscv` history returned this
  change at the candidate revision and no earlier matching commit at
  local `HEAD`. Local `MAINTAINERS` lists Ellerman as a PowerPC reviewer
  and Walmsley as a RISC-V maintainer. [PowerPC
  entry](/home/sasha/linux-cve/MAINTAINERS:15018) · [RISC-V
  entry](/home/sasha/linux-cve/MAINTAINERS:23495)
- **3.5 Record:** The Kconfig symbol, sysctl, ELF handling, and RISC-V
  randomization support are present locally. The candidate parent and
  local `HEAD` have the identical defconfig blob, `04ae305d5511`. No
  prerequisite or backport adjustment is needed.

### Phase 4 — Mailing list and external evidence

- **4.1 Record:** `b4 dig` matched the submission by patch ID. Its
  revision search found only v1, posted October 29. The two-message
  thread contains Walmsley’s November 4 acceptance for mainline. It
  contains no objection, requested revision, or stable nomination.
  [Submission](https://patch.msgid.link/20261029-compat-
  brk-v1-1-5b2cf86eb453@kernel.org) · [Maintainer
  reply](https://lists.openwall.net/linux-kernel/2026/11/04/1009)
- **4.2 Record:** `b4 dig -w` identified Paul Walmsley, Palmer Dabbelt,
  Albert Ou, Alexandre Ghiti, `linux-riscv`, and `linux-kernel` among
  the recipients. Walmsley replied. Receipt alone establishes no review
  by the others. [Thread](https://lists.openwall.net/linux-
  kernel/2026/11/04/1009)
- **4.3 Record:** The `Link` points to the patch. The thread and
  targeted archive search yielded no separate RISC-V bug report,
  reproducer, or affected-user count. Distribution evidence supports the
  compatibility argument: Fedora and openSUSE’s RISC-V configs
  explicitly disable the option, as does Ubuntu’s packaged RISC-V
  `.config`. Debian’s common config disables it and its RISC-V fragment
  has no override. [Fedora config](https://src.fedoraproject.org/rpms/ke
  rnel/raw/rawhide/f/kernel-riscv64-fedora.config) · [openSUSE
  config](https://raw.githubusercontent.com/openSUSE/kernel-
  source/master/config/riscv64/default) · [Ubuntu package
  inspected](https://ports.ubuntu.com/ubuntu-ports/pool/main/l/linux-
  riscv/linux-headers-7.3.0-11-generic_7.3.0-11.12.1_riscv64.deb) ·
  [Debian common config](https://salsa.debian.org/kernel-
  team/linux/-/raw/debian/latest/debian/config/config) · [Debian RISC-V
  fragment](https://salsa.debian.org/kernel-
  team/linux/-/raw/debian/latest/debian/config/riscv64/config)
- **4.4 Record:** The mbox contains one patch and one reply. The later
  maintainer pull request identifies the defconfig correction
  independently and reports RISC-V defconfig build sizes for the
  combined changes. [Pull request](https://lore-
  kernel.gnuweeb.org/linux-
  riscv/1a74c335-ead7-bf62-b35b-d2afd06599ca@kernel.org/)
- **4.5 Record:** Stable-list searches for the subject and for RISC-V
  heap randomisation returned no matches. This finding is limited to
  those queries.

### Phase 5 — Code semantics

- **5.1 Record:** No function is added or edited. The relevant consumers
  are `load_elf_binary()` and the `brk` syscall implementation.
- **5.2 Record:** `execve()` and `execveat()` enter
  `do_execveat_common()`. The path continues through `bprm_execve()`,
  `exec_binprm()`, and `search_binary_handler()` to the ELF handler’s
  `load_binary` callback. This is normal process execution. [Exec
  dispatch](/home/sasha/linux-cve/fs/exec.c:1763) · [ELF
  callback](/home/sasha/linux-cve/fs/binfmt_elf.c:98)
- **5.3 Record:** `load_elf_binary()` samples `randomize_va_space`,
  checks the process personality, and calls `arch_randomize_brk()` when
  the randomization conditions hold. The RISC-V MMU configuration
  selects the generic implementation, which calls `randomize_page()`.
  [Loader policy](/home/sasha/linux-cve/fs/binfmt_elf.c:1020) · [RISC-V
  selection](/home/sasha/linux-cve/arch/riscv/Kconfig:86) · [Heap
  randomizer](/home/sasha/linux-cve/mm/util.c:390)
- **5.4 Record:** An unprivileged user reaches this path by executing an
  ordinary ELF program. The decision is made at exec time. An
  administrator can already enable independent heap randomization on the
  existing kernel by setting `kernel.randomize_va_space=2`. [ELF heap
  setup](/home/sasha/linux-cve/fs/binfmt_elf.c:1330) · [Sysctl
  registration](/home/sasha/linux-cve/mm/memory.c:128)
- **5.5 Record:** I verified the explicit `n` setting in the local
  arm64, x86-64, PowerPC, s390, LoongArch, and SPARC64 configs named by
  the author, all three RISC-V NOMMU configs, and the generic hardening
  fragment. The MMU-enabled RISC-V configs are the relevant runtime
  comparison. [Hardening fragment](/home/sasha/linux-
  cve/kernel/configs/hardening.config:103)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138`. The Makefile independently identifies 7.3.6. Both
  freshly generated local RISC-V configs had `CONFIG_COMPAT_BRK=y`
  before the patch. [Version](/home/sasha/linux-cve/Makefile:2)
- **6.2 Record:** `git apply --check --verbose` passed against the
  checkout. I then applied the patch to an isolated copy of the local
  sources and regenerated both configs. `scripts/diffconfig` reported
  exactly `COMPAT_BRK y -> n` for each. The RV32 target inherits the
  edited defconfig. [RV32 build rule](/home/sasha/linux-
  cve/arch/riscv/Makefile:195)
- **6.3 Record:** Path-limited history searches found no equivalent
  override. The generated pre-patch configs independently establish that
  the weaker default remains effective in this tree.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL** by the requested scope classification.
  The edit is architecture-specific, although its effect reaches
  ordinary ELF processes on kernels built from that configuration.
- **7.2 Record:** The last 20 local `arch/riscv` changes show active
  maintenance across BPF, device trees, KVM, MM, and architecture fixes.
  The history in phase 3 establishes that this particular config default
  is longstanding.

### Phase 8 — Impact and risk

- **8.1 Record:** The beneficiaries are users of MMU-enabled RISC-V
  kernels freshly configured from the affected defconfig or its RV32
  derivative. Regenerating an existing RV64 configuration with
  `olddefconfig` preserved its explicit `y`.
- **8.2 Record:** The trigger is an ordinary ELF exec with address
  randomization permitted and the boot default in effect. It requires
  neither elevated privilege nor unusual timing. A sysctl override or
  the `ADDR_NO_RANDOMIZE` personality can change the outcome.
- **8.3 Record:** **MEDIUM severity** for a verified gap in exploit
  mitigation. The local loader skips the independent heap offset on each
  qualifying exec at level `1`. The evidence does not establish a
  particular exploited vulnerability, crash, or data loss.
- **8.4 Record:** **Meaningful benefit and low regression risk.** The
  patch enables an existing protection for fresh default builds. The
  specific compatibility risk is software that assumes the old heap
  layout. Distribution configurations provide evidence that the stronger
  setting is usable on RISC-V. The source checks and `olddefconfig` test
  establish how to retain the old behavior where required.

### Phase 9 — Synthesis

- **9.1 Record:** In favor are the demonstrated missing mitigation, the
  maintainer’s identification of the default as erroneous, existing
  RISC-V distribution practice, and a clean one-symbol change. Weighing
  against it are the observable layout change and the narrower benefit
  for systems that already set level `2` or carry their own config.
  Compatibility with every private RISC-V binary and the number of
  exposed deployments remain unverified.
- **9.2 Record:** Assessment against the [local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9):

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Both local config-generation
  tests produced exactly the intended change. Runtime behavior was
  traced in source. |
  | Real issue affecting users | PASS | The stock defconfig selects a
  level that skips independent heap randomization on normal exec. |
  | Important issue | PASS | The omission weakens an existing userspace
  security mitigation across qualifying processes. |
  | Small and contained | PASS | One line in one architecture defconfig.
  |
  | No new feature or API | PASS | The loader mechanism, Kconfig option,
  and sysctl already exist locally. |
  | Applies to this tree | PASS | Identical preimage, clean apply check,
  and successful configuration generation. |

- **9.3 Record:** No device-ID, quirk, device-tree, build-failure, or
  documentation exception applies. The justification is the security
  configuration defect itself.
- **9.4 Record:** The verified loss of independent heap randomization in
  fresh default builds outweighs the limited compatibility risk on this
  tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the upstream object with a path-limited subject search.
Read its full message and trailers with `git show`. Both matched the
supplied candidate. |
| 2 | Checked the numstat and full hunk. Read `mm/Kconfig`,
`mm/memory.c`, `fs/binfmt_elf.c`, `mm/mmap.c`, and the sysctl
documentation to verify both the advertised default and the additional
compatibility effects. |
| 3 | Blamed the insertion neighbors and Kconfig definition. Inspected
the original defconfig, both cited 2008 commits, and the RISC-V top-
down-layout commit. Used release ancestry checks, file history, symbol-
history searches, author-filtered logs, and `MAINTAINERS` to establish
provenance and prerequisites. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read both mbox messages and
the maintainer pull request. Direct lore HTML requests failed, but
lore’s mbox interface returned the thread and completed the targeted
searches. Checked distribution sources and extracted Ubuntu’s packaged
`.config` after direct source lookups were inconclusive. |
| 5 | Semcode was unavailable. Used `git grep` and source inspection to
trace exec dispatch, the ELF callback, randomization helpers, `brk(2)`,
and sibling config settings. |
| 6 | Compared `git describe`, Makefile version, ancestry, and defconfig
blob IDs. Ran `git apply --check`, isolated before-and-after config
builds, `scripts/diffconfig`, and an RV64 `olddefconfig` test. An
initial time-limited RV32 run expired. Both RV32 builds completed on
retry. The checkout’s defconfig remained unchanged. |
| 7 | Inspected the local RISC-V maintainer entry and the last 20 path-
limited subsystem commits. |
| 8 | Cross-checked the generated MMU and ELF settings with the loader’s
sysctl and personality gates, the `brk` lower bound, distribution
settings, and the saved-config result. |
| 9 | Read the checked-out stable rules and applied them to those
results. **Unverified:** I did not boot a patched RISC-V kernel, measure
runtime heap placement, establish a specific security incident, or test
private legacy binaries. The decision rests on the config tests and the
local code paths. |

**YES**

 arch/riscv/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/riscv/configs/defconfig b/arch/riscv/configs/defconfig
index 04ae305d5511b..933cbf2735eca 100644
--- a/arch/riscv/configs/defconfig
+++ b/arch/riscv/configs/defconfig
@@ -52,6 +52,7 @@ CONFIG_JUMP_LABEL=y
 CONFIG_MODULES=y
 CONFIG_MODULE_UNLOAD=y
 CONFIG_BLK_DEV_THROTTLING=y
+# CONFIG_COMPAT_BRK is not set
 CONFIG_SPARSEMEM_MANUAL=y
 CONFIG_NET=y
 CONFIG_PACKET=y
-- 
2.53.0

