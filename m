Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229160;
	b=yavfM4Zp7RQdWfs5fRWgpxCeUA8SytQbMa8adR+1cZADuSQOv84skhb2/0yACWzXrzZF
	 PKLhLoVJ54r1+/oSzWNCvx4wmKIkN6uct2QiUwlGu1ghTLdwVZubMMoVRaMaDOkYV77pc
	 e9bhpY66MXhalWCiNuJ3OwVOFQI5BpsIqmsPuqD8ECkpeLEoEc2G7yoYB/kCbVsJn4TNr
	 nmGL5dcw9rMWWgyZO02DCuCJca9M5FjNku82IYnbAl3PL6tbpdyP9adKkBMJx134MKaJz
	 5INyjeye1zG7vgufU7UTZxABzGaaa4Ke3Z5EzsklwKcGWok7dsVXjYO1tbjTfg8o8qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229160;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=SjfAfSbii90j18EW+KknD+qoIrhPvrWq4PjiWjjLfRU=;
	b=qEj28bMxZ/GBNNxaq3um2cfbImXSE7HmrJGwiHz0aT+oSxwrKL/U8J9F9iP/k5Yg0m9Y
	 fsoPYd/P9NReumhEPh1agHplBnI5Aru1muqxpVR+NyENAJb+2xVUg0xrPTFp8KDzhdlbQ
	 VElKKkJpKuTVCwfArm96zDo9rwAlkVR3FsX+U6PpEp2zcUFHJDkOkpsYmIVces3KX/wCb
	 MTexL4QUQENw1KnMk9ZWCkvZEq3gARXV3gQkqcEnXKr8dZCTVYH+PAT1FW0yitfkI64PM
	 myfMNR1ZXNj4sTAc8Oy+3SMWATUcEuSt6WexuSddsFSZYNHbxQcUlENxGgACQdU4SqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PpF/CSo1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5CB606A31D;
	Mon, 14 Dec 2026 06:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PpF/CSo1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A93331F01564;
	Mon, 14 Dec 2026 06:19:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797229160;
	bh=SjfAfSbii90j18EW+KknD+qoIrhPvrWq4PjiWjjLfRU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=PpF/CSo1yHeplSWDjkPJdMgqUnUv8lhx1qN9xKAPP5el5VehAHnOswXaTnlXkuWGe
	 V+qb0IVoQjB/uMVcYnp+eEU39KtOQz45rRD2rKPzi/oIGn30QgkjXuwYEXv/81zKJp
	 3bTARvAhu4Eftu1j1SkbaIjmd2IkGHCuUgi52aybGjkFVcObe5O0KOVBOFOR18dz2Z
	 vsMef95HVH4MEbRQzKdRclH4Gz26k27HKV8ByG/cs9XQ8RDPz/5652ht6PRlvpwyhJ
	 uTfoB79JtnkzcudphzYKHMtHhTMSgFghVuamqFUPb+Pfx+siRnrr0C+AcZPswtvgpL
	 05BUcOBAk707g==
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
Date: Mon, 14 Dec 2026 11:49:03 +0530
Message-ID: <yq5ao6ao2xm0.fsf@kernel.org>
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

 [ ... 25 lines skipped ... ] 

>
> But I'll take a look at the whole set applied to get a better idea of what
> you're trying to do.
>

I have v12 ready to post. It splits the changes more finely and includes
some of the x86-specific changes I discussed in my previous email. Would
you prefer to review that version, or should I wait for your feedback on
this series before posting it?

-aneesh
