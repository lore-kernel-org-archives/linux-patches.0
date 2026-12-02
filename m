Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205542;
	b=GnkPSH3KRGGOl7szUBJYJsvHvieA2M5s4xoFL2x+MoqlAO9FO6+NOgxzUy6BVwgAntaz
	 ohbbML1tIbtDJ/F8jTAh1So6jdn3fid7wPafbAaAFvQMfSNiyZQeezQ//o0Lr30NDOjyd
	 tNxLC4MuDX6QBo1XH30G19qRzQaHqVJu+KAm2xBKoWf5a672fU0+XFKjQMih+ho4dTvPS
	 mJxmhzG71Cv2K9jOSW2VBBvc5B+6PHWEIQCrm/KauH1nl/uFv2ufFUHIRfvbyfwvrdLov
	 mQ2U8pFg9usLwca0q5k+i/4QSwsBV2MJTnD+0Fk44JEH1UmQbnkzr+uRjj6w/dLfB1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205542;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m5vR1RqqR9zYvN3oorqMowH0+ndnAj6qc5O6F5RSsv8=;
	b=45nFn30dVs641e71YWa8iUkVd8HxwHYYH4U3q8g8krfiGelrkguoy9KssuVeodnbUnxk
	 hmBcbcs/VdDdBiVkGyE91mPLTYbo2UcFNc+5yi3rdpLG439ghIbA6feV6offiNfHvz7jW
	 xhnMlcloE7Tl4th0HG7tz9fJmh2dPnn63CCXrVvGKcm7vO1u1yPFxxauqVobdN5BwBsmS
	 sUvRCZuT5SCsJWO820KwkBpIp9DW5GGPjXS3OJrk3AN/7gXfbjMVmMN0V7qbFVcrnThsT
	 7sbI0qltuOmunJEFKDsgoAHpDx8t9VMmsLInslHpp88GhTIx6Z/LpnyjAljvn/lrvlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CGOEaTRx;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 358E7606A339;
	Wed,  2 Dec 2026 09:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 358E7606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CGOEaTRx
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B274Wtv4033940;
	Wed, 2 Dec 2026 09:57:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=m5vR1R
	qqR9zYvN3oorqMowH0+ndnAj6qc5O6F5RSsv8=; b=CGOEaTRxFuTTHv53Y6SaDx
	vkInu3abyHWapdO94fYHv4A6MNGZIQZDOokrGTP/F3Zf+TeDiIoRlrQsnHrCaahq
	TKxg/20UYnSAx0eEJhTuXlgdCo3B0KCqc0mY4Mqlpi6JstV5OmkG+IGT1japTTKS
	8V1TZdCzMfWuVD6XmHifn2uNS9si29GmBxlO6wWP24chs19i1GuUR46PtxEczwyI
	4K7hXQZCgbk54j4Oe9w7x92LBUo34MJSDZeCJByAK+L79J+00kM2QxhFleuuWA6H
	32sfXuMAPMRkCNYtqBoVf7hDaLVrMPvFmt0exLkJe4J+ob6snZMTsUbdO5VlqqPg
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp613q0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 09:57:53 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26nLcj1627002;
	Wed, 2 Dec 2026 09:57:53 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq3fjs-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 09:57:51 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com [10.20.54.106])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B29vlun48562554
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 09:57:47 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 53FF82004D;
	Wed,  2 Dec 2026 09:57:47 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C6D5D2004B;
	Wed,  2 Dec 2026 09:57:46 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 09:57:46 +0000 (GMT)
Message-ID: <baf526ac-969c-48e3-a040-234b155d5e95@linux.ibm.com>
Date: Wed, 2 Dec 2026 10:57:46 +0100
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
Subject: Re: [PATCH v11 04/23] s390/mm: Clear memory before making it shared
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
        linux-coco@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
        Marc Zyngier <maz@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>,
        Robin Murphy <robin.murphy@arm.com>,
        Steven Price <steven.price@arm.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Will Deacon <will@kernel.org>, "T.J. Mercier" <tjmercier@google.com>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Heiko Carstens
 <hca@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Dave Hansen <dave.hansen@linux.intel.com>,
        Kiryl Shutsemau <kas@kernel.org>,
        Rick Edgecombe <rick.p.edgecombe@intel.com>,
        Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
        Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
        Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
        Dexuan Cui <decui@microsoft.com>, Andy Lutomirski <luto@kernel.org>,
        Peter Zijlstra <peterz@infradead.org>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
        dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
        linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-media@vger.kernel.org, linux-mm@kvack.org,
        kvmarm@lists.linux.dev, patches@lists.linux.dev
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-5-aneesh.kumar@kernel.org>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261202095446.2029567-5-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: YBJSuSgaDCSmFTmhfZ4iCP9CxTmazNB2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfXxzylrlNhjkLs
 UMQ7HgzvO5bGzglNY1XoL2ilxQJOZMaZgjcWYQBsZiHUIT7g4w2U/fAYnkhXDVhfwBFg0C+MZHT
 DxOvPV+dMG9maW/Otygyx863PTjILKY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfX5BJv21s6NCaJ
 k0NxttLksNGUiTDVv+72XUE40diYDlH0a1UdVofHHXGIQjpfALHk4fd30OMTZOj7J0l5m5RlJbd
 VOtYkmegcH7WlWmOtP71jhU4hjPYUJxzi8Hra34kHqJGhVVxlZBqQeFK1BqVaMgtLVhiW1xHP0d
 LGhb9MtGxKqM4KU9JCu8HiinMUH7lsK0EBeGfOLz0sgXAAtaGgzvbHMnBRSHh+GS6vpTMTLW4IF
 m2gkPbMUKsGxbndDwcI3p490l9Z/cptKXM75K0TZAdvlP1TGFFOv1+c3ExJEZZzRVo0D/fq/tc0
 Rm4XQSemZog4oOOV+hA5hsrSwjNT6HNvYgyDmCjQzt4ATOwKUhh4F1FJ0SGFvE+DYTnFbwDJdod
 vftojmStRDht9FV/Jj5fq4YeQegsPqxypo5rm2GmxpzaEasUFH4SF/H9rAt1w/jqlthlQKd4Ll6
 SzaB1Uw7E5wmCqi4Y9w==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b0feba2 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=VwQbUJbxAAAA:8 a=mvg2rPEB6maArrqreQsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: jazOeLRxS6Z3e32GEVu6ZP5SA8GllAj_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020038

Am 02.12.26 um 10:54 schrieb Aneesh Kumar K.V (Arm):
> The comment in share() warns that sharing operates on whole pages and
> can expose unintended data to the hypervisor. Memory whose previous
> contents must remain private therefore needs to be cleared before
> uv_set_shared() makes it accessible to the host.
> 
> The common CoCo allocator masks __GFP_ZERO because a private-to-shared
> transition may modify memory contents, and currently clears the
> allocation after sharing. On s390, that ordering could expose previous
> contents before the clear.
> 
> Clear the range in set_memory_decrypted() before calling
> uv_set_shared(). This also establishes the zeroing guarantee that
> subsequent patches will use to remove redundant caller-side clears.
> 
> Cc: Alexander Gordeev <agordeev@linux.ibm.com>
> Cc: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
> Cc: Heiko Carstens <hca@linux.ibm.com>
> Cc: Vasily Gorbik <gor@linux.ibm.com>
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>


> ---
>   arch/s390/mm/init.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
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
>   		uv_set_shared(virt_to_phys((void *)vaddr));

