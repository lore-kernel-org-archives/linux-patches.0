Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874183;
	b=1+zqlF1264msMYg4kTkxMVzmHPEvqKXmNKL1ZAUCWBe022VXkCnoONha/FfgcXAs+wq3
	 mIcRPlmrecRYTgRPl17sPfVTMhbh5YgrEcsK5IqBeI1rL12gG9JVQdREV3OtLZvVQ+WbQ
	 jGTc64tqjDkU7g0yXM7MK9yaCzYwrqbbcdSRNRDDT2Iid/0VCQIhGl+uFj23vMtCX2K0p
	 1hukmKQu7Iv4GeqJgR+cRbEyLsCYPIEfr0IuRvx2cJ/bJ82GhXjhAvLdinqgrr1IRaqMj
	 q9xXkicDkCpcaTimp4Uz82pctri+LmuYK2e4yYOlIj3mWchWAk07h5I3JW64EGmqeag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874183;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Sfeaiv0mFUpmlW+5xjVLmky7LPyvBHj/DzjpS/SFS1A=;
	b=Gz9A9+eqSemV+pHs8g3VplqQ+v8Mu9Bev68SBhizgDx6KYA6lg3AdgNp4a20/2aIoi5x
	 IL1VBMQeVxPr7hjDNl6ko6Dt0MfrPgb06fZmLM+X7ptAUyBRCecvu4BfE5cMhUGBgm8/q
	 MaadzLx49di9O2gP8zWX0Acf1ifls1zcrDHap2Rm6jxE6AttU55kGjZi2HDMsF6ekVkU5
	 SdL17NmO2LbJaUwo3Zu9lOLbuJLsTdXPG/EKG2ZGScEWnxiz8e/jjE2Zo1yJ/BK/nvi/b
	 z28NvZRnjcJzq5jvkxXrzuLzb9ZC6osmW9nhhhrPdTIjrVng5ygxzORq32H9JGnrB3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVc9CMy6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C336078BF8;
	Mon, 21 Dec 2026 17:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVc9CMy6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B12C61F000D9;
	Mon, 21 Dec 2026 17:29:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874183;
	bh=Sfeaiv0mFUpmlW+5xjVLmky7LPyvBHj/DzjpS/SFS1A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VVc9CMy64YVvKs9gJUBqXP/J6Osgb76PuhXwO8vxpI8+g/nuz+RymxwFS32ujKXpL
	 MuevdaD94oRf5H336dcywWxUQ96mYv3C7oAE7jDc1xjwyQ+tFY2/1/7oJI2NfD5rc8
	 D23nkLGnNg1wd0ZvqTL/i7p/KPP/7Y5j4FMNZIvyH8AmOnAt5XNqhKZsNixb23xyzp
	 MG/78L3HwWkTFWNCRdLgS6bLq0GPa9Z1/ZNxTokz2xqz/NooYrBIoPVfyh5HVbE6Lz
	 s/HfRyjXBqqSLINw5s1VTjSFj9sPBDLZaIkNFSxPrFT0bId8dOGIo5W6uBKgvXtWTl
	 3vkA6c0po5n8g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Emanuele Rocca <emanuele.rocca@arm.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	sgoutham@marvell.com,
	gakula@marvell.com,
	sbhatta@marvell.com,
	hkelam@marvell.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	bbrezillon@kernel.org,
	arno@natisbad.org,
	schalla@marvell.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-crypto@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] octeontx2: use arch_extension to enable LSE
Date: Mon, 21 Dec 2026 11:57:19 -0500
Message-ID: <20261221171316.1184659-524-sashal@kernel.org>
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

From: Emanuele Rocca <emanuele.rocca@arm.com>

[ Upstream commit 9142c2f8f84bf4eafe23e9d68b6ba016a60300c0 ]

Instead of using ".cpu generic+lse", use ".arch_extension lse" to
enable LSE.

The ".cpu generic+lse" directive replaces the assembler's current feature
set with generic+lse, dropping other previously enabled features. In
contrast, ".arch_extension lse" enables LSE while preserving the current
feature set.

For example, the following code is rejected with "selected processor does
not support retaa", because ".cpu generic+lse" drops PAuth even though it
was enabled by armv9-a:

 .arch armv9-a
 .text
 .cpu generic+lse
 retaa

We encountered this issue while building the kernel with GCC configured
using --with-arch=armv9-a. Since Armv9-A includes pointer authentication,
GCC can assume that PAuth instructions are available and may use retaa
when generating PAuth-protected returns.

Signed-off-by: Emanuele Rocca <emanuele.rocca@arm.com>
Link: https://patch.msgid.link/20261005162137.71397-1-emanuele.rocca@arm.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `9142c2f8f84b` to the checked-out v7.3.6 tree
(`1a0388846138`).** I reproduced the reported `retaa` assembler error in
two v7.3.6 driver objects, one networking and one crypto. Both built
with the same Armv9-A compiler flags after applying the four-line fix.
As a regression check, I also built both objects for Armv8-A. Their
`.text` sections were byte-for-byte identical before and after the
patch.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | The subsystem is `octeontx2`. The action verb is “use.”
The stated intent is to enable Arm Large System Extensions (LSE) in the
driver’s inline assembly while preserving the assembler’s other enabled
features. |
| 1.2 Tags | The commit has `Signed-off-by: Emanuele Rocca
<emanuele.rocca@arm.com>`, the `Link` below, and `Signed-off-by: Jakub
Kicinski <kuba@kernel.org>`. There are no other trailers in the commit.
The original submission and a review reply supply additional evidence
recorded in phases 3 and 4. [Original submission](https://patch.msgid.li
nk/20261005162137.71397-1-emanuele.rocca@arm.com) |
| 1.3 Reported failure | Rocca encountered a kernel build failure with
GCC configured using `--with-arch=armv9-a`. GCC could emit `retaa` for a
pointer-authenticated return. An earlier `.cpu generic+lse` in the same
assembly file had reset the assembler’s feature set, so the assembler
rejected the return instruction. The report includes a short assembly
example and names no specific kernel release. |
| 1.4 Hidden fix | The neutral subject understates the impact. The body
describes an observed compilation failure, and the local object builds
reproduced it. |

### Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 Inventory | Two headers, four additions and four deletions. There
is one directive replacement in [otx2_common.h](/home/sasha/linux-
cve/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.h:789) and
three in [asm.h](/home/sasha/linux-
cve/include/linux/soc/marvell/octeontx2/asm.h:17). |
| 2.2 Each changed site | `otx2_atomic64_add` enables LSE before
`ldadd`. `otx2_lmt_flush` does so before `ldeor`, `cn10k_lmt_flush`
before `steorl`, and `otx2_atomic64_fetch_add` before `ldadda`. At each
site, `.cpu generic+lse` becomes `.arch_extension lse`. The four
instructions, operands, constraints and clobbers are unchanged. |
| 2.3 Mechanism | This is a build-correctness bug. The old directive
selects a CPU feature set that drops pointer authentication. The
replacement adds LSE to the active set, allowing the assembler to accept
both the driver’s LSE instruction and a subsequent `retaa`. |
| 2.4 Quality and risk | The edit is confined to the `CONFIG_ARM64`
implementations. GNU `as` accepted all four LSE instructions followed by
`retaa` with the new directive. On Armv8-A, the old and new directives
produced identical instruction encodings in the assembly test and
identical `.text` in both driver objects tested. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and first release | `otx2_atomic64_add` acquired the
directive in `caa2da34fd25` and `otx2_lmt_flush` in `3ca6c4c882a7`, both
first present in v5.6. `956fb852181e` moved the latter into the shared
header in v5.11. `4c236d5dc8b8` added the CN10K flush site in v5.12, and
`af3826db74d1` added the fetch-add site in v5.16. All five commits are
ancestors of local `HEAD`. These release tags establish provenance only.
|
| 3.2 `Fixes` target | The committed message has no `Fixes` trailer. The
original email does name `caa2da34fd25` (“octeontx2-pf: Initialize and
config queues”). Its diff adds the exact `.cpu generic+lse` and `ldadd`
pair. It accounts for the earliest atomic-add site. [Original submission
](https://patch.msgid.link/20261005162137.71397-1-
emanuele.rocca@arm.com) |
| 3.3 Related history | `c4246f4cce05` later changed the atomic-add
helper’s pointer typing. Blame still attributes its assembler directive
to the original commit. Recent changes to these headers include queue
and driver fixes. All four old directives survive in local `HEAD`. |
| 3.4 Author | The path-limited author search found only the candidate
in the upstream Marvell networking and SoC paths searched, and no match
in the local Marvell networking, crypto and SoC paths. `MAINTAINERS`
lists Geetha sowjanya among the driver maintainers. Rocca authored the
patch, and Geetha supplied the test endorsement. |
| 3.5 Prerequisites | No prerequisite commit is needed. The local tree
already uses `.arch_extension lse` in [the arm64 LSE
preamble](/home/sasha/linux-cve/arch/arm64/include/asm/lse.h:7). The
candidate alone applied and built. |

### Phase 4 — Mailing list and external research

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID.
`b4 dig -a` found one revision, the October 5, 2026 `[PATCH net]`
submission. The four-message thread contains Geetha’s offer to test on
hardware, her subsequent `Tested-by`, and the patchwork notification.
There was no NAK, requested revision or stable nomination in that
thread. [Original thread](https://lore.kernel.org/netdev/20261005162137.
71397-1-emanuele.rocca@arm.com/T/) |
| 4.2 Recipients and review | `b4 dig -w` confirmed that the five listed
NIC maintainers, crypto maintainer Srujana Challa, networking
maintainers including Jakub Kicinski, and the netdev, linux-crypto,
linux-arm-kernel and linux-kernel lists were included. Geetha’s October
6 reply explicitly supplies `Tested-by: Geetha sowjanya
<gakula@marvell.com>`. [Maintainer’s test reply](https://lore.kernel.org
/netdev/CH0PR18MB4339334C066191D935ABD90DCD952@CH0PR18MB4339.namprd18.pr
od.outlook.com/) |
| 4.3 Bug report | The submission is a first-hand report with the
compiler configuration, rejected instruction and assembly example. The
thread identifies no separate bug tracker, fuzzer report or count of
affected users. [Author’s report](https://patch.msgid.link/2026100516213
7.71397-1-emanuele.rocca@arm.com) |
| 4.4 Series | The revision search and author/subject search found a
standalone patch. There is no companion patch to bring over. |
| 4.5 Stable discussion | Searches of the stable archive by subject and
by `octeontx2 retaa` found no matching discussion. A control query on
the same archive returned the v7.3.6 release messages. The decision
rests on the local build evidence. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Affected definitions | Two inline functions, `otx2_atomic64_add`
and `otx2_atomic64_fetch_add`, and two macros, `otx2_lmt_flush` and
`cn10k_lmt_flush`. |
| 5.2 Direct callers | `otx2_atomic64_add` is used by
`otx2_nix_rq_op_stats`, `otx2_nix_sq_op_stats`, `otx2_sqb_flush`,
`otx2_aura_allocptr`, `otx2_q_intr_handler` and `otx2_qos_sqb_flush`.
`otx2_lmt_flush` is used by `otx2_sqe_flush` and `otx2_cpt_send_cmd`.
`cn10k_lmt_flush` is used by `cn10k_sqe_flush`, `cn10k_cpt_inst_flush`,
`__cn10k_aura_freeptr` and `cn10k_cpt_send_cmd`.
`otx2_atomic64_fetch_add` is used by `otx2_nix_cq_op_status`. |
| 5.3 Callees | The four definitions issue inline assembly directly. The
change affects assembler state while compiling their callers. It adds no
call, allocation, lock or I/O operation. |
| 5.4 Reachability | One verified runtime chain is the registered NAPI
handler → `otx2_rx_napi_handler` → `otx2_nix_cq_op_status` →
`otx2_atomic64_fetch_add`. For this bug, compiling a translation unit
that emits the inline assembly is sufficient. A packet, syscall or
physical device is unnecessary to reproduce the failure. [NAPI
registration](/home/sasha/linux-
cve/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c:2012) ·
[Completion-queue caller](/home/sasha/linux-
cve/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c:404) |
| 5.5 Similar patterns | A search of arm64 and the Marvell networking,
crypto and shared-header paths found the four affected `.cpu
generic+lse` sites. The local arm64 LSE preamble and `entry.S` already
use the proposed directive. |

### Phase 6 — Local-tree applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe --exact-match HEAD` returned `v7.3.6`,
and the Makefile reports `7.3.6`. The old directives are present at
`otx2_common.h:789` and `asm.h:20`, `:33` and `:43`. The unpatched build
reproduced the failure from this source. |
| 6.2 Backport difficulty | `git apply --check --verbose` passed. The
NIC-header hunk matched with a one-line offset. The shared-header hunks
matched directly. No edits to the candidate were needed. |
| 6.3 Equivalent fix | The path-limited history search found no
alternative fix, and the failing baseline build confirms the defect
remains observable in this checkout. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** by the requested classification. The
affected code serves Marvell NIC and CPT crypto drivers on arm64. The
shared header matters because either subsystem can encounter the build
failure. |
| 7.2 Activity | Both driver paths have continuing maintenance. Local
NIC history includes November 2026 fixes, and the crypto path includes
July 2026 changes. Blame separately establishes that the four directives
are longstanding. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected population | Builders compiling the affected Marvell
drivers for arm64 with a compiler target that uses features discarded by
the old directive. The confirmed case is Armv9-A with kernel return-
address authentication enabled. |
| 8.2 Trigger | With `CONFIG_ARM64_PTR_AUTH_KERNEL=y`, the NIC and CPT
drivers enabled as modules, and GCC targeting Armv9-A, both
`otx2_txrx.o` and `cn10k_cpt.o` failed during assembly. The trigger is
deterministic in that configuration. An unprivileged runtime action is
irrelevant. The prevalence of affected build configurations is unknown.
|
| 8.3 Severity | **HIGH for the affected build.** Kbuild cannot produce
the requested objects. The demonstrated impact is a hard build failure.
|
| 8.4 Risk–benefit | **High benefit for affected builders, low
regression risk.** The same two objects built after the patch. For the
Armv8-A control build, their `.text` sections compared identical across
the change. |

### Phase 9 — Stable rules and decision

| Step | Record: |
|---|---|
| 9.1 Evidence balance | In favor are the author’s report, independent
maintainer testing, local reproduction in two consumers, successful
patched builds, and clean application. The limiting factor is the
configuration-specific impact. Local testing covered the two objects and
the focused assembler case. A full kernel link, local hardware
execution, and the prevalence of the affected toolchain configuration
remain unverified. |
| 9.2 Stable criteria | **1. PASS** — correctness verified by assembler
and Kbuild tests, with an independent maintainer test reply. **2. PASS**
— a reported and reproduced user-facing build failure. **3. PASS** — a
hard build error explicitly covered by the local stable rules. **4.
PASS** — four one-line substitutions in two headers. **5. PASS** — no
new feature or API. **6. PASS** — the exact patch applies and the tested
objects build. [Local stable-kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:10) |
| 9.3 Exception | **Build fix.** Both affected drivers were selectable
and enabled in the test configuration. |
| 9.4 Decision | Backport the candidate as written to this v7.3.6
checkout. |

### Verification

- **Phase 1.** Located the candidate by exact subject in path-limited
  upstream history. Read the full commit body and trailers with `git
  log` and `git show`, then compared them with the original email.
- **Phase 2.** Inspected `git show --numstat` and the full diff. With
  GNU AArch64 `as`, assembled the four LSE instructions followed by
  `retaa` under Armv9-A. The old directive failed on `retaa`, and the
  new one succeeded. Under Armv8-A with an ordinary `ret`, `objdump`
  showed identical instruction encodings.
- **Phase 3.** Used line-limited `git blame` on both local headers and
  on the pre-move flush helper. Inspected the introducing and move
  commits. Used `git merge-base --is-ancestor` against `HEAD` and
  adjacent release tags to establish the first releases recorded above.
  Checked file history, function-name history, author history and
  `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c 9142c2f8f84b` and its `-a`, `-w` and `-m`
  modes. Read all four messages in the retrieved mailbox. Direct web and
  feed fetches were unavailable, so I used the public-inbox mailbox
  interface for the author, bug and stable-list searches. The stable-
  list control query succeeded.
- **Phase 5.** Semcode was unavailable. Used `git grep -n -p` and read
  the matching helper bodies, direct callers, NAPI registration, Kbuild
  files and neighboring assembler directives.
- **Phase 6.** Checked the exact tag, `HEAD`, Makefile version, four
  local lines, path-limited related history and clean patch application.
  Confirmed the two reviewed headers had no working-tree changes after
  testing.
- **Phase 7.** Read the NIC and crypto `MAINTAINERS`, Kconfig and
  Makefile entries. Checked path-limited commit histories for both
  driver directories.
- **Phase 8.** Used GCC 16.2.0 and GNU binutils 2.47.50 on an isolated
  copy of v7.3.6, passing `KCFLAGS=-march=armv9-a` to select the target
  the reporter configured as GCC’s default. Both baseline objects failed
  on `retaa`. With only the candidate applied, both produced AArch64 ELF
  objects. Repeated with `-march=armv8-a` and compared `.text` using
  `objcopy` and `cmp`: all 13,784 NIC bytes and 3,160 crypto bytes
  matched. An initial temporary extraction exhausted `/tmp` inodes, and
  the first isolated Kbuild preparation lacked a syscall-table input.
  Both setup issues were corrected before the recorded comparisons.
- **Phase 9.** Checked the six requested criteria against the local
  rules and the completed tests. The full kernel link, local hardware
  execution and deployment prevalence were not used to determine the
  verdict.

**YES**

 drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.h | 2 +-
 include/linux/soc/marvell/octeontx2/asm.h                | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.h b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.h
index 9a80450857f89..0bd13bd03453a 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.h
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.h
@@ -786,7 +786,7 @@ static inline u64 otx2_atomic64_add(u64 incr, void __iomem *addr)
 	u64 __iomem *ptr = addr;
 	u64 result;
 
-	__asm__ volatile(".cpu   generic+lse\n"
+	__asm__ volatile(".arch_extension lse\n"
 			 "ldadd %x[i], %x[r], [%[b]]"
 			 : [r]"=r"(result), "+m"(*ptr)
 			 : [i]"r"(incr), [b]"r"(ptr)
diff --git a/include/linux/soc/marvell/octeontx2/asm.h b/include/linux/soc/marvell/octeontx2/asm.h
index d683251a0b409..8b572d3d741ce 100644
--- a/include/linux/soc/marvell/octeontx2/asm.h
+++ b/include/linux/soc/marvell/octeontx2/asm.h
@@ -17,7 +17,7 @@
 #define otx2_lmt_flush(ioaddr)                          \
 ({                                                      \
 	u64 result = 0;                                 \
-	__asm__ volatile(".cpu  generic+lse\n"          \
+	__asm__ volatile(".arch_extension lse\n"	\
 			 "ldeor xzr, %x[rf], [%[rs]]"   \
 			 : [rf]"=r" (result)            \
 			 : [rs]"r" (ioaddr));           \
@@ -30,7 +30,7 @@
  */
 #define cn10k_lmt_flush(val, addr)			\
 ({							\
-	__asm__ volatile(".cpu  generic+lse\n"		\
+	__asm__ volatile(".arch_extension lse\n"	\
 			 "steorl %x[rf],[%[rs]]"		\
 			 : [rf] "+r"(val)		\
 			 : [rs] "r"(addr));		\
@@ -40,7 +40,7 @@ static inline u64 otx2_atomic64_fetch_add(u64 incr, u64 *ptr)
 {
 	u64 result;
 
-	asm volatile (".cpu  generic+lse\n"
+	asm volatile (".arch_extension lse\n"
 		      "ldadda %x[i], %x[r], [%[b]]"
 		      : [r] "=r" (result), "+m" (*ptr)
 		      : [i] "r" (incr), [b] "r" (ptr)
-- 
2.53.0

