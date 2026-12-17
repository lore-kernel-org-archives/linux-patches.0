Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491270;
	b=scX0ZpGPb2NnWnIO5d31NVVz+aXO47bnQ03wuzGLrI+e/jd8yux9Q3XP9u3Dr3cGEhjr
	 DJ55LQ/v6TU2UIR8ETphq/lRPjRHANrm5G8zpRRYLFtiDSx89Z7DWb4cqaDF/fs1jsbAq
	 W0t3tTtJTbc2w4jF0DQ2ITafNOnllZ3v/UEC9AbPdi4UCS+beWtWXOT/n4uKI16qUTy+f
	 oYKszx0nVWZrFMngPCkUkiXHUQL61Q2wtCvM1rATa92pd0aMPLDLcUirwUJH/w+UgGOZa
	 M9J8Z4SyV5Fn8oCVFAr/96hQ8ES/Wm6p2qhHgHij3G9iH+2c+jqT3xX/nO8GIpiewSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491270;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=jayGdWNMd318ZtixiD8Q/Q7ZsUZqPth9VDWegWvaHjw=;
	b=axcLf/8z6zQSTwt5U6A6L5sZNsaS9E+JDRxme7rKLEBhC0CxCgnEwwhDcjoz3EjGrkQe
	 JbxoLH5PjDEaCHIWC9VT4oWuzNc5oZHs4mKRpNZaBWzqadm1ZFFt7B5kuyfIRNz4tsWzJ
	 M53+8rdDiGCvNO7CQx1fp3DBeickj+NZkLI6USJHJ5kGWIraqlnJnGqg5mQ2ntSGJV2HE
	 /gV4P1CdCOf12zN4IBx3o13qu5WGNWnBLV0a57hDoasa2zg4LdAjucooHIhwyhRnw8dz6
	 TbKwzAdD0Y3r2POr8VCNa8GKrznrvYWG5SSjSD2CLziDF3MtwMl1kb5bN3O9LCnoWqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozrZFqUe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7465606A31D;
	Thu, 17 Dec 2026 07:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozrZFqUe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 380241F01564;
	Thu, 17 Dec 2026 07:07:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491270;
	bh=jayGdWNMd318ZtixiD8Q/Q7ZsUZqPth9VDWegWvaHjw=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=ozrZFqUeDrjusoKiXXf70MI/K7I5ro2SxyqteEgOexV2UGkmyOvSkW8yHpaYnx3JS
	 ccMiQ7BSc98y1m3LT0HtvYrvz1/rIYTV/yBR8NgT5gEZxfYTUFph8pkn1c9f4gkR4E
	 Ch6X2yx1Usx0RjJp8cwKeljc27xXHNkmombWj/zEC36FvZTZshPCCxQMMV2qQiAM0w
	 Dlh5WZB11cll23YKTsHXfN0WOecMR6W6PFgji4t9rmSOR0EZzrQpGm1HU0km3co3Qs
	 q4UQ0aTC4sdQVvCLDZiSvOVbw04EwFjVO2ntSgVkAJ5OcdoL+HilibQbEY7LcBejSy
	 MDA7HAOllSu1Q==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Alexey Kardashevskiy <aik@amd.com>, linux-coco@lists.linux.dev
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
Subject: Re: [PATCH v11 16/23] dma-pool: Align shared atomic pools to the
 CoCo sharing granule
In-Reply-To: <95fc9bb4-bafc-4ef8-934e-5239eb5c0912@amd.com>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-17-aneesh.kumar@kernel.org>
 <244c7754-f82a-4e9e-97b2-b00bfac28afe@amd.com>
 <yq5ao6alkazv.fsf@kernel.org> <yq5ald5pk82x.fsf@kernel.org>
 <95fc9bb4-bafc-4ef8-934e-5239eb5c0912@amd.com>
Date: Thu, 17 Dec 2026 12:37:33 +0530
Message-ID: <yq5a1p7gjsga.fsf@kernel.org>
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

Alexey Kardashevskiy <aik@amd.com> writes:

> On 16/12/26 18:17, Aneesh Kumar K.V wrote:
>> Aneesh Kumar K.V <aneesh.kumar@kernel.org> writes:
>> 
>>> Alexey Kardashevskiy <aik@amd.com> writes:
>>>
>>>> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:

 [ ... 141 lines skipped ... ] 

>
> Back to my patch, I thought since we say "SWIOTLB is always shared",
> enforcing it right away would be easier to follow.
>

We currently use shared SWIOTLB memory in CoCo guests, but we track that
explicitly through io_tlb_mem::cc_shared. I think DMA addressing should
follow that field rather than assume that every SWIOTLB allocation is
shared.


-aneesh
