Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161815;
	b=nZHBTuuUPHgbSaNwsqWwBUCsFDGK7Z3OrQxiUcFjv0U3U9BgMgX5VhU6d8/OgjFtDMgc
	 O42z24v2qXg0CAjAOBDWHuF8W4sKT3554OzU+nnd98mU60clDB+1rSrbXw9LkR6nvONQq
	 6hiP8S+EzThJfRX7wrfGZH4MHCCK6Z+jPFlUqcQ/M0uAR8CDnbiBESTF57TJfrOFmFEWw
	 mlxGF0Me+WxwOZs2DGpgHCztK5TjmqGkSN2KDIvnyNPgRzYNPaDabBtHTa5RX1rfisZj4
	 +bESWHEvHEPfswJXJfJbr5G+Wx8yzE4RvRpu96gz59qBdwAC+6KTJ8rD1QJ/h1hDDUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161815;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=+4JYLvKUakMhAH6DbbRJt1SajQf15whAs+uHho3cpI8=;
	b=cWp9vpYLYrARHXV8W9JhrdqRWUIF2vzEc1rhJmLjTbJ4uF3Pc2MRstgZUdNQ2D7JnjZU
	 Fez3eHOLAE2/1eeGJsLACFVqKo6uV6S0amyLnB5OGFo/ehw86tJAspH/fjXiwSnHmCfB5
	 kD7FeYVaxP2vS+zz2MQWrfR40kFDV8X3xjiuZCk5D6PXseIzIiQ0rFULL1T4/G+Mp4hna
	 0eg44dGpd4YHqmRR/q/mS0DkjJWaNP+0ozLLdGasMIyuLpr+Bqxeg4DV0MNU5gBOC606p
	 ssIXpXwEWVNCV1nbznDMW0vForEhGhF7cyZ6/DWAa5pb+lQ69ng0Qbg9r91dVXKGZaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Hzpy/CBv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41909606A327;
	Sun, 13 Dec 2026 11:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hzpy/CBv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B5131F00936;
	Sun, 13 Dec 2026 11:36:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161815;
	bh=+4JYLvKUakMhAH6DbbRJt1SajQf15whAs+uHho3cpI8=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Hzpy/CBvo7j31HZrHn926L9/XcaFfT0JHURRV7EFVYuXbNjDUEi7195hB5ouIc25F
	 mSc5l7MBZSK2sTAfvPVtgktoEnAVVm0YjTBdckEPoLo7O0auEzeLThcoBO7Ln1PlBQ
	 ZQRh2pQ9NLm37McvBs9wNUBAYetFbZ9pzdT5UrJIw6QbVS39bxAk6KqF4XRfJuSO4T
	 Z1HFYU5Ng4E3KESihxf1OWq+tMgvM6mpIIrHND94wBmfKyCb1WUfT4fyITnPDMoud0
	 493EuTgYIQmNyLLcOJROy4zAEpAojGArBubx7ryvaBnbcq0JpiEHSXmtWYMlVcbHcd
	 aaTc3ltlDb+Vg==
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
In-Reply-To: <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
 <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
 <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
 <yq5acxr5ra33.fsf@kernel.org>
 <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
Date: Sun, 13 Dec 2026 17:06:38 +0530
Message-ID: <yq5azeu9e7jt.fsf@kernel.org>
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

> On Sun, Dec 13, 2026 at 11:33:28AM +0530, Aneesh Kumar K.V wrote:
>> The followup discussion suggsted always zeroing in the backend as the
>> simpler approach, with a separate API for content-preserving sharing if
>> needed.
>
> What about those who do not have to or do not need to or want to pay the perf
> cost of zeroing memory?
>

The VGA mapping use case on x86 is handled by adding
set_memory_decrypted_nonzero(). All other callers expect zero-filled
memory, which can result in the memory being cleared multiple times.

>
> We don't shove mandatory and unnecessary perf overhead down the throat of
> callers no matter how much you talk procedurals here.
>
> Yes, it should be a very simple explanation why you absolutely must clear
> decrypted memory unconditionally. However, all I have received are some
> handwavy pointers to some threads...
>
> So NAK.
>

The overall goal of this series is to move allocation callers away from
the set_memory_*() interfaces to alloc_cc_shared(), with clearly defined
expectations for alignment, contents and failure handling.

The existing set_memory_decrypted() API interface is unclear about memory
contents after a successful call. On some architectures, private contents
must be scrubbed before sharing to avoid exposing them to the host. On
others, the transition can change the contents, so clearing before the
call does not guarantee zero-filled shared memory afterwards.

Consequently, callers needing zero-filled shared memory have ended up
doing:

    alloc_pages(... | __GFP_ZERO, ...);
    set_memory_decrypted(...);
    memset(..., 0, ...);

The architecture's set_memory_decrypted() may also have to scrub memory
during the transition. That can mean clearing at allocation time, during
the transition, and again afterwards.

Defining the resulting shared memory as zero-filled lets each backend
clear at the appropriate point and lets callers remove redundant clears.

No caller has been identified where the completed series adds an uneeded
extra memset.

Failure handling is similarly inconsistent across existing call sites.
With this series memory is leaked on a failed transition

-aneesh
