Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228771;
	b=X1p4VuazhwnxJ0P28Wlp9cZWaWItm/sbx52eTfqnBbCGOtdEGPgh/QtTXWqGb91JaGLm
	 A+DBMuyrTp47p6EW1PqtIFgLQAB/sTuSbk6DuQe9rGIMsEzg1uSBi2AxIVHCspvVq/N9x
	 bbFbsWepGPWUmUzmYeOnTYBHysa6T988ag4XmNHxFQr54tB/AGwuq3H3AQVVTL06UDW/5
	 /Ph7VWEE2yHLDpTmP1Whrzm048zdtTCb5lpNahx2RlRaMinsEAKOeAEzTdbU6X3Y7znHn
	 nyJxAJsb26wobGgOYg8MPHa+qkVJom8C9fCJErcpPaXvTOONXOveHQ25+2ngPhCv1RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228771;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=nKpMP4JXghbdIxjggf1d7sT8wYgZDHGvs+e4axT7cd4=;
	b=30UA5fDNzZukyDH0oTs04o98fXzJkLsLloZUQitgJ4sL9GO2kMK9CwFYqRnm8VP3I2wH
	 591ZqSvNL0Y3+nHvkExsFAizhz+HT2zJX2aa/QgZdqqCuG8hLHPC/tRtgVskCGebMmPL9
	 xtPFtvh8DMLAzOzl9zdOxe3g73KuygJ7eJeDqrBli1uD9xCW1GcX8oBTgD0kSMhgHrE16
	 rEPNCESaZA/QmMZDKaygcNUeHlt1XSsOEH/rA6XjQvkLBlbtC3Okd3YqQ/q2EBLxsM+Lp
	 UMu0+8kik4JmhXKP8KshfWdFCOpQGXGZtE2eSMBNHoyk+HPsK8ARd0lbTV7SYnxLSkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=Vizi50TM;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE6A606A31D;
	Mon, 14 Dec 2026 06:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE6A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=Vizi50TM
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id C0ECB40E015B;
	Mon, 14 Dec 2026 06:12:47 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id 3DQRhQz-ZyYi; Mon, 14 Dec 2026 06:12:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797228764; bh=nKpMP4JXghbdIxjggf1d7sT8wYgZDHGvs+e4axT7cd4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Vizi50TMgvAZzQr3SWR/C6fFBC5oG/M3lykby7VhfItOErKmPVpEc0hBuGkddT2DM
	 JKiTCa+5NRw6BQXqFO5JXjaWm6WGfyz2kFhztiPDXfL6TSB0hdlm3CSjJ7JhHx9skg
	 Wm5JJyz/o90EhDpekWDYedG5oe5e4dMa+W8lQxZeE9IrD4x+r2F8vuvAjwpYG7lron
	 XQJPmAHJ+r8PznV1wFcAU/f9OHDyeUxx0XJmpMs7kxTwD7PkM2irl3LQd80O71iDsb
	 afIgaof0pmCbFG0O2aUjbmcmkSIs+ywmSSC1j8DOOUxxAm4N+Q2ff3Tul9EYIcAdR/
	 YH7XvE0rJDX2jUX5qTi7wjKSwvcVyqjpiuq/dhWsRIMA0yxL2H59t3e67bBEdeCrmd
	 uCkNpQ8YSWuML6cQiuuYIeR/qmurWsKV3K7dly7U5isf7FNiy4g/Vco0II+DKpEJOM
	 I4FHhk//6Asz00xUmVf7EmkvytMQaL/ftqFoLbYhKR6BF/tsqEoRiSq6y1OZjyTKWb
	 qedZTxiR62yja8XQ9r2PzvOXdsOHmfIEHPuC0voCNQVdT/BBh694BwW4o3ZjKhhY37
	 Yv3+nh3ILU6NsUf7vi0dUJDUuBpXjJ0aaeU+AZmdMJbIvVm0JSGAtUYwxpr8sFPKRM
	 NsNevc6xnqZnwvf8Oaqo70KQ=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 2134F40E00B8;
	Mon, 14 Dec 2026 06:12:01 +0000 (UTC)
Date: Sun, 13 Dec 2026 22:11:58 -0800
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
Message-ID: <20261214061158.GAax-IripWzjPJIycu@fat_crate.local>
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
In-Reply-To: <yq5ase00344m.fsf@kernel.org>

On Mon, Dec 14, 2026 at 09:28:17AM +0530, Aneesh Kumar K.V wrote:
> I took another look at the arch/x86 callers and identified additional
> users that do not need zeroing. I am updating the series to preserve
> their existing behavior by switching them to the x86-only
> set_memory_decrypted_nozero() helper.

I think your whole API design is backwards.

The function is called set_memory_decrypted() and not
set_memory_decrypted_and_clear_memory().

If you want to have a function which does both, then you should call it
something like:

cc_decrypt_memory()

or so, which does

	set_memory_decrypted()
	memset()

and not redefine existing interfaces, like I've been trying to explain for
a while now.

Then you can switch users who absolutely want to clear decrypted memory to it
and leave the rest untouched.

But I'll take a look at the whole set applied to get a better idea of what
you're trying to do.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
