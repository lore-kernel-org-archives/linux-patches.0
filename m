Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875308;
	b=RooncCjLhpQFIkAAbPXTHxV2bjNBXX9JCDiXvIGFLFzNZDpV8LSZZ5ROyNAP0TeCOIUI
	 AUSpFRAZ/0bruzf9a4jTFKltsT82RlefrpSZmj2xFSVy1NMZT48wDZt3X82mlmy0c75rB
	 jrGciSHZg75FfNfkjyE30bgxc4E7EgIxPfrjQcAb9tWFRzIGgz7bb5IV2s7Aurcfeo+3S
	 roh1D+ohg9HuwxMwv8+3NWG2uZtUxQRvS9tvEf+TNEZOO71hQhdUuzA+gnwgAqdynaxWi
	 E4BbKUBoyQ9W2GfrF/IAS+qdEFVMBHFkOt779OdmCC0jP4avnMdmbXhjrWxmpP8UtHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875308;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=qBc4Kj//RN8mXKdXGAW1qB31ZqCHWNgB1MGPXT2j8MY=;
	b=iLukSCdoq1knPVeOdGDcqPmFL5nfvh1XeCg0zhVZW1vD3vv/1M/PAJQu8+/5G8uiW4Q1
	 hGVExaKjymyr0uQxKoud10qDY3/f662KgpYleicwFvKmsnHda01ur9Zc9vhu2Cwy2DmP8
	 JJJ03z1Pe5NuMRUSKGbuF/WqmQfUS1Rg1oO2tJ3okdpU5VWCOcT0Yi8H6X9v15D3j71ml
	 yJMQEp48qZj2itOyWvaY6daMC6FuAP5rHcWgY7LGp7CP9Nn1qChOnCKueA8f/JlGyF82m
	 U9Bz8GTzobHLW4jDQVO3z195K2vHWacZL0ZzPXz497bHVYeLavQMNonGIBScXqXsutw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fErE0FAL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D1F60D51F1;
	Mon, 21 Dec 2026 17:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fErE0FAL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70BEC1F000DA;
	Mon, 21 Dec 2026 17:48:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875307;
	bh=qBc4Kj//RN8mXKdXGAW1qB31ZqCHWNgB1MGPXT2j8MY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fErE0FALJ1eDwvQ8zdW19i6Vgw6HWq2O6X7GSpNum0GfnkqfdUTRNZwX2t68aM30X
	 aP+EsC2WpW6b4J/ZiAlU9dwx+k17G7Gc/XQcw6aJAodwSGeNmzVmFNfx7s97Qi1fZY
	 vRIYTPkrCKA+YSpKVcN3vZQo6cMGQoWNgkdbKB3dSCcqhqy+Bcll/+E7uhjTjFLAvN
	 8n4rVqgYymwlOiBolZlgnSO/06V6kJH8K9O9Pr5k89fwHks2uMQl1fnEW7qekmShvu
	 z5+nF1EeuysNdt28rt0xcq91bWs2CmFdCDd9GqJUOPYy0rPDKiQNylk2/33i4eqhZo
	 2PvMk0gzvb4UA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>,
	christopher.lee@cspi.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] myri10ge: fix arm64 build error
Date: Mon, 21 Dec 2026 12:07:43 -0500
Message-ID: <20261221171316.1184659-1148-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Linus Torvalds <torvalds@linux-foundation.org>

[ Upstream commit 36727e33dc6a7655d52370afb22696a0b418d70c ]

On arm64, I see this

    In function ‘__const_memcpy_toio_aligned64’,
        inlined from ‘__iowrite64_copy’ at ./arch/arm64/include/asm/io.h:260:3,
        inlined from ‘myri10ge_dummy_rdma’ at drivers/net/ethernet/myricom/myri10ge/myri10ge.c:535:2:
    ./arch/arm64/include/asm/io.h:217:17: error: ‘*(const u64 *)(&buf[6])’ is used uninitialized [-Werror=uninitialized]
      217 |                 asm volatile("str %x0, [%8, #8 * 0]\n"
          |                 ^~~
    drivers/net/ethernet/myricom/myri10ge/myri10ge.c: In function ‘myri10ge_dummy_rdma’:
    drivers/net/ethernet/myricom/myri10ge/myri10ge.c:511:16: note: ‘*(const u64 *)(&buf[6])’ was declared here
      511 |         __be32 buf[16] __attribute__ ((__aligned__(8)));
          |                ^~~

and the fix would appear to just be to use an initializer here and
move the code that initializes the first six fields up into it.

This doesn't seem to be arm64-specific, it's just triggered on my arm64
build by random compiler and/or header differences.

[ This driver is orphaned, and I'm spending the day going through random
  details I want fixed before a 7.4 release. This seems to have been
  around for a while, and I just haven't done my arm64 builds as
  religiously as I should have.

  "Bad Linus! Where's my rolled-up newspaper?" ]

Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The arm64 build break is real on this 7.3.6 tree, and the change fixes
it without altering the six command words the firmware already used.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [net/myri10ge] [fix] arm64 `-Werror=uninitialized` build failure
in `myri10ge_dummy_rdma`.

**Step 1.2**
Record: No Fixes:, Reported-by:, Tested-by:, Reviewed-by:, Acked-by:,
Link:, or Cc: stable tag. Author Signed-off-by: Linus Torvalds. Upstream
commit recorded in the message is `36727e33dc6a`. Sasha Levin's Signed-
off-by is pipeline metadata and is ignored.

**Step 1.3**
Record: GCC reports `*(const u64 *)(&buf[6])` used uninitialized inside
`__const_memcpy_toio_aligned64`, inlined from `__iowrite64_copy` at
`arch/arm64/include/asm/io.h:260`, inlined from `myri10ge_dummy_rdma`.
The author says the buffer should be initialized at declaration, and
that the warning showed up on arm64 because of compiler and header
differences. The driver is orphaned. No stack trace beyond the compiler
diagnostic. No version range is named.

**Step 1.4**
Record: This is an explicit build fix, not a disguised cleanup. The
initializer also stops the 64-byte MMIO copy from reading the
uninitialized tail of `buf`.

## Phase 2: Diff analysis

**Step 2.1**
Record: One file, `drivers/net/ethernet/myricom/myri10ge/myri10ge.c`,
about +10/−13. Only `myri10ge_dummy_rdma` changes. Single-function
surgical fix.

**Step 2.2**
Record: Before, `buf[16]` was uninitialized and only `buf[0]`..`buf[5]`
were assigned, then `myri10ge_pio_copy()` copied all 64 bytes. After,
`dma_low`/`dma_high` are initialized first and those same six words are
designated initializers. C zero-fills `buf[6]`..`buf[15]`. The copy, the
wait loop, and the error message are unchanged. This is the normal
command-submit path, not an error path.

**Step 2.3**
Record: Initialization / build-correctness fix. `myri10ge_pio_copy()` is
`__iowrite64_copy(to, from, size/8)`. `sizeof(buf)` is 64, so the count
is the constant 8. On arm64 that inlines `__const_memcpy_toio_aligned64`
case 8, which reads eight `u64`s. `buf[0]`..`buf[5]` are three `u64`s;
the next `u64` starts at `&buf[6]` and was never written. The six
command fields keep the same values.

**Step 2.4**
Record: Obviously correct. `__aligned(8)` is
`__attribute__((__aligned__(8)))`. No new API, no locking, no extra
control flow. Regression risk is low: the defined words are unchanged,
and the tail was previously stack contents. With
`CONFIG_INIT_STACK_ALL_ZERO` the tail was often already zero; the
warning still fired.

## Phase 3: Git history

**Step 3.1**
Record: On `v7.3.6`, `git blame` shows `myri10ge_dummy_rdma` from
`0da34b6dfe55` (Brice Goglin, 2006-05-23) and the aligned `buf[16]` from
`f8fd57c11159` (2008-05-13, "myri10ge: properly align scratch buffers").
Both are ancestors of `v7.3.6`. The warning itself comes from arm64's
inlined `__iowrite64_copy`, added in `ead79118dae6f` (Jason Gunthorpe,
2024-04-22, "arm64/io: Provide a WC friendly __iowriteXX_copy()"), also
an ancestor of `v7.3.6`.

**Step 3.2**
Record: No Fixes: tag. Not applicable. The alignment commit Mark
Nicholson later cited, `f8fd57c11159`, is in this tree. It did not
introduce the missing stores; it only forced 8-byte alignment, which is
what lets the arm64 `u64` copy inline.

**Step 3.3**
Record: Recent history on this file includes `fd24173439c03` ("myri10ge:
avoid uninitialized variable use", Arnd Bergmann, 2026-02-05), which is
already in `v7.3.6` and fixes a different uninitialized `struct
myri10ge_cmd` in `myri10ge_send_cmd`. No prerequisite refactor is
required. This commit is standalone, not "patch X/Y".

**Step 3.4**
Record: Author is Linus Torvalds. MAINTAINERS lists MYRI10GE as Orphan
(`netdev@vger.kernel.org`). `git log -S "= {}"` on this file shows
Arnd's earlier `= {}` form never landed. The uninitialized declaration
is still in `v7.3.6`.

**Step 3.5**
Record: The fix uses only symbols already in this file
(`MYRI10GE_LOWPART_TO_U32`, `htonl`, `MYRI10GE_NO_CONFIRM_DATA`,
`__aligned`). `git diff v7.3.6 53e9912c9476d --
drivers/net/ethernet/myricom/myri10ge/myri10ge.c` is exactly this hunk.
It applies to `v7.3.6` as written.

## Phase 4: Mailing list and external research

**Step 4.1**
Record: `b4 dig -c 53e9912c9476d` failed: lore returned a server error
for patch-id, author, and subject searches. WebFetch of lore.kernel.org
returned 403. Upstream commit `36727e33dc6a` matches this diff (GitHub,
2026-12-07). No series revisions were available from lore. No NAK was
found in the sources that could be fetched.

**Step 4.2**
Record: `b4 dig -w` did not run to completion because the lookup failed.
The commit has only Linus's Signed-off-by. Two earlier netdev
submissions describe the same diagnostic: Arnd Bergmann, 2026-02-04,
"[PATCH 1/2] myri10ge: avoid passing uninitialized data to inline asm"
(`= {}` on `dummy_rdma` only), and Mark Nicholson, 2026-11-09, "[PATCH]
myri10ge: correct uninitialized variable use" (`= { 0 }` on both
`dummy_rdma` and `myri10ge_load_firmware`). Neither form is in `v7.3.6`.

**Step 4.3**
Record: No syzbot or bugzilla report. The bug report is the compiler
diagnostic, reproduced independently by Arnd (gcc-16.0.1), Mark
Nicholson (GCC 16.2.1, aarch64), and Linus. Reproduced here as well
(Verification).

**Step 4.4**
Record: Linus's commit is a single patch. Arnd's mail was 1/2, but that
series is not what landed; `v7.3.6` still has the uninitialized `buf`.
Mark's patch also zeroed `myri10ge_load_firmware`. A real arm64
`-Werror` build of the pre-fix `v7.3.6` file emits only the
`myri10ge_dummy_rdma` error, so the sibling does not need to be part of
this fix for the build to succeed.

**Step 4.5**
Record: No stable-list discussion could be retrieved. lore searches
failed. Absence of a stable tag is expected for this review and is not
evidence against the fix.

## Phase 5: Code semantic analysis

**Step 5.1**
Record: Function modified: `myri10ge_dummy_rdma`.

**Step 5.2**
Record: Callers in this tree, all in the same file:
- `myri10ge_load_firmware` (lines 749 and 793), itself called from
  reset, `myri10ge_probe_slices`, and `myri10ge_probe`
- `myri10ge_suspend` (3306) and `myri10ge_resume` (3331), wired through
  `myri10ge_pm_ops`
- `myri10ge_probe` error path (3935)
- `myri10ge_remove` (3981)

The build failure does not need any of these to run. Compiling the file
is enough. At runtime the path is PCI probe, suspend/resume, and remove.

**Step 5.3**
Record: Callees that matter: `MYRI10GE_LOWPART_TO_U32` /
`HIGHPART_TO_U32`, `htonl`, `myri10ge_pio_copy` → `__iowrite64_copy` →
`__const_memcpy_toio_aligned64`, then `msleep` and `dev_err`.

**Step 5.4**
Record: Reachable from driver probe and power management when
`CONFIG_MYRI10GE` is enabled (`depends on PCI && INET`, not
`CONFIG_BROKEN`). The failing path is the compile of that object on
arm64. Unprivileged users cannot hit it unless the driver is loaded and
the device is present; the stable issue is the build error.

**Step 5.5**
Record: `myri10ge_load_firmware` has the same `buf[16]` and also copies
`sizeof(buf)`, but it initializes `buf[0]`..`buf[6]`. A kernel build of
the pre-fix file with this tree's flags produced one error, only in
`myri10ge_dummy_rdma`. The post-fix object build was clean. A reduced
standalone repro warned for both functions; that does not match the real
kernel compile, so it is not used as evidence that the fix is
incomplete.

## Phase 6: This tree

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6-9106-gd1461b6bd0c5b`. Makefile is
`VERSION=7`, `PATCHLEVEL=3`, `SUBLEVEL=6`. `v7.3.6:myri10ge.c` still has
the uninitialized `buf[16]` and the six later stores.
`arch/arm64/include/asm/io.h` in `v7.3.6` already has
`__const_memcpy_toio_aligned64` and the `__iowrite64_copy` inline at the
lines in the diagnostic. The bug is in this tree. The fix commit is not
an ancestor of `v7.3.6`.

**Step 6.2**
Record: Clean apply. The only difference between `v7.3.6` and the fix,
for this file, is this hunk. `__aligned` exists in
`include/linux/compiler_attributes.h`.

**Step 6.3**
Record: No earlier initializer fix is in `v7.3.6`. `fd24173439c03` is a
different uninitialized-variable fix and is already in the tag.

## Phase 7: Subsystem context

**Step 7.1**
Record: Ethernet driver, orphaned Myricom Myri-10G. Peripheral hardware,
but the failure is a build error of an in-tree driver that is not marked
broken.

**Step 7.2**
Record: The driver is old and quiet. The arm64 header that makes the old
code fail the build has been in the tree since 2024 and is part of
7.3.6. The same class of uninitialized-use fix (`fd24173439c03`) is
already in this release.

## Phase 8: Impact and risk

**Step 8.1**
Record: Anyone building `CONFIG_MYRI10GE` for arm64 with warnings-as-
errors. `CONFIG_WERROR` defaults to `COMPILE_TEST` (`init/Kconfig`) and
adds `-Werror` via `scripts/Makefile.warn`. The driver is optional (`PCI
&& INET`). Not a universal runtime bug.

**Step 8.2**
Record: Trigger is compilation, not a race and not a specific NIC.
Reproduced with GCC 16.2.0, `ARCH=arm64`, this tree's `defconfig` flags
including `-O2 -Wall -Werror -ftrivial-auto-var-init=zero`
(`CONFIG_INIT_STACK_ALL_ZERO=y`). Pre-fix `v7.3.6` source fails. Current
fixed source produces `myri10ge.o` with exit status 0.

**Step 8.3**
Record: Failure mode is a hard build error (`-Werror=uninitialized`),
which `Documentation/process/stable-kernel-rules.rst` lists alongside
oops, hang, corruption, and security issues. Severity for the build is
high for that config. Runtime severity is lower: the undefined bytes are
command padding copied to NIC SRAM. Default arm64 defconfig already
zero-inits stack locals, and the warning still fires.

**Step 8.4**
Record: Benefit is high for arm64 builds that enable this driver or
`COMPILE_TEST`/`WERROR`. Risk is very low: one function, same six
command words, tail explicitly zero, no API change. The fixed object
actually compiles here.

## Phase 9: Synthesis

**Step 9.1**
For: exact diagnostic reproduced on `v7.3.6` sources against this tree's
arm64 `io.h`; fix makes that object build; small and obvious; same bug
reported by Arnd, Mark Nicholson, and Linus; stable rules explicitly
accept build errors for drivers that are not `CONFIG_BROKEN`; the
triggering arm64 inline has been in this tree since v7.3's history, not
added after the branch point.

Against: orphaned, uncommon NIC; `CONFIG_WERROR` is not on for every
config, so some builds only warn; no Cc: stable tag (expected, not used
as a negative). The sibling buffer in `myri10ge_load_firmware` does not
fail this compiler.

Unresolved: lore thread for Linus's direct commit could not be read
(`b4` server error, lore 403). No evidence of a NAK in the openwall
copies of the earlier patches.

**Step 9.2**
1. Obviously correct and tested? PASS. Field values are unchanged; pre-
   fix fails and post-fix builds with this tree's arm64 flags.
2. Fixes a real bug that affects users? PASS. arm64 build error,
   reproduced.
3. Important issue? PASS. Stable rules call out a build error. Not a
   crash.
4. Small and contained? PASS. One function, well under 100 lines.
5. No new features or APIs? PASS.
6. Can apply to the local tree? PASS. The hunk is the entire `v7.3.6`
   delta for this file.

**Step 9.3**
Record: Build fix. Not a device ID, quirk, DT, or documentation patch.

**Step 9.4**
This 7.3.6 tree contains both the uninitialized `myri10ge_dummy_rdma`
buffer and the arm64 `__iowrite64_copy` inline that turns it into
`-Werror=uninitialized`. The patch is the upstream fix, applies cleanly,
and is sufficient for the object to build.

## Verification

- [Phase 1] Commit `53e9912c9476d` body matches the supplied message.
  Tags: Linus Signed-off-by only, plus the upstream marker
  `36727e33dc6a`. No Fixes/Reported-by/Cc stable.
- [Phase 2] Diff is only `myri10ge_dummy_rdma`. `myri10ge_pio_copy` is
  `#define myri10ge_pio_copy(to,from,size)
  __iowrite64_copy(to,from,size/8)` at line 355. `buf[16]` is 64 bytes,
  so the copy count is 8.
- [Phase 2] `__const_memcpy_toio_aligned64` case 8 reads
  `from[0]`..`from[7]` (`arch/arm64/include/asm/io.h` lines 216–228).
  `__aligned` is defined in `include/linux/compiler_attributes.h`.
- [Phase 3] `git blame v7.3.6 -- myri10ge.c` for the function:
  `0da34b6dfe55` (2006) and `f8fd57c11159` (2008). `git merge-base --is-
  ancestor f8fd57c11159d v7.3.6` exit 0. `ead79118dae6f` and
  `5c40e428aea644` are ancestors of `v7.3.6`.
- [Phase 3] `fd24173439c03` is an ancestor of `v7.3.6` and fixes
  `cmd.data0`/`data1`/`data2`, not this buffer. `git log -S "= {}"` on
  this file is empty.
- [Phase 3] `git diff v7.3.6 53e9912c9476d --
  drivers/net/ethernet/myricom/myri10ge/myri10ge.c` is only this change.
  `git merge-base --is-ancestor 53e9912c9476d v7.3.6` exit 1.
- [Phase 4] `b4 dig -c 53e9912c9476d` failed with lore server errors.
  WebFetch of the Nicholson lore URL returned 403.
- [Phase 4] Web search found upstream `36727e33dc6a` and the same diff.
  WebFetch of openwall got Arnd's 2026-02-04 patch and Nicholson's
  2026-11-09 patch; both cite this same diagnostic. Neither patch is in
  `v7.3.6`.
- [Phase 5] Call sites confirmed by search: `myri10ge_load_firmware`,
  suspend, resume, probe error path, remove. `MYRI10GE` in
  `drivers/net/ethernet/myricom/Kconfig` depends on `PCI && INET`.
  MAINTAINERS status is Orphan.
- [Phase 6] `git describe HEAD` → `v7.3.6-9106-gd1461b6bd0c5b`. Makefile
  `7.3.6`. `v7.3.6` `io.h` contains `__const_memcpy_toio_aligned64` at
  the lines in the error.
- [Phase 6] `CONFIG_WERROR` defaults to `COMPILE_TEST` (`init/Kconfig`).
  `scripts/Makefile.warn` adds `-Werror` when `CONFIG_WERROR` is set.
  `scripts/Makefile.warn` also always adds `-Wall` and, for GCC, `-Wno-
  maybe-uninitialized`. This diagnostic is `-Wuninitialized`, not maybe-
  uninitialized.
- [Phase 8] arm64 defconfig build in `/tmp/myribuild` with
  `CONFIG_WERROR=y` and `CONFIG_INIT_STACK_ALL_ZERO=y` (`-ftrivial-auto-
  var-init=zero`). Fixed `myri10ge.o` built, exit 0.
- [Phase 8] Same command line on `git show v7.3.6:.../myri10ge.c`, plus
  `-I` for `myri10ge_mcp.h`: one error, text matches Linus's message
  exactly (`&buf[6]`, line 511, inlined from line 535). Exit 1.
- UNVERIFIED: Full lore review thread for Linus's commit (direct commit;
  lore blocked). No evidence found that the tail bytes are interpreted
  by firmware; zeroing them matches what Arnd and Nicholson proposed and
  what stack auto-init already did on arm64 defconfig.

**YES**

 .../net/ethernet/myricom/myri10ge/myri10ge.c  | 23 ++++++++-----------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/drivers/net/ethernet/myricom/myri10ge/myri10ge.c b/drivers/net/ethernet/myricom/myri10ge/myri10ge.c
index e5e51d021b2c0..932821db24648 100644
--- a/drivers/net/ethernet/myricom/myri10ge/myri10ge.c
+++ b/drivers/net/ethernet/myricom/myri10ge/myri10ge.c
@@ -504,12 +504,19 @@ static int myri10ge_read_mac_addr(struct myri10ge_priv *mgp)
  * Enable or disable periodic RDMAs from the host to make certain
  * chipsets resend dropped PCIe messages
  */
-
 static void myri10ge_dummy_rdma(struct myri10ge_priv *mgp, int enable)
 {
 	char __iomem *submit;
-	__be32 buf[16] __attribute__ ((__aligned__(8)));
-	u32 dma_low, dma_high;
+	u32 dma_low = MYRI10GE_LOWPART_TO_U32(mgp->cmd_bus);
+	u32 dma_high = MYRI10GE_HIGHPART_TO_U32(mgp->cmd_bus);
+	__be32 buf[16] __aligned(8) = {
+		[0] = htonl(dma_high),			/* confirm addr MSW */
+		[1] = htonl(dma_low),			/* confirm addr LSW */
+		[2] = MYRI10GE_NO_CONFIRM_DATA,		/* confirm data */
+		[3] = htonl(dma_high),			/* dummy addr MSW */
+		[4] = htonl(dma_low),			/* dummy addr LSW */
+		[5] = htonl(enable),			/* enable? */
+	};
 	int i;
 
 	/* clear confirmation addr */
@@ -520,16 +527,6 @@ static void myri10ge_dummy_rdma(struct myri10ge_priv *mgp, int enable)
 	 * response in the confirmation address.  The firmware should
 	 * write a -1 there to indicate it is alive and well
 	 */
-	dma_low = MYRI10GE_LOWPART_TO_U32(mgp->cmd_bus);
-	dma_high = MYRI10GE_HIGHPART_TO_U32(mgp->cmd_bus);
-
-	buf[0] = htonl(dma_high);	/* confirm addr MSW */
-	buf[1] = htonl(dma_low);	/* confirm addr LSW */
-	buf[2] = MYRI10GE_NO_CONFIRM_DATA;	/* confirm data */
-	buf[3] = htonl(dma_high);	/* dummy addr MSW */
-	buf[4] = htonl(dma_low);	/* dummy addr LSW */
-	buf[5] = htonl(enable);	/* enable? */
-
 	submit = mgp->sram + MXGEFW_BOOT_DUMMY_RDMA;
 
 	myri10ge_pio_copy(submit, &buf, sizeof(buf));
-- 
2.53.0

