Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874179;
	b=2uVqq4QQm2xm4gZTQiV1xBw5sZa7l8U/l1hzXf20vFeKfqEs4LBYShVn9FSoWLkoKiRq
	 ixAqLHeP+AI/z04xmCVewbbB+2FpCLLSEFDgUQpb+iDIXiAP4c1n1Y5MLs40QbgWr7Vci
	 ZTB5iTGRBFGdAW+GEeg2POF2LsUmdgyjUfCr9Lt32dqZza/zAdapYwl6UqZ3pJYRZy0wH
	 QPipXR/TIuFi+DNESw8HDRXIzg0suPITMRt1SHFWn7ObMEnHPyiSkMzsHQrglPbZbb51r
	 e+7Gl3iIRReWUfPJIiCvShMMFW0rxgSjoxAwQMLsikOZpFVUY8B/KzugognnmEI8QQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874179;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=1L9tINsRON0mgWksWGfXALYONGTW/thiuK4DMIO6VNw=;
	b=ePfhsXOFDW06bcGksYTtPkAowGuWbCTrk6UKYKHUFXK+y8g3wgzn8VNiBkmsvnBZantr
	 GMQeVtFrRQ61U3lYJDtpKmftzZiJyp9PwLdRRZSXglA1mZxfY8how4mB9q6WVDAcvYinH
	 aLMGpEk5bNXEolK32F2GEwb2eTnEQw7VAkRCbZniBZkbkxAEcrktV8sP54c0lmknflR6D
	 abme6RA1zfqB4LLyLXHqnHEnExvBK7jnSREtWw13zXvVbLSRC6xBoUXx8nDc2Q55rD2bU
	 93VSpNlBWGCtt8bPt8MUWolr9VlpTmhZ2P2SBQ+MuZTenNY8H26ekQ+ewakUYuSwXgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJYrX3f3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE92606DA5A;
	Mon, 21 Dec 2026 17:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJYrX3f3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECCA51F000DA;
	Mon, 21 Dec 2026 17:29:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874179;
	bh=1L9tINsRON0mgWksWGfXALYONGTW/thiuK4DMIO6VNw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EJYrX3f3RedW4aaZMleX3XEqUivDU7JH/5iG0lGAAIHGisGtPo4PyCG64YLH7DEnF
	 lhfcvGYsQSTBchYMBC5cpXnIDgyj/yQqT+6GLO2gtEpYLSEkF9EkasKCmd/DtiTzxa
	 CyKodPfYWHoUk712Tj3gzzaDgMP3mA+PL3vYIVCD3vsR+WZhBBQXOtussG9EkCAlvc
	 gF9zcBwtgsOIwDdJDNuyc2BoARgIRyAs5h6J1Hk6w5EtxpYqK8SZXQiwwqIe/xM3/y
	 jrs7QwY6OuV6SlQTy2868GLcRXidml9TMr7xQpH1FAWWfwU6cOG3jdE6KEilBDaXRp
	 WSuipbaBZqeuw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sasha Levin <sashal@kernel.org>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] dma: swiotlb: Track whether the pool size was explicitly set
Date: Mon, 21 Dec 2026 11:57:17 -0500
Message-ID: <20261221171316.1184659-522-sashal@kernel.org>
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

From: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>

[ Upstream commit af3857eac74e8a957740c083ca7e381e5bf82265 ]

swiotlb_adjust_size() must not override a pool size supplied through the
swiotlb= command-line parameter.

Currently, it determines whether a size was supplied by comparing
default_nslabs with IO_TLB_DEFAULT_SIZE. This fails when the user
explicitly requests the compiled-in default size, allowing the request
to be overwritten by automatic pool sizing.

Record whether swiotlb= supplied a numeric size in swiotlb_cmdline_size_set
and check that flag directly before adjusting the pool size.

Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>
Reviewed-by: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
Link: https://lore.kernel.org/r/20260924060756.1325156-4-aneesh.kumar@kernel.org
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `af3857eac74e8` to the checked-out **Linux v7.3.6** tree. Its
SWIOTLB code can override an explicit boot-time pool size when that size
equals the compiled default. With this checkout’s 64 MiB default, I
reproduced `swiotlb=32768` yielding either 4 MiB or 1 GiB when the
architecture proposed those sizes. The adapted fix preserved 64 MiB in
both cases. It requires a small patch-context adjustment and neither of
the preceding series commits.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **Subsystem:** DMA / SWIOTLB. **Action:** “Track.” The stated
intent is to remember whether the administrator supplied a numeric pool
size. |
| 1.2 | `Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>` and
`Reviewed-by: Robin Murphy <robin.murphy@arm.com>`. `Signed-off-by:
Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>` and `Signed-off-by:
Marek Szyprowski <m.szyprowski@samsung.com>`. The `Link` trailer points
to the [original submission](https://lore.kernel.org/r/20260924060756.13
25156-4-aneesh.kumar@kernel.org). These are all five trailers. |
| 1.3 | The author describes a boot-parameter precedence bug. The code
infers whether a size was supplied from its numeric value. An explicit
request equal to the default therefore permits an architecture override.
The message identifies no affected release, crash trace, or field
incident. |
| 1.4 | This is a correctness fix despite the subject’s use of “Track.”
The body identifies a specific input for which the kernel disregards an
existing administrative setting. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 | One file, `kernel/dma/swiotlb.c`, with **3 insertions and 1
deletion**. The changes are one file-scope declaration and edits to
`setup_io_tlb_npages()` and `swiotlb_adjust_size()`. |
| 2.2 | **Hunk 1** adds a zero-initialized `__initdata` boolean. **Hunk
2** sets it when the parser consumes a numeric first field, immediately
after aligning the requested slab count. **Hunk 3** makes architecture
sizing return early when that flag is set. All three changes concern
initialization. |
| 2.3 | This is a logic error. The old comparison loses the distinction
between an omitted size and any numeric request that aligns to the
compiled default. With this configuration, both `32768` and `32767`
produce 32,768 slabs before architecture sizing. |
| 2.4 | The flag records exactly what the guard needs to know. One
secondary behavior deserves attention: an area-count-only argument can
raise the slab count through rounding. The old guard could then suppress
architecture sizing even though the user supplied no size. The new guard
permits sizing in that case, and the local rounding code still enforces
the area minimum. I tested this separately. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | `git blame` attributes the compiled-default initializer to
`2d29960af0bee` and the current comparison to `dfc06b389a4f5`. The
former removed the earlier unset check. The latter restored precedence
for nondefault sizes but left the equality case. Release-source and
ancestry checks place the regression in the **v5.13 development cycle**.
|
| 3.2 | The candidate has no `Fixes` trailer. I followed the blamed
commits directly. The earlier precedence fix, `dfc06b389a4f5`, was
reported and tested by Tom Lendacky. That evidence applies to the
earlier regression. |
| 3.3 | Recent local file history includes `911655ab1dfb9`, concerning
non-growable pool limits, and `b7d7914a9ae30`, concerning highmem
lookup. Upstream, the candidate follows `5b944c36746be`, an accessor
rename, and `d5093dbca7911`, a rounding consolidation. |
| 3.4 | Aneesh Kumar K.V is a recurring DMA contributor. Local history
includes his changes to SWIOTLB decryption error handling
(`ad8d2326d2640`) and dynamic-pool freeing (`e13d4d9a4915d`). The local
`MAINTAINERS` entry lists Marek Szyprowski as DMA mapping maintainer and
Robin Murphy as reviewer. |
| 3.5 | Neither preceding series commit is an ancestor of local `HEAD`.
The flag needs neither the renamed accessor nor the consolidated
rounding helper. I applied the candidate’s edits to a copy of the local
source and compiled it with the existing rounding implementation. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the committed diff by patch ID to **v6, patch
3/8**. `b4 dig -a` found series revisions v3–v6, and the cover letter
links v1 and v2. This particular fix first appeared in v5. Robin Murphy
requested a clearer flag name and questioned the wrapper. The author
renamed the flag and removed the wrapper in v6. The exact-subject search
found v6 as the latest matching submission. [v6 cover letter](https://lo
re.kernel.org/r/20260924060756.1325156-1-aneesh.kumar@kernel.org) ·
[Robin’s review](https://lore.kernel.org/r/94630348-d295-4424-9f6c-
0dc3b8704077@arm.com) |
| 4.2 | `b4 dig -w` confirmed that the recipients included Marek
Szyprowski, Robin Murphy, Catalin Marinas, the IOMMU list, LKML, and the
affected architecture lists. Catalin and Robin reviewed the change.
[Catalin’s review](https://lore.kernel.org/r/arEoAq9mhsx2mt1P@arm.com) |
| 4.3 | The commit’s link leads to the patch submission. I found no
separate incident report, affected-user count, or hardware test result
for the exact-default case. Its effect is independently reproducible in
the local sizing code. |
| 4.4 | The series also proposed centralizing pool policy and memory-
encryption sizing. The objections I found concerned the restricted-DMA-
pool heuristic in patch 6. The submitted diff and local build establish
that patch 3 works independently. [Series
discussion](https://lore.kernel.org/r/asVs3doaJ4WrT3M2@willie-the-truck)
|
| 4.5 | I found no reviewer request for stable and no objection to
backporting this individual fix. Stable-archive searches for the exact
subject and sizing function returned no matches. This establishes only
what those searches returned. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | The two modified functions are the early `swiotlb=` parser and
the architecture size-adjustment helper. [Local parser and
guard](/home/sasha/linux-cve/kernel/dma/swiotlb.c:252) |
| 5.2 | `early_param()` registers the parser. The local tree has four
architecture call sites for `swiotlb_adjust_size()`: x86
`mem_encrypt_setup_arch()`, arm64 and RISC-V `arch_mm_preinit()`, and
MIPS Octeon `plat_swiotlb_setup()`. |
| 5.3 | The parser uses `simple_strtoul()`, aligns the first field to
`IO_TLB_SEGSIZE`, and can call `swiotlb_adjust_nareas()` for the second
field. The local adjustment helper aligns the proposed size and calls
`round_up_default_nslabs()`. Pool initialization consumes that slab
count and attempts a memblock allocation. [Local
allocator](/home/sasha/linux-cve/kernel/dma/swiotlb.c:471) |
| 5.4 | On x86, `setup_arch()` parses early parameters before calling
`mem_encrypt_setup_arch()`. An encrypted guest can then propose 6% of
RAM, clamped between the compiled default and 1 GiB. On arm64, when RAM
lies within the DMA limit, the architecture can instead reduce the
proposal to approximately 1 MiB per GiB of RAM. These give concrete
paths to both observed outcomes. The administrator controls the input at
boot. [x86 boot order](/home/sasha/linux-
cve/arch/x86/kernel/setup.c:989) · [x86 sizing](/home/sasha/linux-
cve/arch/x86/mm/mem_encrypt.c:103) · [arm64 sizing](/home/sasha/linux-
cve/arch/arm64/mm/init.c:339) |
| 5.5 | A scoped search found one comparison that uses the compiled
default to infer an explicit request. Arm64 and RISC-V both use
`swiotlb_size_or_default()` when formulating their proposal, then pass
it through this common guard. [RISC-V sizing](/home/sasha/linux-
cve/arch/riscv/mm/init.c:167) |

### Phase 6 — Applicability to the local tree

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **`v7.3.6`**, at `1a0388846138`.
The Makefile reports `7.3.6`. The checked-out source contains the faulty
comparison at line 300. [Local guard](/home/sasha/linux-
cve/kernel/dma/swiotlb.c:300) |
| 6.2 | Ordinary `git apply --check` failed at the guard because the
following sizing arithmetic differs. `git apply --check -C1` passed on
the original patch. A reduced-context diff also applied with zero fuzz
to a copy of `HEAD`. Both the original and adapted translation units
compiled with the checkout’s x86 compiler flags. |
| 6.3 | The earlier partial fix is present. The local parser still has
no explicit-size flag, and a before-and-after test reproduced the
override in `HEAD`. This rules out an equivalent local fix for the
tested path. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT.** SWIOTLB supplies DMA bounce buffers. The changed
code determines the size of the initial pool on configurations that use
it. [Local SWIOTLB documentation](/home/sasha/linux-
cve/Documentation/core-api/swiotlb.rst:141) |
| 7.2 | The last 20 local `kernel/dma/` commits show active maintenance,
including pool limits, encryption, and allocation error handling. Blame
and release history independently establish that this specific guard is
longstanding. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The primary affected population is administrators of
`CONFIG_SWIOTLB` systems whose architecture proposes a different size
after parsing an explicit request that aligns to the compiled default.
Both expansion and reduction are possible. |
| 8.2 | The trigger is deterministic at boot. This checkout enables
SWIOTLB with a 64 MiB default and 2 KiB slabs, making `swiotlb=32768`
the exact-default input. The traced entry point is a kernel boot
parameter. I found no unprivileged runtime path to either modified
function. [Parameter documentation](/home/sasha/linux-
cve/Documentation/admin-guide/kernel-parameters.txt:7517) |
| 8.3 | **MEDIUM severity.** The verified failure is loss of control
over a real boot-time memory reservation. In the tested expansion case,
the sizing decision grew by **960 MiB**. In the reduction case, it fell
from 64 MiB to 4 MiB. These are measured sizing decisions. A subsequent
allocation failure, device I/O failure, or crash attributable to this
bug was not established. |
| 8.4 | **Benefit outweighs low risk.** The fix restores an existing
control over a potentially substantial allocation. The new state
occupies one byte of `.init.data`. Tests covered explicit and omitted
sizes, flags, alignment, and area-count rounding. The main qualification
is that the behavioral tests exercised the sizing functions in
isolation. |

### Phase 9 — Stable rules and decision

**9.1 Record:** Evidence for backporting includes the reproduced
override in this tree, the magnitude of the possible sizing error, two
subsystem-relevant reviews, successful object compilation, and the
standalone four-line diff. The qualifications are the narrow trigger, an
area-only behavior change, and the context mismatch. Hardware-boot
behavior and field incidence remain unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | The flag records a directly
observed parser event. Ten before-and-after cases passed, and the
adapted object compiled. |
| Fixes a real user-visible bug | **PASS** | An explicit 64 MiB request
was overridden in the original code and respected after the change. |
| Important issue | **PASS** | The administrator can lose control of
hundreds of MiB of boot-time memory. This meets the local rules’ broader
user-impact criterion at medium severity. |
| Small and contained | **PASS** | One file, three insertions, one
deletion, boot-time code only. |
| No new feature or API | **PASS** | The existing boot parameter, units,
and function interfaces are retained. |
| Applicable to the local tree | **PASS** | Context-adjusted application
and compilation succeeded with the local sizing arithmetic. |

**9.3 Record:** No exception category is needed. This qualifies as a
functional bug fix under the ordinary stable rules. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9)

**9.4 Record:** Backport the explicit-size flag and guard to v7.3.6. The
earlier rename and rounding consolidation can be left out.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, detached `HEAD`, tag, and Makefile
version. The matching project directory had no `memory/` index. A path-
limited, non-merge subject search located `af3857eac74e8` on
`origin/master`. `git show` confirmed the body and all five trailers. |
| 2 | Compared the supplied before/after blob IDs with the candidate’s
Git objects. The blobs matched. The diff and `--numstat` confirmed all
three hunks and the `+3/−1` count. |
| 3 | Blamed the initializer, parser, and guard. Read `e998879d4fb79`,
`2d29960af0bee`, `2cbc2776efe4`, and `dfc06b389a4f5`. Checked release
source and used `git merge-base --is-ancestor` for the historical
commits and series predecessors. Reviewed path-limited file, author, and
function history plus `MAINTAINERS`. |
| 4 | Ran `b4 dig` by commit, then `-a`, `-w`, and `-m`. Read the v5
reviews, v6 submission, cover letter, and series replies. Direct web
access failed and raw HTTP returned 403. The configured b4 client
retrieved the thread. Separate mode invocations and initialized archive
queries recovered from initial b4 invocation errors. Stable-list and
recipient-filtered searches returned archive 404/no-match responses. |
| 5 | With no semcode tool available, searched the local source for
definitions, callers, constants, and duplicate comparisons. Read early-
parameter dispatch, boot ordering, all four architecture callers, the
area-rounding functions, and the memblock allocation path. |
| 6 | Checked ordinary and reduced-context application against the local
source. Compiled original and adapted objects using this checkout’s
saved kernel compiler flags. Initial sandbox startup and one temporary-
file attempt hit `/tmp` inode exhaustion. A preliminary compile with
incomplete flags also failed. Using workspace temporary storage and the
saved build flags completed both object checks. `objdump` confirmed both
functions in `.init.text` and the new one-byte flag in `.init.data`. The
tracked source matched `HEAD` afterward. |
| 7 | Read the local DMA maintainer entry, SWIOTLB Kconfig, parameter
and subsystem documentation, and the 20 most recent path-limited DMA
history entries. |
| 8 | Compiled a host harness from the original and adapted parser,
adjustment, and rounding function bodies, with userspace substitutes for
kernel primitives. All ten paired cases matched expectations: omitted
size, explicit default with smaller and larger proposals, aligned-to-
default input, explicit nondefault, `force`, `noforce`, two area-only
inputs, and explicit size with an area minimum. No full kernel boot or
DMA workload was run. |
| 9 | Compared the findings with the checked-out stable rules and
verified upstream ancestry. The decision rests on the local sizing
failure and the tested adaptation. |

**YES**

 kernel/dma/swiotlb.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index b973f666bb508..9923d0b3ee2bb 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -101,6 +101,7 @@ static struct io_tlb_mem io_tlb_default_mem;
 
 static unsigned long default_nslabs = IO_TLB_DEFAULT_SIZE >> IO_TLB_SHIFT;
 static unsigned long default_nareas;
+static bool swiotlb_cmdline_size_set __initdata;
 
 /**
  * struct io_tlb_area - IO TLB memory area descriptor
@@ -256,6 +257,7 @@ setup_io_tlb_npages(char *str)
 		/* avoid tail segment of size < IO_TLB_SEGSIZE */
 		default_nslabs =
 			ALIGN(simple_strtoul(str, &str, 0), IO_TLB_SEGSIZE);
+		swiotlb_cmdline_size_set = true;
 	}
 	if (*str == ',')
 		++str;
@@ -298,7 +300,7 @@ void __init swiotlb_adjust_size(unsigned long size)
 	 * architectures such as those supporting memory encryption to
 	 * adjust/expand SWIOTLB size for their use.
 	 */
-	if (default_nslabs != IO_TLB_DEFAULT_SIZE >> IO_TLB_SHIFT)
+	if (swiotlb_cmdline_size_set)
 		return;
 
 	size = ALIGN(size, IO_TLB_SIZE);
-- 
2.53.0

