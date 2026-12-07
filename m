Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650219;
	b=qhXMFDoRBuKuXrAdiOpO/87UwWy3UMKlEc65jD4kAdzUo2qJbnsUdhHByNBrDVXkMnWU
	 hpi6YO/vOsr8i9PX1JIJ83vODoUIXug8mQIRbBctd7S7Fp3C0EHCo41y/nICmzFBzj02G
	 vNojTcwsP3liazdBR/9XRAz3iHqGnf6bZJ9wfCAClGHAPaj9tzF6VHkjsV85Y1IiUVBf7
	 8LdWMHT6S3MtrrAUIN4kxCJcF+CpHzMlPJcW9vYsF9dssnwgm+2xRrbCofVAx6v06+inu
	 XfHe5xeQNitlm2aV1RzfEckfrvaIWnnSqnmWDHu8urM4qGbf8hRNUxmn27vLc+2Qrzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=M/hlJiJ91XSG1aWQOmtkSTYQ+bFHtcotCAWPnuD6mv8=;
	b=nMga++Gv3nBN0qCKunCzKhV5RMq6Fy3qGIca1sRL3Qq6PaIxs7liB7hL4IZTtEUBxl+K
	 OD+u09c3cJhReJJ23pds8RQ3gZ70RNwIZWdlWGT1baqNyEYudnKBf/0MQvs9UsYPb/zOO
	 vIYDYZL+dIhWtis0n1O/1c23Ev1m7PWUXzoKKMDcpMzLGkHls3xbVx+IBTaZXRWxQYZ4f
	 4PgTOuPoD8lp6bsyrD9foQhHgvRo1R1opySpfgjwhqFO36sf2m3dnk/zm5jNT1YBOyUcA
	 wZ4Yb9u7As40lKxZdJmD+cdJprigCkCLL2hhIWS1p+Ff29Gp8ImcFvV1qJLP6Q/nHtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=WeoIMCNt;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 822BC606A322
	for <patches@lists.linux.dev>; Mon,  7 Dec 2026 13:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 822BC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=WeoIMCNt
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9217fbf97fbso37204416d6.2
        for <patches@lists.linux.dev>; Mon, 07 Dec 2026 05:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796650217; x=1797255017; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M/hlJiJ91XSG1aWQOmtkSTYQ+bFHtcotCAWPnuD6mv8=;
        b=WeoIMCNtrXGdSp0BINYf2XD1+6a132wMs8OZ5GnlVruc4Fal+lzqMQq8GihQogpme+
         VmWyHPXjE07u/ygplYZILz+VMpyUBcf1LkNIHuQjBL9i/PO9+rhgIfVvD6gZRVUYkU+t
         lFJsiJFaVJ+R3OzrlOfVAmNSy1lrwXvX2ZfbCAykOXP63kFApm42NQNh0zMHiVxnbMz+
         xj8jdYvU8sPGDlhg2fdMTOuQIkx8uyBFDYAcB8QFFLlBjEn25/LPJtEkJ0CUvhloHy8M
         b/6eW9nz5ad33PjPV0mG2HWwQ5oKecaTF3qFGl5yYa6pmwBawsNLWZE2H3N1f2wTdaB4
         +Xew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650217; x=1797255017;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M/hlJiJ91XSG1aWQOmtkSTYQ+bFHtcotCAWPnuD6mv8=;
        b=TE3JYjujbDJddgsnFsPPdBi7gIx/uH+yF0OBZdwCAqWrVnfttH0AWO4EGtzpwXLc1I
         jaZxSeRZS0DAPZ6pEphlGVdGo/ReENVWRTqVYV+iQ0Gp5DX3LIOG2tGvUkhhe3Pci5/8
         n7qDcj6bLaK7fTgfJxYAH/Y+WpI5PnqHna/D6TOFuwF/E9R9C/75WIWFFkExAy/FHZMa
         4XMhHt8Q/1+2vqtxFE0xD+vgKrnVLXaTYbFdjR5rxg2Q0R9M2+6OzZDiLkhsS3joP+DR
         CRqX5VaTwp8ySvK+LV4lP2/pB36ZpQy1ppmSiigUiiLrH8Od3dmM+c1jbuN16AU/KAfB
         uv3A==
X-Forwarded-Encrypted: i=1; AL+hErEkvYcdz1QIk9lY1okr9vkftH3bSwtwIMKpOXWZiU1HXqERBFZCCkyNQqyua0pjhCnu6Rp+4iSJ@lists.linux.dev
X-Gm-Message-State: AB4q+uGbatC64VEvCZmrk8ejJk6Csgv3ti15bKIN1IxdFnh5yMJhGUpD
	4DE6N3sA3fZfHb2hZ9n80ILskvwNCqdxe3dKz6ocEXMfTLjeBjVYzyURJye4y+kvEVc=
X-Gm-Gg: AZFdTZcNIgk2z7WU8nL2PVz82DCr8FmOPD+sanBVk7O9IGXjlYkXqxW/HopZSsCVxgf
	XJqCoolmj4aXBZFVTypsn2oZEKWNYr5bq2eA2pdNAuwJ0S1KdTuA//xqJmyYfQX27oyakLjIx+g
	Od9BREs4vCh24/cpj8NzMPwDruyONFJgKwvFhAKxc3aOIS255YlcacwT6VfMNGjjNW/vw71vkMH
	YTd2HpqVr/ViSFZbOoKGNSEw6zGu4Ox793Ig5k7rbY8c9PqX2YJ/TeSpL7UYFLKGg1DoVWAMjwa
	UEOo0uKmzyhCEcxIHOM69npZbUGderAUwV/iem+1Fxr1Z1TVdU+GC5b5t7vUyYH21AKIXLwpRI5
	pCqgNmhBB3Tq8wG+4Ro47mwoM9miE2qWzfOjdKE99+/64wUf3c5cAyEmxD4AKEijUgQiBGoMLqF
	1hG3GJPyFT8+engojyDIiqXPBsjYoDwCA6lOaUiZgimqmAAUHnRSN/qORYHb7h8SuPXxASyyvVA
	RdnyhOt3UYT+jIKNloxYP0pjW7gC/R51GcCX+8b9/4CDOhple3NfjQf/2TqG4ZhyqXvIBmNl6AS
	k1QAtbvpBvWwIQlYcv/nUHMsDjQNJ3kaIr9SnTsO6ezZiNWk7FlQVAJs5cEDOvJDz75nkazDNRA
	OkiXNysKp
X-Received: by 2002:a05:6214:2507:b0:921:2e36:b781 with SMTP id 6a1803df08f44-921e244fc90mr159079856d6.16.1796650217258;
        Mon, 07 Dec 2026 05:30:17 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05b8282sm90185036d6.45.2026.12.07.05.30.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:30:16 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaYnH-0000000HYyF-3VCd;
	Mon, 07 Dec 2026 09:30:15 -0400
Date: Mon, 7 Dec 2026 09:30:15 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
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
Subject: Re: [PATCH v11 15/23] dma-contiguous: Derive shared alignment from
 DMA attributes
Message-ID: <20261207133015.GL1074888@ziepe.ca>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
 <20261202095446.2029567-16-aneesh.kumar@kernel.org>
 <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
 <20261203153644.GA1074888@ziepe.ca>
 <yq5aa4mhterq.fsf@kernel.org>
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
In-Reply-To: <yq5aa4mhterq.fsf@kernel.org>

On Mon, Dec 07, 2026 at 06:43:29PM +0530, Aneesh Kumar K.V wrote:
> > This helper is quite close to what __dma_direct_alloc_pages() does, so
> > perhaps there is some room for further sharing in this twisty maze of
> > allocator paths we have :\
> 
> I can make that switch for the atomic pools. Backing memory successfully
> added to a pool is never released, so we only need to remember whether
> it came from CMA or alloc_cc_shared() locally, for pool expansion failure
> cleanup.
> 
> For dma_direct_alloc(), the allocations are freed later. On release, CMA
> backing needs its size rounded to the sharing granule, restored to
> private state, and released to CMA. Buddy backing from alloc_cc_shared()
> needs free_cc_shared(), which restores and releases the entire
> allocation.
> 
> Even if we open-code free_cc_shared(), the backing sizes can differ. CMA
> rounds to the sharing granule, while alloc_cc_shared() rounds further to
> a power-of-two number of pages for the compound allocation.

Just like the normal allocator this should all be hidden inside CMA's
API and not leak out.

Since the CMA free takes a size it should also be able to compute the
matching rounding that the alloc did.

> To use the same size when making either allocation private, we would
> also need to round CMA allocations to that power-of-two size. Otherwise,
> we still need to distinguish CMA from buddy backing before freeing it.

? We already have dedicated free paths from CMA, you need just to
trigger a CC free in all these case.

Jason
