Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797144117;
	b=disfcb1zN4j5mbBW8B34Tvf8lt3N2XWmmZOFXWamZ7lYw3NtDyBu5BtsHdoR2wdsgZeH
	 2Vkc7Z3IEW35lKw8TdLutKZCoe5jii+Zhe15+bkpYFK8gDhfCkohZo43yK9izWj/bqIFu
	 tRc6K3M12FQ4sGOqyvRlxfcMUxbUwyYCWOZeBT5GGb3YwAdTKc8Ouz5qWoYNCi3i6FSaX
	 KVU9SBYjPfY1uJS127bH596x6V7LjrtN+lw3IeYS71LNlq3/eVwENncTHHYUgr3CfWLD2
	 lnJqITTV7++zdjLVz2SaK7jXx0U51f3ebDMVRvXRRU+V1uBcZiN84DSt3lpocYstAqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797144117;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wQe0p+ZZnbFstJcxRz+A45n6/J29+3Zj8tmhIlPY7js=;
	b=l2q//a1z07sgif93plux4IbWliscfv0aS1E5i4HODuS8GqOKKUGoFURoW2LSFlNLOZE6
	 Fr77QbDPonL4eN1WQ2RDp6lR4BJVok/dU/t7p5KBEHruFD9dkJg+qI0mQTjoth0YqWN5l
	 a6AiwJ1Y9uOKvv5UzaXA0CFvwjDwnzR2WavjONmVRDeovmSPFzShfQ1tswO3+MiEtFmx8
	 wnB52YDtQGCl67nb3u8jw9QcrcuEqJo05hNTdb6Y9lnrrwveSq3DM8DkN0eeu0wiVkZ71
	 iVonA43PzSf+IFWAM/+OQtq5AwrTstom+R5QeaHPRyzWa1+i9DoyKUopZem2K9h1oow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b="R/7oKF8c";
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A839C606A329;
	Sun, 13 Dec 2026 06:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A839C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=R/7oKF8c
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 8801640E00DC;
	Sun, 13 Dec 2026 06:41:48 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id EXJFmNiEDy-u; Sun, 13 Dec 2026 06:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797144105; bh=wQe0p+ZZnbFstJcxRz+A45n6/J29+3Zj8tmhIlPY7js=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=R/7oKF8cS1RtfsSucgLu4JvzuxPEkP1OrVly/N+d0UteagGWsaoe8mW6zSLJFZO0F
	 pIV6R152QxAoDod3Ao6Zf3knZJOZW2oeGRBjJ8KQP6u6gkTwWJk5risIM7OlgLaq+8
	 nsla4Vi35aIRMgAMZYiquyvp3Z5N13qh6NR/QKtVw45tEgPBEqsPIA32NIKLOMSoc8
	 92KIMX/IMszYOYD9nAyJcqZUDWSxn+Dxg+h0cHhquUmLO50Lq7gE3hEobOkxFFnJVV
	 lDtagrV1OfHF9w6pz1VulJAdF43MFxc3b1nKqVokqdkIM/j4ZvQKdZczkxuwTAD1m0
	 qqfENw+50dvZ/bPTR2nnqebnv5mWz5sN78kFx9eheVSGKx/I8KpvKxmwu0RGRa/qUC
	 /bFeIaglP4n/RpB/ASV4am0SJo3rHEHQD8z1qI/MxBoDgEOKWhL06LKMTphXxXjX1h
	 VXljA/uw3PZ44kF1AZBMmFZyqIfx9dMxeS5l1lciWtD4rFuxRJCMV8bFuvj30d4au2
	 B1gXGQwoxR1CcqBRBwbsz03wsQFImLAVJKhajE6vNeXH73srYaZs74hlUI71iFcSc2
	 OJzqmGvEGw6Dv5IcweQ7SFLHOLuqXHYJrx7Pqkl6lAlNjHNqqUCv3Aix5J6b+zLIDS
	 abdQehNnL2VtfX8qrXXpjpIc=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 618AB40E00B8;
	Sun, 13 Dec 2026 06:41:02 +0000 (UTC)
Date: Sat, 12 Dec 2026 22:40:59 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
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
Subject: Re: [PATCH v11 07/23] x86/mm: Clear memory after successful
 decryption transitions
Message-ID: <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
 <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
 <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
 <yq5acxr5ra33.fsf@kernel.org>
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
In-Reply-To: <yq5acxr5ra33.fsf@kernel.org>

On Sun, Dec 13, 2026 at 11:33:28AM +0530, Aneesh Kumar K.V wrote:
> The followup discussion suggsted always zeroing in the backend as the
> simpler approach, with a separate API for content-preserving sharing if
> needed.

What about those who do not have to or do not need to or want to pay the perf
cost of zeroing memory?

We don't shove mandatory and unnecessary perf overhead down the throat of
callers no matter how much you talk procedurals here.

Yes, it should be a very simple explanation why you absolutely must clear
decrypted memory unconditionally. However, all I have received are some
handwavy pointers to some threads...

So NAK.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
