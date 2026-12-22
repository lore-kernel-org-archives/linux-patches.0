Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935714;
	b=J0vtCfdkEqiZp0VxI208mCQ5VOZ2c4l+88hocKedHLibfvneyEd+eVFuBKGgSb0Jon1A
	 8CgteMGramiLBku0kQytumH5ss+p5679E/rg0qfk9y4DpaFE8E7E9aRxvwtpo10b0zbm/
	 syTzkQ7EvKK80DT8Z0veiVK+mXnvzr1mBNtwoxZ83271Ihy+ne0f0Hxs/38jGfw1CL7VT
	 49bmWET44S91Whcnh3m8JFoUPQ9Z/h5en3UFwZ8HGAkwWnOC+30C64fRBKfc51OT+ZzIQ
	 cd08WJ8WYNuWLMih+CitDaJirQT42imxCn6ynnoK84GbHGWDnY7+LCARUw5gK4dcB7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935714;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=FPlw34GDprIZlhinkWX6HaVzFshExORfiV69msB8psk=;
	b=q59fDHw8KYiK53uBtlkeCKclKUTIFrvo4kyDyhEytdWDeO91BY9oyAccUTdhBFV5fOD+
	 Jnn0TKTNCT9pfwMAutQ/XTJ7M75IJF4SroeA9LmTgaKdVtuq+9AWcuM0grnrvCT3s1t1d
	 0LKIc2cqSLXjbR/IeKEAu8NTgUFQDUAX2R7YuoaUDyfcHw4cC8ECjaq6aWhOfCTMf9WWo
	 k8wG0TWz9OGTdUtAwtBJeX5W2/SeD1HXCvscYa9AmJOEAohQSgIcok+JO6/qQCe541KyJ
	 gn7vfcQeB99U6ZZ176FQsMJzmKfmMys0OKQatONRgCp4o+ABkDaFeTpY84vdXeSNvVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUc5LAQV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A804A606A31A;
	Tue, 22 Dec 2026 10:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUc5LAQV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9C701F000D9;
	Tue, 22 Dec 2026 10:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797935714;
	bh=FPlw34GDprIZlhinkWX6HaVzFshExORfiV69msB8psk=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=oUc5LAQVvSZUh4SuCYV32Zs0CSbYB2XCKojgA8U3H4OdBZ4AumlgHsX6yMuaUGKic
	 e6hc0sIwgR/PhriIILMQl53D11BfVNNc0RdF9bqTdunLCdlAapMapd2DbWverV3zm8
	 MZ/7NYULJMeGhjC39blp2qVJ/3DOlZHU8JTQdHlFZauBZI+yKnh/IyZgi5W7vg2W6y
	 lZ8rgfOBwOMIijWB6pryXi34rgepWR0Ubkq3iqChdwtYljAi4jblD/RLqDDzQ+4Wr4
	 g6fxvRLFG38iS0FnO+JRLqkRtObXBif/eoxh8YRb4I8pfRtEFQu5drAY45W8wD1gY5
	 6niODsAE21dZQ==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: linux-coco@lists.linux.dev, Vasily Gorbik <gor@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian K?nig <christian.koenig@amd.com>,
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
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	x86@kernel.org, dri-devel@lists.freedesktop.org,
	iommu@lists.linux.dev, linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v12 04/37] s390/mm: Clear memory before making it shared
In-Reply-To: <e7605911-0d29-4b57-b265-de3588513178-agordeev@linux.ibm.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-5-aneesh.kumar@kernel.org>
 <786914c9-1d5c-499a-91c5-7f77aa97f958@linux.ibm.com>
 <e7605911-0d29-4b57-b265-de3588513178-agordeev@linux.ibm.com>
Date: Tue, 22 Dec 2026 16:04:58 +0530
Message-ID: <yq5azetxk3hp.fsf@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Alexander Gordeev <agordeev@linux.ibm.com> writes:

> On Mon, Dec 21, 2026 at 08:17:40AM +0100, Christian Borntraeger wrote:
>> Alexander, Heiko, Vasily,
>> 
>> can you take this via the s390 tree standalone?
>> Catalin is right that we should memset before sharing.
>> Can you add
>> 
>> Fixes: 64e1f0c531d1 ("s390/mm: force swiotlb for protected virtualization")
>> Cc: stable@vger.kernel.org
>
> Added the tags and applied.
>
>> Am 16.12.26 um 06:37 schrieb Aneesh Kumar K.V (Arm):
>> > The comment in share() warns that sharing operates on whole pages and
>> > can expose unintended data to the hypervisor. Memory whose previous
>> > contents must remain private therefore needs to be cleared before
>> > uv_set_shared() makes it accessible to the host.
>> > 
>> > The common CoCo allocator masks __GFP_ZERO because a private-to-shared
>> > transition may modify memory contents, and currently clears the
>> > allocation after sharing. On s390, that ordering could expose previous
>> > contents before the clear.
>> > 
>> > Clear the range in set_memory_decrypted() before calling
>> > uv_set_shared(). This also establishes the zeroing guarantee that
>> > subsequent patches will use to remove redundant caller-side clears.
>
> The commit message does not entirely pass for a stand-along fix tough.
> Whether e.g. this wording holds?
>
> uv_set_shared() makes a page accessible to the hypervisor with its
> current contents. dma_direct_alloc() and the dynamic SWIOTLB pools
> clear the pages only after set_memory_decrypted(), and the atomic DMA 
> pools do not clear them at all, so the host can read stale guest data.
> Clear the range in set_memory_decrypted() before sharing it. 
>
> @Aneesh?
>

Looks good. One small nit: allocations from atomic DMA pools are cleared in
__dma_alloc_from_pool(). This may not be directly relevant to this change, but
the proposed commit message suggests that atomic DMA pool allocations are not
cleared at all.

-aneesh
