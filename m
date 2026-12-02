Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201828;
	b=xAvbaShWQ0XPqmIru+cUIYUepmbZ33gOs/Chcz5GPAJgtYlKCTMOxQa+gxJCyAQeIuHg
	 ljIh6XgxiZuLoxseFp4fn4dFBz57sqN53xkGGJVLupJSCX0oqCKsfXSrUuOh+0860Hyg9
	 EdEAT36Z7MJ/Hwu7N7jGn+iV8W/73/nmpZ4U60ita+is0BKZ1TDVmMFJJYD8VLwu1Dq4/
	 E3AMS3T9lENllAgkFShZ8JfksDZjgTmshGPfUtOOZfcnZ67gE32PfKwo2Y8Ccw9Z66pCo
	 Dh0/JghsO9ZmNATmJikDZMscBd8+mw9VqJs46deirrnDBsYZBTfip6XSk2JjjzWRElQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=spNgCHwmzZAzl1mZGl/F49y934cLmk82M74iN9pzy/I=;
	b=SrUkkvQzt/u5V2KM3jn4j21FnYuGrKFyWKuDzXjySWkss26V8HPCBSvQUEMJyWVUqaSh
	 oPrkJSyQPipn/hJtawdKHP4hsF9ux0lx2L+6yT6gnvtYS9hibaQZI9haWjFdPp+ea7Gx/
	 0Jjgb0mR8TvlWdvhZeh268B+7zT5Uz5EzKXUqeLS8gwk3ZSBcE/CAsa73aN0NkXzwk+Vy
	 WSUK5O0+DwtKQp6te/ZjX63J4eZGg4b1dl5e/S+8kBVKJoKdgKpjG7T5QG6hk7s6ql3bj
	 NqB9d47uQJT6djxKIyD9NdiqOXGDIzz+vIFXlxQK9l+6M7iNbKWsKqLDBiotfC/2XlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OKuH3JL6;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25345606A31A;
	Wed,  2 Dec 2026 08:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25345606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OKuH3JL6
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B274cSH2398155;
	Wed, 2 Dec 2026 08:56:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=spNgCH
	wmzZAzl1mZGl/F49y934cLmk82M74iN9pzy/I=; b=OKuH3JL6j5xy+xOXMD8Tik
	TeKLGtwL6QiHGPuDJkM2dpYokJ5kQGI9C/F7UDe8ScNqH/1NgcG9GjSxT2LfdpYa
	e+eWHIKB2sRr5ZnrI5yse3I1qUFRQa628gCQkdvsJzhqEBkGJODUfGRzeIJ+L1UV
	0/B1uoUpZKw3chVCxjY/hMkNyf6RbSDvUxb3VK1lLxrCJH9KQcE8j2+y00836KOV
	RcH0pbVbngk5GqMz1b+CYFoO7Iwib+8ZKEtrVMbse/eX55f3Y1v/NvVvrMj/BxCh
	EsnPxnsg0Zxx2jFO/q5ehkn1+wj829I+s+g7qGIX7sLUsgOFR166OdYtoVsf+04w
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmt8uxt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 08:56:03 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26nIHW3858173;
	Wed, 2 Dec 2026 08:56:02 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv2qxt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 08:56:02 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B28tt5U29688532
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 08:55:56 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D827F20067;
	Wed,  2 Dec 2026 08:55:55 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BF5B12004F;
	Wed,  2 Dec 2026 08:55:54 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 08:55:54 +0000 (GMT)
Message-ID: <b7b1e0b6-05fb-4ede-a1a4-1fb5ffde7a8b@linux.ibm.com>
Date: Wed, 2 Dec 2026 09:55:54 +0100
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
Subject: Re: [PATCH v10 02/13] mm: Zero memory during shared memory
 transitions
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
        linux-coco@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
        Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
        Pasha Tatashin <pasha.tatashin@soleen.com>,
        Pratyush Yadav <pratyush@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
        Marc Zyngier <maz@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>,
        Robin Murphy <robin.murphy@arm.com>,
        Steven Price <steven.price@arm.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Thomas Gleixner
 <tglx@kernel.org>, Will Deacon <will@kernel.org>,
        Russell King <linux@armlinux.org.uk>,
        Benjamin Gaignard <benjamin.gaignard@collabora.com>,
        Brian Starkey <Brian.Starkey@arm.com>,
        John Stultz <jstultz@google.com>, Mark Rutland <mark.rutland@arm.com>,
        Radu Rendec <radu@rendec.net>, "T.J. Mercier" <tjmercier@google.com>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        Christophe Leroy <chleroy@kernel.org>,
        Ritesh Harjani
 <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Ingo Molnar <mingo@redhat.com>,
        Borislav Petkov <bp@alien8.de>,
        Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
        "H . Peter Anvin" <hpa@zytor.com>, Kiryl Shutsemau <kas@kernel.org>,
        Rick Edgecombe
 <rick.p.edgecombe@intel.com>,
        "K . Y . Srinivasan" <kys@microsoft.com>,
        Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
        Dexuan Cui <decui@microsoft.com>, Long Li <longli@microsoft.com>,
        Paolo Bonzini <pbonzini@redhat.com>,
        Vitaly Kuznetsov <vkuznets@redhat.com>,
        Andy Lutomirski <luto@kernel.org>,
        Peter Zijlstra <peterz@infradead.org>, dri-devel@lists.freedesktop.org,
        iommu@lists.linux.dev, linaro-mm-sig@lists.linaro.org,
        linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
        linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
References: <20261116091137.94252-1-aneesh.kumar@kernel.org>
 <20261116091137.94252-3-aneesh.kumar@kernel.org>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261116091137.94252-3-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: 10i3VDPe3pJhFIHfEtc-jOpnMqP5Pxtt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfX7etrvizCsX4h
 K1hikU2K/0xrVFcv8rHDjKFOjWidN4KLsQ3CTu7SuD0vxaLH7liYqxiGlkMA1JTYWp98Rl6hKLm
 nvG5EJ/G5weABmxtZPMKrqAIoJs/GWVyI+DoBDvfSVWeLImJUxA1jqBZtWcX4yM+qEHVkXrVpS5
 p4bsolN52Az2nhOO+j0IqvtYwKWwtst2MNvZwUQwI+cWYPXE5ySgLe6cfiVep33FXCDnzg/Q3Vf
 08rapd6/ZBmmHpLFoaV1c41YaPUCw6IxLVe62v5IJiMpv0xfLLh+JVfKYRnLmuDipJZ0gIdmwcJ
 a8EN6GYyNtfqfPbSWxjzPUzCOJv4TBQpg0GpRv459pu073msCD1HsITu49t5rEOsqPXHCwHRtsH
 2TAKwH4ZqlvrCaQPKS8aQrHgyE0OQGruYWwNulsOoesCHrugOZfel0ev3ZhDvvGieXD3WQX77F2
 hy3Gd4wDstx35iQh9LQ==
X-Proofpoint-GUID: RhXoBCJpc0whtapR92P6aGtGte9-I4n5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfX9T3/EhEeBCDK
 88MquWpADeGSLc8DXIIBatXna6CiNM+EWEe9vrsYOjN0U+BEToISpo7Ev/3gfo5Kdk96mX92xpi
 iPhwEpamsuYIi7Ljc/7JPSFFZ51WO58=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b0fdd24 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=95sBkpiFIwu-DRD_llIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1011 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020034

Am 16.11.26 um 10:11 schrieb Aneesh Kumar K.V (Arm):
[..]

> diff --git a/arch/s390/mm/init.c b/arch/s390/mm/init.c
> index be7e009e7b59..fdacd9380286 100644
> --- a/arch/s390/mm/init.c
> +++ b/arch/s390/mm/init.c
> @@ -129,6 +129,13 @@ int set_memory_encrypted(unsigned long vaddr, int numpages)
>   int set_memory_decrypted(unsigned long vaddr, int numpages)
>   {
>   	int i;
> +
> +	/*
> +	 * uv_set_shared() exposes existing contents to the host; see the data
> +	 * leakage warning in share() in asm/uv.h. Clear private data first.
> +	 */
> +	memset((void *)vaddr, 0, (size_t)numpages << PAGE_SHIFT);
> +
>   	/* make specified pages shared (swiotlb, dma_alloca) */
>   	for (i = 0; i < numpages; ++i) {
>   	
	uv_set_shared(virt_to_phys((void *)vaddr));
s390 parts look sane.

Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>

This is the right order to memset before share if we want to guarantee that the memory
does not expose things on s390.
The only side effect could be double zeroing., e.g. the default swiotlb pool gets
an extra memset (memblock already zeroed it). Should not matter I guess.

All users are basically dma and swiotlb users and then device drivers like virtio
use dma_alloc_coherent and do not call set_memory_decrypted directly.
