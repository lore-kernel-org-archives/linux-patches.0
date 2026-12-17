Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522362;
	b=sT1vfrq5bYmwJdc6uY2p7YvGUCP6ycAI5ReFwDaIqRVYAhL3szd7Il5kTtBQxFDk3d76
	 YL7qtvFuJI54p3GEOIC3HOLEhenlQUU51rP/vhw9WQ/fegcvBme21YwDsIybeBLDxsiHi
	 rbg5+OR3AmcSTJ5Dgl2zJx9XgXsYPrv4rXNc4TcWdX7MM8HxuN7M4777WzgzxPh6XS0Oz
	 /UMoGuCKtQ/x8lGC2dxPic+dktJDILOb9vzgvJJ28CTWGgbWPl/Zu+Mp4N1143UIknx3q
	 DyeXw2lry3VDV0ZAegRG4T00mw988RpKHQdwKbrOve8+KnevgVOlyRap2dUOLIzEn3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522362;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=heunJ5Xv6UVzC5guhstnr4glj8rpCgDTKmDU/ZrW6hY=;
	b=BYgIqbkfzjuAKABRK416wCujgtKTMe75qF6/MYhwq/w/3wlux6hGzYUVa6dCSVzWDkR3
	 aPyzh+apEt+T+PL4ygbEkqYSK+tTo7g+Bd/JCeUWjBBcUiVmLoaP8WLYtH83Qygzsspeo
	 KPh4zUf1r14TIoi7waKVZzxywrUk7HWhbgC6SgKQDXB8NNkpkgiG0sGTJdhmv4uXhI3Rn
	 K5pkzsG9HNqw+x2jQMZl0twBrL0GvHqiOoW+2vwAhi2tKE1QFvueSggiHMWu6G9nv+EuA
	 LrQsmPBpZBF/fP4VStkAVgkkGUB0X1NuIwKGElCp17EGT7MYY7UzMH3SObzcNXY1dyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D68P1CIj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 356E7606A323;
	Thu, 17 Dec 2026 15:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D68P1CIj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D4861F000D9;
	Thu, 17 Dec 2026 15:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797522361;
	bh=heunJ5Xv6UVzC5guhstnr4glj8rpCgDTKmDU/ZrW6hY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=D68P1CIjikHHoRqMD55VBriixpjr9W+eMXKaWt1IoSIxBienPYrtWOHGjKN8EaWxd
	 Q8v0Nr4o9TnQS/Siie8gDX+D+o4a0JPf3pPp8JiyvmjYDhpI2nEU9fGjlE1k6wOAko
	 9tVG3ukhN2LPK8knPdUoCzPgflhXTNFQd6ZWy2xDOjuBufUGCTYUN8/tI25ZXohIvU
	 D1FLZqfjBYRuOa9bAJtn+I5vkpAqXHTMJt7/SHBuEXSzjYYnzloBQXUp4wBs0oWNk3
	 3+Ch5ubSEtNqplLpbc7QNfLnPvVuATv8TO0E4sVUKowz9p7LSunuajhkitwxwnomsH
	 zUOBe+W4X/ZAA==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>,
	linux-coco@lists.linux.dev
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
Subject: Re: [PATCH v12 00/37] coco: guest: Add a shared-granule allocator
 for host-shared memory
In-Reply-To: <00e6c54c-3529-426d-9b1e-e122a8a6de20@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <00e6c54c-3529-426d-9b1e-e122a8a6de20@kernel.org>
Date: Thu, 17 Dec 2026 21:15:45 +0530
Message-ID: <yq5av74rj4gm.fsf@kernel.org>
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

"David Hildenbrand (Arm)" <david@kernel.org> writes:

> On 12/16/26 06:37, Aneesh Kumar K.V (Arm) wrote:
>> 

 [ ... 300 lines skipped ... ] 

>>  mm/Makefile                                   |   1 +
>>  mm/cc_shared.c                                | 245 ++++++++++++++++++
>
> Looking at the diff ... this feels misplaced in core-mm.
>
> As discussed off-list, it's just a coco-specific wrapper around the basic page
> allocator interface.
>
> Is there maybe some place in drivers/virt/coco ? Or if that's for some reason
> not doable, something new in virt/coco ?
>
> Long story short: I don't think core-mm should be involved in this :)
>

How about moving the allocator code to drivers/virt/coco/page_alloc.c?

-aneesh
