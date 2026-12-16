Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406553;
	b=nPTCpGaC0xQm53/5Jyz5g1jO3smoXcogI4jH8jTnmr9tgQTWREqw00sbFZEP4ZhxcF0j
	 Ztl4NCC2Kwaa4m9vQJF439/S5+LpBNnOYZJV66sR5ZSJ0I69hP8ua4LjWE2QN0e/94V+a
	 LqwjylysoDHzq6qJYyZFLtW80DtN9xCln8fJC5rdY9jKj4807xNz5sWbkE+Nfwn/N5upm
	 39VKFEkQOnFrfBPKzfC7Nea5yDQ6Qgi6blGo8ckw+61mBCdRC4vwqlcQsLZbhNofgfvuF
	 kupgPTQ7zzfN7qm6ihKUp+A/JE+JQqZRWv+3CHlon+QMVXfyIdUBKmzA+qHM+8Ljpsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406553;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=ntKXHdzgINh4BGig0FkiJmrCOZ5FBfY0ag3MD1D+JwU=;
	b=n/FwheJNFO42wRxDZoPU68/j5ohIURcgZK+wAZaaq7dvWgUqxzGItsW/kAB0Mg8+SIo5
	 TGzpT0CwQ3wN7g+vWttfEORCuHMMbVwBUV5JJc76Tgd5fnPBtYvauVQxIpjPk5ADjAKPY
	 u4CaZHakMcYJga4pymnptk2tFGlwc3iJ8xTRkrcOf+FiMDrCLH/8fDlBMx6zKD1Y13GsO
	 mn/9IKhrmlwPq0zp0v0a3okN9p47azCLDqXdYksJX02XiWLgAoUlLBzZrY2Aw3zs03Dvr
	 0KptL56hIAEl0SYvqNPlId5wG02fgx9LaIMDR5fGnQJYvvOgoiOjngcGtP+yPTnC4vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jthAPHOB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7070606A324;
	Wed, 16 Dec 2026 07:35:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jthAPHOB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3157D1F00936;
	Wed, 16 Dec 2026 07:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797406553;
	bh=ntKXHdzgINh4BGig0FkiJmrCOZ5FBfY0ag3MD1D+JwU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=jthAPHOB/EEaMX4R84ygxDHedAEjKrjfKLwddr7Nl0dBovAYwTu0FrP4Hu4oHhVkA
	 jQH53DSnHdMD/twhy9c3mJUOO8ar7Sd79S5sxMv3qOzHMKyPwEfzdNbS9lQKFJyTL3
	 x/CJdZOjrB7EBNrxtN7HXShkwPEz++YfJZnuCqCn2QOetEptNByUeqlXN9TY5pm+LE
	 N+AvR/UZOFbgSYAO6MVKs0M78H+es9RO0B0PFhOnFHsseK+DuA8lLGgfiMcepfnM7I
	 VDoHJfQlzwN5KpoDVq7huCQyQui5xMqGDDmZwNxvKIsvkH8TrMAJRu4sNvioi8EY2U
	 lWk0Z2prVFtow==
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
In-Reply-To: <305d14a8-a67d-4ec7-8fa7-574633e03758@amd.com>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-24-aneesh.kumar@kernel.org>
 <305d14a8-a67d-4ec7-8fa7-574633e03758@amd.com>
Date: Wed, 16 Dec 2026 13:05:35 +0530
Message-ID: <yq5ah5gdk794.fsf@kernel.org>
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

 [ ... 117 lines skipped ... ] 

>> @@ -496,14 +508,16 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
>>   		swiotlb_adjust_nareas(num_possible_cpus());
>>   
>>   	nslabs = default_nslabs;
>> -	nareas = limit_nareas(default_nareas, nslabs);
>> -	while ((tlb = swiotlb_memblock_alloc(nslabs, flags, remap)) == NULL) {
>> +	while ((tlb = swiotlb_memblock_alloc(nslabs, &alloc_nslabs, flags,
>> +					     remap)) == NULL) {
>>   		if (nslabs <= IO_TLB_MIN_SLABS)
>>   			return;
>>   		nslabs = ALIGN(nslabs >> 1, IO_TLB_SEGSIZE);
>
>
> The loop is trying to allocate 2 times fewer memory on every iteration
> but swiotlb_memblock_alloc() bumps the nslabs to the granule size if
> the requested memory for nslabs is smaller than
> cc_shared_granule_size()). Hardly possible in the real life I suppose
> (although I am considering making cc_shared_granule_size() return 2MB
> on AMD) but confusing, do I miss something?
>


No, you are correct. Once the request becomes smaller than the sharing
granule, reducing it further does not necessarily reduce the backing
allocation.

In the series, rounding to cc_shared_granule_size() is internal to the
allocation APIs. Callers retain their requested sizes and existing
fallback policies. After a successful allocation, callers that can use
the additional capacity obtain the actual size with
cc_shared_alloc_size().

The dma-buf system heap is the other example. alloc_largest_available()
tries the existing candidate orders even when rounding produces the same
backing size. Those attempts are still useful because the final fallback
allows reclaim and does not set __GFP_NORETRY.

Other examples are atomic_pool_expand(), which reduces the requested
order, and the SWIOTLB allocation loops, which retain their
IO_TLB_MIN_SLABS limits. swiotlb_init_late() also bases remap retries on
the requested order rather than the rounded allocation size.

So these loops still make progress through their requested sizes or
allocation policies. However, as you point out, some attempts can
request the same backing size after rounding.

-aneesh
