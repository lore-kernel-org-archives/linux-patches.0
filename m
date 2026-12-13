Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141825;
	b=PVkOXWLknbzQJ3JeZK87hEVeIczljfuCYTGJI1mg+BMI96DYeRe5i1+KRZdaJKwQd1yb
	 ZkQcgCu+9oWgEc53gYt6d9f5Akv+QvL+h2WKBQw/GKN1/IbafIuPM5RkzgKkYzMGdtH/9
	 ELcZP/pA0qz+bRZU60MBcr3pMWBBR0t1n0vWf1pDeaR8BkyGfdwdYDNccP1nSP+wtu+Qk
	 Bj16U3JG6NV/1kVCCPFL+3HjDRVR+a9H9aN5qtPOMGBFL1zdFRdT4SAzlgdZ2mTzIOvYI
	 aXW5xwxi5vfCdzr/lmuLguSE32wCygEJ+PCE7B49XAZCr/8zyRl7hbInRLHM8QrmkHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141825;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=rAvwSMfU59v0UskX4PSwUfvMdZIGlYHIYT+9Gfhogsk=;
	b=x8//kjQQt/yi6riFaxeJLSd6JFT51y00HaVGUdc8nzDpzfLqNfk3eYiKpifp1kCAjuxq
	 cOC6XT8uq3LPdVVU+EuE94jWQ8K1NW/KSeQYmuJUncKsgkQHMW9BoRHfGtbNXPjnxc3aV
	 t1ox1x2KezzDlgG3vpn7YqwpTPxNf13UUf/FzYemudT3Ab37ve4D88kmuPFqcq8/+U4kL
	 Bc7mKQgts1FY6fsPhRRxyqvdmXnTgybUko1ZdBYvde3AcXIVGlr+hPX4OwBVXYMB8IfeL
	 zVR+Dpwhtvm71dmobIZKyBC5Qdo1+R05F3HPfdsRAGa2HmW36cgixNe45ufRNhG3GHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYKxaAGB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D450606A31D;
	Sun, 13 Dec 2026 06:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYKxaAGB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EB341F00936;
	Sun, 13 Dec 2026 06:03:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797141824;
	bh=rAvwSMfU59v0UskX4PSwUfvMdZIGlYHIYT+9Gfhogsk=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=JYKxaAGBWn9q5hVesmAtG+P9mydKdfpkE1HU0XPmp6tWwi1m+HQHhSlB5FGShMdXj
	 mMEimcnmsURFHnYKYkmSWPRaEnHA8e1AHxR8IOvKYxszvuVNsNPq6GaYdIkS4pT1+F
	 ybw9NuyE1YBvSi0hWMG8nozZpb2aBrSRuOinCREFv5MiBHF09W+4QcUBpFMPkTS1nG
	 9rV5jd9uEiCbKfEvaVFtR9mJyhCnxAtTVOA+AML5La3HiWqR1clqKmhF/AViW6+TY7
	 wuqFYXLA9/43T7qkT+QiTdpqneuX830qym4tKzFG8D6NxvcQKFJVKWYMfGoFg7KjEn
	 VbPhI8BkYdATQ==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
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
Subject: Re: [PATCH v11 07/23] x86/mm: Clear memory after successful
 decryption transitions
In-Reply-To: <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
 <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
 <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
Date: Sun, 13 Dec 2026 11:33:28 +0530
Message-ID: <yq5acxr5ra33.fsf@kernel.org>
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

Borislav Petkov <bp@alien8.de> writes:

> On Wed, Dec 09, 2026 at 12:58:32PM +0530, Aneesh Kumar K.V wrote:
>> For x86, clearing after __set_memory_enc_dec() succeeds ensures that the
>> final shared mapping contains zeros.
>
> Sounds to me like something you decided. And you're changing the behavior of
> an interface which might not need to zero the memory. Instead of adding the
> *choice* for callers of that interface to make and not touch existing users.
>
> Or better yet do explicit clearing calls where it is absolutely needed.
>
> So no, not what you're doing now.
>

We discussed this previously. The zeroing is an intentional API contract
change based on that discussion.

I initially tried making zeroing caller-selectable with CC_SHARED_ZERO,
passing the flag through cc_make_shared() to set_memory_decrypted() [1]:

set_memory_decrypted((unsigned long)addr, size >> PAGE_SHIFT, flags);

The followup discussion suggsted always zeroing in the backend as the
simpler approach, with a separate API for content-preserving sharing if
needed. No in-tree caller requiring preservation was identified in that
discussion [2][3]. We can add a separate API to cover that requirement
when a caller needs it [4].

You would also notice that, by the end of the series, we have very few
code paths calling set_memory_decrypted() directly, as we move
allocation callers to the higher-level alloc_cc_shared() API, which
zeroes memory by default.

Having an agreed contract at the API level lets us remove redundant
clears. Otherwise, callers needing zeroed shared memory can end up
doing:

alloc_pages(... | __GFP_ZERO, ...);
set_memory_decrypted(...);
memset(...);

[1] https://lore.kernel.org/all/yq5aa4p82sqt.fsf@kernel.org/
[2] https://lore.kernel.org/all/arOspFxWZ1DjgcAr@arm.com/
[3] https://lore.kernel.org/all/20261116140259.GL2532299@ziepe.ca/
[4] https://lore.kernel.org/all/CA+EHjTywWTaKLtM6OPF_0ETv29-m8JsHdvF3BeW9Xa=h713eEg@mail.gmail.com/


-aneesh


