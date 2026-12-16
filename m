Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399511;
	b=a7BSpNTrhmazjD1nVccEJzNKnP6XtOI6sEf6JDA+YdgF6ih2NNdEEG6N/N+HVa9MOrMP
	 ScXZ0jgKbdFXVHVvrDAaiIH2q5/DTwW+aJJSfNBOHEdR0h1bc5rx6UAAXURjJR3yojSFY
	 F+CfMDb0voJRPeOYguBgNYmUiy/7XWg2Lu8UYV8cOA6h692edOWfuDBi3Rb2nQf+8HQ0O
	 8TnRPYmS6plFDnl8VhI2cvszl6mP29DY2ssZRah+M6N2siA6Qnoqi2DczvpSyFoyUCOhp
	 5UGaiFyTZlVykkAYlhFD7U2uRFAwqLfJAcgEO9VBsCIHZyD2LjpR90m2em1fhkNYzYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399511;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=099UKYVoem+pDPxB9IsZDoTyrC4bPDO28yiC5xdcb+0=;
	b=qRDBrQnNdutZBeDOAXM0LNN3K2DJP6HwxcJ+crr044JUTO9WBuxeGj5dgHkL+u2LWw6G
	 pFj1Qz5GhjsFA93jltgs7lyA8IyhqJnmDOyPYofBa5mUiOTcERsw3wowm2+Texh78/3JQ
	 4WN4WKd98ug2+HlHpY8C7NKyp2Z/QC76Lt6EJqsrpjEq+LsF7x6/RCZIFQQTExJmxbEJx
	 IiIQAbCmWCLJSl8u80O7AaPhK2OJ5V0DgVNPoNixUCUkSsTgNmkycBKy0XwEAD7n39FsX
	 keWF/2RT+LJleh+bUI9i3XVlmW+2yDHvRjYoccd5Heai+Wy2z+N2KJBz4Hjzbm7d1ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oabG10uE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4279F606A31D;
	Wed, 16 Dec 2026 05:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oabG10uE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4FAB1F00936;
	Wed, 16 Dec 2026 05:38:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399510;
	bh=099UKYVoem+pDPxB9IsZDoTyrC4bPDO28yiC5xdcb+0=;
	h=From:To:Cc:Subject:Date;
	b=oabG10uEM+5mRLIINQlP4lPerQxNfucId2t7ghZm6KnRWzGzM1Ky1OefjdP3I1Hnk
	 OXt7gvN2yHpz+A+8vQc9aJglt1DCpyG9nmJSLSjt6H56a4B/DDFjNuMHMLD94uPzb/
	 AZJztapqq/cAOtO/albBX6++drGO0wrDIJPrJ0ObyL7cxRLx0y2d0SxkkcgEJZiQLt
	 njOHqLArxouT3gzG6RINnYR/sxQC0OCnnDin7HW5weiUHXPMfRTXB228coFMTwq/QB
	 mkz71RTYnLcu14iNdp1GqG+9CCrCnflbiRBtiCYPWO7Pqrhga+mK1Ap/qkbntJQw5R
	 wYgtVASuMTmRA==
From: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
To: linux-coco@lists.linux.dev
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	x86@kernel.org,
	dri-devel@lists.freedesktop.org,
	iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-mm@kvack.org,
	kvmarm@lists.linux.dev,
	patches@lists.linux.dev
Subject: [PATCH v12 00/37] coco: guest: Add a shared-granule allocator for host-shared memory
Date: Wed, 16 Dec 2026 11:07:30 +0530
Message-ID: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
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
Content-Transfer-Encoding: 8bit


Confidential-computing guests need shared-memory allocations that respect
the host's sharing granule because the host also maps and accesses these
buffers. When the host uses larger pages than the guest, sharing a guest
page can leave private memory within the same host page. For example,
only 4K of a 64K host page may have been made shared.

If that buffer is exposed through guest_memfd or dma-buf and mmapped into
host userspace, the mapping covers the whole host page. The kernel cannot
guarantee that applications will restrict their accesses to the shared 4K
region; they can also access the parts that remain private.

On Arm, Granule Protection Checks (GPC) reject such accesses to PFNs in
Realm physical address space. Relying on that protection alone is unsafe:
userspace can pass an address from the private part of the mapping back
to the kernel. If the kernel accesses it through the linear map, the
resulting GPC fault can crash the kernel.

A shared range must therefore start at a sharing-granule boundary and
cover whole granules. The sharing granule defaults to the guest's
PAGE_SIZE and can be overridden by the architecture to satisfy the host's
alignment requirements. The arm64 CCA changes to discover the host's IPA
state change alignment are not included in this series.

This series provides common allocation helpers that handle sharing,
zeroing and release, so callers do not duplicate that handling.
The aim is to keep set_memory_encrypted() and set_memory_decrypted() within
these helpers wherever possible. Callers that manage preallocated or
reserved memory use checked byte-oriented transition helpers instead.

alloc_cc_shared() and alloc_cc_shared_node() accept a byte count and
return a zeroed linear-map address. They round the request to the
sharing granule and a power-of-two number of pages, and share the entire
allocation. Its physical base is aligned to its full size, which
cc_shared_alloc_size() reports from compound-page metadata. Callers must
use sleepable context; the allocator excludes high memory and movable
pages. Allocations must remain whole and be released with
free_cc_shared(), which restores private state before freeing them.
Memory whose shared/private state is uncertain after a failed transition
is deliberately leaked rather than returned to the allocator.

Callers that need zeroed shared memory can end up clearing it twice:
first through __GFP_ZERO, and again after set_memory_decrypted(), because
the transition can change its contents. The series makes zeroing part of
set_memory_decrypted() so callers can rely on it returning zeroed memory.
When memory encryption is active, alloc_cc_shared() drops __GFP_ZERO
and relies on that guarantee. This avoids clearing during allocation
and again after sharing, and lets callers drop their extra memset().
Without memory encryption, the allocator still requests zeroed pages.

The architecture determines when that clear belongs. Some must clear
private contents before sharing to prevent disclosure to the host. Where
conversion can change the contents, clearing must follow a successful
transition so the final shared mapping contains zeros.

CMA allocations keep their existing allocator because pages must be
allocated from and returned to the appropriate CMA area. The DMA
contiguous interfaces apply the sharing-granule alignment and transition
requirements. Their page-count interface requires whole-granule counts
and the same count when freeing.

Early SWIOTLB pools are created before the buddy allocator is available,
so they continue to use memblock. Restricted DMA pools use existing
reserved memory. These paths enforce sharing-granule alignment and use
explicit transition helpers.

Hyper-V callers still use set_memory_encrypted() and set_memory_decrypted()
directly. I have deferred their conversion because they are not on the
arm64 CCA paths I am testing.

Notes:
* Codex assisted with implementation, review and series organization.

Changes from v11:
https://patch.msgid.link/20261202095446.2029567-1-aneesh.kumar@kernel.org
* Use the common allocator for shared buddy allocations in DMA-direct,
  atomic DMA pools, and late and dynamic SWIOTLB pools.
* Use DMA attributes for shared CMA allocation and matching release helpers.
* Convert Hyper-V VMBus chunks, TDX quote buffers, KVM clock and PTP
  buffers, and SEV certificate buffers to the common shared allocator.
* Preserve nonzeroing behavior for SEV guest request buffers, SME kexec
  pages, the real-mode trampoline and KVM PAE roots by using
  set_memory_decrypted_nozero().
* Remove redundant clearing of SWIOTLB pools whose shared-memory
  transitions already supply zeroed memory.

Changes from v10:
https://patch.msgid.link/20261116091137.94252-1-aneesh.kumar@kernel.org
* Replace page/size descriptors with byte-based alloc_cc_shared_node() and
  alloc_cc_shared(), returning a linear-map address. Recover the full size
  from compound metadata in cc_shared_alloc_size() and free_cc_shared().
* Share and zero the entire allocation. Document physical alignment and
  low-memory/nonmovable requirements, including without memory encryption.
* Replace layout structures with cc_shared_round_size() for callers that
  manage their own memory.
* Require a sleepable allocation context regardless of memory encryption.
* Split architecture zeroing changes and caller cleanups into separate
  patches. Separate SWIOTLB alignment from transition-helper conversion.
* Add a dedicated MAINTAINERS entry for CoCo memory sharing and
  encryption, including the common interfaces and allocator.

Changes from v9:
https://lore.kernel.org/all/20261104164555.3555725-1-aneesh.kumar@kernel.org
* Leak allocations after failed sharing in the common allocator and SWIOTLB.
* Move x86 zeroing from the AMD, TDX and Hyper-V vTOM callbacks to
  set_memory_decrypted(), after a successful transition
* Add set_memory_decrypted_nozero() for VGA mappings, which must change
  memory attributes without clearing device memory.
* Zero memory even when encryption is inactive in the generic, arm64 and
  pSeries implementations of set_memory_decrypted().
* Move pSeries zeroing after sharing. Document why pKVM and s390 must clear
  private contents before sharing
* Drop the GIC ITS VPE L1 preallocation patch from this series.
  This issue predates the series and will be addressed separately.
* Add mm/cc_shared.c and include/linux/cc_shared.h to the TSM MAINTAINERS
  entry.

Changes from v8:
https://lore.kernel.org/all/20260924100529.1398790-1-aneesh.kumar@kernel.org
* Rebase onto the 7.4-rc1
* Move TDX and AMD (including SEV-SNP) zeroing to their finish callbacks
  so private-to-shared transitions clear the final shared mapping.
* Clear __GFP_MOVABLE for shared allocations, which cannot be migrated.
* Resolve NUMA_NO_NODE in the common ITS allocation helper to preserve
  placement for all ITS callers.
* Stop SWIOTLB allocation retries when the reduced pool would fall below
  the shared granule size, avoiding an allocation retry loop.

Changes from v7:
https://lore.kernel.org/all/20260921144847.501151-1-aneesh.kumar@kernel.org
* Add the following new patches:
  * "irqchip/gic-v3-its: Preallocate VPE L1 tables"
  * "mm: Assert CoCo shared allocations may sleep"
  * "mm: Zero memory during shared memory transitions"
* Drop the arm64 RHI and shared granule size patches so that the series can
  be rebased on top of upstream to enable Shashiko review.

Changes from v6:
https://lore.kernel.org/all/20260904103452.1197239-1-aneesh.kumar@kernel.org
* Add a common allocator and geometry/transition helpers for CoCo host-shared
  memory.
* Convert GIC ITS, dma-direct, atomic DMA pools, and the dma-buf
  system_cc_shared heap to the common allocator.
* Limit dma-buf scatterlist entries to the requested buffer size so allocation
  padding is not exposed to importers.

Changes from v5:
https://lore.kernel.org/all/20260706060432.1375570-1-aneesh.kumar@kernel.org
* Rebased to latest kernel
* Drop patch arm64: realm: Move Realm memory encryption ops to RSI code

Changes from v4:
https://lore.kernel.org/all/20260427063108.909019-1-aneesh.kumar@kernel.org
* Rename the helpers to use CoCo terminology
  (mem_cc_shared_granule_size() / mem_cc_align_to_shared_granule() instead of
  mem_decrypt_granule_size() / mem_decrypt_align()).
* Use __DMA_ATTR_ALLOC_CC_SHARED to pass CoCo shared allocation requirements
  down to CMA-based allocation helpers.
* Add validation for restricted DMA pools to reject pools that are not aligned
  to the shared granule size.
* Add dma-buf system heap handling for cc-shared buffers.
* Split the previous combined DMA/SWIOTLB/ITS change into smaller subsystem
  patches covering ITS, DMA direct, SWIOTLB, restricted DMA pools, dma-buf
  system heap, and arm64 Realm support.
* Rework arm64 Realm support by moving Realm memory encryption ops into RSI
  code and exposing the CCA shared granule size through arm64_mem_crypt_ops.

Changes from v3:
https://lore.kernel.org/all/20260309102625.2315725-1-aneesh.kumar@kernel.org
* Fix build error reported by kernel test robot <lkp@intel.com>

Changes from v2:
https://lore.kernel.org/all/20251221160920.297689-1-aneesh.kumar@kernel.org
* Rebase to latest kernel
* Consider swiotlb always decrypted and don't align when allocating from swiotlb.

Changes from v1:
* Rename the helper to mem_encrypt_align
* Improve the commit message
* Handle DMA allocations from contiguous memory
* Handle DMA allocations from the pool
* swiotlb is still considered unencrypted. Support for an encrypted swiotlb pool
  is left as TODO and is independent of this series.

Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>
Cc: "Christian König" <christian.koenig@amd.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Joerg Roedel (AMD) <joro@8bytes.org>
Cc: Marc Zyngier <maz@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Robin Murphy <robin.murphy@arm.com>
Cc: Steven Price <steven.price@arm.com>
Cc: Sumit Semwal <sumit.semwal@linaro.org>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: Will Deacon <will@kernel.org>
Cc: "T.J. Mercier" <tjmercier@google.com>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Heiko Carstens <hca@linux.ibm.com>
Cc: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Sven Schnelle <svens@linux.ibm.com>
Cc: Dave Hansen <dave.hansen@linux.intel.com>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Rick Edgecombe <rick.p.edgecombe@intel.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Borislav Petkov <bp@alien8.de>
Cc: Haiyang Zhang <haiyangz@microsoft.com>
Cc: Wei Liu <wei.liu@kernel.org>
Cc: Dexuan Cui <decui@microsoft.com>
Cc: Andy Lutomirski <luto@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Vasily Gorbik <gor@linux.ibm.com>
Cc: x86@kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: iommu@lists.linux.dev
Cc: linaro-mm-sig@lists.linaro.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-media@vger.kernel.org
Cc: linux-mm@kvack.org
Cc: kvmarm@lists.linux.dev
Cc: patches@lists.linux.dev

Aneesh Kumar K.V (Arm) (37):
  MAINTAINERS: Add CoCo memory sharing and encryption entry
  mm: Add an allocator for CoCo shared memory
  x86/mm: Use the non-zeroing decryption helper for VGA mappings
  s390/mm: Clear memory before making it shared
  powerpc/pseries: Clear memory after making it shared
  arm64: Zero memory during private-to-shared transitions
  x86: Preserve nonzeroing behavior for SME mappings
  x86/sev: Preserve nonzeroing behavior for guest request buffers
  x86/mm: Clear memory after successful decryption transitions
  mm: Document zeroing by set_memory_decrypted() and update the fallback
  drivers: hv: Remove redundant clearing after decryption
  dma-direct: Avoid redundant clearing of shared allocations
  mm: Avoid zeroing CoCo shared allocations twice
  drivers: hv: Allocate shared VMBus chunks with alloc_cc_shared_node
  virt: tdx-guest: Allocate quote buffer with alloc_cc_shared
  x86/kvmclock: Allocate clock memory with alloc_cc_shared
  ptp: kvm: Allocate clock pairing buffer with alloc_cc_shared
  virt: sev-guest: Allocate certificate buffer with alloc_cc_shared
  irqchip/gic-v3-its: Resolve the default NUMA node explicitly
  irqchip/gic-v3-its: Allocate shared tables using CoCo shared memory allocator
  dma-contiguous: Prepare allocation and free interfaces for shared memory
  dma-contiguous: Enforce shared-granule alignment and page counts
  dma-contiguous: Support allocations without a device
  dma-contiguous: Allocate shared CMA memory based on DMA attributes
  dma-pool: Use CoCo shared allocation helpers for atomic pools
  dma-direct: Add __dma_direct_free_pages()
  dma-contiguous: Identify shared CMA allocations before release
  dma-direct: Use CoCo shared allocation and release
  swiotlb: Use the shared allocator for dynamic pools
  swiotlb: Use the shared allocator for the late default pool
  swiotlb: Align early pools to the CoCo sharing granule
  swiotlb: Use CoCo transition helpers for early pools
  swiotlb: Avoid redundant clearing of shared pools
  swiotlb: Reject misaligned restricted DMA pools for CoCo guests
  dma-buf: system_heap: Limit scatterlist entries to the buffer size
  dma-buf: system_heap: Allocate shared buffers using CoCo shared memory allocator
  swiotlb: Make rounded early pool capacity allocatable

 MAINTAINERS                                   |  13 +
 arch/arm/mm/dma-mapping.c                     |   5 +-
 arch/arm64/mm/mem_encrypt.c                   |   8 +-
 arch/powerpc/platforms/pseries/svm.c          |  13 +-
 arch/s390/mm/init.c                           |   7 +
 arch/x86/coco/sev/core.c                      |   3 +-
 arch/x86/hyperv/hv_init.c                     |   1 -
 arch/x86/include/asm/set_memory.h             |   1 +
 arch/x86/include/asm/vga.h                    |   4 +-
 arch/x86/kernel/kvmclock.c                    |  32 +--
 arch/x86/kernel/machine_kexec_64.c            |   2 +-
 arch/x86/kvm/mmu/mmu.c                        |   2 +-
 arch/x86/mm/pat/set_memory.c                  |  19 +-
 arch/x86/realmode/init.c                      |   3 +-
 drivers/dma-buf/heaps/system_heap.c           | 117 ++++-----
 drivers/firmware/arm_rmm/rsi.c                |   9 +
 drivers/hv/channel.c                          |  44 +---
 drivers/hv/connection.c                       |   7 -
 drivers/hv/hv.c                               |  10 +-
 drivers/hv/hv_common.c                        |   2 -
 drivers/iommu/dma-iommu.c                     |   6 +-
 drivers/irqchip/irq-gic-v3-its.c              | 144 +++++-----
 drivers/ptp/ptp_kvm_x86.c                     |  23 +-
 drivers/virt/coco/pkvm-guest/arm-pkvm-guest.c |  11 +
 drivers/virt/coco/sev-guest/sev-guest.c       |  25 +-
 drivers/virt/coco/tdx-guest/tdx-guest.c       |  29 +--
 include/linux/cc_shared.h                     |  25 ++
 include/linux/cma.h                           |   2 +
 include/linux/dma-map-ops.h                   |  21 +-
 include/linux/set_memory.h                    |   8 +-
 kernel/dma/contiguous.c                       | 243 ++++++++++++++---
 kernel/dma/direct.c                           | 149 +++++------
 kernel/dma/ops_helpers.c                      |   6 +-
 kernel/dma/pool.c                             |  85 +++---
 kernel/dma/swiotlb.c                          | 232 +++++++++++------
 kernel/kexec_file.c                           |   3 +-
 mm/Makefile                                   |   1 +
 mm/cc_shared.c                                | 245 ++++++++++++++++++
 mm/cma.c                                      |  17 ++
 39 files changed, 1020 insertions(+), 557 deletions(-)
 create mode 100644 include/linux/cc_shared.h
 create mode 100644 mm/cc_shared.c


base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
-- 
2.43.0

