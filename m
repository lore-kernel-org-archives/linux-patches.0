Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131319;
	b=DU2488U8A4Rf2CkIVGlB8o9BbJduhv8dafWBjPnxqYRgIRd8A03s2WFDDB06314dqoq9
	 WR1sjcWY3CgwAUp5L0hLikVFpSoSZ9DqiyuePf1v6bCHND4AQ//uBFq+IiZn0eA3P7/ez
	 6Ga3UJMe/+zXoJBKSESPhsBaohUbkm3RqwbfNKfmoUqCY4mtw31/3Q8LJXJyaBKdbZ6Ee
	 +ta88rfiqKF3F9i+3Q6hoj/qYmK7SwHzenHwdvFq+IIX802VHAdT03UIZAXwlsjwajjdr
	 EBs+GeaFHXgpFOBautGXMWRK8zfk5q/Zx2dE9NfSGbvuEbuVpTGJs/rZ2lsgo6wjaSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=WZ1mGEbMc/O1mLUq5FLQjGvnyRDcqjliNg3cIZlNtGI=;
	b=Evsxuou2JBGlFLDdOBt54j6iCylFfwBFPjfk5D2lQxTzGph16TVsbDnHbBjxG/yfFOfe
	 l81xqvYwL3zPSsA8oU2NbwTZ/ej0DibcLD2nOd46pVzfcqTzgzAl2Uz7Ml7LamtfzF4Ju
	 ID1Pu5iCOsR4FpUUHj2exk+sWZEN69VV0li9MZmw4jzJg7bGvUmukXS17flcQvyS6b38E
	 cZAGej31bWZm5q1wgoClE7MZ1DaTRTPtbBGVlgVgBr595GLJ8mPAIcqZ7lZma7jRo3Orw
	 2ty22lT7CdXmCb17IL2fxhyvJDLdyEpye+YP4IEhvc3nK+mCU8XNjuWYTp+B2KAt/yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=eKLt5fMd;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB48D606A329
	for <patches@lists.linux.dev>; Tue,  1 Dec 2026 13:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB48D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=eKLt5fMd
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-9210f2622ccso127021476d6.3
        for <patches@lists.linux.dev>; Tue, 01 Dec 2026 05:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796131317; x=1796736117; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WZ1mGEbMc/O1mLUq5FLQjGvnyRDcqjliNg3cIZlNtGI=;
        b=eKLt5fMd4Lus1a2vPytNU3mneYB+EyvsLAlEEp+nT073LfZq2/7V5l0rwWkDcvbsv9
         MMY9G5eEHTx8OcS3/7mkMmFAWCPtMn9HJHYPKPDJRCC5Q5R6f/Rb8gaJ6/UiPPKiP3md
         8QqkarPMNvdbq9xmrSjMK2D+POCF+QCIng+c9ytmOUKR9YX7R66JNsu+QIRQ3Yjos665
         dN1EgXfG3QKBEPJZbFzj3UQYC3Xe/CoZwAe2fbkosV2yYs2sWOoQA6Ig3sFIJ9VAVw8B
         lyzZuxgRK3U/cB/B5YzNw2wqBSIprHI7gssEfIyBxVwMeJvzCwW9+lDojXywmNSwHTyQ
         8ErQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131317; x=1796736117;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WZ1mGEbMc/O1mLUq5FLQjGvnyRDcqjliNg3cIZlNtGI=;
        b=2zC84nFrtPGI2lc6znZeFDrH+UUGCqHkFvnFmYCuDjwvB4CQ89ENZigq+s+7HxiICD
         Te1RYZcikmnMt//EKuXJ9X2CZW1d+sjGE9yqOHMOMJ9upygk9h4l/O9EJ/Vqt7vxKfh8
         Wtppf0myQSG8iqdnzpa+u4FplTtqZwDiv1/lHIrDBW/BF2Iu8BixdGNMZ+aSffzFWyj8
         JVRmyDOchVKsn4ozRh5gn6v+TvaC6yPAHJ0rMiKLS9a5zzz9KMXVyWp4nURfuYcZDYA8
         mpBLML61jTLJc4FElEuW3BJEMD+Rht4TLwnuVlii6nBFAz0T+LGnqeKvPz/eMdqhsL8S
         vPRg==
X-Forwarded-Encrypted: i=1; AL+hErGhB0Kpb8J5mv7AJ1MvkwROXZfUnHCD6MobFUQWxywNr73Un6rTwfNHJcnxOrdz9sCi9+sAJp6y@lists.linux.dev
X-Gm-Message-State: APuU4Z9au0NbbZ+xgMTUffV4pj7/F/EQokZtH27Eomt1TyrzZG+PFGz5
	PESzeRRrH2Hmp6k5nOyr8MYWaUSgLhKLbxEN8E+kJBxrA2/qNkigMyHb87IB67rebUc=
X-Gm-Gg: AZFdTZeP91lVz+PxlWOY0PmX++NNbxtEFVWFCP1BP/hQC7cWduu1y+ayMo/uDIvkgKf
	nD3/N8ld7dOjTo0Jg1ZguhPsmFuPK25ggO86o1BgDaERvmlroPYWFbtIFRedSQ/W01KwGQ6y1R4
	mcGGBzn9N971wsSvkGO4ZGvmFaxpRj8AemCp1CmmY4uJC+IENJTS9UupAk4Frqalwr4RPZ0B3Gy
	bcFXJPkJxSi1V20MiiQoq9eAsPqutvYViKs3IZNTpi/p4its4vrYFcu4LjRH7U/VrnSp+jj3cGS
	zVgHjkyoNMbU+NLlly5WBGbTnM+6IffCC3n2+kAjX5q73o55RWCf6RKHYjdpvc+Na4ajcN6jL7/
	+kwxcSM8s+aIfkIlUO/RLw3TCi9V5dDHyUR4C+IwkUQXBifx3tNYcj2TyrR4lvKzFJ2BxBlF4zM
	izUxcfKe7l46numsekYgYqz7FbChgHhVMkYP2mzNjpuQx0TakUHXKnI6VNwtufpLz9GWWcK7rGi
	aWr6coSpzJYcpW9p481vRyufu+9Ejdf+4pSnzMgp4mnOFELFkhJUZMwKQcw8EJxvQJmOiGEf8OF
	uvF+
X-Received: by 2002:a05:6214:2682:b0:91c:67a7:1373 with SMTP id 6a1803df08f44-92134b89818mr707056536d6.54.1796131317481;
        Tue, 01 Dec 2026 05:21:57 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349d0e35sm323498396d6.20.2026.12.01.05.21.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:21:56 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYNnw-00000000mzp-0ke5;
	Tue, 01 Dec 2026 09:21:56 -0400
Date: Tue, 1 Dec 2026 09:21:56 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Christian K?nig <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Thomas Gleixner <tglx@kernel.org>, Will Deacon <will@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Brian Starkey <Brian.Starkey@arm.com>,
	John Stultz <jstultz@google.com>,
	Mark Rutland <mark.rutland@arm.com>, Radu Rendec <radu@rendec.net>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H . Peter Anvin" <hpa@zytor.com>, Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	"K . Y . Srinivasan" <kys@microsoft.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Long Li <longli@microsoft.com>, Paolo Bonzini <pbonzini@redhat.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v10 04/13] irqchip/gic-v3-its: Allocate shared tables
 using CoCo shared memory allocator
Message-ID: <20261201132156.GC1856591@ziepe.ca>
References: <20261116091137.94252-1-aneesh.kumar@kernel.org>
 <20261116091137.94252-5-aneesh.kumar@kernel.org>
 <awQd81MwZqi55gf8@arm.com>
 <yq5aa4mybbmv.fsf@kernel.org>
 <20261124134621.GI9566@ziepe.ca>
 <awhVoDXluqpncgcd@arm.com>
 <yq5ao6b83o6y.fsf@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <yq5ao6b83o6y.fsf@kernel.org>

On Sat, Nov 28, 2026 at 10:09:33PM +0530, Aneesh Kumar K.V wrote:
> Catalin Marinas <catalin.marinas@arm.com> writes:
> 
> > On Tue, Nov 24, 2026 at 09:46:21AM -0400, Jason Gunthorpe wrote:
> >> On Tue, Nov 24, 2026 at 07:00:00PM +0530, Aneesh Kumar K.V wrote:
> >> 
> >> > Taking Jason's feedback into account, we could have the allocator
> >> > request compound pages and recover the actual allocation order with
> >> > compound_order(). That would avoid passing an order to free:
> >> > 
> >> > void *alloc_cc_shared_node(int nid, gfp_t gfp, unsigned int order);
> >> > void *alloc_cc_shared(gfp_t gfp, unsigned int order);
> >> > void free_cc_shared(void *addr);
> >> 
> >> It probably shouldn't be order here, that is hard to use. Just size_t
> >> len
> >> 
> >> And round up internally
> >
> > Minor point in favour of keeping the '_pages' naming and order is that
> > it makes it more obvious what alignment is returned for code that needs
> > it like the ITS. Otherwise we can just document it, I don't have a
> > strong opinion either way (only that it's simpler than what was proposed
> > earlier).
> >
> 
> Thanks. I'll keep the byte-based interface for now and document the
> returned alignment:
> 
> void *alloc_cc_shared_node(int nid, gfp_t gfp, size_t len);
> void *alloc_cc_shared(gfp_t gfp, size_t len);
> void free_cc_shared(void *addr);
> 
> This leaves room for a kmalloc-style shared buffer cache in the future,
> where allocations could come from already-shared backing memory. Callers
> would request a byte count without needing to know the underlying
> allocation order.
> 
> For now, the implementation will round up the size internally, allocate
> compound pages, and share the entire allocation. Will add this to the
> kernel doc?
> 
>  * Allocate a physically contiguous block of at least @len bytes, rounded
>  * up to the sharing granule and then to a power-of-two number of pages.
>  * The physical base address is aligned to the full allocation size.
>  * The entire allocation is shared and zeroed.

It is "power-of-two sharing granule" right?

And when doing the ITS conversions you'll need to min() to the
required alignments that Mark explained.

Jason
