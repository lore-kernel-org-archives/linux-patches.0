Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405650;
	b=o5Q0yfylbytliBgi/gMj8pJTfEIDq6N9Dk4QG+8NUH0rpkOrjcpBGMgpiJsZwHauCWFn
	 8o3Xii/FbJVPJ6qX5oenZm3HqW0pfzPLey45pSpmASu2NuVZKsMymFD5DV8jEL0pRg99T
	 SqH3Kgc2kqBbMP0JAOkXArKaJ3EqoJfiULj+sB42KHAdSMcHAJoDnBw/E5Bv+K6cweDnK
	 BvlMgxXRApCo+naJnKWQgrq/BoaxFWE6EMKoVwZufw2f5ixkt/9y8E/kL1wZRw0AbnaoH
	 NCRwChcJBeY2s3MEA3g+MK+yn7WmCMSGHXWqxJd4xe55PlMBdUOrj71uvq8ByjuwTAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405650;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=30UrNdjIyH4ngzngbhU/fzV0bQCyv9cgUubcUgdvfjg=;
	b=F/9DJLYSJS2qKjdEeUMv5MXP459HESIg8XLJLcyGHWcKy2ti0yxo69L8qKtFuYI9smIy
	 Yu629rii1y0URHJOmgw5OT1zQfmVPQnKjTEvT+AoSttJXf5cQYrKWwLkF26HLoMDBYh/Y
	 9ciqV0/0Id8YtR/aemrOjxeQcFEwMTeUc9PAcu7tF2fW7/eD+qiltp8wkNa0oIo1QUC1Z
	 h79vXenYPFaIGP22bEBsn2QdfjzqEu/85N9uMb6kAHXlD9l7HkqDEAMwqXw0wBujIhjP9
	 I4f4Dys4AILyH/c/T4P7lmXP2U2ielmf3hnWQ7l4uFgYN3TMZiUigeM36TlTKTs/4Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b="gB5GdmH/";
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D218A606A31D;
	Wed, 16 Dec 2026 07:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D218A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=gB5GdmH/
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 5B2CD40E021D;
	Wed, 16 Dec 2026 07:20:45 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id ISBVouOnCGW0; Wed, 16 Dec 2026 07:20:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797405641; bh=30UrNdjIyH4ngzngbhU/fzV0bQCyv9cgUubcUgdvfjg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=gB5GdmH/h604Rc/8HG1XwPZg/iKqujTHZra3O+l86ezfDPf/+0iNMwLOrlplaB4SR
	 YtbR70IsNVowk/pS5LS2vns1xvnauMtNp8yyHFI/DvfsI/ibGl9Y9qq2jIMC4K1SD6
	 aINGulnmTPXIgMHACynQc9tzWXzw+bNmG1yqUEC+cQ8qjAAspz4TcaIyjKSyJa2y5H
	 bOR4RmjLGncXwO3KiWSk8aBXN4qWoCZzLJxojEiELILx1mcRVlNE2MlZ8QyfugCh44
	 8ulCImpQCBjhQDpMcoh5/oAIPN7eE1spgzXbGITxWB4Se/OhR6Vw40vLR+MSxcaSAe
	 fy+q/MWujYywdGIMcKNpGXQ7yRFIUSiuj7wLViypS/fLmGvYUtmxlJM32cHeHGfZbF
	 AYDt/YUE1ck9y+S/0TeqNozuuJ4JSLU7EMfJlkGVjxvQTasj/kFMWpnv/TwEugS/Uj
	 AvlrNd2Kq5ThlueSIWYEbqzzhVgyucYHn0dd9sAY2qhFWwOgwVkGsO+0CwHHspX/fJ
	 pBR+1pEL8dpxwUTW6xYRVB8+9PDfZyv3hYLUIK3SvaO8Z025CDCYuEGiWYb8pcAbvx
	 gk/Ax9no6xHFjcpjQR+LImk+xqFSukfvAf4cw66ckCRjTAAloQn3FAhsFgTA2gZDiX
	 8erNPIpvqz9/4d16lNRAJWHY=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 5A5B940E01B4;
	Wed, 16 Dec 2026 07:19:58 +0000 (UTC)
Date: Tue, 15 Dec 2026 23:19:55 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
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
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
Message-ID: <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216053807.127524-10-aneesh.kumar@kernel.org>

On Wed, Dec 16, 2026 at 11:07:39AM +0530, Aneesh Kumar K.V (Arm) wrote:
> Clear the final mapping after __set_memory_enc_dec() succeeds.
> Conversion may change the contents, so zeroing must follow the
> successful transition. This applies to the common x86 wrapper, including
> when no encryption change is needed.
> 
> Cc: Dave Hansen <dave.hansen@linux.intel.com>
> Cc: Andy Lutomirski <luto@kernel.org>
> Cc: Peter Zijlstra <peterz@infradead.org>
> Cc: Thomas Gleixner <tglx@kernel.org>
> Cc: Ingo Molnar <mingo@redhat.com>
> Cc: Borislav Petkov <bp@alien8.de>
> Cc: x86@kernel.org
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> ---
>  arch/x86/mm/pat/set_memory.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/x86/mm/pat/set_memory.c b/arch/x86/mm/pat/set_memory.c
> index 2aea3c72dd75..17379586093e 100644
> --- a/arch/x86/mm/pat/set_memory.c
> +++ b/arch/x86/mm/pat/set_memory.c
> @@ -2545,7 +2545,17 @@ EXPORT_SYMBOL_GPL(set_memory_encrypted);
>  
>  int set_memory_decrypted(unsigned long addr, int numpages)
>  {
> -	return __set_memory_enc_dec(addr, numpages, false);
> +	int ret = __set_memory_enc_dec(addr, numpages, false);
> +
> +	/*
> +	 * Firmware may scrub pages with nonzero values during private-to-shared
> +	 * conversion.

Which firmware? Where?

>	 * Clear the final shared mapping after the transition so
> +	 * that callers receive zeroed memory.
> +	 */
> +	if (!ret)
> +		memset((void *)addr, 0, (size_t)numpages << PAGE_SHIFT);

So I looked.

Lemme see if I understand it correctly:

"Zero memory at the point required by each arm64 sharing implementation."
- that sounds like some ARM requirement.

So you're adding alloc_cc_shared() and basically making it a rule that if some
sort of memory encryption is in use, then memory should always be zeroed.
I fail to find an explanation why, maybe there is one.

Oh and caller should be careful not to zero it twice.

Why twice? Because you're basically saying, oh well, set_memory_decrypted() is
a good place to unconditionally clear memory - the name is fitting </irony>
- so let's do it there. You're basically dancing around a bad choice
- something I've been trying to explain so many times already - by toggling
 the GFP flags.

Dunno, I would've done the straight-forward thing:

void *alloc_cc_shared_node(int nid, gfp_t gfp

...

	if (encrypted && cc_make_shared(addr, size)) {
		...
	}

	if (gfp &= __GFP_ZERO)
		memset()

That's it. Plain and simple. Clear the memory when the caller requests it.

No hijacking of existing interfaces, no adding of a _nozero() new ones.
Setting memory to decrypted did not really have anything to do with clearing
that memory.

But maybe I'm missing an aspect and this needs to be that unnecessarily
confusing for some reason.

Thx.	

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
