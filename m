Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490236;
	b=Qi4NAHg+Ng754bTcd2VgfAbyBE+MjPNAXmcXygjGn4MHcI0KOnzdVzPhUG6jc4DgCG7e
	 xcBKMYPxhIBEnCJCMRz++nqZWvs3pnANyjbkxEsBJQR+HIxlq+B1d8gVzHNxBi+afCxeq
	 LSRsNo7TjWKxgczbJnm2+mtywP8SFyiouQ9INcIh2E0lIK9GOAAoirFsB8wbpL7nvyY35
	 OeRWTWPSSk1KghEcJHep0LQ2fSHC/t1tQRfEmhm3lrnOFqjDOYWk1Dr9osiO64sNu0Yd0
	 vAOi7G8XLEYZGqibNUf4p2Ih9LqY/d8+AmxmlU8DaUF+wlFdi7QClZdd4wIw86KpPlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490236;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xHWIDBigPTOlHkNcGh+loDRTfdEpQqgTogyTQ0I1F8Y=;
	b=fSxIysYTqgE/qB6/IXOaXeszR4VhBYBM0ZcAe4cSkWiK94C4/oTshszc4qiqGGLVE/+8
	 MCXdrT056rzkz2ffcSrMyRJHZtFcdwBjBiIuCA+o4dmpNc1B7D8UlMi510DGRMrfET/EE
	 WCRle0Lua6BOGhbtARTi4rapveOaemRTDu9QS6sDNiXc4ttej91Ay3xsRPPtGDKLJq0l1
	 hobmDwE7e/ihg0+ILvymFSoqGJ0w55FOkvZIUSrjaBMOJRzDe9LDn12Qyj/p7dfHHjfMG
	 xWFR/558zkAW3c2p+xMhkbNKYM8MiAD5ruHrPQdzH1zO2SwRj73vTWbZCTK8tH5YRsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SM5Ukexv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE80B606A31D;
	Thu, 17 Dec 2026 06:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SM5Ukexv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A7941F00936;
	Thu, 17 Dec 2026 06:50:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797490236;
	bh=xHWIDBigPTOlHkNcGh+loDRTfdEpQqgTogyTQ0I1F8Y=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=SM5UkexvV52ABcKDkpZLyH531b53Zgokw/Zx1eUZcTSaUxUctwIDLvrsSmwj7dXzV
	 GtwGHj8rB1RqhupX3vgDq7lvlS05SpM34cYI2PPEWDwF6NcoWCOJvPRooqFtfo09tN
	 e2kgj5TMfNZQKYSNFFvqc1N6jqiaTROImqL/3x0p6qKXDYpTvbosDCUDGct78DrusR
	 EQavonyrmsHI2MkVHcFnbw+YcitmQqus10jhjkzM4BXCCM3SSk/SgjFAsyhGptcslq
	 GLpUswy7cYLteEu4on9ynr0+lUz5zGOmblzvgN7qLX/vLXVBTxKgW+UT3Vd7L8leA7
	 muy81IfN4N6gQ==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Jason Gunthorpe <jgg@nvidia.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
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
In-Reply-To: <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
Date: Thu, 17 Dec 2026 12:20:20 +0530
Message-ID: <yq5a4iccjt8z.fsf@kernel.org>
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
Content-Transfer-Encoding: quoted-printable

Borislav Petkov <bp@alien8.de> writes:

> On Wed, Dec 16, 2026 at 02:05:19PM +0530, Aneesh Kumar K.V wrote:
>> I meant the CoCo firmware stack. As you can see from the existing x86
>> callers that need zeroed memory, they do memset() after a
>> private-to-shared conversion because the conversion can modify the
>> contents.
>
> What CoCo firmware stack and what does that have to do with zeroed memory?
>

By =E2=80=9CCoCo firmware stack=E2=80=9D, I meant the entity that assists w=
ith the
private-to-shared conversion. The connection to zeroing is that the
contents seen through the shared mapping need not match what the guest
wrote through the private mapping. I guess for both SEV-SNP and TDX, if
the allocator needs to return zero-filled memory, we need an explicit
memset() after conversion to shared, right? Clearing the private page
before conversion doesn't guarantee that the resulting shared mapping
contains zeros.

BTW, I am reworking the series to leave set_memory_decrypted() unchanged
and split the series into two parts:

1. Add the shared-memory allocator and convert its direct users,
   including ITS and dma-buf. Zeroing follows __GFP_ZERO.

2. Convert DMA and SWIOTLB allocations, including shared CMA handling,
   pool allocation sizes, and sharing-granule alignment.

Optimizing away multiple clears can be handled in a future series.

-aneesh
