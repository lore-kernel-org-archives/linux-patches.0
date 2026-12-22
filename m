Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938402;
	b=HZPK3mYbnOY/jvAU3R4FvBv3R6bpn6PFQqvIAVM/gNBBwxWszcsPaS3WLDYWgNQZygcC
	 0qnkMtGT7WrPGBOa+rR6uxV7EizvCLqsRPV/f0VuoOXjE6um9edl6K2OO1zPx0s2QRT/y
	 p7A3Zp2h3deYnSg1HtvnJRrf9FDs8Ei5VtktnLZLlCxBUutUmpA9hFYUbN2tDymrwJnHQ
	 G17DRi/4yXSyRwafL9evXUj3c8fCk1wROTBKEiub6d0r4Br0n5woid/5Tgc+OcTUOWkzU
	 fK4pR1vCOxEsqipkIVSX/S9a6nAdMfgqF6moswbCNIknbn12b4VEIsrcn5qhCpWH2eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938402;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=WtzH+uxcNerC50zHRiqhJtyQlk9ufHiOreitzPfDAWc=;
	b=QbAZ1QxCt3bNJXYxIrZ0hizDaRzgy4L5ZtKWljxY//eGv0PhcmkxtDCJhq6v/ASzf7K4
	 3OoV2cjpqY9ZN1EUW8moPrJcRuLX/IcGV/0bOQc3mxoEkvh3YyfnVEii33r1T3i0FKnD7
	 SkPHhQVI1UuBaV076rY5VtHj9B98XU1S0omfXU8jtu82gUmpv73VY4E6/PsMTXRLOjc5S
	 CQ++5DdWAX0mUo52l04IU22kgwuK1rieCCqiuQJ5d2kn9faKbVV0ADYI+OH+K8BUlTEm8
	 OY25wF5DHdE4XCPkQ6vCS7TCLHkzImHF97m7T8Tmo6AiFi6CO1e52fG8UENTMe7jAww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDEzUaBR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4131606A31A;
	Tue, 22 Dec 2026 11:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDEzUaBR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E0591F000D9;
	Tue, 22 Dec 2026 11:19:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938401;
	bh=WtzH+uxcNerC50zHRiqhJtyQlk9ufHiOreitzPfDAWc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=kDEzUaBRjzPmEOZYFlAY3bS7SlSmRJ8QkwcU+pVAix0rBtZsSWnG0eW0BDYX4ZB82
	 7z/OnroeXhFfAm1rvqzxrsmAU4Yir6GS3qeBQBb/G/iYy2+9B548A7ZeV69DjswfBr
	 JXn1JUMjfLNhItNZUHWPpPhzL/DQdfyjQmaNWPDTRCTDA+YdGFUeuEsTO1t2pA0Co2
	 X9AJQD4+Iuj/etL4nNWfAFkhiNtBSGwqiNeqxxgjObt5HW7kPGtCAlIeqkn7id8iH+
	 hH8FAn2B/TIZ4fza91gtH4UBGbqYTcNdQn43EjrROSzMU0MisQzlVPwGMdZ+Wi0cFJ
	 UAF7iH/u+WNOQ==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, "Reshetova,
	Elena" <elena.reshetova@intel.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Alexey Kardashevskiy <aik@amd.com>
Cc: "Hansen, Dave" <dave.hansen@intel.com>,
	Borislav Petkov <bp@alien8.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>, "Edgecombe,
	Rick P" <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, "Cui,
	Dexuan" <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	"x86@kernel.org" <x86@kernel.org>,
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"linaro-mm-sig@lists.linaro.org" <linaro-mm-sig@lists.linaro.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>,
	"kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
In-Reply-To: <921fd4ef-4241-4fb3-965f-0ef70bac35e5@arm.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
 <785450e3-7cd0-4ed2-99d6-85abb82d4b9f@intel.com>
 <bb45d726-52d9-47c9-ac91-9083bd88bdfe@amd.com>
 <20261221151744.GD130723@nvidia.com>
 <IA0PR11MB83027546D22CB22D699D4710E758A@IA0PR11MB8302.namprd11.prod.outlook.com>
 <921fd4ef-4241-4fb3-965f-0ef70bac35e5@arm.com>
Date: Tue, 22 Dec 2026 16:49:45 +0530
Message-ID: <yq5awlp1k1f2.fsf@kernel.org>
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

Suzuki K Poulose <suzuki.poulose@arm.com> writes:

> On 22/12/2026 06:15, Reshetova, Elena wrote:
>>   
>>> On Mon, Dec 21, 2026 at 05:27:28PM +1100, Alexey Kardashevskiy wrote:
>>>> I'd add that there are two distinct cases for zeroing 1) hiding
>>>> secrets or 2) getting guaranteed zeroed memory. And 2) did not
>>>> really work but everyone knows to not trust __GFP_ZERO so we have
>>>> memset(0) right after conversions all over the place.
>>>
>>> What? That's not true at all. GFP_ZERO works in the kernel.
>>>
>>> When we have an proper allocator API For shared memory places will use
>>> it with GFP_ZERO and it better return 0'd memory back. We can hide any
>>> arch optimizations here about how many zeroings are required inside
>>> the allocation. For now we should zero during allocation and zero
>>> after set_memory_decrypted in common code. Does TDX require zeroing
>>> after set_memory_encrypted too? Or is it safe to read from that kind
>>> of memory?
>> 
>> On conversions from shared to private, TDX Module will zero the memory
>> during TDH.MEM.PAGE.AUG so that guest always gets a zero page when
>> it accepts it. So zeroying it not needed in this case.
>
> For reference, on CCA, when a page is converted back from Shared to
> Private, it is not guaranteed that the contents are zero. RMM spec
> calls it "UNKNOWN". It is certainly scrubbed, but not necessarily
> zero. So, a guest would need to do memset()
>

In the free path, shared-to-private conversion restores pages to private
memory before returning them to the buddy allocator. That path does not
require zeroed contents, so an explicit memset() is unnecessary there. A
subsequent allocation requesting __GFP_ZERO will zero the pages.

If a caller instead reuses the converted pages as private memory and
needs zeroed contents, it would need explicit zeroing. I don't think we
have a caller that relies on shared-to-private conversion providing
zeros.

-aneesh
