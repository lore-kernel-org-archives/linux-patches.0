Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832292;
	b=EhhodUS7uvpZNcxE69/8mZzOlTIym3kSXT1popRU3eI0He/BkCsv0BWqIUZT8obhgekk
	 jQG8IcWxPgYQhKGBJn/2SDOYUS7SX3OYNIuaA9f3tnLBPWYba/cLPB3R8ipLUHLzb+TuW
	 deOTrEChdWN7yKsL5Dymt1vZ98vefhxIJdIgt9VSIHw/Tqj7OglvJ0aKUA3i5Mgp9M0ou
	 Al1YA5UDPG7GuEjLTl0R4gUnFqr7wQo9fqG+eYi6BEOV2ETtPrKogVAxQw5s5q6jS/Tuk
	 9tRxgm6Y9vq8ysSUhnB+BQkvkvP0tAzU5dLQy6W2m/BjZ8IE+wrCYKfg93GRS1h7BRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832292;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZPB7r2YHHCOniEvjIHqC2iP4qBQsaG9OEcDdOUUhrXI=;
	b=U+Q+pxdtCbaNLEZ94eVIVxJ+++oo6FewLKsMzguiVsgAYTOlB38IJgGGwaLY1b2/GWOD
	 9Vgpr4dzg0HV+f2U5SwO/5NYo1wLOzvY2vFpw41VS+YYg8/fmNlX/OdupffDm5vTIem4C
	 Exxv/W6G9Gi8k0GcUZsnu9PSdJWpUo5IfYykOyucQGwAgaIo4eZdIxEIImaOTZIbXn4I8
	 3xGY7bnvr+LMiLI7eAHzZBpxaVf05rGgaZPUKr5NJTaRzbv5FY+Ru1ecoEVFzQkJhMJrp
	 /LPIx79oNJP0O6Jl8wTY3N3TFj1h/Ui5izFBkiBYGV3fp1IgjyN7PKt76XEF5Y8t5Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=ADYdLREE;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6665606A68B;
	Wed,  9 Dec 2026 16:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6665606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=ADYdLREE
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id A783B40E0268;
	Wed,  9 Dec 2026 16:04:48 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id b48BPOLk8cvc; Wed,  9 Dec 2026 16:04:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796832285; bh=ZPB7r2YHHCOniEvjIHqC2iP4qBQsaG9OEcDdOUUhrXI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ADYdLREEDY/wEEdNY5xloPsVyjY4yczRUvl1FAsHPFTH0rLrImzNNhXx1N2gRY33p
	 W8rOXJK6k9bPF9xRviPEoF+YGB31jWOIfnL9ftWLMo4P7PCLgoczrbugQF+7qc53Og
	 Cmk7PA/bpAk2ek6TGYElQtLNATa5a+nvQWRXnaTY1D08Aqq6yQxCFNw8SyoUUPOFcl
	 wEkjtAcwD4WyZixd80P7Vz1V1eIaQFxN1z56XXS5sCAn0Ruaa7NyD6rpX2Yti7gebi
	 g20Lf8+Wh2V20g4QlPGV7fBp0CVg2mFazPt1PMKIIjTJycSR74EUH1TYBOFwB2vJGZ
	 h6mbiE+DpduDwE8SZgF9klnuEMIHaRdXPeU1GFMQKfQg8Y1LHqfGOa7TCwzNfAO9Nu
	 UJw1ss39eLesIkt0nSA91gUY9zLZa7yUjU5W9EJ8oYPVJZYkQdBNsB40iAqZJaSuk4
	 yFNgyfAUFSzSrao659Y1ovQQ2ij7DHlCf31/qKRG2mClS4pfx6365kFpzurlCrel5O
	 qXEat6HxelZJgdViCI8OvQOluaHOTDm8Z8L/UyNbxMtSmbp8Os+PS9xVt+3zoVZRze
	 zGADi9bC3Y50CA15/+Su8BdjmOWs3Q9+ts2te5R+3DW7w9AROZcIT1pae5F5gcjqmL
	 mZsAHOgOLNwMKG/q/JkR8+Zg=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 6A0B640E0244;
	Wed,  9 Dec 2026 16:04:02 +0000 (UTC)
Date: Wed, 9 Dec 2026 08:03:59 -0800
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
Message-ID: <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
 <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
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
In-Reply-To: <yq5a1p7qud3z.fsf@kernel.org>

On Wed, Dec 09, 2026 at 12:58:32PM +0530, Aneesh Kumar K.V wrote:
> For x86, clearing after __set_memory_enc_dec() succeeds ensures that the
> final shared mapping contains zeros.

Sounds to me like something you decided. And you're changing the behavior of
an interface which might not need to zero the memory. Instead of adding the
*choice* for callers of that interface to make and not touch existing users.

Or better yet do explicit clearing calls where it is absolutely needed.

So no, not what you're doing now.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
