Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410138;
	b=kopZW3SMsfhuCbwhYA9Xv+yMZTfLuNSzDMGqAUm5pbAu8SfgxaqIaJs+/59kkyVWBFmQ
	 pAEyLOKxZRusNWcBTZ0ciA1dXMuXUst6mH9qiPrW2FcRH3mxCLbgvzUul0pKjFQQ5vx1z
	 ESj4EgYCFB0ioQGbinQKul7V+wp41Ho3q3dr0+xz96Yr2euHIxrHy58p5G+aWu1+wPKoX
	 sNrMeHlCWJuIqVAS20/CwieWjk8ssa1Rnkk3m6Le4VDmiBouktq+sQnN/nKAfHdCsSmbC
	 5yVZd2oQxnZe3kanL/xcm4IyvxIgYUu90bB93o0Hn0/KID3VOos4UcK3HRD6J9mc4ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410138;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=xc9fE6QMB0DLX7jetZvXu17ZbVE0zqnCRbV5TGxA5Ag=;
	b=rec+zJ91q8HOzgIxxbAVlA44ONVE9Xe8AU9v8yyJxEI8JX12WEEiyZP23I9RPcReLa6l
	 WDEZ7qxgJjhEwT/4KK/Jie2WISwuuuAjn5yovohf1UxaVFhj6BQBje/2BtMbJdopCnSMu
	 +6Uh/Xx5vbx4gAEfGk18dKbTRmBoUEbMxl1Gfzo3/nqNJjHyX8/4rMmG/FmjM9rydlv6c
	 +HfqqhZwwkYI9I5AzcW9aggQOBfKbjdS2rDEqYjgh+ED4mnP5sNV/iQr2Mlpt16FG/mgF
	 LhWDQdBpf3s3wsq1m3YuTbZiRUQy6TdMc+FG8uQcHs3sO5jG/DKTFsZRLzWpFnIVJJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGGwrA0l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0388F606A31F;
	Wed, 16 Dec 2026 08:35:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGGwrA0l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E6D01F01562;
	Wed, 16 Dec 2026 08:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410137;
	bh=xc9fE6QMB0DLX7jetZvXu17ZbVE0zqnCRbV5TGxA5Ag=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=lGGwrA0ltF4KfwgM2mzlnyoRIUFO6aMQbRHjY9MuUsJ9i7/GKaYfJMihZTWtQA7Pt
	 MMohCrsexOztSlDw304aHj6uz8/mUt4wqVmriSy7kFznncl0jHTsIuk1TFK1f2qpgz
	 SYQyUSeL9mZxssQ/fXPyOzmrgiC0nUcA47guw4PvczmLOnddQeOHEHkPFPzPC9kKam
	 IR2rAHHEuA9pRqymPmYj+X++wVYeEUHulEg+sKeDQ+6GgxBsGAQtfwefYDbAcDyJjJ
	 nh08TEi+y/Afq1XAStlHytGo31H2AwEMBzQp5StUoO4mWglgqtxw8lfn4iwyLUurv8
	 L8mumdMkc6o3A==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Borislav Petkov <bp@alien8.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jason Gunthorpe <jgg@nvidia.com>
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
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
In-Reply-To: <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
Date: Wed, 16 Dec 2026 14:05:19 +0530
Message-ID: <yq5aecbhk4hk.fsf@kernel.org>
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

> On Wed, Dec 16, 2026 at 11:07:39AM +0530, Aneesh Kumar K.V (Arm) wrote:
>> Clear the final mapping after __set_memory_enc_dec() succeeds.
>> Conversion may change the contents, so zeroing must follow the
>> successful transition. This applies to the common x86 wrapper, including
>> when no encryption change is needed.
>> 
>> Cc: Dave Hansen <dave.hansen@linux.intel.com>
>> Cc: Andy Lutomirski <luto@kernel.org>
>> Cc: Peter Zijlstra <peterz@infradead.org>
>> Cc: Thomas Gleixner <tglx@kernel.org>
>> Cc: Ingo Molnar <mingo@redhat.com>
>> Cc: Borislav Petkov <bp@alien8.de>
>> Cc: x86@kernel.org
>> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
>> ---
>>  arch/x86/mm/pat/set_memory.c | 12 +++++++++++-
>>  1 file changed, 11 insertions(+), 1 deletion(-)
>> 
>> diff --git a/arch/x86/mm/pat/set_memory.c b/arch/x86/mm/pat/set_memory.c
>> index 2aea3c72dd75..17379586093e 100644
>> --- a/arch/x86/mm/pat/set_memory.c
>> +++ b/arch/x86/mm/pat/set_memory.c
>> @@ -2545,7 +2545,17 @@ EXPORT_SYMBOL_GPL(set_memory_encrypted);
>>  
>>  int set_memory_decrypted(unsigned long addr, int numpages)
>>  {
>> -	return __set_memory_enc_dec(addr, numpages, false);
>> +	int ret = __set_memory_enc_dec(addr, numpages, false);
>> +
>> +	/*
>> +	 * Firmware may scrub pages with nonzero values during private-to-shared
>> +	 * conversion.
>
> Which firmware? Where?
>

I meant the CoCo firmware stack. As you can see from the existing x86
callers that need zeroed memory, they do memset() after a
private-to-shared conversion because the conversion can modify the
contents.


>
>>	 * Clear the final shared mapping after the transition so
>> +	 * that callers receive zeroed memory.
>> +	 */
>> +	if (!ret)
>> +		memset((void *)addr, 0, (size_t)numpages << PAGE_SHIFT);
>
> So I looked.
>
> Lemme see if I understand it correctly:
>
> "Zero memory at the point required by each arm64 sharing implementation."
> - that sounds like some ARM requirement.
>
> So you're adding alloc_cc_shared() and basically making it a rule that if some
> sort of memory encryption is in use, then memory should always be zeroed.
> I fail to find an explanation why, maybe there is one.
>
> Oh and caller should be careful not to zero it twice.
>
> Why twice? Because you're basically saying, oh well, set_memory_decrypted() is
> a good place to unconditionally clear memory - the name is fitting </irony>
> - so let's do it there. You're basically dancing around a bad choice
> - something I've been trying to explain so many times already - by toggling
>  the GFP flags.
>
> Dunno, I would've done the straight-forward thing:
>
> void *alloc_cc_shared_node(int nid, gfp_t gfp
>
> ...
>
> 	if (encrypted && cc_make_shared(addr, size)) {
> 		...
> 	}
>
> 	if (gfp &= __GFP_ZERO)
> 		memset()
>
> That's it. Plain and simple. Clear the memory when the caller requests it.
>


But pKVM needs to zero the memory in cc_make_shared() before marking it shared.

>
> No hijacking of existing interfaces, no adding of a _nozero() new ones.
> Setting memory to decrypted did not really have anything to do with clearing
> that memory.
>
> But maybe I'm missing an aspect and this needs to be that unnecessarily
> confusing for some reason.
>

From the SME host memory encryption point of view, I agree that there is
no requirement for zeroing, and we are overloading that API.

For pKVM, memory needs to be scrubbed before sharing to avoid exposing
private data to the host. For other CoCo implementations, a page that
was zeroed before conversion may not remain zeroed afterwards, because
the conversion can modify its contents. Callers needing zero-filled
shared memory therefore need a memset() after conversion.

The conclusion from the earlier discussion was that the API converting
memory from private to shared state would also ensure that the memory is
zeroed on return. Having this clear guarantee lets callers in different
parts of the code avoid doing memset() multiple times. The architecture
backend handles zeroing at the appropriate point in the conversion.

As I mentioned in the other email thread, I can switch this to
arch_cc_make_shared() for CoCo private-to-shared conversions and leave
set_memory_decrypted() untouched.

Catalin/Jason, any opinion on adding arch_cc_make_shared() with this
zeroing guarantee and using that for CoCo private-to-shared conversion?

-aneesh
