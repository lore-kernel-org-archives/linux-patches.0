Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253555;
	b=3slpafmKIQvdckIYsJCvaitTFk3aMKI2HyV9AVl1llzu1nWYBrksxkhiKK6Ek3UDmWE8
	 gO8dldFYPscEsWqaJ0f2Y2Pa7/vs2EUUSQSfgYV0XAhVGPKW+6WQYICTHUz8SwGirTWEv
	 McmPJ1xz3FzGmpCaJ+RCPJgzBo7hiLGV/9TBYuQDnfKvWnpTU3KVXng360AxLdfwgF19a
	 tZw42wHFj5Ij/0zTOsjCxvZQvWT3IpZtswlfnwKJ4OaSP1vmE56KTsNfDicGhVhlAt3z4
	 MhM0IudeU92egrGiMWbGQkrmzvgz6mptozew/8VD0qU+dJRv1+RVvEcZDeAEb7Ambpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253555;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pTHcdWbFPBKIfyKmNBc8g77ez+82v4sephdk/8Vb8bM=;
	b=yjNKGO2D1pUWy1d0OCPJhZ3D3JGY9ewFMBuM8MR+8xeGFiWz75B1CGfqC28HFFPbZBV5
	 EDc0yUpayBg2iipUEc6nIz6724Pmxa3NvHX3pwMqrYBLmmj3sNgn7lD94m1TOqdXqZDI1
	 JIAX4e2nl63yCdtH7Whwyp9APSGoMgdQEDMGndjOxgkQ0uOISxJoQly1xsu5Ltxx+3trv
	 R6tKcGY8FMTiNxRUBstfhFbL9QhEUrStNwdkpxSyQPt48j5a7cRn8zK3ZTMtKIbmB9ZEt
	 Mv7/Wkv5PnAi+OfX2WY3YUopw6AkGQvvljQRuizAionT1YrNWUHVvgJqmjsRASIWUsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GPMOxG0x;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55DE2606A327
	for <patches@lists.linux.dev>; Mon, 14 Dec 2026 13:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55DE2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GPMOxG0x
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBUOBN1613192;
	Mon, 14 Dec 2026 13:05:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=pTHcdW
	bFPBKIfyKmNBc8g77ez+82v4sephdk/8Vb8bM=; b=GPMOxG0xu4DdZLMbv8jQql
	rU9lI8SrG6QDOxtI8IBozPHtEkIYO6jpTTmPO/jMWW++dCwSb/mXsNbGMpyntR3z
	cxSqwK31nTzf+8SfgWCKEANSJcXxGvnAU1rSFV8/h8MAmmWoQbOkpWmvJ8VlZgJW
	afssGd82yL2aJ2PhkRoCil0Ee81URNCCNebYM0nLkqCN6WX9K1li+04DsDmQV5aT
	f0g7beBgABBJAkrWUwPNX/MrqgK6ZVCieOrEEQp+v01gA1QgUsDO1qW00uo5xZPZ
	bZQBHQUPfRzyTBpapLSqeB2xtIYYn3f1sqoxE0RpsZHpIj0OEytpKG53MfM06IRQ
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpdrjw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:05:41 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBJNlH2256218;
	Mon, 14 Dec 2026 13:05:40 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhhkjn01k-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:05:40 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BED5dQ542074480
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 13:05:39 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6D2DF5805D;
	Mon, 14 Dec 2026 13:05:39 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 90CB55805C;
	Mon, 14 Dec 2026 13:05:35 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.93.123])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 13:05:34 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: patches@lists.linux.dev, Randy Dunlap <rdunlap@infradead.org>
Cc: Geoff Levand <geoff@infradead.org>, Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 0/4] powerpc/ps3: repair some kernel-doc comments
Date: Mon, 14 Dec 2026 18:35:33 +0530
Message-ID: <179725330887.40760.16977315555083999557.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261029201326.2672284-1-rdunlap@infradead.org>
References: <20261029201326.2672284-1-rdunlap@infradead.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: RkabFF1I_0rVm0JE2LHKvOB37LEPUid0
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b1fe9a5 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=wE8sszmKFejHeEKfbwMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfXx3LaYZ0f3Pbh
 3cr6fs2a0Ju6d6aaPWXU4nMnQJxMTNpB9oJc68vLWXkktljZVnVELm1uxdsEYEfWTTgJvbQbzio
 vSlPHTNNQVmI03o77Vz2dGPrpZtEtbg=
X-Proofpoint-ORIG-GUID: HxyQu4c2QrN_ef7LMF2rWYfcI2F3eja3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX5mDg7aZclH83
 9jog9IuOXTodhK9MlYvX6tQPL7AvPZNvAyRhMP7tLhCs15BoMp+cdq5mdW7K35chxegFJSH189N
 S0849cAw2iPR5FJ3cy34yTMEbEI9FXlodHuUMQBhYnFcOE3G8/6nx17DqSJOZ2lS/OUYE45mkdW
 EHaPGgvRmBttgJHuWO7otnxIkvZoSBoXucDenH6cLLT7l5xNWDfyCvZfStlotxYbquHRT4EUxrf
 +l+WIyeLnTnBR4NFXPsuZLFDlSUMzTFb6xVUHtVjwJ2eZuBLjv7pAiMsaXkLgqAk/R0G8uJ4cY/
 2omAbCvnNUI6pb7m60CuNN563LHTDmsr/iSmQvmnbT3WNz3G8TyM3mUvkHVrkMAKsV1IGkww/5+
 X9x7vLZq5h59sBuMBwSMDLnU/adnCJhfBjYFxayKycAhs1yCe9pGBS+gh3cWofmBB4mDu2MwJIO
 08YJEn1b+PqFXe2Y49Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051

On Thu, 29 Oct 2026 13:13:22 -0700, Randy Dunlap wrote:
> Patches 1 and 2 eliminate all kernel-doc warnings in their
> respective files.
> Patches 3 and 4 target certain classes of kernel-doc warnings
> but don't eliminate all kernel-doc warnings in those files.
> 
> 
>  [PATCH 1/4] powerpc/ps3: platform.h: fix enum ps3_spu_resource_type kernel-doc
>  [PATCH 2/4] powerpc/ps3: htab.c: fix enum ps3_lpar_vas_id kernel-doc
>  [PATCH 3/4] powerpc/ps3: mm.c: clean up kernel-doc issues
>  [PATCH 4/4] powerpc/ps3: os-area.c: fix some kernel-doc warnings
> 
> [...]

Applied to powerpc/next.

[1/4] powerpc/ps3: platform.h: fix enum ps3_spu_resource_type kernel-doc
      https://git.kernel.org/powerpc/c/a01ee5424739568631aa041cce4b6ab1f5d6815d
[2/4] powerpc/ps3: htab.c: fix enum ps3_lpar_vas_id kernel-doc
      https://git.kernel.org/powerpc/c/f0663a01136a89c805509010a9b761b44dfab8c0
[3/4] powerpc/ps3: mm.c: clean up kernel-doc issues
      https://git.kernel.org/powerpc/c/9965c55486cd3c757f0b714dced0eab9ae868e0f
[4/4] powerpc/ps3: os-area.c: fix some kernel-doc warnings
      https://git.kernel.org/powerpc/c/22b46df2463201e3777450d3134ac5b25a4d6527

cheers
