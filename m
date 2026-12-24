Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100818;
	b=Td3/QMEdiXv2mdguer6Q77Yp1aPsx0KOTCcyD6dA3LaLidI+YD1d0ukyX+1nNQsogxN1
	 CqhZiWEW0gBKbtdW/zQIQV/L4UwpXT48KV/phceX3g9cAzD3Wome1zcEuV+42g3yedjL5
	 Ra9B5JoUSGiCUQOiMRnQxLUs9o+9VWyUOzPu8vJKmRFUSmlPDx6UH48/LwUUq8Zm8QeV3
	 WgepjB6gbx9WR59SDmq42b5tpCN/4B6cXZu4PLieNS2vqRX3wsy0h+pVYgQVoND+q2u0O
	 TlmeaBvDA/ogAHJhnDAov2IVHJ0bp7cRogU1Im0jjhKMkQuwv4Ubhm2dgJFWQc2HPDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100818;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=REZidI2LU9Epm3ytDC3IWSZJEfopR6bRB4rDar2Hrk0=;
	b=HNpdJg8LQ1NeE5WLXxQxEWg5Q1dQc8RliWaAMTCwzJCuEwzf6+uiG0qc0w133cdBqi+W
	 ucAu7yAVSPxyaSXAK/GavuhfgFrnT836nYtX40vbKKR+j3W5YLMT7f2Rin2odhBSF5Dk5
	 XhTtTpOxOT6fLOJipRFYD4+qwbZHj1rzNHeneAWpb+HFsJds7kUTM8B75rfiwExtjPDH1
	 cTNVNKvRMqCFcQ7N4F2pyDPV7RlsKoenSs7RyEYi40m4NCUVB8fup7t2wAY/wzKantEYq
	 mn2HCEJ67s18B0ZqbIjzo7hR0m+vMB9mpxaEGtu5noB/um0m2ylekWpHbRcwUd7a3hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abVmyLdL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B77F606A31A;
	Thu, 24 Dec 2026 08:26:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abVmyLdL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B96261F000D9;
	Thu, 24 Dec 2026 08:26:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798100818;
	bh=REZidI2LU9Epm3ytDC3IWSZJEfopR6bRB4rDar2Hrk0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=abVmyLdLwBKJHnNfRLuN7KemETvUf99WsPUFjke5EWD2f1pSHXPy7fg+ZYi+oOIaR
	 vUl6z5khUu/zcHnHts9rtIGAgS5sALKhmpxAG+2tC0OUIm3sLDiecquBgbdXhZ+nM1
	 b5Ak8IKYlRykN43kEEsXCfS6E0yPixv1+thqtv6RiG7UYH5Om0vciWRZUouPX5sKr5
	 GXpnyvpV+rWgk0buRnjNYDwFaU7M+ScD24qcf9sbHirN+oOLSz8IEkNDEVp79BjbQD
	 0qvXZTxvuUSLXS82Z2LDBBd8Jam4DGmOuSqhZc5tgBsI/H5WEGgiCAWfLGUNrMDhhY
	 xCfnt4xF+tVsw==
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
In-Reply-To: <2929e574-d04b-4cc4-b618-40f5f0aee83d@amd.com>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-17-aneesh.kumar@kernel.org>
 <244c7754-f82a-4e9e-97b2-b00bfac28afe@amd.com>
 <yq5ao6alkazv.fsf@kernel.org> <yq5ald5pk82x.fsf@kernel.org>
 <95fc9bb4-bafc-4ef8-934e-5239eb5c0912@amd.com>
 <yq5a1p7gjsga.fsf@kernel.org>
 <2929e574-d04b-4cc4-b618-40f5f0aee83d@amd.com>
Date: Thu, 24 Dec 2026 13:56:43 +0530
Message-ID: <yq5ajykz3wzg.fsf@kernel.org>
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

> On 17/12/26 18:07, Aneesh Kumar K.V wrote:
>> Alexey Kardashevskiy <aik@amd.com> writes:
>> 
>>> On 16/12/26 18:17, Aneesh Kumar K.V wrote:
>>>> Aneesh Kumar K.V <aneesh.kumar@kernel.org> writes:
>>>>
>>>>> Alexey Kardashevskiy <aik@amd.com> writes:
>>>>>
>>>>>> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:
>> 
>>   [ ... 141 lines skipped ... ]
>> 
>>>
>>> Back to my patch, I thought since we say "SWIOTLB is always shared",
>>> enforcing it right away would be easier to follow.
>>>
>> 
>> We currently use shared SWIOTLB memory in CoCo guests, but we track that
>> explicitly through io_tlb_mem::cc_shared. I think DMA addressing should
>> follow that field rather than assume that every SWIOTLB allocation is
>> shared.
>
> sure but returning modified attrs from an allocator is just weird imho
> - the caller asked one thing and got something else. thanks,
>

Another option is to reject allocations from a decrypted swiotlb pool
when the device's allocation request requires private memory, instead of
changing the requested attributes to match the pool.

The pool's cc_shared state would then have to match the allocation
request; otherwise, the allocation would fail. We do this already.

struct page *swiotlb_alloc(struct device *dev, size_t size, unsigned long attrs)
...
	if (mem->cc_shared != !!(attrs & __DMA_ATTR_ALLOC_CC_SHARED))
		return NULL;

-aneesh
