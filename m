Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475412;
	b=z7bOBV+Jox6CgF+QgK9TewWAQLMbMvRnBl9nr80ex/0qzNNJiflL6jXxkns39fAzhh+s
	 w+KZQkcIpNxNQkzWL7SnxlcgcqzO5z3ql+uCIKjWobtaMcULti9GrfYvnppBAoYE+4DRa
	 R9v39hrmoYbXHCuFvTJilmzrytNE8aMsGyaj3tCVVXbqohaVUMKPQJCMTnHeXG2YW/HhN
	 Tv5OPP/DH9mCyO+pQFpcfoFosysxU/OR+EGvC4n4YOptYVhyO1zs51sH0kAV32/XgdbK7
	 zMRuIaKd+kcRcEykbYmFBc2c9BmP3WyKl1kqqoAx8rAnFG9gHe3dc3njmRMegBLryCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475412;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=00TcMcEbzAONhh3xJe92pybKWpuuMq8IKzo0SzpfJVI=;
	b=FWIEa9r3pRYM5vNN0x0nYo+k2ENmnTyb29aQQAnBmOKDsKiAYeiYp0DbFosGNgynrS7N
	 M9nnDwmWfcDrH40l+pFFlQDUAl1rzbx5/j5EwmuPsTGK7X6rayh/3jK5S6z/twSdLgVcx
	 CUsmZ74LrSt0jNljkCgp4TL3HUYnwZvEW+/afynC83jW/qZIwRgGEiMezjFuiCw8obcSi
	 7hbUTOU/Ol2DDcH+mg0KXr1TflVMMMESoFniZcassUR/8ZCj9Ws6mMgN82z4tArVn7896
	 z/2pHVFSu/F0rI0FE+QZ2g6N9c55ArDV6zI3xetGyYcueDhSKqpM0+eLypFbC20Zq5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b="kDO4Fb5/";
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93900606A31D;
	Thu, 17 Dec 2026 02:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93900606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=kDO4Fb5/
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id A4C0840E021D;
	Thu, 17 Dec 2026 02:43:28 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id xCpwEfD97n6o; Thu, 17 Dec 2026 02:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797475405; bh=00TcMcEbzAONhh3xJe92pybKWpuuMq8IKzo0SzpfJVI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=kDO4Fb5/FySD2oS0YEpqauUpVa7qHup8MX3HBzkF7nZ79hr4kbEuIFWNbVTrTCbTQ
	 8aSiiQ5P5mTSXJp4Ha2WD0XJnfV2xdTOaEpBt8JUEhOnhsN0dc5F0tSQNdlBuLuOw4
	 m1TaZWuS5RU9Vl2J6TCF/TPAolvBhbtdHso1XgLEr3zYp6BaQYAc6zE8DkICcRl6Kf
	 j7yQ16dZyIYRd3fwd7gpjCd+aUQkph67GSu9CPqWFGJ0wH8vSCkPegj3LFP/PxAryT
	 oxmFw+YnXRjtgaLiK7W3slGc5jH6hyELUzz2lojY/92CrdZ4oL+k37/piU9iG7pIYQ
	 CaB8Bj1OXE4ABDzfXDfEasEWgcpHPrSYW7RvPgKl6eb8alncS3V/SuETXE6Kyu6VSM
	 JFIpY7+KgyQd2tatQxh5CLErJLTPKjPmfb6qtgy8hkuAvnr+kkSVOLwVUX50TCrGPJ
	 ND9FTWUCj14JllzcoRvCeTg4ZEFgmP393zuzfXDF++p3hjy5PPeRt5gMBpQ1Agabeo
	 X5KIS4wgaGL/flqpGvrrBzlQVw9aW8KOkcUsw+FsmGcTtXQjXz4+IVns85cEMzhZlc
	 0U/8B97uy3h8JXAwN9uYNTSw9jFWUI2cCM4IdCwX/UwHB+vFEWSOHFS8TS6exBA+Ql
	 bxYyk+Vk6IT2nZ3NbYaN+1+M=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 8AA0C40E01B4;
	Thu, 17 Dec 2026 02:42:41 +0000 (UTC)
Date: Wed, 16 Dec 2026 18:42:38 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Jason Gunthorpe <jgg@nvidia.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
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
Message-ID: <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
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
In-Reply-To: <yq5aecbhk4hk.fsf@kernel.org>

On Wed, Dec 16, 2026 at 02:05:19PM +0530, Aneesh Kumar K.V wrote:
> I meant the CoCo firmware stack. As you can see from the existing x86
> callers that need zeroed memory, they do memset() after a
> private-to-shared conversion because the conversion can modify the
> contents.

What CoCo firmware stack and what does that have to do with zeroed memory?

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
