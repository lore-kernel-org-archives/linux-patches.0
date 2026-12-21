Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837512;
	b=vUBxEANiL1ZWYfF+Z2P+4rnhEvDgtHagZN166f8ITCaadx3U40/BPkFp2G6qjYEt4Ap7
	 6QWWU+6wOuwHS7FhlMiOmfStzBUhhuEy1FjAcBWpdJ9j7Vpe1spAnQkCdbny/D4Nu7ZIk
	 dE169rwoefnxjGWRowciTWsAcR+2ikbMZLf96TAtY79l7A62sNLKItKjdb9l6MRtBDvPG
	 696w5amwQjVBasO0qe4jlMAJ2ronGvW7Is8ALIN0BgwUBftx7d3zs0Hdzc71SOToPaJuo
	 fO0MF3iM5pu2koIti8s00UroPraHYkKoi1cOH8BJCAp7C1tJGGOM2Zr28QukehNcFQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837512;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AsHfB8/Nz4qu5CGUC+SWSGQbJpfnEV0ljzCYNmER9sc=;
	b=2UaIreMkeTRoQXeLzqPHGGsBznDhvVZtlvdgbNCZwTSUq12QH9+nU8GC1mIuryMmRC5g
	 yi1F96gnpz1+RB9IkEmznsO0IxF5d9XsREPHD0N08NTQsZzEapCBN5mGTqnmRl2Q1pHag
	 4fdEak7mUamOXq9xnNktQTyq/dcljxaE4tpAS7AIj6BnYqLIuozp4l1YrMPIeBhjRt/Rf
	 SRrQmjrpGbtR4TpWQTekm/HNlAKowPle4rzDTmU/hjtVLIcN80jX+CBv5oBC83jSjVT0x
	 9RJf0AdFxyCkqqMtw2yBammRxBg39UwvUUdBHKFofwvQVe7RH2am0KclS7I+ir30YeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bCAxIYRC;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873D3606A31A;
	Mon, 21 Dec 2026 07:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 873D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bCAxIYRC
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL50DxC508928;
	Mon, 21 Dec 2026 07:17:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=AsHfB8
	/Nz4qu5CGUC+SWSGQbJpfnEV0ljzCYNmER9sc=; b=bCAxIYRC3hDk+Wex2+dv2U
	p0hybo4rQrlnBYMjut7ZHGhsDLbFemaOt/uHpFs15CVWMxnj9cMVfomoraihc1xZ
	A2VuIFRrcU2aMwYx+FldKgOHm7STAwOsx6exvzuWwYasWQcZJntXK8bJR6FQDiwB
	GU7IEa5YR+CLBUCEPMvs/5q3Q5PCInfOv8tSPyP13Hmb13iH1zjnKPaBXbVFFYGL
	QUxvBVpJzKl+mgP6qr/seQ8sSV6C9SX7rDLXe9wqplc5NrcaPfKx3f3yBFoe6Qfo
	EtWlqEQuU4N0eTgLtXU+P2xhk2ZDMnQiZBfz++2Sb8P8evIgyS8a9G0+dtlbI/4g
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkusqg1n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 07:17:54 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4aUBm1774443;
	Mon, 21 Dec 2026 07:17:53 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6ffun5e-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 07:17:53 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL7Hq3I21365466
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 07:17:52 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 44CF958054;
	Mon, 21 Dec 2026 07:17:52 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CCD495805C;
	Mon, 21 Dec 2026 07:17:41 +0000 (GMT)
Received: from [9.111.40.169] (unknown [9.111.40.169])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 07:17:41 +0000 (GMT)
Message-ID: <786914c9-1d5c-499a-91c5-7f77aa97f958@linux.ibm.com>
Date: Mon, 21 Dec 2026 08:17:40 +0100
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
Subject: Re: [PATCH v12 04/37] s390/mm: Clear memory before making it shared
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
        linux-coco@lists.linux.dev, Alexander Gordeev <agordeev@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>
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
        Sven Schnelle <svens@linux.ibm.com>,
        Dave Hansen <dave.hansen@linux.intel.com>,
        Kiryl Shutsemau <kas@kernel.org>,
        Rick Edgecombe <rick.p.edgecombe@intel.com>,
        Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
        Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
        Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
        Dexuan Cui <decui@microsoft.com>, Andy Lutomirski <luto@kernel.org>,
        Peter Zijlstra <peterz@infradead.org>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>, x86@kernel.org,
        dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
        linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-media@vger.kernel.org, linux-mm@kvack.org,
        kvmarm@lists.linux.dev, patches@lists.linux.dev
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-5-aneesh.kumar@kernel.org>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261216053807.127524-5-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfX3rDygdsBX8Lf
 h3uSWhVeJ50EVpCXYsOq7boA5KtMIVFg7o/4Cf41pzBVZFuHVrHGAAn8QbXVA2UQDCjykz1X2/L
 NELTivOZrWugKH5y+RXzXr8STnTeshyK5cFIjJXFPBF+4FMWkjiNlWOnXxG/Exrdzt7rL7nF3xX
 uJgPN25+SsbE5iAloDaaKDuvIPZmrBfdMaWsOClUF4wlbpDGKgSYcwlAaibix6TXQdEpKuG3TkU
 HbxoVWihLp9tLLSJvIz9szcFYN5JSvxiZaAPY5/7lfjOvRh2oXoe+DWKbqNT5SBq2oVcF2cnFLS
 FTb2JDn/JLUbwvzk/Sz0+Qzo2aOfj424f1/+tBZZPMMhajU1SGueH+O+GCuaIQ2K02KLAyto1x1
 Yyd7mTXewKsoIEbLqze2E4pl607W2Nn0yJRo1rOEbhfqzXhgQxfIPeWMaWrxYDB96ye3kqCeckw
 4cLIhdDmvDPCvxnwkpA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfXx5RQP9jKd1ti
 EkhHcLhTljlsYUqCzetAr8/C+YbdGAUH1EWOeE8QZl5YORjeIGy/YIZLB1eMGICWjLNMOdkEiVr
 hdVgYngmcFeHLIh7c5EQyz3li210GeE=
X-Authority-Analysis: v=2.4 cv=U6oHnuru c=1 sm=1 tr=0 ts=6b28d2a3 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=-MS5rGDHTTvJO9OTOZQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: iQdwN68UTl-dMj8fWcxLdw1BTyg5ifmd
X-Proofpoint-GUID: U3BXwdVUyLQSgca6TqiKEzVTyqYK1MYN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 adultscore=0
 malwarescore=0 spamscore=0 suspectscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210019

Alexander, Heiko, Vasily,

can you take this via the s390 tree standalone?
Catalin is right that we should memset before sharing.
Can you add

Fixes: 64e1f0c531d1 ("s390/mm: force swiotlb for protected virtualization")
Cc: stable@vger.kernel.org

Am 16.12.26 um 06:37 schrieb Aneesh Kumar K.V (Arm):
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
> Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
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

