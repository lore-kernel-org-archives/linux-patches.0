Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371033;
	b=p0J+CbfOCnNenvu2A0pc1kgtGzKPbVnXWwLA1ByWnOFM1sIjZCfmQB5p+InSZWvxN1LP
	 k2/q1yEXX4TY1cxu+o3nP6u0f/toxi+wJdjPtlx8IBUnuJHfuVI02sndN3WbUDwx+aKt1
	 OvKEok/KHyX1gVWU4bCpeIbOnuid7c9NrTOavAzjKF1lBo6Kh0VVnvQhroQPcQtN5U5Eu
	 p0TIZulH4pgPraw91hkWMkV3V53Y0BGdY1FQ3ZWWabIq+ZVPrCXlsrws2b95J8NdePHlS
	 3K0DIUb3hW4sMJXr4HakHE+GWVfaQisU9f1ReYMauWgcaaMNDDamOtJFisjue1jXvag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371033;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=G2YIxl464PIDDYPjDMor1fzJYcELCQzOx0IYuMHdSYA=;
	b=5O0DnSw+zDGjDf0NVxTPw4IJB/zyRq8HmytqRgGKEXTP8Wl++WpORo6h7g6dRiA7vH4x
	 oEUM0BPHp7LFcrdeMoA64558dHBwBqnCWoJZRNldfXTUjWODbofyzGez0E9YLYTTMECzi
	 nkQPYC3qUJcsHBYnaviohpCg+yCeExZtHD+/W4GYKbrSeGrcK4nyQ/pD/ULVkuacDiK1C
	 mHi5ajfZbXAbmFWDgXQczkXLky68ImqdHLv5jHruIDA71cgM9dmlA6U0PRm1aJHw86Td+
	 IRDacZ3FYnoIyD2nHWXO1B70wn8uVhys7PEd9e0SnvxHw72Ko3XJ9YtZGm226jMjXmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=fifTbgEq;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB97D606A31D;
	Tue, 15 Dec 2026 21:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB97D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=fifTbgEq
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id EB7AE40E021D;
	Tue, 15 Dec 2026 21:43:49 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id bPr_Qg5zY02i; Tue, 15 Dec 2026 21:43:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797371026; bh=G2YIxl464PIDDYPjDMor1fzJYcELCQzOx0IYuMHdSYA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=fifTbgEqaeAVyOyfFpOPMC5YVsbi82SIYvPb0TGy0104Ngq64ON87BkvzB+guNF89
	 mA9u4Ntdf+UIvlOPMihk4bInCmeEK8R/vevB1txBWKx/TRLul4pfJISkGdRnvBsKRM
	 IP5aviZ5R03J58NpiCTdRD/qQEUK0z54xg4QHg+Cna/w86ukuX1XHWYIrG/xKQuAxx
	 oEkjQi7JfKNUcmbYALQv/f8OB/qRdHmUYX0Y+X4+i7DSLSk4+apVDaMTECAc9xYYmq
	 HKJ83jaCu3W3+noOQuvwszag/PargdL8LrYMNfbvlEtivS9wasVsswDEHzcFo/4u7Y
	 RuseWl/lpaYNO+A5lK5/09YlHdb6kP5r9pXjRO00gkvehEone3jhye9BAKoqHgpOu1
	 mSC3HMasj1NzTp5MXiyTYB+GYKAFmwGdP7RxLLc6CLB+iwMev37xPh66soSlNdXBlU
	 xrdV+15AN7SdMMBJ+hpMYHesDvIHRE5zeegcglNf7B4j5LStfqAa04Ay7cGy+f3ado
	 Ws2tGCPE725aNPkVzVW5UONa5EEpR60JLseMRbwVOTXHei3xQablvyyJjNaZm+dYku
	 x1/uCFfTSljG46fMEbZ02gOOn++GXnk+xJgnEMYhD17gEieOdbd7oh5O0y66U5iJQ9
	 kmvMywsKMZABCMCZvFsx5fx8=
Received: by mail.alien8.de (SuperMail on ZX Spectrum 128k, from userid 1005)
	id 55E3440E023A; Tue, 15 Dec 2026 21:43:46 +0000 (UTC)
Date: Tue, 15 Dec 2026 21:43:46 +0000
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
Message-ID: <20261215214346.GCayG0koH39qO5YH67@fat_crate.local>
References: <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
 <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
 <yq5acxr5ra33.fsf@kernel.org>
 <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
 <yq5azeu9e7jt.fsf@kernel.org>
 <20261213221307.GKax8YczYovPlxZEIw@fat_crate.local>
 <yq5ase00344m.fsf@kernel.org>
 <20261214061158.GAax-IripWzjPJIycu@fat_crate.local>
 <yq5ald5s2x7i.fsf@kernel.org>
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
In-Reply-To: <yq5ald5s2x7i.fsf@kernel.org>

On Mon, Dec 14, 2026 at 11:49:03AM +0530, Aneesh Kumar K.V wrote:
> I have v12 ready to post. It splits the changes more finely and includes
> some of the x86-specific changes I discussed in my previous email. Would
> you prefer to review that version, or should I wait for your feedback on
> this series before posting it?

I can look at v12, that's fine.

On Mon, Dec 14, 2026 at 11:57:45AM +0530, Aneesh Kumar K.V wrote:
> The reason I avoided that approach is that we would need to add the new
> helper to all supported architectures, and there would be no users of
> set_memory_decrypted() outside x86 afterward. If you feel strongly about
> this, I can use arch_make_cc_shared() as the architecture helper and
> update the series accordingly.

If set_memory_decrypted() becomes x86-only, that's fine if the code has been
converted properly and you can't deal with x86 cases because you don't have
the hw, you can't test, ... that's fine, we will fix things up eventually.

Thx.
