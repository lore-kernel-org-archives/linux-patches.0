Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660014;
	b=UezmlYXe1qno3fRxSH5ZAcGunbO4vgAFXvBt5AgVq00wJOqYXXZCYiJesTf5HtZ5jm6E
	 sIZmytXAoeTOG1ciaZb1i46NxsKch1kXDyVTl7hRhehhpGJlnSnXLwUk+Ty5LwEvPm8ZU
	 23bNXwuNcT/EQ+AwEssne5xzYor160rMUg2flZ5f7h+BpW2rUsXInBaH8+VRGrZj/X2h5
	 nxYsmJ6In6sjGGR3zgLacC6m8pspB9gQkOa7ZL0FIWrXI3m5lyMuqUCzq6tx7NQDW5H1z
	 IDFqCarZzx+DmZu5p0HuFlfO6zPQbz5tDaAevZ9Trq2VXw+kqyh6AaMVNQpKU6Lsz/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Jnk5MC2Qr08yCliQ1KqhEKiVdANkcEBPh8h6v/kQSV8=;
	b=PfL4GZncAXuINdls20RDiSrP3KYPw96HzmK//+DO40wuaZtn7hm/Kr3YPGzZxTqmek1R
	 ZJUx6/EpP4ks2B/kzhsijgFbRRdGvFFkiV4+hkpxcraxJv6MuflU/dL67gt9yWNjPeeIB
	 5T/7m/TktC4WxFyEwQ4YXrgyiey8tKAh3WvMyd8LLyy+ypw2/4fqqjwJAS4Rg8HpwkiM7
	 LQ9556tBYcduj+VPfGApODS/YHdMuUOIMnWYkk3KTy6i1vN7My8VPAm1Kv2AZd0gAx1ox
	 ct0CmIlrTgQCVE80OT6E21EzMw+B+FBPPikajKlPGU+AkG8Kwlag4thVDukUgCmwu3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=foTKaSGL;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D51606A683
	for <patches@lists.linux.dev>; Mon,  7 Dec 2026 16:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74D51606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=foTKaSGL
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-53639b8903bso39277931cf.0
        for <patches@lists.linux.dev>; Mon, 07 Dec 2026 08:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796660013; x=1797264813; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jnk5MC2Qr08yCliQ1KqhEKiVdANkcEBPh8h6v/kQSV8=;
        b=foTKaSGLkh5ge+DwlHGCiAYUbZwE/6+oQh97CEPtblqR6wlW6Tg2rWeP2DYh9PWomX
         6bk7P8MGoetF5Ec47BoRAy4DfFl7sXSHUR6R1aQpYtZrZcWpdmqbVThEc6HdbknqBHEl
         gc4czceE+FIgulaB/7kio86lIFo1NRJP41TrXHZ3j4ANEtKnSe287cmh3WIcxarBcYaJ
         zqSyyfqK2BbVouWcagGO7kMt459jN5RYWJVpzgtpt9P3q7+vRNqRMiz5Awx0DVlZP+gH
         6UQrxCPdIJqolbe7MDYLg+Y/mNoAWZJqwyKFYayH/za8J57p+UokZkBjoPPem2qTwmB0
         h1OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660013; x=1797264813;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jnk5MC2Qr08yCliQ1KqhEKiVdANkcEBPh8h6v/kQSV8=;
        b=JU+HEvMuSIn5NRFy2EHV4/VfmND5ZA3iXYL0wiCnKjdQL4uEvSPvMZwcY4M0ZbyH5Y
         rXHyvTVc5SleQusb6HbGDvDYw3e0LI4ljWWlyNJ/x1T/shstj6L2mtiUH9dL8xDBR5s5
         ZQY+byNT4ihuvkAlujE/GK27p1+DR+780vzpAM3FPfK70kP0HY89BVZF5LbVUtXTdH+R
         asvDOMpfi6EEEvD+udQuDB+kvTleqEmnPMz93lb+6R8g3hH3HLcGvuCJJTS7W48pqoHl
         kgwLyB8GVennWVRKm3B0Gv+1pmUwbrswZw2FFhrkjbJHlSf28BjLJNweWozZEs82B2KZ
         a6pQ==
X-Forwarded-Encrypted: i=1; AL+hErGrTlOPwPwF/pmGAWiqIDEkvXQqj98Baew5yeEms5tCAb1s1vMo2Dhg4uLfdFRKZdiJ7o4cRFZ2@lists.linux.dev
X-Gm-Message-State: APuU4Z9nXrMGJQ3uo66dzXtms1Q+JvH0LLE25IaqcoJTrsPXmcaERUcp
	mfwnr8msLZr1ZkzqKgw/x3hAg616CMQfH4yMpJHGJ3BB8c591iqp2sWbFtZc7Lp62Zo=
X-Gm-Gg: AZFdTZcS2JLua36VlemQxOdOib7+ZB+IGc2ffm8gR7hKKfiWEgs5e0miuLPrLNP6//o
	yEWMSIhSyF/K6RSXuD1ID9pte4g6K9kyahIvIBzts/WhvOXGcWI/WtmKDWVtmkowNbLA5c/sqjV
	tDyeXVGhTILEkpPvBRHJoKtHuo1SSYXsv2VrsP95zv3DcihS7vIdylOLvJvOzF9gBJb31puSmcE
	umIu9oQljVu2TXTixqYmMpjobknW2XnGhtsPI7LdeOJMkPAW5mFnj5C3KHcVXfattFoyWJwUAB4
	76dpgobaIetn7gIlz5KgevmP/Z4ihYzs9+q2j6ZaH11hcl6JgpcGQpyeJFEsLTi4W5Ac+xzf9zC
	W+tjxU1dEIrC7JWY4txHn8GbPhruyFld8zADin1q2bwl3zVxccp4H+dANSbGXIKod7oLM51coHp
	H5GPLhX1KSMdSJsCPR/neTMJjUv+wFcARKxOGyxW/h+f3xMEImZz+H1OvjN1wsrkSAybBTFIH95
	DXOXCFEoEMQiyQQZvgIJz8U01SlIqTTrMaxpKR8Fm16CcNFHx/ptlArsDmKJaxqYb/XRivvg6Oj
	YISn5EBarZE9xI2nIlNvFio=
X-Received: by 2002:ac8:5cc8:0:b0:535:22e8:2fd3 with SMTP id d75a77b69052e-55e282568a1mr199551851cf.10.1796660013195;
        Mon, 07 Dec 2026 08:13:33 -0800 (PST)
Received: from ziepe.ca ([130.41.10.206])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e057e490sm95177576d6.20.2026.12.07.08.13.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:13:32 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xabLH-00000000Lt8-3iuL;
	Mon, 07 Dec 2026 12:13:31 -0400
Date: Mon, 7 Dec 2026 12:13:31 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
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
	Borislav Petkov <bp@alien8.de>,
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
Subject: Re: [PATCH v11 15/23] dma-contiguous: Derive shared alignment from
 DMA attributes
Message-ID: <20261207161331.GO1074888@ziepe.ca>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
 <20261202095446.2029567-16-aneesh.kumar@kernel.org>
 <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
 <20261203153644.GA1074888@ziepe.ca>
 <yq5aa4mhterq.fsf@kernel.org>
 <20261207133015.GL1074888@ziepe.ca>
 <yq5a7bhlt750.fsf@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <yq5a7bhlt750.fsf@kernel.org>

On Mon, Dec 07, 2026 at 09:28:19PM +0530, Aneesh Kumar K.V wrote:

> If we replace the buddy fallback with alloc_cc_shared(), the shared
> free path would conceptually become:
> 
> 	cma = find_cma_area_for_page(dev, page);
> 	if (cma) {
> 		if (cc_shared_round_size(size, &size))
> 			return;
> 
> 		if (cc_make_private(page_address(page), size))
> 			return;
> 
> 		cma_release(cma, page, size >> PAGE_SHIFT);
> 	} else {
> 		free_cc_shared(page_address(page));
> 	}
> 
> Here, find_cma_area_for_page() determines whether the memory was
> allocated from a CMA area, allowing us to compute the correct size for
> cc_make_private() before calling cma_release().

It should be cma_release_shared() and it should have the same API and
do the find_cma_area_for_page() internally so you keep the same flow.

Again the overall point was to move the manipulation of the
shared/private into the allocator functions.

Hacking shared/privates into the DMA API is only because we didn't
make proper entry points for CMA.

Jason
