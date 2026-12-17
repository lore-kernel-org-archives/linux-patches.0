Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512697;
	b=4QDhQVvPznCs6BwBEduLRZekAGKWDP6YESYO38bmiAhP/9w8wfY5TyGyesTboPYDJuM/
	 0s6Rx+x+fJ4e0XKIGwnNpDlZ1+wTlXIDIAbFSD4VZlwkX29VdiWF6Fy4avJaED7dp4O4a
	 HrWDrWbgN2kKoZ06rrLeFrLiYqFO+Y7idu3yapxUGB7dcQTErJ3TqyrUO3JKi5F/p2IpK
	 SCCtCoxTly7nw6x2lrxWi23l+DbSHbyfpqaD93jZhZnhHiSow+Z3a0wUupWPnuK30htMu
	 Beytji4+n1Bn0IgVk8Lpy8qMi6jvi9iNdhAHHe7eZZwbNex+T45555HDQ4NtxSinbqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512697;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=XOtvLsxGsw82XOOLUXQ/99tsxmiZFPNbwX8FOVHMcI8=;
	b=JG6S4ON5+LsEJz74Kcoz5ghchYdWpie0DhdCQv8NLe8yWQL4VXrdy0b7mNMq9pShQBSG
	 8S6JciQ8SRgLoByrbTK9ksgGeHynxJvBlC1xt6YAT9KElCmGE1RHMawMdPHz7fS/gR0DD
	 +gYkq7jQlRyFy7HGAXxxpViskmPMtIrjK3Mxy43tvV/gcKoYX0B9OsA4/sHp+phaom/E7
	 6pb4SP8mCvSouxlqNg3+aYOlVeQUb9CIhxY1cjV1LrkI0OH7lxhroPAPX39ZXttaJPcd9
	 tSdigse5opouP1t3fz76N1fhTVvtNNd+kkpbL1MXpDEn+ZGtGQHFtjsxLt0AtEwkfqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oszgxs65;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 826B0606A31D;
	Thu, 17 Dec 2026 13:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oszgxs65
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B4F31F01564;
	Thu, 17 Dec 2026 13:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512697;
	bh=XOtvLsxGsw82XOOLUXQ/99tsxmiZFPNbwX8FOVHMcI8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Oszgxs6586rWq5ZAoFJNVChZEsAP9J0aWDGKD5mtbQ2NpdxYY0xLoNOcEh7z52Toi
	 D20YQZ3w8weJnbHxn/8euMh2OmLaawxI376BJQNUMqtUfwag9VcmX2e19yWRnchAj+
	 U5slF1rzAtg6xF5PeJadI0C0vV1alw3Z3Fl5Hnt/1ansKj0TRH2i3OUxRAzfaQXDKM
	 vG7cGuA/AjKx8z9Na+ZfI+5xLLjaDGmtkCWBduWIRkn0jhpqJgUTKIHPuqU0CYdOTa
	 jaSqhy7jTFZM1LM92VtsSn6JyBuwar6bEA+pMBhXZ9+kAQM3AmHD4IIUAHLQsgm1UA
	 xX8niT5exRKTg==
Message-ID: <00e6c54c-3529-426d-9b1e-e122a8a6de20@kernel.org>
Date: Thu, 17 Dec 2026 14:04:38 +0100
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 00/37] coco: guest: Add a shared-granule allocator for
 host-shared memory
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
 linux-coco@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Marc Zyngier <maz@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>,
 Robin Murphy <robin.murphy@arm.com>, Steven Price <steven.price@arm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Will Deacon <will@kernel.org>,
 "T.J. Mercier" <tjmercier@google.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, Heiko Carstens
 <hca@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Andy Lutomirski <luto@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
 dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
 linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-media@vger.kernel.org, linux-mm@kvack.org, kvmarm@lists.linux.dev,
 patches@lists.linux.dev
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/16/26 06:37, Aneesh Kumar K.V (Arm) wrote:
> 
> Confidential-computing guests need shared-memory allocations that respect
> the host's sharing granule because the host also maps and accesses these
> buffers. When the host uses larger pages than the guest, sharing a guest
> page can leave private memory within the same host page. For example,
> only 4K of a 64K host page may have been made shared.
> 
> If that buffer is exposed through guest_memfd or dma-buf and mmapped into
> host userspace, the mapping covers the whole host page. The kernel cannot
> guarantee that applications will restrict their accesses to the shared 4K
> region; they can also access the parts that remain private.
> 
> On Arm, Granule Protection Checks (GPC) reject such accesses to PFNs in
> Realm physical address space. Relying on that protection alone is unsafe:
> userspace can pass an address from the private part of the mapping back
> to the kernel. If the kernel accesses it through the linear map, the
> resulting GPC fault can crash the kernel.
> 
> A shared range must therefore start at a sharing-granule boundary and
> cover whole granules. The sharing granule defaults to the guest's
> PAGE_SIZE and can be overridden by the architecture to satisfy the host's
> alignment requirements. The arm64 CCA changes to discover the host's IPA
> state change alignment are not included in this series.
> 
> This series provides common allocation helpers that handle sharing,
> zeroing and release, so callers do not duplicate that handling.
> The aim is to keep set_memory_encrypted() and set_memory_decrypted() within
> these helpers wherever possible. Callers that manage preallocated or
> reserved memory use checked byte-oriented transition helpers instead.
> 
> alloc_cc_shared() and alloc_cc_shared_node() accept a byte count and
> return a zeroed linear-map address. They round the request to the
> sharing granule and a power-of-two number of pages, and share the entire
> allocation. Its physical base is aligned to its full size, which
> cc_shared_alloc_size() reports from compound-page metadata. Callers must
> use sleepable context; the allocator excludes high memory and movable
> pages. Allocations must remain whole and be released with
> free_cc_shared(), which restores private state before freeing them.
> Memory whose shared/private state is uncertain after a failed transition
> is deliberately leaked rather than returned to the allocator.
> 
> Callers that need zeroed shared memory can end up clearing it twice:
> first through __GFP_ZERO, and again after set_memory_decrypted(), because
> the transition can change its contents. The series makes zeroing part of
> set_memory_decrypted() so callers can rely on it returning zeroed memory.
> When memory encryption is active, alloc_cc_shared() drops __GFP_ZERO
> and relies on that guarantee. This avoids clearing during allocation
> and again after sharing, and lets callers drop their extra memset().
> Without memory encryption, the allocator still requests zeroed pages.
> 
> The architecture determines when that clear belongs. Some must clear
> private contents before sharing to prevent disclosure to the host. Where
> conversion can change the contents, clearing must follow a successful
> transition so the final shared mapping contains zeros.
> 
> CMA allocations keep their existing allocator because pages must be
> allocated from and returned to the appropriate CMA area. The DMA
> contiguous interfaces apply the sharing-granule alignment and transition
> requirements. Their page-count interface requires whole-granule counts
> and the same count when freeing.
> 
> Early SWIOTLB pools are created before the buddy allocator is available,
> so they continue to use memblock. Restricted DMA pools use existing
> reserved memory. These paths enforce sharing-granule alignment and use
> explicit transition helpers.
> 
> Hyper-V callers still use set_memory_encrypted() and set_memory_decrypted()
> directly. I have deferred their conversion because they are not on the
> arm64 CCA paths I am testing.
> 
> Notes:
> * Codex assisted with implementation, review and series organization.
> 
> Changes from v11:
> https://patch.msgid.link/20261202095446.2029567-1-aneesh.kumar@kernel.org
> * Use the common allocator for shared buddy allocations in DMA-direct,
>   atomic DMA pools, and late and dynamic SWIOTLB pools.
> * Use DMA attributes for shared CMA allocation and matching release helpers.
> * Convert Hyper-V VMBus chunks, TDX quote buffers, KVM clock and PTP
>   buffers, and SEV certificate buffers to the common shared allocator.
> * Preserve nonzeroing behavior for SEV guest request buffers, SME kexec
>   pages, the real-mode trampoline and KVM PAE roots by using
>   set_memory_decrypted_nozero().
> * Remove redundant clearing of SWIOTLB pools whose shared-memory
>   transitions already supply zeroed memory.
> 
> Changes from v10:
> https://patch.msgid.link/20261116091137.94252-1-aneesh.kumar@kernel.org
> * Replace page/size descriptors with byte-based alloc_cc_shared_node() and
>   alloc_cc_shared(), returning a linear-map address. Recover the full size
>   from compound metadata in cc_shared_alloc_size() and free_cc_shared().
> * Share and zero the entire allocation. Document physical alignment and
>   low-memory/nonmovable requirements, including without memory encryption.
> * Replace layout structures with cc_shared_round_size() for callers that
>   manage their own memory.
> * Require a sleepable allocation context regardless of memory encryption.
> * Split architecture zeroing changes and caller cleanups into separate
>   patches. Separate SWIOTLB alignment from transition-helper conversion.
> * Add a dedicated MAINTAINERS entry for CoCo memory sharing and
>   encryption, including the common interfaces and allocator.
> 
> Changes from v9:
> https://lore.kernel.org/all/20261104164555.3555725-1-aneesh.kumar@kernel.org
> * Leak allocations after failed sharing in the common allocator and SWIOTLB.
> * Move x86 zeroing from the AMD, TDX and Hyper-V vTOM callbacks to
>   set_memory_decrypted(), after a successful transition
> * Add set_memory_decrypted_nozero() for VGA mappings, which must change
>   memory attributes without clearing device memory.
> * Zero memory even when encryption is inactive in the generic, arm64 and
>   pSeries implementations of set_memory_decrypted().
> * Move pSeries zeroing after sharing. Document why pKVM and s390 must clear
>   private contents before sharing
> * Drop the GIC ITS VPE L1 preallocation patch from this series.
>   This issue predates the series and will be addressed separately.
> * Add mm/cc_shared.c and include/linux/cc_shared.h to the TSM MAINTAINERS
>   entry.
> 
> Changes from v8:
> https://lore.kernel.org/all/20260924100529.1398790-1-aneesh.kumar@kernel.org
> * Rebase onto the 7.4-rc1
> * Move TDX and AMD (including SEV-SNP) zeroing to their finish callbacks
>   so private-to-shared transitions clear the final shared mapping.
> * Clear __GFP_MOVABLE for shared allocations, which cannot be migrated.
> * Resolve NUMA_NO_NODE in the common ITS allocation helper to preserve
>   placement for all ITS callers.
> * Stop SWIOTLB allocation retries when the reduced pool would fall below
>   the shared granule size, avoiding an allocation retry loop.
> 
> Changes from v7:
> https://lore.kernel.org/all/20260921144847.501151-1-aneesh.kumar@kernel.org
> * Add the following new patches:
>   * "irqchip/gic-v3-its: Preallocate VPE L1 tables"
>   * "mm: Assert CoCo shared allocations may sleep"
>   * "mm: Zero memory during shared memory transitions"
> * Drop the arm64 RHI and shared granule size patches so that the series can
>   be rebased on top of upstream to enable Shashiko review.
> 
> Changes from v6:
> https://lore.kernel.org/all/20260904103452.1197239-1-aneesh.kumar@kernel.org
> * Add a common allocator and geometry/transition helpers for CoCo host-shared
>   memory.
> * Convert GIC ITS, dma-direct, atomic DMA pools, and the dma-buf
>   system_cc_shared heap to the common allocator.
> * Limit dma-buf scatterlist entries to the requested buffer size so allocation
>   padding is not exposed to importers.
> 
> Changes from v5:
> https://lore.kernel.org/all/20260706060432.1375570-1-aneesh.kumar@kernel.org
> * Rebased to latest kernel
> * Drop patch arm64: realm: Move Realm memory encryption ops to RSI code
> 
> Changes from v4:
> https://lore.kernel.org/all/20260427063108.909019-1-aneesh.kumar@kernel.org
> * Rename the helpers to use CoCo terminology
>   (mem_cc_shared_granule_size() / mem_cc_align_to_shared_granule() instead of
>   mem_decrypt_granule_size() / mem_decrypt_align()).
> * Use __DMA_ATTR_ALLOC_CC_SHARED to pass CoCo shared allocation requirements
>   down to CMA-based allocation helpers.
> * Add validation for restricted DMA pools to reject pools that are not aligned
>   to the shared granule size.
> * Add dma-buf system heap handling for cc-shared buffers.
> * Split the previous combined DMA/SWIOTLB/ITS change into smaller subsystem
>   patches covering ITS, DMA direct, SWIOTLB, restricted DMA pools, dma-buf
>   system heap, and arm64 Realm support.
> * Rework arm64 Realm support by moving Realm memory encryption ops into RSI
>   code and exposing the CCA shared granule size through arm64_mem_crypt_ops.
> 
> Changes from v3:
> https://lore.kernel.org/all/20260309102625.2315725-1-aneesh.kumar@kernel.org
> * Fix build error reported by kernel test robot <lkp@intel.com>
> 
> Changes from v2:
> https://lore.kernel.org/all/20251221160920.297689-1-aneesh.kumar@kernel.org
> * Rebase to latest kernel
> * Consider swiotlb always decrypted and don't align when allocating from swiotlb.
> 
> Changes from v1:
> * Rename the helper to mem_encrypt_align
> * Improve the commit message
> * Handle DMA allocations from contiguous memory
> * Handle DMA allocations from the pool
> * swiotlb is still considered unencrypted. Support for an encrypted swiotlb pool
>   is left as TODO and is independent of this series.
> 
> Cc: Andrew Morton <akpm@linux-foundation.org>
> Cc: Catalin Marinas <catalin.marinas@arm.com>
> Cc: "Christian König" <christian.koenig@amd.com>
> Cc: Jason Gunthorpe <jgg@ziepe.ca>
> Cc: Joerg Roedel (AMD) <joro@8bytes.org>
> Cc: Marc Zyngier <maz@kernel.org>
> Cc: Marek Szyprowski <m.szyprowski@samsung.com>
> Cc: Robin Murphy <robin.murphy@arm.com>
> Cc: Steven Price <steven.price@arm.com>
> Cc: Sumit Semwal <sumit.semwal@linaro.org>
> Cc: Suzuki K Poulose <suzuki.poulose@arm.com>
> Cc: Will Deacon <will@kernel.org>
> Cc: "T.J. Mercier" <tjmercier@google.com>
> Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
> Cc: Heiko Carstens <hca@linux.ibm.com>
> Cc: Christian Borntraeger <borntraeger@linux.ibm.com>
> Cc: Sven Schnelle <svens@linux.ibm.com>
> Cc: Dave Hansen <dave.hansen@linux.intel.com>
> Cc: Kiryl Shutsemau <kas@kernel.org>
> Cc: Rick Edgecombe <rick.p.edgecombe@intel.com>
> Cc: Paolo Bonzini <pbonzini@redhat.com>
> Cc: Thomas Gleixner <tglx@kernel.org>
> Cc: Ingo Molnar <mingo@redhat.com>
> Cc: Borislav Petkov <bp@alien8.de>
> Cc: Haiyang Zhang <haiyangz@microsoft.com>
> Cc: Wei Liu <wei.liu@kernel.org>
> Cc: Dexuan Cui <decui@microsoft.com>
> Cc: Andy Lutomirski <luto@kernel.org>
> Cc: Peter Zijlstra <peterz@infradead.org>
> Cc: Alexander Gordeev <agordeev@linux.ibm.com>
> Cc: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
> Cc: Vasily Gorbik <gor@linux.ibm.com>
> Cc: x86@kernel.org
> Cc: dri-devel@lists.freedesktop.org
> Cc: iommu@lists.linux.dev
> Cc: linaro-mm-sig@lists.linaro.org
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-media@vger.kernel.org
> Cc: linux-mm@kvack.org
> Cc: kvmarm@lists.linux.dev
> Cc: patches@lists.linux.dev
> 
> Aneesh Kumar K.V (Arm) (37):
>   MAINTAINERS: Add CoCo memory sharing and encryption entry
>   mm: Add an allocator for CoCo shared memory
>   x86/mm: Use the non-zeroing decryption helper for VGA mappings
>   s390/mm: Clear memory before making it shared
>   powerpc/pseries: Clear memory after making it shared
>   arm64: Zero memory during private-to-shared transitions
>   x86: Preserve nonzeroing behavior for SME mappings
>   x86/sev: Preserve nonzeroing behavior for guest request buffers
>   x86/mm: Clear memory after successful decryption transitions
>   mm: Document zeroing by set_memory_decrypted() and update the fallback
>   drivers: hv: Remove redundant clearing after decryption
>   dma-direct: Avoid redundant clearing of shared allocations
>   mm: Avoid zeroing CoCo shared allocations twice
>   drivers: hv: Allocate shared VMBus chunks with alloc_cc_shared_node
>   virt: tdx-guest: Allocate quote buffer with alloc_cc_shared
>   x86/kvmclock: Allocate clock memory with alloc_cc_shared
>   ptp: kvm: Allocate clock pairing buffer with alloc_cc_shared
>   virt: sev-guest: Allocate certificate buffer with alloc_cc_shared
>   irqchip/gic-v3-its: Resolve the default NUMA node explicitly
>   irqchip/gic-v3-its: Allocate shared tables using CoCo shared memory allocator
>   dma-contiguous: Prepare allocation and free interfaces for shared memory
>   dma-contiguous: Enforce shared-granule alignment and page counts
>   dma-contiguous: Support allocations without a device
>   dma-contiguous: Allocate shared CMA memory based on DMA attributes
>   dma-pool: Use CoCo shared allocation helpers for atomic pools
>   dma-direct: Add __dma_direct_free_pages()
>   dma-contiguous: Identify shared CMA allocations before release
>   dma-direct: Use CoCo shared allocation and release
>   swiotlb: Use the shared allocator for dynamic pools
>   swiotlb: Use the shared allocator for the late default pool
>   swiotlb: Align early pools to the CoCo sharing granule
>   swiotlb: Use CoCo transition helpers for early pools
>   swiotlb: Avoid redundant clearing of shared pools
>   swiotlb: Reject misaligned restricted DMA pools for CoCo guests
>   dma-buf: system_heap: Limit scatterlist entries to the buffer size
>   dma-buf: system_heap: Allocate shared buffers using CoCo shared memory allocator
>   swiotlb: Make rounded early pool capacity allocatable
> 
>  MAINTAINERS                                   |  13 +
>  arch/arm/mm/dma-mapping.c                     |   5 +-
>  arch/arm64/mm/mem_encrypt.c                   |   8 +-
>  arch/powerpc/platforms/pseries/svm.c          |  13 +-
>  arch/s390/mm/init.c                           |   7 +
>  arch/x86/coco/sev/core.c                      |   3 +-
>  arch/x86/hyperv/hv_init.c                     |   1 -
>  arch/x86/include/asm/set_memory.h             |   1 +
>  arch/x86/include/asm/vga.h                    |   4 +-
>  arch/x86/kernel/kvmclock.c                    |  32 +--
>  arch/x86/kernel/machine_kexec_64.c            |   2 +-
>  arch/x86/kvm/mmu/mmu.c                        |   2 +-
>  arch/x86/mm/pat/set_memory.c                  |  19 +-
>  arch/x86/realmode/init.c                      |   3 +-
>  drivers/dma-buf/heaps/system_heap.c           | 117 ++++-----
>  drivers/firmware/arm_rmm/rsi.c                |   9 +
>  drivers/hv/channel.c                          |  44 +---
>  drivers/hv/connection.c                       |   7 -
>  drivers/hv/hv.c                               |  10 +-
>  drivers/hv/hv_common.c                        |   2 -
>  drivers/iommu/dma-iommu.c                     |   6 +-
>  drivers/irqchip/irq-gic-v3-its.c              | 144 +++++-----
>  drivers/ptp/ptp_kvm_x86.c                     |  23 +-
>  drivers/virt/coco/pkvm-guest/arm-pkvm-guest.c |  11 +
>  drivers/virt/coco/sev-guest/sev-guest.c       |  25 +-
>  drivers/virt/coco/tdx-guest/tdx-guest.c       |  29 +--
>  include/linux/cc_shared.h                     |  25 ++
>  include/linux/cma.h                           |   2 +
>  include/linux/dma-map-ops.h                   |  21 +-
>  include/linux/set_memory.h                    |   8 +-
>  kernel/dma/contiguous.c                       | 243 ++++++++++++++---
>  kernel/dma/direct.c                           | 149 +++++------
>  kernel/dma/ops_helpers.c                      |   6 +-
>  kernel/dma/pool.c                             |  85 +++---
>  kernel/dma/swiotlb.c                          | 232 +++++++++++------
>  kernel/kexec_file.c                           |   3 +-
>  mm/Makefile                                   |   1 +
>  mm/cc_shared.c                                | 245 ++++++++++++++++++

Looking at the diff ... this feels misplaced in core-mm.

As discussed off-list, it's just a coco-specific wrapper around the basic page
allocator interface.

Is there maybe some place in drivers/virt/coco ? Or if that's for some reason
not doable, something new in virt/coco ?

Long story short: I don't think core-mm should be involved in this :)

-- 
Cheers,

David
