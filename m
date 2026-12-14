Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229682;
	b=nI4D6c+YpUmvOqk3CTSEaV15Mg/W4at0zKw9RO+pzxsdTmeiG2cIlVdBy3oFXRwMxR7z
	 f3EvQeOtsna2QDr7wS1VBpw1iSXZZAqBc38T2Z8O42PcNWkk4nR+rlVISxCYypmx7lz3R
	 5RdLLiFX7c21L3upE0NfuDYYRvAWzNW2PnWh/NrYIx6gh5xWcjQzMMzoTmoj1FdTuTYrp
	 tzVP+TRZ2EVWyD0dOq/slz1wb10z02caYoy799VSCeTcmDU3c7HhIBrgO1gwOA7UE4Lfn
	 wka7xTwdobHHyNrm5VXH1uEEW8cnAi+F1/W9D43KTokxVOb+f4Lzk/1shTNNJslSTHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229682;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=msuuqmLzU5CSMRSOKWrT5GK+e7zQeLrmNupKgH6rDmE=;
	b=b75ERx4wd7eKfudYLKGHr5fGqQswVrnfuKhK/vvuOIp6bt0iyPI9IY65IR07OkP0o/oj
	 5JNvFIt32FHpTUqL4rnIX588O2vubZMcaKmHhtWSD9tYcDZRiFAW2pUdfAtp1FZUmRktV
	 3jUQ+9iauziKJiHWIN8WrtGaXaHYpR9b6hHKnC7EgBoAPC1ExIHOpmnZujhi0+2b5FP0N
	 EZL9lQwOGzrCSoCbs3C3HlUqj8K6qBbbLGUvTRpoWMXntKLEQaOHZmPTD2De0ZxLHreeZ
	 wfe7qKNKPK8n3DGiQHfR0LlkeYTxJ0L9OzDBcyYFcj6vkfJByxUYkoxps0xvqFvAoBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzNdyNKl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C25606A329;
	Mon, 14 Dec 2026 06:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzNdyNKl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E94C1F01563;
	Mon, 14 Dec 2026 06:27:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797229682;
	bh=msuuqmLzU5CSMRSOKWrT5GK+e7zQeLrmNupKgH6rDmE=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=TzNdyNKluGJlgg228N8iy3BlQLBSl5WLqw0BMuSctaO8eXqDn0nAFQOFcROqdht1v
	 SL6gJHvDYJLOiIuSPEh7/6MlK2MeZO6P+sgGAEyH//FvsiASA0+cqa1P02Jcj/n0TW
	 OCkHqVwjKIoV2YeqDZW39BPX2QA49xu83Qn9Hvrfq7Tw0RmdEy1+T+UpiArGa70BxE
	 XW5/HCn3j6ra+XfPXTWdU4Y4ZkJK4Gw6XE+R7qA8owBESuivyyCIgrulnZbSciNB45
	 qJc5eIaETgunJ4LFQ13oNnT1jyzdQ/C2rX10HMspP4g4y9tDElQDYYvuLk38K+gq3J
	 oNJOYr1pPRYKg==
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
In-Reply-To: <20261214061158.GAax-IripWzjPJIycu@fat_crate.local>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
 <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
 <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
 <yq5acxr5ra33.fsf@kernel.org>
 <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
 <yq5azeu9e7jt.fsf@kernel.org>
 <20261213221307.GKax8YczYovPlxZEIw@fat_crate.local>
 <yq5ase00344m.fsf@kernel.org>
 <20261214061158.GAax-IripWzjPJIycu@fat_crate.local>
Date: Mon, 14 Dec 2026 11:57:45 +0530
Message-ID: <yq5ald5s2x7i.fsf@kernel.org>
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

> On Mon, Dec 14, 2026 at 09:28:17AM +0530, Aneesh Kumar K.V wrote:
>> I took another look at the arch/x86 callers and identified additional
>> users that do not need zeroing. I am updating the series to preserve
>> their existing behavior by switching them to the x86-only
>> set_memory_decrypted_nozero() helper.
>
> I think your whole API design is backwards.
>
> The function is called set_memory_decrypted() and not
> set_memory_decrypted_and_clear_memory().
>
> If you want to have a function which does both, then you should call it
> something like:
>
> cc_decrypt_memory()
>
> or so, which does
>
> 	set_memory_decrypted()
> 	memset()
>
> and not redefine existing interfaces, like I've been trying to explain for
> a while now.
>

The reason I avoided that approach is that we would need to add the new
helper to all supported architectures, and there would be no users of
set_memory_decrypted() outside x86 afterward. If you feel strongly about
this, I can use arch_make_cc_shared() as the architecture helper and
update the series accordingly.

-aneesh
