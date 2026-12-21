Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873436;
	b=deMhXIuzVdqObqCE7Ep0nTJTQxB9Xy7y1i5JS5qDuRAB4eIUAAn8JEvCkAjcle8d0Wut
	 p9gWCUqFv+T9rudQWkEeZSK/eJEa/ee/B5cF6c+fny00MxOC+kaHwBMPvPrsp/3+7Zjlg
	 11D1MmCvCi4pJy9B+YIqNlq3WR+Ovm5M/63EEIUuxssxgirn5ZVM5koogvR4GkJvj/Mn9
	 yEBLUg45i7fY2rMxV9S4pn3pFO9VzwkKRyshIZsZxfHGiyFpleR4Vs5zGpNeT6yR7xf20
	 DTQgM1PsS1SFsypKmxwXc5t2WlNIKlJ83n+iAb//FNxupZ4xYwU84bunRE3ffpgGy+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873436;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ouCUliK8+0A4NCo/IoHjZQ9xYjBRjHsPiTTo6RgGAUA=;
	b=Xw1JvYJDfGBOtPu/LaDaqJkZakgjaQLSapUu2b41qAbHftUpaWEhlKf2yUZEgIceAhNh
	 dHS+6EWb9wGIFYotahL/gYrRgBQ0mZVHPvLbNPggG10c3VemHxf5ymmF7cVGoPOgWj+hW
	 1HejuV2O2KL9/9wnDKCunjWG/p3k7q8RqDwd/Crzs2KDYZJ+xIEv3uWtlz4tKGvQc4S8E
	 FxY6SL6CgLXQ4XcCYacuX5JtBBr0czg4xv3ePSOh2NrkSQ+jku8uMkyZFrX0MSnfgmn/H
	 41/IZuiEGRLqBqa3BJkR9jfeq1vIEcA0Hl0ixlCTo2KAcvAZLJ4pQg6ybZ1sagYjcPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SS62rLIz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E97560A261B;
	Mon, 21 Dec 2026 17:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SS62rLIz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 772251F000DA;
	Mon, 21 Dec 2026 17:17:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873436;
	bh=ouCUliK8+0A4NCo/IoHjZQ9xYjBRjHsPiTTo6RgGAUA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SS62rLIzu4sTxU3TuJWrgMtHa75ThdjLbUPr+xsw5oikp7pP/QBvmS9BL48Ad9zht
	 PQpO8x6g5uJ0x7hGnrQUD5oZI8dMlIaNV30LcXJZZTA46tPmbvHof6tPGgqoA/nTHA
	 bO6Yw/bD8+TaXeNzqNs0i0He+0c77hEMzo3dEOdOligEt5xe+ZUVk5jjIhvJfDsJ7c
	 CQ3NczufsE/cSijZUzMDWcJRSBHhM1awoIzxrSfypzP2Gl2TLiN5H59HZLrdd4Hpoa
	 nn86MvDcSB+aTfSaIrDdvDqIjJnZROKY3wx/HpGGk2ag5rWRmk+CM/xPilEHG+GsK7
	 wIOxEj3tZt8nQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Tianyi Chen <hi@tychen.cc>,
	Mike Rapoport <rppt@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] tools: use __pa() in virt_to_phys()
Date: Mon, 21 Dec 2026 11:50:42 -0500
Message-ID: <20261221171316.1184659-127-sashal@kernel.org>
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

From: Tianyi Chen <hi@tychen.cc>

[ Upstream commit a10f3a08d248fcb3006f587faf42437837fd12c6 ]

With 32-bit pointers and a 64-bit phys_addr_t, GCC warns about the
pointer-to-integer cast in virt_to_phys(). It can also sign-extend
pointers whose top bit is set, turning 0x80000000 into 0xffffffff80000000.

Use __pa() to convert through unsigned long before widening the result.
This preserves the unsigned pointer value and matches the other address
conversion helpers.

Reported-by: Mike Rapoport <rppt@kernel.org>
Link: https://lore.kernel.org/r/179007180279.508753.4595268983388589280.b4-review@b4
Assisted-by: LLM
Signed-off-by: Tianyi Chen <hi@tychen.cc>
Link: https://patch.msgid.link/20260923023126.1910311-4-hi@tychen.cc
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `a10f3a08d248` to the checked-out v7.3.6 tree.** I reproduced
both the GCC diagnostic and the incorrect address using this checkout’s
tools header. With 32-bit pointers and a 64-bit `phys_addr_t`,
`virt_to_phys()` returned `0xffffffff80000000` for `0x80000000`. The
one-line patch returned `0x0000000080000000`, passed the same strict
compilation check, and applied cleanly. The verified benefit is to users
building and testing the memblock simulator.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `tools`, action `use`. The subject proposes using the
existing `__pa()` helper in `virt_to_phys()`. |
| 1.2 | `Reported-by: Mike Rapoport <rppt@kernel.org>` · `Assisted-by:
LLM` · `Signed-off-by: Tianyi Chen <hi@tychen.cc>` · `Signed-off-by:
Mike Rapoport (Microsoft) <rppt@kernel.org>`. There are two `Link:`
trailers. No `Fixes:`, `Tested-by:`, `Reviewed-by:`, `Acked-by:`, or
`Cc:` trailer appears. [Linked report](https://lore.kernel.org/r/1790071
80279.508753.4595268983388589280.b4-review@b4) · [Linked submission](htt
ps://patch.msgid.link/20260923023126.1910311-4-hi@tychen.cc) |
| 1.3 | The author describes a GCC warning for a direct pointer-to-
integer cast across widths and an incorrect result when pointer bit 31
is set. The message identifies the affected type widths and gives the
failing value. It specifies no kernel release and reports no crash. |
| 1.4 | This is a correctness fix despite the neutral subject verb. The
original and patched helpers returned different numerical values for the
same input in local testing. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, one hunk, one function, `+1/−1` in `virt_to_phys()`.
[Local tools header](/home/sasha/linux-cve/tools/include/linux/mm.h:31)
|
| 2.2 | The old return expression casts `address` directly to
`phys_addr_t`. The new expression evaluates `__pa(address)`, which casts
to `unsigned long`, then converts that unsigned value to the function’s
return type. This affects the ordinary return path on every call. |
| 2.3 | Integer-conversion bug. On the tested 32-bit ABI, the
intermediate `unsigned long` preserves the 32 pointer bits. Widening
that unsigned value to 64 bits clears the upper half. [Macro
definition](/home/sasha/linux-cve/tools/include/linux/mm.h:19) ·
[Physical address type](/home/sasha/linux-
cve/tools/include/linux/types.h) |
| 2.4 | The fix reuses an existing conversion and changes no signature,
control flow, allocation, or locking. Both equal-width configurations
also passed the local boundary checks before and after the change. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame identifies Wei Yang’s `39f64e402f659` as introducing the
direct cast when defining the missing simulator helper. Ancestry checks
place its first mainline release in v6.12. It is an ancestor of this
checkout. The `__pa()` macro predates it in `2473bc35ba554`. |
| 3.2 | No `Fixes:` target to follow. I inspected the blame-identified
introducing commit instead. It added the helper for the allocation
fallback introduced by `94ff46de4a73`. |
| 3.3 | Subsequent local header changes included a sizes header and
memblock declarations. They left the direct cast intact. The candidate
belongs to a four-patch series. |
| 3.4 | Path-limited author history shows Tianyi Chen contributed
related memblock simulator changes, including low-address allocation
tests and simulated-address handling. The local `MAINTAINERS` entry
names Mike Rapoport as memblock maintainer. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:17030) |
| 3.5 | No prerequisite is needed here. Both the helper and macro exist,
and the entire local header matches the candidate’s parent byte-for-
byte. The two preceding series commits change test source files. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the exact patch ID to **v2 3/4**. It found a
two-patch v1 and a four-patch v2. Rapoport reported GCC warnings with
`BUILD=32` and asked Chen to fix them. Chen confirmed the sign extension
separately. The archived v2 reply identifies the exact committed SHA. I
found no later revision, outstanding objection, or stable nomination in
those threads. [Original review](https://lore.kernel.org/r/179007180279.
508753.4595268983388589280.b4-review@b4) · [Maintainer reply](https://lo
re.kernel.org/r/179023665438.508753.12271049963919722675.b4-ty@b4) |
| 4.2 | `b4 dig -w` lists Tianyi Chen, Mike Rapoport, `linux-
mm@kvack.org`, and `linux-kernel@vger.kernel.org`. Rapoport personally
raised the warning and signed off on the change. |
| 4.3 | One named reporter. Chen’s v2 cover letter reports that GCC
failed a dedicated `0x80000000` boundary check before the change. It
also reports GCC 13.3.0 and Clang 18.1.3 passing the corrected boundary
check and the full series passing seven simulator configurations with
`-Werror`, ASan, and UBSan. The number of affected users is unknown.
[Test
report](https://lore.kernel.org/r/20260923023126.1910311-1-hi@tychen.cc)
|
| 4.4 | Patch 1 fixes synthetic physical region removal, patch 2 fixes
dummy-memory address registration and reporting, and patch 4 initializes
a merge index. The maximum-address free and low-address allocation test
failures belong to the companion patches. This candidate has its own
independently verified failure. [Series cover
letter](https://lore.kernel.org/r/20260923023126.1910311-1-hi@tychen.cc)
|
| 4.5 | Searches scoped to the stable list for the candidate subject,
series subject, and memblock/helper terms found no matching discussion.
A control query returned the v7.3.6 release messages from that list. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | `virt_to_phys()` is the only modified function. |
| 5.2 | The simulator builds the checkout’s `mm/memblock.c`. Its
`memblock_alloc_range_nid()` calls the helper in the late-allocation
fallback, after `slab_is_available()` succeeds and `kzalloc_node()`
returns a pointer. The virtio tools have their own `virt_to_phys` macro.
[Call site](/home/sasha/linux-cve/mm/memblock.c:1572) · [Simulator
build](/home/sasha/linux-cve/tools/testing/memblock/Makefile) |
| 5.3 | The changed helper calls no function and dereferences no
pointer. Its only operation is the address conversion. |
| 5.4 | The userspace runner reaches `memblock_alloc_range_nid()`
through its allocation tests. The simulator’s `slab_state` starts at
`DOWN`, and I found no assignment raising it to `UP`. The stock runner
therefore leaves the conversion branch inactive. GCC still diagnoses the
inline body when compiling the header, and the dedicated userspace
boundary check exercises it directly. [Runner](/home/sasha/linux-
cve/tools/testing/memblock/main.c) · [Slab stub](/home/sasha/linux-
cve/tools/testing/memblock/lib/slab.c:4) |
| 5.5 | Nearby `__pa_symbol()` also uses `unsigned long`. Three direct
casts of `memory_block.base` exist in the local simulator’s
`tests/common.c`. Series patch 2 addresses those separately. [Simulator
casts](/home/sasha/linux-cve/tools/testing/memblock/tests/common.c:70) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6`, at `1a0388846138`. The
direct cast is present at line 33. [Affected line](/home/sasha/linux-
cve/tools/include/linux/mm.h:33) |
| 6.2 | Clean application. `git apply --check` succeeded with the actual
commit diff. The local header and the upstream parent both have blob ID
`84b5954f66c3d5c6d97e8cdf4e1ca4b0083bf6f9`. |
| 6.3 | Local file history and direct inspection found no equivalent
fix. Running the original local header reproduced the defect. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** for this patch’s impact. The changed header
serves userspace tooling. The production kernel’s architecture-specific
address conversions are outside the diff. [Simulator
description](/home/sasha/linux-cve/tools/testing/memblock/README) |
| 7.2 | The subsystem is active. The last 20 path-limited changes
include simulator NUMA test repairs, a `MIGRATE_CMA` stub update, and
memblock fixes. The individual conversion line has remained intact since
its introduction. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected population is configuration-specific: developers and CI
building the memblock simulator with 32-bit pointers and its default
64-bit `phys_addr_t`. The Makefile explicitly supports `BUILD=32`. |
| 8.2 | Compiling the header with those widths triggers the GCC warning
regardless of the input value. The incorrect numerical result requires a
call with bit 31 set. Both can be demonstrated in ordinary userspace
without special privileges or timing. |
| 8.3 | **MEDIUM for tooling.** The diagnostic becomes a build error
under `-Werror=pointer-to-int-cast`, and a direct call demonstrably
produces a wrong address. I found no production-kernel crash,
corruption, or security impact attributable to this header change. |
| 8.4 | **Targeted benefit, very low regression risk.** The patch
removes a verified strict-build failure and gives the correct value for
both tested high-bit inputs. It changes one expression, applies
unchanged, and preserved the tested 32/32 and 64/64 results. |

### Phase 9 — Stable decision

**9.1 Record:** Evidence for backporting includes the maintainer’s
warning report, the author’s boundary test, an independent local
reproduction, an exact preimage match, and a one-line correction. The
limiting factor is the narrow runtime impact of this simulator helper.
The full simulator suite could not be rerun locally because the host
lacks the required 32-bit libc headers.

**9.2 Record:** I applied the requested checklist against the local
stable rules. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The unsigned intermediate
preserves the pointer value. Local before/after tests and the author’s
boundary test agree. |
| Fixes a real bug affecting users | PASS | Maintainer-reported build
warning and independently reproduced wrong result. |
| Important issue | PASS | A supported tools build configuration
encounters a diagnostic that fails strict builds. The severity is medium
and confined to tooling. |
| Small and contained | PASS | One return expression, one header,
`+1/−1`. |
| No new features or APIs | PASS | Existing helper, macro, signature,
and return type. |
| Applies to this tree | PASS | Identical preimage and successful `git
apply --check`. |

**9.3 Record:** The build-fix exception applies. The separately
demonstrated numerical error also gives the patch value beyond warning
suppression.

**9.4 Record:** The verified build and conversion fixes justify
backporting this commit independently to v7.3.6.

### Verification

- **Phase 1.** Located the non-merge commit by an exact, path-limited
  subject search and read its full message and trailers with Git.
- **Phase 2.** Inspected the patch, numstat, parent header,
  `phys_addr_t` typedef, and simulator Makefile. Confirmed one changed
  return expression and the supported width combination.
- **Phase 3.** Ran line-limited blame, inspected the introducing commit
  and companion commits, and checked release ancestry. `39f64e402f659`
  is absent from v6.11 and present in v6.12-rc1 and local `HEAD`.
  Checked path-limited file, function-name, and author history.
- **Phase 4.** Used `b4 dig`, `-a`, `-w`, and `-m`, then retrieved the
  original review with `b4 mbox`. Read the v1 review, author reply, v2
  patches, cover letter, and maintainer reply. Direct web fetches
  failed, but the mbox retrievals succeeded. Repeated the stable-list
  search with b4’s configured archive client and verified the list
  filter with a positive control.
- **Phase 5.** Semcode was unavailable. Searched local sources for
  callers, duplicate definitions, direct pointer casts, and slab-state
  writes. Read the allocation chain, simulator stubs, and the Makefile
  that imports `mm/memblock.c`.
- **Phase 6.** Checked the release tag, Makefile version, `HEAD`, header
  blob IDs, file history, and unmodified working-tree header. Dry-run
  application succeeded.
- **Phase 7.** Read `MAINTAINERS`, the simulator README, and the last 20
  commits touching the simulator or `mm/memblock.c`.
- **Phase 8.** Built and ran freestanding GCC 16.2.0 executables against
  the original and patched headers. Tested `0`, `0x7fffffff`,
  `0x80000000`, and `0xffffffff`. Only the original 32-bit-
  pointer/64-bit-physical-address build failed strict compilation and
  returned incorrect values. Both equal-width controls passed all four
  values before and after the patch.
- **Phase 9.** Read the checked-out stable rules. Attempted the normal
  `BUILD=32` simulator target in an isolated directory. It stopped at
  missing `bits/libc-header-start.h`, so the full-suite results are
  attributed to the author. The independent header tests completed, and
  the temporary verification directory was removed.

**YES**

 tools/include/linux/mm.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/include/linux/mm.h b/tools/include/linux/mm.h
index 84b5954f66c3d..480526de8d65d 100644
--- a/tools/include/linux/mm.h
+++ b/tools/include/linux/mm.h
@@ -30,7 +30,7 @@ static inline void *phys_to_virt(unsigned long address)
 #define virt_to_phys virt_to_phys
 static inline phys_addr_t virt_to_phys(volatile void *address)
 {
-	return (phys_addr_t)address;
+	return __pa(address);
 }
 
 static inline void totalram_pages_inc(void)
-- 
2.53.0

