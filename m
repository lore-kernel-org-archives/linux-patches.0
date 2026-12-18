Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612449;
	b=rpb7N578Fy7/KippnzxCskmwl5e6QZim7Ba0lSMmCXuxSGiY3ehzBoxZV5IamTpIx7qb
	 7f6ltLl3Ap2i6pJc1ih/2aIQemtnrWbPBwBt5PLQN7vyLTe+McdG5ZokUvk6FVSzkJQuh
	 4dBhUi7asBdyOtXOg56qBxyXFC//xU0KChYOzqaQ+P/jXUQr7FNVhymZ3aDsQKS48PDhx
	 v/fsqJl+leFCa8Z7e9fB0HjdkhXThl8wgbf4EFJAdshXGQJoZxc0ZGe1+QjRFR6YYvtOK
	 xZpL4cRB9fLFgD8jMoKpetAuOjpzSXqXegR1t3iPS74bR2gwki4VYkqYug+EMnrZu5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612449;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=8tc4+7SyEao1zpv4SeJhT2+qsndy5bf6BiOrk6hAfJA=;
	b=EZGH41GAXKKLn+y3skwTYPEk5oMGuy173QRKiWRDPzPzCl6eOLsRma8iQ03V1vvY12Gn
	 WLpV5d2OQAbsJTQSgCuIv8I7N/2TX8ndSsdAawldiT3yvI+5NAIA+RbNlXOYx+QXvtoma
	 CwxXX45QxdgunQb90T9W/0QUrjP9cKzoI/Q3NP4f5YoZSNHouCsopXgfWXmVfpcrinPzH
	 g7DpLpvohGVOFMxt/kJIFohbAm3euiJKGyN8wX6ucQES0/kERZtjnkxXHdey06a135sru
	 Ah34GTyffi3YhupXzBDMoSNruCcnuUIewljkPP+tUwFb8vJfhgNZweYDNQ4RmsRQoUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rS5xUOqL;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32CD6606A69C;
	Fri, 18 Dec 2026 16:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32CD6606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rS5xUOqL
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A515D1476;
	Fri, 18 Dec 2026 08:47:25 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 22DF33F86F;
	Fri, 18 Dec 2026 08:47:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797612448; bh=F8LmJ2s4MMdO/GIvQYeo6uCAcpfu3y3ABTo4lg8vG1s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=rS5xUOqLb4JmlpzN1kA2pgkntt5dneGzFhDKE/plbr1OF+SQaRaenA8tWdXLJjdk3
	 2BWl4ndcTm3DNLogrO8uFvVBgLhf8LD224Q7wSIS2+0bVaWdP8Q7/TLEz44fm6dncv
	 q9IMuRyvvAaA7kq7NHiOCr+hXu5cdTsLYdCq2liw=
Date: Fri, 18 Dec 2026 16:47:20 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Borislav Petkov <bp@alien8.de>, Jason Gunthorpe <jgg@nvidia.com>,
	linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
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
Message-ID: <ayVjmAWKF-Bcgvnz@arm.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
 <yq5a4iccjt8z.fsf@kernel.org>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <yq5a4iccjt8z.fsf@kernel.org>

On Thu, Dec 17, 2026 at 12:20:20PM +0530, Aneesh Kumar K.V wrote:
> Borislav Petkov <bp@alien8.de> writes:
> > On Wed, Dec 16, 2026 at 02:05:19PM +0530, Aneesh Kumar K.V wrote:
> >> I meant the CoCo firmware stack. As you can see from the existing x86
> >> callers that need zeroed memory, they do memset() after a
> >> private-to-shared conversion because the conversion can modify the
> >> contents.
> >
> > What CoCo firmware stack and what does that have to do with zeroed memory?
> 
> By “CoCo firmware stack”, I meant the entity that assists with the
> private-to-shared conversion. The connection to zeroing is that the
> contents seen through the shared mapping need not match what the guest
> wrote through the private mapping. I guess for both SEV-SNP and TDX, if
> the allocator needs to return zero-filled memory, we need an explicit
> memset() after conversion to shared, right? Clearing the private page
> before conversion doesn't guarantee that the resulting shared mapping
> contains zeros.

Correct, we can't guarantee it universally. The approach here was to
ensure this happens in the arch backend but I agree with the others that
it overcomplicates the series with a premature optimisation.

> BTW, I am reworking the series to leave set_memory_decrypted() unchanged
> and split the series into two parts:
> 
> 1. Add the shared-memory allocator and convert its direct users,
>    including ITS and dma-buf. Zeroing follows __GFP_ZERO.
> 
> 2. Convert DMA and SWIOTLB allocations, including shared CMA handling,
>    pool allocation sizes, and sharing-granule alignment.
> 
> Optimizing away multiple clears can be handled in a future series.

Indeed. I think the split goes in the right direction.

As you already mentioned, on pKVM and s390, sharing preserves the
contents, so the memory must be cleared before the host can access it.
These should, however, be fixed separately as per your patch 4 for s390
and Fuad's pKVM (which needs cache maintenance as well):

https://lore.kernel.org/r/20261116110549.1863653-1-fuad.tabba@linux.dev/

Current callers can't rely on __GFP_ZERO for this anyway. DMA direct
masks the flag before sharing, so we already expose stale data to the
host on pKVM and s390.

With those fixes in place, the allocator does not need to pass
__GFP_ZERO to alloc_pages() when memory encryption is active. It can
mask the flag and clear the shared mapping after the conversion as per
Boris' email.

If we want to optimise the double clearing later, a backend can tell the
allocator whether sharing preserves the zeros. But that's for another
series.

-- 
Catalin
