Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292597;
	b=x6BkENwYUZJhIMLkJhHP0CK84A/O/fymqa/4+FYEDFOLdWNhXcz9HU3gke32yhgaA2v+
	 cE/C7TH6/3UmHNOFq26Bg0S61l1LDaREBxxFCj7IX8E3zp+sE9LalyGk8B4SZwbs88Wn1
	 nZUEHl0GsGNBkKosUJApzLwJvalxlhmIdIxyj0D5+UNaOcjYBG5W5HTUHxH3cG75+D+Yj
	 wLWc76V3S2aRYriJtGNVq5GjRXtceFHiNJgMXd34w3i3neuUUGxio6GgDsi4de5fXVkYt
	 SK55RafwX7tK5r/ykVu28IfgSlxMIv3felcLudgJYwkmVdlqQ3XG853Nrn/RnB9lceQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292597;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=EHwh6GxQQPeSXbB0UqMLFghQGfjfmYUnXQeT19VKtl4=;
	b=I5Ch4ok7pMlDf2ZFBL8qXt+tLVH+yKrrwMIlY73nkbCk/VqeAIE1DpXI3HocFCdxxbVT
	 vvyHK1vaQFuYqbg0VsII8RY951l8D/ZOzve0y3rIqQzQBnjBUT2uil1hQDMKMZk076C4S
	 hcqAJgGQNHheFyVuFiqIdXNP1toGXFdLjEoejfkaGZex59rGLgtZxoglyIh25SaaXkwO3
	 WBZwarj7sGsqDfxLUr1yclEfmZxgbgj6UuQOLB7sVpuV+DeSqEtTlsncaMMtM/B12jJFj
	 HFeRSPeiIxcbfBUJFuex4yOiEoJLClvLGG/euQDvofIkSsAfdnkqEOopMjaIn7k4KkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6LtDsOF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C58B606A333;
	Thu,  3 Dec 2026 10:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6LtDsOF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77D531F00893;
	Thu,  3 Dec 2026 10:09:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796292597;
	bh=EHwh6GxQQPeSXbB0UqMLFghQGfjfmYUnXQeT19VKtl4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=M6LtDsOFu4bVoOONHtzqo7XBkYRqoHToH0MmMtQ0Db9Ml4D+pJbzkoMmPYg4Jmu/S
	 tsZEKGXzxLU9pNdJ9r4x1ShJ4nClvGGAuvdDqqRtd+J2q6ZTG78NWFfX6DoA9fRgwh
	 96X5BGekjV2dhC3LBmuzChWi4tjUPgZbaAPoQwpbID1YPr6vAk+uPbvgE2IhAJnaM4
	 a8dDJasybarK+IPNSLWIPCNYSx8ezOwevBaZl4+x/r0mT7WbDfrHZcQFr4pm452xWA
	 jkCdhTAKffYP9rbVUGlhH+dOOrC1kBYWQajfDY920DuovR9bwFt1xsn+5D2sTzcRbb
	 QOOKJAUI2sQ+A==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Dave Hansen <dave.hansen@intel.com>, linux-coco@lists.linux.dev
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
Subject: Re: [PATCH v11 00/23] coco: guest: Add a shared-granule allocator
 for host-shared memory
In-Reply-To: <dc5bc322-0967-47d2-b279-464abd706e22@intel.com>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <dc5bc322-0967-47d2-b279-464abd706e22@intel.com>
Date: Thu, 03 Dec 2026 15:39:42 +0530
Message-ID: <yq5aik1a3cbd.fsf@kernel.org>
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

Hi Dave,

Dave Hansen <dave.hansen@intel.com> writes:

> On 12/2/26 01:54, Aneesh Kumar K.V (Arm) wrote:
>> This series tightens the alignment requirements for buffers that are shared
>> between confidential-computing guests and the host, and adds a common
>> allocator for host-shared memory.
>
> Thanks for splitting things out. So, serious question here: Have you,
> Aneesh, the human, gone and looked through this series?
>
> Because, I suspect that you want me, Dave, the human to go through
> these.
>
> There's already quite an asymmetry between submitter bandwidth and
> reviewer bandwidth. If you're not looking at these, in detail, before
> they go out the door but you expect me to do so, I'm not sure wor that
> could possible work.

Yes, I wrote this series. I used Codex to improve the grammar in commit
messages and code comments, and as an additional check when reviewing
changes I made.

This is v11 of the series and incorporates feedback from earlier
reviews. It has evolved through those discussions and is not an entirely
new series.

Was there a particular change, comment, or commit message that prompted
your concern? 

-aneesh

