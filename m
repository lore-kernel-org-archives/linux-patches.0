Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401703;
	b=I0nrhD+bwOqLGJrjFelpYzGCbg9lbX0mfs0xO1VRc28TwZygFNZY0R7iLr2Y5SdiihvZ
	 4/Pq8lCx8SJWFZZbWd62QskTFiI6KjyFeBk+5agdlfqtUMgmUtRqAmC9gFcrerkeKqfkg
	 DP1LuiWR1oKSrEeITeluT3jtHImLRup+1dtpy6eTqrRpbf9nRs6GdpIPiMzbV3D1t2eGI
	 ZugkzgrqE8Vng4Y1SU0FqJ51KSRIrwq/WFSgdjTbgMpTAq+rhNyfmECWe4K6b7khodl76
	 vzwu3vNL+MwQejiOEFJUYzRZqdyq47coSWey6BgsqtWYORB9/uWhQ2c5sBwBVdHE73Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401703;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=QHvNclXhRrAxe1cBF+mKtjSax583M9K+w6VlJDK7DAU=;
	b=gR0BKET05ItyFM8UsUfJuS6EnvdlNF4t0VhpyZTE7pbqJPNLCHh0sqJpoVmSw+5DbF8H
	 4JKNRT7Uxgjm+7rY5ahzprKsfAVtFyt704u4LTIV69IYK30cIEt/DHinxEX7HIbKQ5KCT
	 vYb0as6cxgE/ltZz1MUzsp+Qf8BbgBbzuWRpaShekCoXbNzktFk5rUQDEHocN6HNX8dc9
	 e9Thh5EHjqcxaA+4j/8+Qa4gcIVQGuoEkoRwh9zjeTxIaXptysP633KGNy8OEb1mYcFpV
	 s6bM4DWcaUyNzNbfhS9Uwdzgaru9KwkLtJQchsMxC0CRkyaARNRzPaYx3HJ/SwBlepQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9bKXhpL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B82606A31D;
	Wed, 16 Dec 2026 06:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9bKXhpL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1EB81F00936;
	Wed, 16 Dec 2026 06:14:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797401703;
	bh=QHvNclXhRrAxe1cBF+mKtjSax583M9K+w6VlJDK7DAU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=c9bKXhpLSBdI8DFRqvWOjdyBCpyPj9nCbzgzFuIlelncgFAWrbfuZPKruPFUSN1Jr
	 ro9lEBPOBdKev3+R9SQCu4+6j7mejp6DWDfUjYaKMB5cpEgXaF9wSYu1IMuiFUbCbc
	 WqRo0hU3BzPoZUjbSYhJPjLdvPCutgom9lli7AJmUEaeMSQjeowiCRTL/DpTcMeJR3
	 TNV1zZbausKogpRCG3wmAB1VblYWKojWGmrgaUBUv3zL81lossNr6f28xN3hkxPNkX
	 Z6ZplhIVRW0WeHZhdkr/gbo0AByqmx4kauAXuDR+wxPdQEc7QD7wD9Y1uI0U5fK1Vq
	 In5afHjeN1l6A==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Alexey Kardashevskiy <aik@amd.com>, linux-coco@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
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
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 16/23] dma-pool: Align shared atomic pools to the
 CoCo sharing granule
In-Reply-To: <244c7754-f82a-4e9e-97b2-b00bfac28afe@amd.com>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-17-aneesh.kumar@kernel.org>
 <244c7754-f82a-4e9e-97b2-b00bfac28afe@amd.com>
Date: Wed, 16 Dec 2026 11:44:44 +0530
Message-ID: <yq5ao6alkazv.fsf@kernel.org>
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

Alexey Kardashevskiy <aik@amd.com> writes:

> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:

 [ ... 59 lines skipped ... ] 

>> @@ -92,6 +95,21 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
>>   	int ret = -ENOMEM;
>>   	pgprot_t prot __maybe_unused;
>>   
>> +	if (dma_pool->cc_shared) {
>> +		int err;
>> +
>> +		err = cc_shared_round_size(pool_size, &shared_size);
>> +		if (err)
>> +			return err;
>> +
>> +		pool_size = shared_size;
>> +		min_order = get_order(cc_shared_granule_size());
>> +		if (min_order > MAX_PAGE_ORDER)
>> +			return -E2BIG;
>> +
>> +		attrs = __DMA_ATTR_ALLOC_CC_SHARED;
>
>
> am I correct to assume I can ditch https://lore.kernel.org/r/20260916115159.1938195-10-aik@amd.com now?
>


It is not clear to me why that change was needed before. We should
already be marking things correctly. This patch passes attrs to
dma_alloc_from_contiguous().

>
>> +	}
>> +
>>   	/* Cannot allocate larger than MAX_PAGE_ORDER */
>>   	order = min(get_order(pool_size), MAX_PAGE_ORDER);
>>   
>> @@ -99,10 +117,10 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
>>   		pool_size = 1 << (PAGE_SHIFT + order);
>>   		if (cma_in_zone(gfp))
>>   			page = dma_alloc_from_contiguous(NULL, 1 << order,
>> -							 order, 0, false);
>> +							 order, attrs, false);
>>   		if (!page)
>>   			page = alloc_pages(gfp | __GFP_NOWARN, order);
>> -	} while (!page && order-- > 0);
>> +	} while (!page && order-- > min_order);
>>   	if (!page)
>>   		goto out;
>>   
>> @@ -111,8 +129,7 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
>>   	 * shrink so no re-encryption occurs in dma_direct_free().
>>   	 */
>>   	if (dma_pool->cc_shared) {
>> -		ret = set_memory_decrypted((unsigned long)page_to_virt(page),
>> -					   1 << order);
>> +		ret = cc_make_shared(page_to_virt(page), pool_size);
>
>
> cc_make_shared() is "if (!cc_validate_transition()
> set_memory_decrypted()" and all the checks in cc_validate_transition()
> seem useless as just above cc_shared_round_size/cc_shared_granule_size
> were called, and then memory allocated (so page is valid) and so on...
>

The sequence here is
__dma_alloc_shared_contiguous()
	cc_shared_round_size(size, &size)
	page = __dma_alloc_contiguous(dev, size, gfp, attrs);
	cc_make_shared(addr, size)


I wanted to avoid using set_memory_decrypted() directly here and keep
the calls within the cc_shared namespace. If the additional validation
is a concern, I can add __cc_make_shared() that skips it. I guess the
overhead is small enough to continue using cc_make_shared() for consistency
and simplicity?

-aneesh
