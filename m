Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875428;
	b=x5WDCH576lOFj8usTl3pqBy7QmCK/iNkHb+9XTY0kULDarBw57GKcTP5PQHE2AIO9g96
	 K9UfLjYFFxsGgzB4Yv8hmkjtQBacFdSmFIn3hjwUmPLYvZc2CzeCIqwQzBAKgiCMkB9YR
	 7PtT+yTXkYdc8Av9v9gA2EWceycIGROIR9v2hutQjreBy68wbBGSn83evNhBJdS2HqZla
	 rSjTpge/5xzRKm81mwu4sIbB2LOkhsPASCUN//iNepGFN3HblewhbolYOFnDc+G50vym8
	 JJOiRALJFWNUGrVyvsQV8Fy+JpeDGGVjGuLLIV5zS+J6fSo4n6RbJwu5MfsUff166Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875428;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=PmkaVjdS5ewH3KnkrOmPQZ0p633kNc+VlzU/5+QmNRE=;
	b=ufDLqo+02t0tAMXXSweUI9QzXgRJX/5K2GeCHO37W7YIA9zg6jBrUqjl6UQNaVJqW6ml
	 gz5hzFtYVu+CbrVpNkcnGcTMFGce7FwKQdj/Dy/sAA7wR9NPdXMx2VgHfHrB5CpztszzN
	 JO2lB+DOnkcQZypGBWjW8OLcNaOzFW8VNUQRSBCz20+3LcugGNMIUMiqdkwyWPI+S+NZG
	 wF+mF/+4WC/chaHFonQXF4b/A0Ble8cDuweNlvb+LcKuaOweKcvmM9HQMBREzneK0XJbe
	 jkyb4MmTdTdLNcKYeHO8j+0uVk6GFjJ6c3Sv619YCYhxD25QiVeNOTAm6+4uToB6fGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhO6U6i7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0E560DAA2B;
	Mon, 21 Dec 2026 17:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NhO6U6i7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 247C41F000DA;
	Mon, 21 Dec 2026 17:50:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875428;
	bh=PmkaVjdS5ewH3KnkrOmPQZ0p633kNc+VlzU/5+QmNRE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NhO6U6i7PSOHoo8xxgkM6w3p6OavqtSiRmEyLFT9otmasycTs5xXWNHeZkPeR8Z4V
	 nKBKN+7Z8KoxmD36lWtF7Vl7tfakdIf7Q2ZAawO1xJyQYoTeBthyepuTv8kwQrf+Do
	 sO/+UrBs+vFhRWLjWKwVdcRFhVoOCVP8sbzPeAuUAHN2hga1O+SAdfvPCHXrvXkwKC
	 TkKqlzVZf5qwGwXLOm0AA5nGZNW5L6U1TVvaxqXAEhimPbi337uG2tnMqlpyEMzQiW
	 j7lKMvPRQM24MTbVKQdHFfirjdNOd9qg6SCplOI/rRDo3ogn9XAUMbPUzFSVkmoqjl
	 tlaI7md+0tKmw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Mykyta Yatsenko <yatsenko@meta.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Sasha Levin <sashal@kernel.org>,
	ast@kernel.org,
	daniel@iogearbox.net,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] libbpf: Defer arena map size check to load time
Date: Mon, 21 Dec 2026 12:08:50 -0500
Message-ID: <20261221171316.1184659-1215-sashal@kernel.org>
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

From: Mykyta Yatsenko <yatsenko@meta.com>

[ Upstream commit a4c6292256f1172aaed795af9e0dbd2aab6de6ec ]

init_arena_map_data() used the build-host page size while it opened an
object. This could reject skeleton generation when the build host and
target use different page sizes.

Validate the size during load, before libbpf calculates the arena data
offset. This uses the running kernel page size and rejects an
undersized map before relocation.

This problem manifested when cross compiling BPF selftests for
arm64 (64K page) on x86 (4K page). In this setup skeleton generation
fails.

Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
Reviewed-by: Emil Tsalapatis <emil@etsalapatis.com>
Link: https://lore.kernel.org/bpf/20260908-libbpf_arena_thing-v1-1-0092c0e0d91b@meta.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `a4c6292256f1` to the checked-out Linux 7.3.6 tree.** On a 4
KiB-page x86 host, I reproduced the skeleton-generation failure with
this tree’s `verifier_arena_globals2` selftest compiled for 64 KiB
pages. Its 32-page arena holds 2 MiB on the intended target, but
unpatched libbpf calculated a capacity of 128 KiB and rejected the
object. Patched bpftool generated a working skeleton from the same
object. The 4 KiB control produced byte-identical skeletons before and
after the patch.

## Verification

### Phase 1 — Commit message

- **1.1 Record:** `git log` located
  `a4c6292256f1172aaed795af9e0dbd2aab6de6ec`. The subsystem is `libbpf`,
  the verb is *defer*, and the stated intent is to validate arena
  capacity when preparing to load the object.
- **1.2 Record:** The complete trailers are `Signed-off-by: Mykyta
  Yatsenko <yatsenko@meta.com>`, `Signed-off-by: Andrii Nakryiko
  <andrii@kernel.org>`, `Reviewed-by: Emil Tsalapatis
  <emil@etsalapatis.com>`, and the `Link` below. There are no `Fixes`,
  `Reported-by`, `Tested-by`, `Acked-by`, or `Cc` trailers. [Original su
  bmission](https://lore.kernel.org/bpf/20260908-libbpf_arena_thing-v1-
  1-0092c0e0d91b@meta.com/)
- **1.3 Record:** The author reports that skeleton generation failed
  while cross-compiling BPF selftests on 4 KiB-page x86 for 64 KiB-page
  arm64. Opening the ELF object used the build host’s page size to judge
  a map whose capacity is specified in pages. The message gives no
  affected kernel version or crash trace.
- **1.4 Record:** This is an explicit build fix. The message identifies
  the failing build step, and the before-and-after test reproduced it.

### Phase 2 — Diff analysis

- **2.1 Record:** `git show --numstat` and `git diff-tree` found one
  changed file, `tools/lib/bpf/libbpf.c`, with 13 insertions and 18
  deletions across three functions. The supplied blob IDs match the
  commit.
- **2.2 Record:** `init_arena_map_data()` loses the open-time capacity
  check and still allocates and copies the ELF data.
  `bpf_object__init_user_btf_maps()` drops the two obsolete section
  arguments at its call site. `bpf_object__relocate()` now compares
  page-rounded data size with arena capacity and returns `-E2BIG` if it
  exceeds capacity. Only the subsequent end-of-arena offset calculation
  depends on `FEAT_LDIMM64_FULL_RANGE_OFF`.
- **2.3 Record:** The bug is a validation-timing error. For arenas,
  `bpf_map_mmap_sz()` returns `max_entries × sysconf(_SC_PAGE_SIZE)`. An
  open-only build tool therefore made a target-dependent decision using
  its own kernel. [Arena size calculation](/home/sasha/linux-
  cve/tools/lib/bpf/libbpf.c:1848)
- **2.4 Record:** The new check runs after any CO-RE pass, before the
  offset subtraction, ordinary data relocations, and arena map creation.
  It protects the subtraction and preserves rejection of genuinely
  undersized maps. The compatibility cost is that an open-only caller
  can now copy an object’s arena data before a later prepare/load
  reports the size error. [Relocation ordering](/home/sasha/linux-
  cve/tools/lib/bpf/libbpf.c:7493) · [Prepare
  ordering](/home/sasha/linux-cve/tools/lib/bpf/libbpf.c:9116)

### Phase 3 — Git history

- **3.1 Record:** Bounded `git blame` and `git show` traced the original
  open-time check to `2e7ba4f8fd1f`, *libbpf: Recognize __arena global
  variables*. Ancestry checks placed it after v6.8 and in v6.9-rc1,
  making v6.9 its first mainline release. Blame traced the current
  prepare-time offset calculation to `d7988720ef3e`.
- **3.2 Record:** There is no `Fixes` target to follow. Independently,
  `git merge-base --is-ancestor` confirmed the introducing commit is in
  local `HEAD`.
- **3.3 Record:** Path-limited file history and blame identified
  `0238c45fbbf8` for arena relocations, `c1f61171d44b` for end
  placement, `728ff167910e` for feature gating, and `d7988720ef3e` for
  moving the feature check to preparation. All four are ancestors of
  local `HEAD`. The last change moved the feature probe while leaving
  the size check at open.
- **3.4 Record:** The author-filtered libbpf history shows Mykyta
  Yatsenko previously split object preparation from loading
  (`1315c28ed809`) and exported the prepare function (`2693227c1150`).
  `MAINTAINERS` lists signer Andrii Nakryiko as a libbpf maintainer and
  reviewer Emil Tsalapatis as a BPF reviewer.
  [Maintainers](/home/sasha/linux-cve/MAINTAINERS:5019)
- **3.5 Record:** The function-name history search, ancestry checks, and
  successful patched build identified no missing prerequisite. The
  change works standalone on this checkout.

### Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig -c a4c6292256f1` found the submission after
  its patch-ID queries returned server errors. `-a` found a single
  posted v1. `-m` retrieved five messages. Review identified a redundant
  `obj->arena_data` condition, which Andrii removed when applying the
  patch. Emil reviewed it and disputed a bot’s `SHT_NOBITS` concern. The
  local ELF parser records arena data in the nonempty `SHT_PROGBITS`
  branch. The thread contains no NAK or explicit stable nomination.
  [Review thread](https://lore.kernel.org/bpf/20260908-
  libbpf_arena_thing-v1-1-0092c0e0d91b@meta.com/#r) · [ELF section
  handling](/home/sasha/linux-cve/tools/lib/bpf/libbpf.c:4038)
- **4.2 Record:** `b4 dig -w` confirmed recipients included the BPF
  list, both listed libbpf maintainers, Alexei Starovoitov, Daniel
  Borkmann, and Kumar Kartikeya Dwivedi. Emil supplied the review;
  Andrii confirmed the edit. The linked CI failure was an automated
  review job whose failing step checked for a review file. [CI
  run](https://github.com/kernel-patches/bpf/actions/runs/34258328082)
- **4.3 Record:** The linked submission contains the author’s firsthand
  build-failure report. The number of other affected users is
  unverified.
- **4.4 Record:** The submission was one unnumbered patch. Neither the
  retrieved thread nor the revision listing identified a companion
  patch.
- **4.5 Record:** Direct stable-lore searches returned HTTP 403. A
  stable-list mirror returned zero matches for the subject and for the
  combination of arena, skeleton generation, and page size. Wider
  stable-list discussion remains unverified and carries no weight in the
  verdict. [Stable-list mirror search](https://www.mail-archive.com/sear
  ch?l=stable%40vger.kernel.org&q=%22Defer+arena+map+size+check%22)

### Phase 5 — Code semantics

- **5.1 Record:** No semcode tool was available. I used the diff, `git
  grep`, and function bodies to inspect `init_arena_map_data()`,
  `bpf_object__init_user_btf_maps()`, and `bpf_object__relocate()`.
- **5.2 Record:** On open, `bpf_object__init_maps()` calls
  `bpf_object__init_user_btf_maps()`, which calls
  `init_arena_map_data()` for an arena with ELF data. On prepare/load,
  `bpf_object_prepare()` calls `bpf_object__relocate()`. These are
  userspace libbpf paths. [Open path](/home/sasha/linux-
  cve/tools/lib/bpf/libbpf.c:3136) · [Prepare path](/home/sasha/linux-
  cve/tools/lib/bpf/libbpf.c:9116)
- **5.3 Record:** The relevant operations are `malloc()` and `memcpy()`
  at open, followed during preparation by page-size lookup,
  `bpf_map_mmap_sz()`, validation, and the feature-gated offset
  calculation. Data relocation consumes that offset. Map creation
  subsequently uses it when copying globals into the mapping. [Data
  relocation](/home/sasha/linux-cve/tools/lib/bpf/libbpf.c:6503) ·
  [Arena initialization](/home/sasha/linux-
  cve/tools/lib/bpf/libbpf.c:5730)
- **5.4 Record:** The selftest Makefile invokes `bpftool gen skeleton`.
  Its `do_skeleton()` calls `bpf_object__open_mem()`, reaching the
  faulty check during a normal unprivileged build. I verified this path
  under UID 1000 with no effective capabilities. [Selftest build
  rule](/home/sasha/linux-cve/tools/testing/selftests/bpf/Makefile:640)
  · [bpftool open call](/home/sasha/linux-
  cve/tools/bpf/bpftool/gen.c:1309)
- **5.5 Record:** A nearby-code search found one arena-capacity
  diagnostic. Array maps have a separate sizing helper. The local light-
  skeleton change `2f81905d912b` addresses the mapping size emitted into
  generated loaders and leaves this arena open-time check in place.

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`; the Makefile
  confirmed 7.3.6 at `1a0388846138`. The checked-out file contains both
  the host-size rejection and the later offset calculation. [Open-time
  rejection](/home/sasha/linux-cve/tools/lib/bpf/libbpf.c:3030)
- **6.2 Record:** `git apply --check --verbose` accepted all three
  upstream hunks with line offsets only. I applied the exact patch to a
  temporary copy of `HEAD` and rebuilt libbpf and bootstrap bpftool
  successfully. The checkout’s `libbpf.c` remained identical to `HEAD`.
- **6.3 Record:** Path-limited history and direct inspection found no
  equivalent local fix. The unpatched binary’s failure on the same
  object independently confirmed that the bug remains present.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT** for BPF tooling. The changed file
  belongs to the maintained userspace libbpf library used by bpftool.
  The patch changes one library source file and no kernel execution
  path.
- **7.2 Record:** The last 20 commits under `tools/lib/bpf/` show active
  maintenance, including fixes for CO-RE relocation, BTF bounds
  checking, and skeleton loading.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users include cross-builders generating
  ordinary skeletons for objects with arena globals. The local
  `verifier_arena_globals2` test declares a 32-page arena and fills it
  with a 32-page global. Its test runner includes the generated
  skeleton. [Selftest declaration](/home/sasha/linux-
  cve/tools/testing/selftests/bpf/progs/verifier_arena_globals2.c:12) ·
  [Test runner](/home/sasha/linux-
  cve/tools/testing/selftests/bpf/prog_tests/verifier.c:13)
- **8.2 Record:** I compiled that selftest with the arm64 target define
  and 4 KiB and 64 KiB page constants. An initial attempt with host BTF
  failed on an architecture-specific `thread_info` field. For the
  successful comparison I used an arm64 BTF header and changed only its
  page-size constant for the 64 KiB case. `readelf` confirmed arena
  sections of 131,072 and 2,097,152 bytes. Both objects passed the
  selftest rule’s three link passes. [Arm64 header used for compilation]
  (https://github.com/libbpf/vmlinux.h/blob/main/include/aarch64/vmlinux
  _6.19.h)
- **8.3 Record:** **MEDIUM severity, deterministic build failure.** On
  the 64 KiB object, unpatched bpftool reported 131,072 bytes of
  capacity for 2,097,152 bytes of globals and emitted an empty skeleton
  file. Patched bpftool emitted the header, and a program compiled
  against it successfully opened and destroyed the skeleton. On the 4
  KiB control, `cmp` confirmed byte-identical headers.
- **8.4 Record:** **High benefit for the affected build, low backport
  risk.** I also exercised the patched load path using `gen skeleton -L`
  on the 4 KiB host. It reached the new map-specific diagnostic and
  rejected the 2 MiB object at load. This confirms the ordinary skeleton
  build succeeds while the capacity check still operates when loading is
  requested.

### Phase 9 — Synthesis and stable rules

- **9.1 Record:** The decisive evidence is the reproduced failure,
  successful patched build, byte-identical control, preserved load-time
  rejection, and clean application. The trade-off is later error
  reporting for callers that open a genuinely undersized object.
  **Unverified:** actual program loading on a 64 KiB arm64 kernel, a
  full selftest-suite run, and wider stable-list discussion. The verdict
  rests on the verified build failure and its correction.
- **9.2 Record:** I checked the six requested criteria against the local
  rules, which explicitly include build errors. [Stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:8)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Same-object before/after test,
  matching-page control, and load-path rejection |
  | Fixes a real user-visible bug | PASS | Reproduced the reported
  skeleton-generation failure |
  | Important issue | PASS | Blocks building an existing BPF selftest
  for the intended target |
  | Small and contained | PASS | One file, three functions, +13/−18 |
  | No new feature or API | PASS | Moves an existing internal check;
  public interfaces are unchanged |
  | Applies to this tree | PASS | All hunks applied and the patched
  tools built successfully |

- **9.3 Record:** The applicable stable category is a **build fix**.
- **9.4 Record:** The exact candidate corrects a demonstrated build
  failure on Linux 7.3.6 with no prerequisite or backport adjustment.

**YES**

 tools/lib/bpf/libbpf.c | 31 +++++++++++++------------------
 1 file changed, 13 insertions(+), 18 deletions(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 81d4e0e4c265a..db9f790333cc7 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -3031,20 +3031,8 @@ static int bpf_object__init_user_btf_map(struct bpf_object *obj,
 }
 
 static int init_arena_map_data(struct bpf_object *obj, struct bpf_map *map,
-			       const char *sec_name, int sec_idx,
 			       void *data, size_t data_sz)
 {
-	const long page_sz = sysconf(_SC_PAGE_SIZE);
-	const size_t data_alloc_sz = roundup(data_sz, page_sz);
-	size_t mmap_sz;
-
-	mmap_sz = bpf_map_mmap_sz(map);
-	if (data_alloc_sz > mmap_sz) {
-		pr_warn("elf: sec '%s': declared ARENA map size (%zu) is too small to hold global __arena variables of size %zu\n",
-			sec_name, mmap_sz, data_sz);
-		return -E2BIG;
-	}
-
 	obj->arena_data = malloc(data_sz);
 	if (!obj->arena_data)
 		return -ENOMEM;
@@ -3120,8 +3108,7 @@ static int bpf_object__init_user_btf_maps(struct bpf_object *obj, bool strict,
 		obj->arena_map_idx = i;
 
 		if (obj->efile.arena_data) {
-			err = init_arena_map_data(obj, map, ARENA_SEC, obj->efile.arena_data_shndx,
-						  obj->efile.arena_data->d_buf,
+			err = init_arena_map_data(obj, map, obj->efile.arena_data->d_buf,
 						  obj->efile.arena_data->d_size);
 			if (err)
 				return err;
@@ -7509,12 +7496,20 @@ static int bpf_object__relocate(struct bpf_object *obj, const char *targ_btf_pat
 		bpf_object__sort_relos(obj);
 	}
 
-	/* place globals at the end of the arena (if supported) */
-	if (obj->arena_map_idx >= 0 && kernel_supports(obj, FEAT_LDIMM64_FULL_RANGE_OFF)) {
+	if (obj->arena_map_idx >= 0) {
 		struct bpf_map *arena_map = &obj->maps[obj->arena_map_idx];
+		size_t data_sz = roundup(obj->arena_data_sz, sysconf(_SC_PAGE_SIZE));
+		size_t mmap_sz = bpf_map_mmap_sz(arena_map);
+
+		if (data_sz > mmap_sz) {
+			pr_warn("map '%s': declared ARENA map size (%zu) is too small to hold global __arena variables of size %zu\n",
+				arena_map->name, mmap_sz, obj->arena_data_sz);
+			return -E2BIG;
+		}
 
-		obj->arena_data_off = bpf_map_mmap_sz(arena_map) -
-				      roundup(obj->arena_data_sz, sysconf(_SC_PAGE_SIZE));
+		/* place globals at the end of the arena (if supported) */
+		if (kernel_supports(obj, FEAT_LDIMM64_FULL_RANGE_OFF))
+			obj->arena_data_off = mmap_sz - data_sz;
 	}
 
 	/* Before relocating calls pre-process relocations and mark
-- 
2.53.0

