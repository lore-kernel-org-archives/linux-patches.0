Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873200;
	b=SM00/JqlnuxUbpQyzze/XDf7giU3HQTvocrroUrbZOnk3hSWjEX9OpDUdjxE6DdfFiqy
	 7qHtRjNibGpDW17mpwH2KebiKfj4LXehngbuim0qUZEjSCYJx4IUO5+HpgmkEHTataFA/
	 5hSDKjnayfuVcVGoYnMBYd9vKHYCyqf3KlK240oDQ33yTIhVrnxgX7GqIgkdcUi2ogkmc
	 q46JcB846tLF1HzoGlQN+VMxXbZcARlfOEgiuRyXNwnKyvjCxZpPa2g7nws9OsSz382/4
	 g8hg2aDnp3+NQwBTRe2YEuo/EoDoeig52tbPT4BXoWr//yQnpEHrESVz0ew87Mu3/tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873200;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=XzF8Z8wgI1Xhrkfyt76xSRZsz0BVhne838ZF4x3cLuI=;
	b=SSHM1CYBTo1x7riw3zq7HZ72Qn1JXo0hZ0eERrOn7E91ZlxqNvq7JkDH/993NQC+H7NI
	 g5mMRUP/i91jnqAblRDBccz+ytYpDNYDRwPrgsyCNGeDi4yAKhiTtJ9i6w9BHIWyDlElP
	 sqyITJr065mdWG98Svhw+SafFxbE1Py8BflNGn5qXHD7bHy3kGAwxNF1KVywpsHDkekY/
	 wMjjfc5WkILU7KzPnZjEV+FZyrXJ+gvL2N5xJExmI+9wDZHcYWzvdYHiANYL1pfjd4lNH
	 cYsNIwoxnPM9Z9SVO0B8o9Neu8wtjvAQljoGtapzvb/i/tC1kNYqjO5LY20kjfHLVFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FAq8rCJg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D885A606A334;
	Mon, 21 Dec 2026 17:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FAq8rCJg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8F6A1F000D9;
	Mon, 21 Dec 2026 17:13:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873200;
	bh=XzF8Z8wgI1Xhrkfyt76xSRZsz0BVhne838ZF4x3cLuI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FAq8rCJg4AUMjdBABpJFUPFGSNGOMsWNBiV/CZX6e+ciZX/1nUCMQ1RcyTXQEWwnJ
	 dp+3HIxW1vBfkvRfzzXxcvVQ+x+6owzieKaInOxQvyj6uFbtxnF+z0Jueoc+Ck3tgL
	 o+WjxE25OrFiDP/Fr4g0etJ2OPi4d/Sz50kHNp6JHHqVZvFugivza+CJcLISqKiBHo
	 Dvrms+i+ziFH5eQM9zGuYcYecKSwoPar1I2IYhJn5W4Pj2LYt08i1LhAidVFI2w/fG
	 Mde5QKysYp2iUy3F5NbdZRLIw4k5ZqhQ3qMD+Lap1nKSHfc3EqtORUPSa2CGkfqYEg
	 hqqj5X+SUY6Yw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Punit Salian <psalian@google.com>,
	Pankaj Gupta <pankaj.gupta@amd.com>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	miklos@szeredi.hu,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] fuse: mark DAX VMA page protections as decrypted
Date: Mon, 21 Dec 2026 11:48:37 -0500
Message-ID: <20261221171316.1184659-2-sashal@kernel.org>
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

From: Punit Salian <psalian@google.com>

[ Upstream commit c1f6e67c4fe74af5e89282222c5b95dc322a7d58 ]

In confidential computing guest environments (such as AMD SEV-SNP or
Intel TDX), direct memory access (DAX) mappings between the guest kernel
and host-backed FUSE/virtiofs shared memory regions must be accessed
using shared (decrypted) page protections.

Modify fuse_dax_mmap() to apply pgprot_decrypted() to vma->vm_page_prot
when establishing FUSE DAX memory mappings. This ensures guest page
table entries for shared DAX buffers are explicitly marked as decrypted,
preventing memory encryption faults when accessing host-shared DAX memory.

Signed-off-by: Punit Salian <psalian@google.com>
Acked-by: Pankaj Gupta <pankaj.gupta@amd.com>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The local tree is Linux 7.3.6. `fuse_dax_mmap()` is present and still
installs user PTEs with the default page protection, so confidential-
computing guests fault when they touch a virtiofs DAX mapping. The one-
line fix belongs in this tree.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [fuse] [mark] one-line change so FUSE DAX VMAs use
decrypted page protections.

**Step 1.2.** Record: Signed-off-by: Punit Salian <psalian@google.com>;
Acked-by: Pankaj Gupta <pankaj.gupta@amd.com>; Signed-off-by: Miklos
Szeredi <mszeredi@redhat.com>. No Fixes:, Reported-by:, Tested-by:, Cc:
stable, or Link: tags. Sasha Levin’s sign-off is pipeline metadata and
is ignored. The AMD confidential-computing reviewer ack and the FUSE
maintainer’s sign-off are the notable tags.

**Step 1.3.** Record: In SEV-SNP and TDX guests, virtiofs/FUSE DAX maps
host-shared memory. Guest PTEs for that memory must be shared
(decrypted). `fuse_dax_mmap()` never calls `pgprot_decrypted()`, so
those PTEs stay private and the access raises a memory-encryption fault
(RMP fault on SNP). No kernel version range is named. Root cause is the
missing protection bit on the user mapping, not the kernel mapping of
the DAX window.

**Step 1.4.** Record: This is an explicit bug fix, not a cleanup
disguised as one. The subject verb is “mark”, and the body names the
fault it prevents.

## Phase 2: Diff analysis

**Step 2.1.** Record: `fs/fuse/dax.c`, +1 line, only `fuse_dax_mmap()`.
Single-file surgical fix.

**Step 2.2.** Record: Before, mmap of a FUSE DAX file sets
`fuse_dax_vm_ops` and `VM_MIXEDMAP | VM_HUGEPAGE` and returns. After, it
also does `vma->vm_page_prot = pgprot_decrypted(vma->vm_page_prot)`.
This is the mmap setup path, which later faults use.

**Step 2.3.** Record: Hardware/platform correctness fix for confidential
computing. User PTEs for host-shared DAX memory were installed with the
default (encrypted/private) protection. The fault path consumes
`vma->vm_page_prot`:

- `vmf_insert_page_mkwrite()` copies `vmf->vma->vm_page_prot`
  (`mm/memory.c`).
- `vmf_insert_folio_pmd()` passes `vma->vm_page_prot` into
  `insert_pmd()` (`mm/huge_memory.c`).
- `dax_fault_iter()` in `fs/dax.c` calls both for FUSE DAX faults.

On x86, `pgprot_decrypted()` is `cc_mkdec()`. With `CC_VENDOR_NONE` it
returns the value unchanged (`arch/x86/coco/core.c`). The generic
fallback in `include/linux/pgtable.h` is the identity. On arm64,
`PROT_NS_SHARED` is 0 unless `is_realm_world()`. Outside a confidential
guest the line is a no-op.

`_PAGE_CC` is part of `_PAGE_CHG_MASK`
(`arch/x86/include/asm/pgtable_types.h`), and x86 `pgprot_modify()`
keeps those bits. `vma_set_page_prot()`, which mmap runs after
`f_op->mmap`, therefore does not wipe the decrypted bit.

**Step 2.4.** Record: Obviously correct and minimal. `fs/fuse/fuse_i.h`
already includes `linux/mm.h`, so `pgprot_decrypted()` is in scope.
Regression risk for non-CC kernels is none. One residual edge:
`set_pte_range()` also uses `vma->vm_page_prot` for MAP_PRIVATE copy-on-
write anonymous pages (`mm/memory.c`). A private write fault in a CC
guest could then mark a private anonymous page shared. MAP_SHARED of the
host window is the virtiofs DAX path this fixes, and mainline took the
same one-liner. That edge is not a reason to keep the shared mapping
broken.

## Phase 3: Git history

**Step 3.1.** Record: `git blame -L 825,831 fs/fuse/dax.c` shows
`fuse_dax_mmap()` from Stefan Hajnoczi, `2a9a609a0c4a3b` (2020-08-19).
`vm_flags_set()` came later in `1c71222e5f239` (2023-01-26). The missing
decrypted protection has been there since FUSE DAX mmap existed.

**Step 3.2.** Record: No Fixes: tag. Not applicable. The related kernel-
side fix is already here: `867400af90f1` (“mm/memremap.c: map FS_DAX
device memory as decrypted”, 2022-11-08). `git merge-base --is-ancestor`
confirms it is in HEAD. `memremap_pages()` sets `pgprot_decrypted()` for
`MEMORY_DEVICE_FS_DAX`. virtiofs uses that type in
`virtio_fs_setup_dax()`, so the kernel mapping of the DAX window is
already decrypted. Only the user VMA was missed. Pankaj Gupta cited that
commit in review as the virtio-pmem precedent.

**Step 3.3.** Record: Recent `fs/fuse/dax.c` history (`2fe3d401066ae`,
`a9489fbda747c`, `21aa65bf82a78`, `7851bf649d423`, and others) does not
touch `vm_page_prot` and does not add `pgprot_decrypted`. `git log -S
pgprot_decrypted -- fs/fuse/dax.c` is empty. Standalone; not part of a
series.

**Step 3.4.** Record: No commits by Punit Salian under `fs/fuse/` in
this tree. Miklos Szeredi is the FUSE maintainer and has recent fixes in
`fs/fuse/`. He applied this patch on the list.

**Step 3.5.** Record: No prerequisite commit. `pgprot_decrypted()`,
`fuse_dax_mmap()`, and the DAX insert helpers that read `vm_page_prot`
are all in this tree. The patch applies on its own.

The hash `ccacfe56d7ec` that a web search attached to this subject is an
unrelated 2022 scheduler merge by Ingo Molnar (`git show` confirms). It
is an ancestor of HEAD and is not this change.

## Phase 4: Mailing list

**Step 4.1.** Record: The commit is not in this checkout, so `b4 dig -c`
cannot match it. `b4 mbox` on
`20260825175433.2588528-1-psalian@google.com` saved the thread (13
messages).

- v1: 27 Jul 2026, `20260727210718.125872-1-psalian@google.com`
- v2: 25 Aug 2026, same diff plus the Acked-by. Applied version is v2.
  No v3.
- Miklos (18 Aug) asked for review from someone who knows confidential
  computing and added Tom Lendacky.
- Tom redirected to Pankaj Gupta.
- Pankaj acked on 18 Aug: VMA-level `pgprot_decrypted()` is the right
  place because, unlike virtio-pmem, virtiofs DAX has no single kernel
  mapping site beyond what `memremap` already does. He noted the host is
  untrusted and that this matches existing virtiofs sharing practice
  until encrypted access exists.
- Miklos applied v2 on 26 Aug 2026: “Applied, thanks.”
- No NAK. No Cc: stable suggestion in the thread.
- Author reported testing on live SEV-SNP and TDX with a custom VMM plus
  virtiofsd, and named cloud-hypervisor and crosvm as other VMMs that
  expose the DAX window. Posted guest log: “virtiofs virtio0: DAX
  enabled” and “zero RMP faults”. Pankaj could not test the DAX window
  on upstream QEMU (DAX window not upstream there; `vhost-user-fs-pci`
  rejects `ACCESS_PLATFORM` under SNP). He did not give Tested-by.

**Step 4.2.** Record: Recipients included Miklos Szeredi (maintainer,
applied it), Pankaj Gupta (AMD, Acked-by), Tom Lendacky and Michael Roth
(AMD SEV), Stefan Hajnoczi and Vivek Goyal (virtiofs), plus linux-
fsdevel, linux-coco, and x86.

**Step 4.3.** Record: No bugzilla or syzbot report. The report is the
author’s hardware failure mode: RMP/encryption faults on shared DAX
access. Severity is “mmap of virtiofs DAX does not work in a
confidential guest.”

**Step 4.4.** Record: Single patch. v1 and v2 are the same code change.
No companion patch is required.

**Step 4.5.** Record:
`https://lore.kernel.org/stable/?q=fuse+DAX+decrypted` returned HTTP
403. No stable-list discussion was retrieved. Absence of a stable tag is
expected for this review and is not evidence against the fix.

## Phase 5: Call chain

**Step 5.1.** Record: Only `fuse_dax_mmap()` is modified.

**Step 5.2.** Record: Sole caller is `fuse_file_mmap()`
(`fs/fuse/file.c`), when `FUSE_IS_DAX(inode)`. That is `.mmap` of
`fuse_file_operations`, reached from the `mmap()` syscall. Faults then
run `fuse_dax_fault`, `fuse_dax_huge_fault`, `fuse_dax_page_mkwrite`,
and `fuse_dax_pfn_mkwrite`, all through `__fuse_dax_fault()` into
`dax_iomap_fault()`.

**Step 5.3.** Record: The new callee is `pgprot_decrypted()`. Existing
callees are `file_accessed()` and `vm_flags_set()`. Later faults call
`vmf_insert_page_mkwrite()` and `vmf_insert_folio_pmd()`, both of which
use `vma->vm_page_prot`.

**Step 5.4.** Record: Userspace `mmap()` of a file on a virtiofs mount
with DAX (`CONFIG_FUSE_DAX`, default y, depends on `VIRTIO_FS` and
`FS_DAX`). Any task that can open the file can trigger it. The window
itself is set up in `virtio_fs_setup_dax()` via `devm_memremap_pages()`
with `MEMORY_DEVICE_FS_DAX`.

**Step 5.5.** Record: The same `vma->vm_page_prot =
pgprot_decrypted(...)` pattern is already used for shared/device
mappings (vfio, several DRM drivers, fbdev). No other FUSE or `fs/` DAX
mmap sets it. `drivers/dax/device.c` also inserts with `vm_page_prot`
and does not call `pgprot_decrypted()`; that is a different device, not
this bug.

## Phase 6: This tree

**Step 6.1.** Record: `git describe HEAD` is `v7.3.6` (`VERSION = 7`,
`PATCHLEVEL = 3`, `SUBLEVEL = 6`). `fuse_dax_mmap()` at
`fs/fuse/dax.c:825` matches the pre-patch body exactly and does not call
`pgprot_decrypted()`. The bug is in this tree. It dates from the 2020
introduction of FUSE DAX mmap, which is long before 7.3.

**Step 6.2.** Record: Clean apply. Context lines (`file_accessed`,
`vm_ops`, `vm_flags_set`, `return 0`) match. Only the line number
differs from the submitted patch (825 here, 826 in the mail). No
conflicting local change.

**Step 6.3.** Record: No other fix for this bug in `fs/fuse/dax.c` or
`fs/fuse/virtio_fs.c`. The kernel mapping half (`867400af90f1`) is
already present and is why the user mapping is the remaining hole.

## Phase 7: Subsystem

**Step 7.1.** Record: Filesystem, virtiofs DAX. Criticality IMPORTANT
for guests that mount virtiofs with DAX, PERIPHERAL for everyone else.
Confidential guests are the ones that actually fault.

**Step 7.2.** Record: `fs/fuse/` is actively maintained (recent
maintainer fixes in `file.c` and friends). `fs/fuse/dax.c` still
changes, but `fuse_dax_mmap()` itself has been stable since the
`vm_flags_set()` conversion.

## Phase 8: Impact and risk

**Step 8.1.** Record: Config- and platform-specific. Needs
`CONFIG_FUSE_DAX` (default y when virtiofs and FS_DAX are on), a
virtiofs DAX window, and a confidential guest (SEV-SNP, TDX, or an arm64
realm). Ordinary hosts never observe a behavior change.

**Step 8.2.** Record: Trigger is mmap plus access of a DAX file. That is
the normal way to use virtiofs DAX (“mapping host page cache directly in
guest address space”, `fs/fuse/Kconfig`). An unprivileged user who can
open the file can trigger it. It is not a race.

**Step 8.3.** Record: Failure mode is a guest memory-encryption fault
(SNP RMP violation or the TDX equivalent) on the user access. The
process cannot use the mapping; the author’s hardware run treated RMP
faults as the bug. Severity HIGH for those guests. Not a universal
kernel panic.

**Step 8.4.** Record: Benefit is high for CC guests using virtiofs DAX,
and zero for everyone else. Risk is very low: one line, existing helper,
no-op when memory encryption is off, encryption bit preserved across
`mprotect`/`vma_set_page_prot`. Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1.** For: real encryption faults on a userspace-reachable path;
kernel side of the same window is already decrypted in this tree; one
line; no-op off CC; maintainer applied it; AMD CC reviewer acked the
approach; author tested SNP and TDX hardware; patch context matches
7.3.6.

Against: narrow configuration; upstream QEMU does not expose the
virtiofs DAX window, so Pankaj never added Tested-by; MAP_PRIVATE COW in
a CC guest would inherit the decrypted protection. No unresolved
dependency. Stable-list archive could not be fetched (HTTP 403).

**Step 9.2.** Stable rules:

1. Obviously correct and tested? PASS. The insert path uses
   `vm_page_prot`, the helper is the standard one, and the author tested
   SNP and TDX. Independent Tested-by is missing because upstream QEMU
   cannot drive the DAX window.
2. Fixes a real bug that affects users? PASS. mmap of host-shared
   virtiofs DAX faults in confidential guests.
3. Important? PASS. Memory-encryption faults make the mapping unusable.
   Not a general crash, but the same class of fault stable already
   addressed for the kernel mapping in `867400af90f1`.
4. Small and contained? PASS. One line, one function.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. Function body matches; helpers and
   `pgprot_decrypted()` exist.

**Step 9.3.** Record: Not a device ID, quirk table, DT, build, or
documentation exception. It is a straight correctness fix and qualifies
under the normal rules.

**Step 9.4.** Backport it to 7.3.6. The buggy mmap path is in this tree,
the fix does not depend on later work, and it does not change behavior
except in confidential guests that map virtiofs DAX memory.

Verification:
- [Phase 1] Parsed subject and tags from the supplied message: no
  Fixes/Reported-by/Cc stable; Acked-by Pankaj Gupta; Signed-off-by
  Miklos Szeredi.
- [Phase 2] Diff is one added line in `fuse_dax_mmap()`. Local function
  at `fs/fuse/dax.c:825-831` matches the pre-patch text.
- [Phase 2] `vmf_insert_page_mkwrite()` uses `vmf->vma->vm_page_prot`
  (`mm/memory.c:3005`). `vmf_insert_folio_pmd()` passes
  `vma->vm_page_prot` (`mm/huge_memory.c:1747`). `dax_fault_iter()`
  calls both (`fs/dax.c:1894-1896`).
- [Phase 2] `cc_mkdec()` returns `val` when `cc_vendor` is neither AMD
  nor Intel (`arch/x86/coco/core.c:153-166`). Generic `pgprot_decrypted`
  is the identity (`include/linux/pgtable.h:1810-1811`). arm64
  `PROT_NS_SHARED` is 0 unless `is_realm_world()`
  (`arch/arm64/include/asm/pgtable-prot.h:76`).
- [Phase 2] `_PAGE_CC` is in `_COMMON_PAGE_CHG_MASK`
  (`arch/x86/include/asm/pgtable_types.h:151-155`); x86
  `pgprot_modify()` preserves `_PAGE_CHG_MASK` bits
  (`arch/x86/include/asm/pgtable.h:855-859`).
- [Phase 2] `set_pte_range()` builds the PTE with `vma->vm_page_prot`
  (`mm/memory.c:5750`), including the MAP_PRIVATE COW path. Residual
  edge, same as the mainline patch.
- [Phase 3] `git blame -L 825,831 fs/fuse/dax.c`: body from
  `2a9a609a0c4a3b` (2020-08-19). `git log -S pgprot_decrypted --
  fs/fuse/dax.c` is empty.
- [Phase 3] `867400af90f1` is an ancestor of HEAD.
  `mm/memremap.c:311-312` decrypts `MEMORY_DEVICE_FS_DAX`.
  `virtio_fs_setup_dax()` uses that type
  (`fs/fuse/virtio_fs.c:1140-1153`).
- [Phase 3] `git show ccacfe56d7ec` is Ingo Molnar’s 2022 scheduler
  merge, not this patch. `git log --author="Punit Salian" -- fs/fuse` is
  empty.
- [Phase 4] `b4 mbox 20260825175433.2588528-1-psalian@google.com`: 13
  messages. v2 diff identical to v1 plus Acked-by. Miklos applied it 26
  Aug 2026. Pankaj acked the VMA approach and did not Tested-by. Author
  described SNP/TDX testing and zero RMP faults. No NAK.
- [Phase 4] lore.kernel.org stable search returned HTTP 403. UNVERIFIED:
  whether stable@ discussed this patch.
- [Phase 5] Caller is `fuse_file_mmap()` (`fs/fuse/file.c:2422-2424`),
  `.mmap` of `fuse_file_operations` (`file.c:3108`).
- [Phase 6] `git describe HEAD` = `v7.3.6`. Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` = 7.3.6. Buggy function present; patch
  context matches.
- [Phase 7] `CONFIG_FUSE_DAX` default y, depends on `VIRTIO_FS`,
  `FS_DAX`, and `DAX` (`fs/fuse/Kconfig:43-55`).
- [Phase 8] Failure mode taken from the commit message and the author’s
  SNP dmesg in the thread: encryption/RMP faults on shared DAX access.
  Non-CC behavior verified from `cc_mkdec` / `PROT_NS_SHARED`, not
  assumed.

**YES**

 fs/fuse/dax.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/fuse/dax.c b/fs/fuse/dax.c
index b7912362b4355..8e8812048254e 100644
--- a/fs/fuse/dax.c
+++ b/fs/fuse/dax.c
@@ -840,6 +840,7 @@ int fuse_dax_mmap(struct file *file, struct vm_area_struct *vma)
 	file_accessed(file);
 	vma->vm_ops = &fuse_dax_vm_ops;
 	vm_flags_set(vma, VM_MIXEDMAP | VM_HUGEPAGE);
+	vma->vm_page_prot = pgprot_decrypted(vma->vm_page_prot);
 	return 0;
 }
 
-- 
2.53.0

