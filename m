Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101547;
	b=3pDLgzzlTipnyZfu9NgzN6m4Lbk4s3IJm2n9XKn1C9dnXqpztitZCriksPt8Ya51UHdV
	 hYznwYioSKghfyQaOcLItOwvD3scZiyzAxejWGE1aaum/i/WiuwQW/ZkSSbUPdbcveUcj
	 98BPul0qQccfFcm/tSl7rii5v1DiqfvjFlizH4zJnlbPFZYLoWDRfEhNXOTJ9NNUVKGjY
	 Ehzytvl62EXN12qNQJPDakjzO/Zik469ce6V8TF1iZ0wGEzjjJkY8qOGPt692SBFa5hff
	 iC3467vC7Y4aC6q/dMyqRun9/hUNjOFk7HYSgQAKOp0bHrovQ48MfZOHSWpWCxPQJiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101547;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=kgkf5YMfM1as9R1fRiS+3a4JtuuBI00TDJbI8jjmE0s=;
	b=Owg3JvQzYJtLnSFPGkV5fWacSQZp7/pDJZ3m1pA0stnWXPIF/76GT4daHj/3AlStIL+1
	 oVaIz9vQO3uT/sno5Oto6PoDDcYom/mGIDwlLheHsaWsYOlWwsaA+9LYrNov2C4pUrtXy
	 hlueA94IYSHgHYNx5LK3YIYTEQu5jA3L72VDKK6k40luDEA3XXgGuM1vANzrvHU7NhphO
	 06rFQhDk+aBKMDzMrYIiDDO+xQDFECsoRyJDYGt/jivQanZ5sVtjnIhcDLvNjYLxfVCx0
	 Zd9YjAkWicyDxDNutkzHo9gnJXmFUjQYASXMu2gomr2YTsEgJA5Tui+DbEyjtCXJGjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QsaWfFcg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 621A7606A31A;
	Thu, 24 Dec 2026 08:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QsaWfFcg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A4881F000D9;
	Thu, 24 Dec 2026 08:38:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798101547;
	bh=kgkf5YMfM1as9R1fRiS+3a4JtuuBI00TDJbI8jjmE0s=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=QsaWfFcgYcl5y8187nZUkiVg3t0YM8nen6yPQ5vK9L3LLCeee20Gj5IAXbNCZdtmH
	 dSWAb898vAKa1+2oWKpb0aUZjt4PKNH3uf5cUqjvO1dlT/rPlbUtxKZC2tG39aQ29c
	 +PjowSNePfILCIR8GYO7+I+Evf8pJv4pDXo5c20jQ2R+BH1grL1G7ZZiIPn6G67nkD
	 /SupwUr0k+8QdV9YTrzjoQQ+BsDYXDCueYjTQ31unFSAxGFPLPq7lpjgOxQhsyqOIb
	 i8rNgqfvlypMbScaUS1Ysc7RgIn4EUZk2HAc15/+1YO1Umc1b8bc7Yig0UAsa71t5+
	 vUHbMT0NJv0wA==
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
Subject: Re: [PATCH v11 23/23] swiotlb: Make rounded shared pool capacity
 allocatable
In-Reply-To: <69043123-0cfb-422f-9452-54e1ab3545b7@amd.com>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-24-aneesh.kumar@kernel.org>
 <305d14a8-a67d-4ec7-8fa7-574633e03758@amd.com>
 <yq5ah5gdk794.fsf@kernel.org>
 <69043123-0cfb-422f-9452-54e1ab3545b7@amd.com>
Date: Thu, 24 Dec 2026 14:08:52 +0530
Message-ID: <yq5ah5g33wf7.fsf@kernel.org>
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

> On 16/12/26 18:35, Aneesh Kumar K.V wrote:
>> Alexey Kardashevskiy <aik@amd.com> writes:
>> 
>>> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:
>> 
>>   [ ... 117 lines skipped ... ]
>> 
>>>> @@ -496,14 +508,16 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
>>>>    		swiotlb_adjust_nareas(num_possible_cpus());
>>>>    
>>>>    	nslabs = default_nslabs;
>>>> -	nareas = limit_nareas(default_nareas, nslabs);
>>>> -	while ((tlb = swiotlb_memblock_alloc(nslabs, flags, remap)) == NULL) {
>>>> +	while ((tlb = swiotlb_memblock_alloc(nslabs, &alloc_nslabs, flags,
>>>> +					     remap)) == NULL) {
>>>>    		if (nslabs <= IO_TLB_MIN_SLABS)
>>>>    			return;
>>>>    		nslabs = ALIGN(nslabs >> 1, IO_TLB_SEGSIZE);
>>>
>>>
>>> The loop is trying to allocate 2 times fewer memory on every iteration
>>> but swiotlb_memblock_alloc() bumps the nslabs to the granule size if
>>> the requested memory for nslabs is smaller than
>>> cc_shared_granule_size()). Hardly possible in the real life I suppose
>>> (although I am considering making cc_shared_granule_size() return 2MB
>>> on AMD) but confusing, do I miss something?
>>>
>> 
>> 
>> No, you are correct. Once the request becomes smaller than the sharing
>> granule, reducing it further does not necessarily reduce the backing
>> allocation.
>> 
>> In the series, rounding to cc_shared_granule_size() is internal to the
>> allocation APIs. Callers retain their requested sizes and existing
>> fallback policies. After a successful allocation, callers that can use
>> the additional capacity obtain the actual size with
>> cc_shared_alloc_size().
>> 
>> The dma-buf system heap is the other example. alloc_largest_available()
>> tries the existing candidate orders even when rounding produces the same
>> backing size. Those attempts are still useful because the final fallback
>> allows reclaim and does not set __GFP_NORETRY.
>> 
>> Other examples are atomic_pool_expand(), which reduces the requested
>> order, and the SWIOTLB allocation loops, which retain their
>> IO_TLB_MIN_SLABS limits. swiotlb_init_late() also bases remap retries on
>> the requested order rather than the rounded allocation size.
>
>
> May be make IO_TLB_MIN_SLABS = max(IO_TLB_MIN_SLABS, cc_shared_granule_size()) ? thanks,
>

The intent, as mentioned in my earlier reply, is to keep rounding to
cc_shared_granule_size() inside the allocation APIs. Callers retain
their requested sizes and existing fallback policies. After a successful
allocation, callers that can use the additional capacity obtain the
actual size through cc_shared_alloc_size(). Allocating more than the
requested size is an implementation detail;

Using a granule-aware minimum would avoid some repeated attempts, as you
suggest. I would prefer to keep that as a separate optimization rather
than make callers depend on the rounding policy as part of this series.

-aneesh

