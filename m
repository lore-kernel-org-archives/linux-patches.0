Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882478;
	b=PmTyQukQvHoQCrhcrT+tk2SP7D6+jjQmyABjSB3cyr34SQ/XFqC0kNHzLdLvBugPS5zG
	 KBw5rM0OVser79l7w9/0GfSdH6q19ViYbr2nBRzP5WGaZu0yNHLyKhodYEEHmXL5oSvrM
	 f4o8zmW3uXCxwQs1aep5AERFGXsaD/xIRvjeu5fzgYPlVlnjRteRSNj/fl4kZa/Y2WKW6
	 RQa5E7k1L6s2xYMdzo0T+Vyvv8P8nZqqTPiGlCXpK9ShbbMMH5eiCu64VSHLX62JA5m0l
	 jF584Kpll4cHFvJTN3gJ3ockD84XysiWHDelQu+5j1KDiksFwizSPwF2AqDUIz6ooAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vdbTJBcUHD/1HB3MPjBUEkIBFy8NhXmFpUVkZ+jJgLU=;
	b=Nq3WQ4zkvdqVVrdXXAo3TG5gF2EgEtn0vCNtVyEtH/a9gq13UVZyDIOvi72O+jqU6opG
	 4QjHl7OZvMdiykjg8MpQRV/TaZYEGJtzpSY+vEWs5clZk99FG4GQrYuDYvq8eJk6NTPaP
	 K7GJ5xKZGpkrQN+l6BJJMnGmnEURN37A6tFK8nQhMEzRMlAcxlPdXXD4B+SyamoDOAvU6
	 s++lDCAjPmebfJeB66ItlrXlcnfdawUZdwMW1eCOKFGDEgWl7TlJ//aJBnDUEyKgi3Yn6
	 dt/tA5kyNQ2cxjRf7ESsKAb0PUO5NNNIOIbSdD8ksu6ltzt6eN85dTeA/43HLwthYyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=nw+z3u2l;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80CA7606A333
	for <patches@lists.linux.dev>; Mon, 21 Dec 2026 19:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80CA7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=nw+z3u2l
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94c95320a9fso574826085a.3
        for <patches@lists.linux.dev>; Mon, 21 Dec 2026 11:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797882476; x=1798487276; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vdbTJBcUHD/1HB3MPjBUEkIBFy8NhXmFpUVkZ+jJgLU=;
        b=nw+z3u2lRDa2O+SnVH09qq77cfVVPQN720874OSFJmTHdmtm15r8wGxSVdE+ZEB0XA
         eUuNZdCixqq74tSmwahRUgFNCKo8NxhAaLzIs3uAumtzwS/Pr4AIsntJ2LocbI3R6/dS
         MQ0mAOqpHhMFaOQOistihl0nZuJRV5KIfpyT6EncsH3U2oUOkvhNTAwm3CrlH9pBGTUi
         OsOG7wTqgN1nFyiN8C+vffK4gBN3iXNfrdZaQAMVRwV8+Vw7TdmsyOmBnBQPr1QR6h5c
         JL3dMV1zF8QcqfGInnwx86LBZQko0HNPiR8NnQQw7ZD0rAl+qBjOh/Q4ym3IO35uLULT
         OX7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882476; x=1798487276;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vdbTJBcUHD/1HB3MPjBUEkIBFy8NhXmFpUVkZ+jJgLU=;
        b=pjdS84pObRZX86G/hGUtRQtwU4mFG0d3cpPdqQfYDm98Zmtnf2zNQcG1OPrxsjLQsB
         Hzg0AjPMr5sC1sa/ZhUhXYlizE/Owks/5Afoqt3xHiCK6i4+nyNC9e1vt/2Sik6s8TUb
         dJWugA3ET5Bz0ZYAhWv5A1aDDwFvl4X3GANn6q1ZPwnHLNVK1CP5On0NCwTNi4AeT7HL
         8MoDDk2I3VpLFllBdgZpb/vM4E3GyxsepFO02NNbcxbrBsXPoD4NF6nF6Coaz7yM8qeU
         OjoVOLNzX419l4H6ZGiVfS32gRtQItFhM9+ZdNp6S4vh3ZhsGsNRgtpiGi+UpqA2yznu
         V5HA==
X-Forwarded-Encrypted: i=1; AL+hErEhBVXVU3VlBulZ3TfpT5Z2Zer41qYRRxtAe9iwUohpsWF6Rk1eumqrCNTKKi+1sdQWdwj5Ub95@lists.linux.dev
X-Gm-Message-State: AB4q+uHBWYaKoYUD8LA0zBPU1Mk3ZCvPQOUCmCr6qpYUKoG8EkbZHLT1
	Ab4bN+L+asPqRuUUIlNBSO0FIYcyt3fRW4qhO1evYnr6AQVA+c0GIfEPddZ5NFRKCf4=
X-Gm-Gg: AZFdTZfk02swMdWLcXXKYiAncfOepNzCZAYwos7A/GioldwOD2visMdOt0wBaSOZikO
	GNzljkh8jzBcj2MAQ9eOA7Lk+3EiaN0wp8lETWhR7n3otgMpri+Zcs0Z9RDyuZhoSgYsZg2MhzK
	MD2QrrnjeIGvJFACYhRMM6KI8WJteCUNweRAMbFX2yGjN/hK6Odn/SInvf/WIf2w3w+k/VzIetS
	mD/5tb46U293CqwlckK22JJd+eWpkMouexMXMA8BU44471LO3lmHTHdkDPez3pZVsYq+x/88vRA
	Y8uUO7AaArpuMbdqOrC0cqPPP1woZZK8dEAq0/O2NxncrqPUSN4aSb4oVQqlizOwP2fDoDWV107
	2RXxxRmJdomQtkMbmUjPHzmGK2SBbl5NuINcmQ7C1Ib3XFkk5G4kVz0w1WFM5L4acNGDqujNirf
	0CxllfLH/e/9fZ8lCy/GSvsfNS2fnsvHBvU64B1AlbvTcd2HRAy67H9HXj+wq9v+dSxvrdc0ucE
	TG4+owmacjbTmLHx90E2UixelTYwj6mzy7Q1Uqsx3nPCiSP4ye3oVXUZbtJfnbmwRzkRkV/Qvcn
	ycfyXwvFOMU39ZIFR8KXthgOjdi4ffjefaSXwN+IkcmTcm2KXkStGwJmlk0PGgPCAuSoMpsbXsf
	ff1ietDxAB5TqjoZxR3uo6qCpV4rBGJA=
X-Received: by 2002:a05:620a:44cc:b0:955:7112:6f8 with SMTP id af79cd13be357-95571121151mr329571385a.71.1797882476362;
        Mon, 21 Dec 2026 11:47:56 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cfb0sm626413585a.13.2026.12.21.11.47.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:47:55 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xfjMR-00000001OJT-1BBs;
	Mon, 21 Dec 2026 15:47:55 -0400
Date: Mon, 21 Dec 2026 15:47:55 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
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
	Borislav Petkov <bp@alien8.de>,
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
Subject: Re: [PATCH v12 00/37] coco: guest: Add a shared-granule allocator
 for host-shared memory
Message-ID: <20261221194755.GF134039@ziepe.ca>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <00e6c54c-3529-426d-9b1e-e122a8a6de20@kernel.org>
 <yq5av74rj4gm.fsf@kernel.org>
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
In-Reply-To: <yq5av74rj4gm.fsf@kernel.org>

On Thu, Dec 17, 2026 at 09:15:45PM +0530, Aneesh Kumar K.V wrote:
> "David Hildenbrand (Arm)" <david@kernel.org> writes:
> 
> > On 12/16/26 06:37, Aneesh Kumar K.V (Arm) wrote:
> >> 
> 
>  [ ... 300 lines skipped ... ] 
> 
> >>  mm/Makefile                                   |   1 +
> >>  mm/cc_shared.c                                | 245 ++++++++++++++++++
> >
> > Looking at the diff ... this feels misplaced in core-mm.
> >
> > As discussed off-list, it's just a coco-specific wrapper around the basic page
> > allocator interface.
> >
> > Is there maybe some place in drivers/virt/coco ? Or if that's for some reason
> > not doable, something new in virt/coco ?
> >
> > Long story short: I don't think core-mm should be involved in this :)
> 
> How about moving the allocator code to drivers/virt/coco/page_alloc.c?

It seems weird to put an allocator that alot of built in code will use in a
drivers/ directory..

So I'd go to virt/lib/ probably

Jason
