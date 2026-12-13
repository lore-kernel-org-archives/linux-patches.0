Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797186664;
	b=C/E57zaoM+MIi9xyV4o5Gp0hqK9eXja7GZnzsNneXlyQ5gJJgYVMnVuA/ao9QqjyGhai
	 AVDsnDyx4+Xnm0bLXCKNXwIjR+8QeGxrQcA+eDOkKUhi3KMk4F/IWeWRt8lHRG1bEZfo8
	 Zd6iUk0tTtRSbUNnEUXHjjGbCWVdAtWRcpgI+bR4ic1AiVk84NNPi6c5iZamHvkFO+Byg
	 f3rBvM6s5k7hwtcpXL1f3g8+CH5Ke7l5qOwIGEUQ4szEP/GZ2ozq+ouNXJdx9yQMr2oUu
	 DlTSG3l34+g9EDCyaDKm5iyz/ZCZU6GDX+kOAUPsJbbzAhA27LfHrunrFn9URx4g/Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797186664;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8HycYvpLtrLW3Om0pWghaIBpGwhihmBpG2j4aoNIuiI=;
	b=OiyQbODY4LVs5lQOLcioPtV8wPpvXko5H+WSrcgFpdmqFMRls3EPt1kdp9zO+7k6tf+c
	 F4Z+JkTweK/7usKOG4KaWznQSGFZlPwt6NyHUJn+e7ekb9TqSwNIJDJeh3jyxRUx3ZFKC
	 lHTZYbt+XiueeKCI35zwVwhPNmp7KYyOkgXayG0+OuN8DVTqTHDtW6uf4PzFF07tzkPAP
	 L8HGaVYxQQyIprB8sbrKrSmHOvoHRrcDNHgQE424XT5txSD8s6heR6aFy30YD+uS/vuOP
	 jSvuoAFps0+y2NGSbaL59Lr3IeiTaEry4agFXxALNjAK2auhEygW1SHNPBVZxkX/LEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=XBqT4J41;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92868606A31D;
	Sun, 13 Dec 2026 18:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92868606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=XBqT4J41
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CAEFB143D;
	Sun, 13 Dec 2026 10:30:59 -0800 (PST)
Received: from [192.168.1.148] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2C9FE3F628;
	Sun, 13 Dec 2026 10:30:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797186662; bh=FgvK1MARFJHuwAhrAwGIbEh4kUui7t48Su+xQYFfX+4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=XBqT4J41o3A9N9s9w+eUk5T1UEWr68MrFHv7e7AvcZQwn3y8hojX1sJm8xyGJA551
	 Y+ANcJnbGgSwQ2iDGckVrBuIeJv2uwaaalDIcNupQeN53B10Drfpyduf1Kq6L7b/cz
	 3Xu2epSJ/xYHm8u22WVr9A5xbwBjD3UIKSHElEm0=
Message-ID: <80a46aba-0883-4115-8feb-d31280416653@arm.com>
Date: Sun, 13 Dec 2026 18:30:53 +0000
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 07/23] x86/mm: Clear memory after successful
 decryption transitions
Content-Language: en-GB
To: Borislav Petkov <bp@alien8.de>, "Aneesh Kumar K.V"
 <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Marc Zyngier <maz@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>,
 Robin Murphy <robin.murphy@arm.com>, Steven Price <steven.price@arm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>, Will Deacon <will@kernel.org>,
 "T.J. Mercier" <tjmercier@google.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, Heiko Carstens
 <hca@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Haiyang Zhang <haiyangz@microsoft.com>,
 Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
 dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
 linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-media@vger.kernel.org, linux-mm@kvack.org, kvmarm@lists.linux.dev,
 patches@lists.linux.dev
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
 <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
 <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
 <yq5acxr5ra33.fsf@kernel.org>
 <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Borislav,

On 13/12/2026 06:40, Borislav Petkov wrote:
> On Sun, Dec 13, 2026 at 11:33:28AM +0530, Aneesh Kumar K.V wrote:
>> The followup discussion suggsted always zeroing in the backend as the
>> simpler approach, with a separate API for content-preserving sharing if
>> needed.
> 
> What about those who do not have to or do not need to or want to pay the perf
> cost of zeroing memory?
> 
> We don't shove mandatory and unnecessary perf overhead down the throat of
> callers no matter how much you talk procedurals here.

Agreed, unnecessarily penalising valid users is not good.

> 
> Yes, it should be a very simple explanation why you absolutely must clear
> decrypted memory unconditionally. However, all I have received are some
> handwavy pointers to some threads...

But doesn't he summarise the discussions in those threads as

"The followup discussion suggsted always zeroing in the backend as the
simpler approach, with a separate API for content-preserving sharing if
needed. No in-tree caller requiring preservation was identified in that
discussion [2][3]. We can add a separate API to cover that requirement
when a caller needs it [4].
"

And the threads are for your reference, right ? Do you have a user of
the API that requires it to be preserved ? If so, please could you point 
? For reference, pKVM may have a similar requirement, but was decided 
that it may be added later. So, it is not that it will not be added,
but it will be added as the user comes along.

Suzuki

> So NAK.

> 

