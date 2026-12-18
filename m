Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619599;
	b=ZzFqlU6kau2Dp6qIRG2N23ZtRbdBaSVfOCfb9+ms3UYQcbqOS3/23uw5mxTFByvqE0Po
	 GLZipRl8B5V6FffgkkahNiuCYqbxYSRzghEimPFfa56mkPemfIhbunYSV1yvsJxflb6Z5
	 rXpEJPga4MIxXytJsQp7nAunFcRukDVLAmPSdn8s0GzsVzsUn73eG+rJH+L3v/WdNiQEy
	 x0JdRebEmmQNbL/DdWTTF3PsA8BYoL/OoPA07ti1PgGK9WyTlgnBRtcMym6BU0+e9Xu/Q
	 fbqHuu6RbXSjKsqStyZ+WAm4LMk9J1J54/Qwv97f3zVmajBmuxrwOWU/vyMhHwLOy2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619599;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:
	 Content-Transfer-Encoding;
	bh=on/P2y0P2uSAETY1psYak54A6Sih9jGNhtLy+S9uBaI=;
	b=Ybi6ZSDS7YIL5Sk+Cc+iBH9HQYWyVZARMC6Y+PVsYtVnuBVzf5yfPcIJEGZ5A0BQZhgN
	 QYUWusfUW14fNm3ANud9kxY2m9ZbXK5ZoPJ3xXNmMkdYNkR9g02gaBC7K/NdQfx7L8VPz
	 mFGXOA2asO9Udddno9KzmmcTaGhPdARsNjgJMBT2RzauOhQmKPTpMIgdJ5IgIO3s9nQFQ
	 bsaM9x+1R0bVp0WuDxifBwHgOBJhP4xghKRIMu0oLmP6AHx8tRqnS5yuYrHR3Run9nGX6
	 Y2MrmfLK9xASujvGc4g5H212rhBxgj738oAVKXjcRWSChzzsnuYcro34rQgTa9d9nFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=fail reason="signature verification failed" header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=k1HSVaGj;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 970EB606A336;
	Fri, 18 Dec 2026 18:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 970EB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=k1HSVaGj
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id BB71A40E00C2;
	Fri, 18 Dec 2026 18:46:35 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id kz_bqBqb6V_i; Fri, 18 Dec 2026 18:46:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797619592; bh=YhXQh4C3ups0WAttcX/G1osdpeoHG3FxzNZPQ1tWEng=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=k1HSVaGjWBI58CYBpaPs/Y21aX0qEXbBNeoCeHT5F3Lc5GfDL9YE1InTEuLRtj/Lf
	 iuIxcFOvLvAom6HvlUqz0iXMnvp9LbCMaeK5uWxLPMs1jhTwWGpjdMrazPKGNCx2J9
	 YvyY03snNcY9CbF1aFCGspUfqgudGj8ehPtifZkj9rjM/DqGmCBl5jK1M4Lr2AxIDU
	 tgPiyP+Tm061LSHKh3ZToIRAHkQhGwahx4JPGX9lpFT88bO3t1sMM3NRXCX7jGwmN2
	 sTMw6OEFEEhxuLk6eSdhiFFw3Gj5fXPaLTT+jgqOlC1EezrXHw6RodgHLfI7XJ2swW
	 GrlIKKRQKwp6JOoQr4NQE5FhZcDHdd/dAvDm59llCJcQtaIJbfC7xAoLyWjGZUaUXw
	 YV466U7d+EpaPo/gwCr808Fs8G9aJWj+YgArA5yzsdoWhIHOTjCYeVkTGPjb/P0kms
	 16y88yJ1QdDW9WHKIcnHOCC45PckLnThE7wzX1gX7merXqNQndNPgCnI9ynlZ1mx45
	 Ys/lUyoi6DVfveIdIflY7ic/ASIJy4Y/S5OqTCzy9cwv0sjXxAIprSKzg81la/XfQ7
	 gBAsk7mvt79kXKlHPL02WnQ9TnOLWaeJrGwXqHH/rIaolB7VFJ4oEbYh3C6rviLRWk
	 Lth1qBlTa7PUVA6H9pyTrHWs=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 9AA2540E01B4;
	Fri, 18 Dec 2026 18:45:48 +0000 (UTC)
Date: Fri, 18 Dec 2026 10:45:45 -0800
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
Message-ID: <20261218184545.GGayV_WW4WhTcAQoC6@fat_crate.local>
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
In-Reply-To: <yq5a4iccjt8z.fsf@kernel.org>
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 12:20:20PM +0530, Aneesh Kumar K.V wrote:
> By =E2=80=9CCoCo firmware stack=E2=80=9D, I meant the entity that assis=
ts with the
> private-to-shared conversion.

No entity like that on SEV. Only for some special handling.

> The connection to zeroing is that the contents seen through the shared
> mapping need not match what the guest wrote through the private mapping=
.

I get the feeling you're making assumptions without looking at everyone e=
lse
and imposing some of your rules on them. Stop it already.

--=20
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
