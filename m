Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441061;
	b=d2hnaWM4gMrI99Xy8G4QVgIIIwBTOinveewONvL5KQ4daWHhS0WW2DDjtkUeFRHoLs+2
	 8x3WX52x7LGJBkn4HewN/cmeZDfVXWegigf9WYHx/1or2A1NFWIP/0VEkpKUk804U/G59
	 8NGJ0NW7UjPzygY5eoF1fqXeFbjfm/njf4RJBz9I7zfjTopin3sDyRoCpwWfPWRWmIhlD
	 VwrGhhBjKMuLeDGne2C1vuNhg12Tvqq3UIJJwMf5A37IcLTQekxBzgTMl8Bbz+Qjwc1k+
	 CaVYm8cN0cbWdV/X9TjuujBtzplhPoe8JUAgmCzr6ng65XobJEqGHIlN2dI/R4nfP9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441061;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=KjMUK32sH8FLfSzVcmjH57glqO616usCVzEXVNVsDUc=;
	b=bOkL7J4gekl8wEQ2NxdYokoj7kSiFbDC5M+Q4TLimABKR/7QgUMZSiQPj9O+y0ATa6Kk
	 1G1SHSQ7jjfkPLp79x33mQVtIb/IWlXZbrDn3dOvs41kc0nZYImubiuSTx9iKtGTnEaFj
	 87QdFTRZam73ANi8u8f2D22in+kyak9+71ORoS/u0NsgfECqG+OqdyJ3XzIa1VZ3wA3wN
	 fRpbi34k+3dz1BT8QAW5QjAYX780FBPie0kY2bfNKQEtR+AhaAWUwgieEfwqEuu3pCTId
	 pS4kDoBa+OPiiO9JFEerOxjQTabehEGscpiDe4HQA5yUoBf0pjKqDGbIf9N1I1jFhKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8vhG7SY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34723606A322;
	Wed, 16 Dec 2026 17:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8vhG7SY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 733F01F01562;
	Wed, 16 Dec 2026 17:10:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797441061;
	bh=KjMUK32sH8FLfSzVcmjH57glqO616usCVzEXVNVsDUc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=B8vhG7SYgjZtM2kkhVuZ6r7glZWy3NhRkQqLfpNzEZKfPXOhCvUQyWUqu4ZvWgm6q
	 4dO5PhW1k1xs6AEGYhy4HESRjCT/xPim6dYsr7IlTfMJSzapBbtFcsy3Zk9IkjtYkL
	 yYBCiQAc2PpLLgvn6+SlAzjq2BQCzOUZrs65Zj3k9B7jPApK/MUm0b3OYnkSyX/l3Z
	 sfJI+Yonl5OsmBzpmQmFcKOfye7c5bDmuYboaBy+ERaOGjJGE+y4VAuEAyi1Xom/17
	 U90MXY2ISu4gDI4Hn0IT5WnQYSEygSiV0qiHw00frci+eLAcNZ+pqKYVpPlnHoRAQx
	 pkmtEV+P1XCBg==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Dave Hansen <dave.hansen@intel.com>,
	Borislav Petkov <bp@alien8.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jason Gunthorpe <jgg@nvidia.com>
Cc: linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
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
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
In-Reply-To: <c099624c-0337-49fe-8cff-efecb3d03f58@intel.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <c099624c-0337-49fe-8cff-efecb3d03f58@intel.com>
Date: Wed, 16 Dec 2026 22:40:43 +0530
Message-ID: <yq5a7bh9jgmk.fsf@kernel.org>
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

Dave Hansen <dave.hansen@intel.com> writes:

> On 12/16/26 00:35, Aneesh Kumar K.V wrote:
>> Catalin/Jason, any opinion on adding arch_cc_make_shared() with this
>> zeroing guarantee and using that for CoCo private-to-shared conversion?
>
> Aneesh, something is wrong here. I think it's because this series is too
> big and trying to do too many things at once. It's at v12 and on its way
> to v120.
>
> This zeroing stuff should be its own series.
>
> When you do that, it would be nice to have a single, coherent list of
> all the implementations you're trying to cover plus their required and
> desired zeroing rules.
>
> I do agree with Boris that the current implementation seems to conflate
> the memory allocation *user* need for memory zeroing with the platform need.
>
> Also, I suspect this is trying to prematurely optimize things that don't
> particularly need optimization. In the TDX world, for instance,
> converting a page is a really heavy-duty operation. It's
> slooooooooooooow. If the page was cleared twice, nobody would notice or
> care.
>
> A _simple_ implementation might be to do the pKVM-required behavior
> (clear before convert) universally. It wouldn't be optimized for things
> like TDX, but TDX also wouldn't even notice.


The API I am adding, alloc_cc_shared(), need to guarantees that the
returned memory is shared and zeroed.

That means we need a memset() after set_memory_decrypted(), because
memory zeroed before conversion may not remain zeroed afterwards. For
pKVM and s390, we also need to clear it before conversion to avoid
exposing private data to the host.

So one implementation could simply be:

    alloc_pages(gfp | __GFP_ZERO, order);
    set_memory_decrypted(...);
    memset(...);

with the usual error handling. Is that what you are suggesting?

Another option would be to add a __weak arch_cc_make_shared() that calls
set_memory_decrypted() and then memset(), as below. We could override it
on s390 and arm64.

int __weak arch_cc_make_shared(unsigned long addr, size_t size)
{
	int ret;

	ret = set_memory_decrypted(addr, size >> PAGE_SHIFT);
	if (ret)
		return ret;

	memset((void *)addr, 0, size);
	return 0;
}


-aneesh
