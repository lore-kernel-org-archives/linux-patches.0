Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051294;
	b=sKFA5o3gVGng898cmxEgC4xaVcauEXtZMdbn6bMYPdHSzMQZMk/ijoV/vcyucs1e4Uai
	 iVXfilS7OoA+4PDChtqoOv9nebgNAAj+J26CH40gN8ih+s7T6NEggbk3TYFNWTGB6wlDn
	 pHKX0FfL4Ysg3OfERlJLnFjmLhC9yyj1V1PIhEL+uZp28hZwi6/QkOa+RajssupWk0kdn
	 fzqRwnlyTevv3oPzz0wt3i/QEZfcfP9+w8UbERlPrtBYTLoQmSHnvzEyJ2Wh1lgjp/O4o
	 zMM0bT+cPzNtcKMBkNaCD8YJGZA+ALpQMrlXug4+ZQAhgqNF5bBjXgkZkmAJ7PoFExA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051294;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oSVNwmpSa+8sCn1P1Z8uxeOxLghptb2ul0QqZhL0gjA=;
	b=EMIaRQCi1rCedrFgMCe3ZnGN1a8VuCo2fD3cpVItj5qFm2WDY0R8OVrEhyaPNMaK0Yhw
	 0oIfuRPEOWjFQLsbEjC6koQ86Zmanzmq4dl5aM8w9APR9LmZcuCHkC8nJumAGXJw4fF+i
	 rpr3rTiWJINa5XJghtgWpbtNsT5P5pkwlDt7m0gk/80OxPp295nW3fmIA6onzfELZc4IS
	 SSb6tCHOZ8fRmvfXVnmsRx84aCAMRXs8en2hq8QtThmLKS2ZR0prHqHmq6pzIJKE/HZzv
	 AtQMMJUBRbA+wyLeN+lsZtO2iM58eahYkb0FdPPR4UG1k0bnAPoBQ5FJiiThmp3VlIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ay2Zu38j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jnIIuG8t;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76C06606A320
	for <patches@lists.linux.dev>; Mon, 30 Nov 2026 15:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76C06606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ay2Zu38j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jnIIuG8t
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD858K3097057
	for <patches@lists.linux.dev>; Mon, 30 Nov 2026 15:08:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oSVNwmpSa+8sCn1P1Z8uxeOxLghptb2ul0QqZhL0gjA=; b=ay2Zu38jIajfB7/R
	PBGzH/BHs8DMpagjT0KVLsIe0WuZ/f88GyhOFG9CkXueY2QdD16RIPZHFFgH6jby
	AipCQQ7vmrmzWdI2mjTE5ujrM4CAzo9UqNTX6HrlNPvuXNONdYXnLPm2XrLOpnWc
	9g9KO9LtGixKh5IUZk03Vdm2kyHzYWZMI6djas87c3lLtRMnPEC2r+cY4FTUx7zB
	sHiQ3javxcUIvVWLQnLSfeghCVRuPF5YechlGbxQMNBictSO6yd4Ha0cfy9fiBxl
	agh8ooNfIIi9cdnZxy7dSQUX7SxIwgwk92MImT4E8kQowPcJmYkzQVsjgKyR0wJ0
	ZrXjKw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98ud8qkq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <patches@lists.linux.dev>; Mon, 30 Nov 2026 15:08:13 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38531c1a566so9751209eec.1
        for <patches@lists.linux.dev>; Mon, 30 Nov 2026 07:08:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796051293; x=1796656093; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oSVNwmpSa+8sCn1P1Z8uxeOxLghptb2ul0QqZhL0gjA=;
        b=jnIIuG8t7XxP200HeqvoGsJ4INWDL77ufs3e44lAzVfcLoZUXgxGlHjfmGB+pwaWJl
         MKbR6MF3YgRDvjbyPVmeGqStrL50YGznGkQuSKoDHZIuraF9LheZRu2rDDosFGet9bkY
         heR/jZ5JZ/gXb6RuxLByG9WWU1YZpB9G6K9xoJYw4pvuDp2melZK09n+guFJB+gcwOve
         kw7B8hvVU8XOIMaL8RnHJzwHCRwMB+Mo8r702AFOg3ujLPT9f4yQ5L+tcBHXyCQ91YSk
         Cbkg4uyy/8k8VbB5iu98mxV5Y3nJajKZ7had0UvH2Mrw1L6yksqJUce/+yu+3WTqaxRJ
         U+XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051293; x=1796656093;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oSVNwmpSa+8sCn1P1Z8uxeOxLghptb2ul0QqZhL0gjA=;
        b=t0gYgnrXLXgC1D17gJB08VAgxo9vlmqneCw41rK0lVa6Jm9N92VlXoty5r5tPv0/F9
         oDANkdXAJmTbv7IVfxJO5bt7rdZltR/y4e9vfYIggE+eaD0pNslQoZ6tWpwDe7+zVqto
         ar3eIuJTgCZxFYZeozw8mapAkv4+CKSszd0Q2EKdz/E0cIDj/rJWh/k0/+Mdbn/qAx09
         Vp0YlSLEtHR1a//Skdw+zu7xSrjpYrqEskXtDPdelcZj65+1Ug8pkAt2h1zJu9WEPjg0
         rdldwmM+0xVEf9+8m57xyHHNsKT0vK2vH9B1ADTc0fZnNStuOesSObME+cL+8rqNTV+O
         RWpg==
X-Gm-Message-State: APuU4Z+DJs0OFHELXtv/G+aEPv1s/tEV1fKigt2LFHmfYL76oHlrVVKQ
	eXAdPNZPn1Rpklc4pmYHf/8GZLdhVWV+KiPeuE8meupbFKAlLQeYzaPYN2MqjeDOM8fQNerBmaV
	nXu2n0acxOJXZTiDB9oCAxcPLZiWtffD8szNloq7dWB/I0nR037wyLvzTa1h+
X-Gm-Gg: AZFdTZccshvJtlC1IPr5LV3gaj8uDP6vvzYk3cVaqz9HqMZSheukuxSeuMYgbtlYf8c
	n40tQCgyrAM/Rqqsm3upgRMmKwtb+audTf3+2j/T9Kh5awLHskDcN5SlfJ+WZjYQGcmqmAK5fDq
	wcw6fU+XHZSLZKk4HCawGJXB+FSpoEysEMgrqsyNqEsETxHtl+rczfefaY+Q+uJTt8Hrl0gVKGU
	mtqZbwcZQE9bBMJKK/Q8eToc4z+eD7mclTalOkbTxRk6PPgVfeMyPjjhck+TzQOuVutEYmpTVcV
	q6Cdts9werDgJHKLj2700Mn44q7fiKlbOnhvqsXdn9zNRHU5C2aoI3qsTLjsGDfojcfM6D7IMdX
	6drgGsHlg7B4ANWBtHztbrUmn7QMPc6lkeOm6FPf/5cFRCTgc61huLyG9bkz6AgeWWmf8dvjLmN
	SsfBZfjCDJcPZP8RKgUrinnD1iKe3Y4IbFSg==
X-Received: by 2002:a05:693c:8083:b0:376:6530:248f with SMTP id 5a478bee46e88-38570a3717dmr39097341eec.24.1796051292546;
        Mon, 30 Nov 2026 07:08:12 -0800 (PST)
X-Received: by 2002:a05:693c:8083:b0:376:6530:248f with SMTP id 5a478bee46e88-38570a3717dmr39097312eec.24.1796051291987;
        Mon, 30 Nov 2026 07:08:11 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm98874045eec.15.2026.11.30.07.08.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:08:11 -0800 (PST)
Message-ID: <37932d2b-086b-446d-b54f-c6abc959a1c6@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 07:08:10 -0800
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
Subject: Re: [PATCH 6.12 064/816] wifi: ath10k: Stop unanswered temperature
 reads
Content-Language: en-US
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, Filippo Falezza <effeffe99@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sasha Levin <sashal@kernel.org>
References: <20261125143849.205329330@linuxfoundation.org>
 <20261125143850.702242532@linuxfoundation.org>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <20261125143850.702242532@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfX5qx+Kj8fUUi+
 +gR+hjdETRyx06UR+X+lyaUSePk3UNy82IGKohOPn82LSv1xqbptRqnJTYxrxi5uT9DIBguanxe
 geAdrHr+UZjT1nCDD3is/ALSbfQX8rw=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0d915d cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=AFs2okUD_9vnxiqJAYcA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfX0GtPaK5WUaJ7
 msEztEr8guCFTUd9LssR3lTv5wVT0TnYCmYAK6sfS5lSDkmXKuMO3q1JIyLTCAME86dpiXsHcks
 utSAKj6Ao2v3vvo0Y9IbOzbd3UpgYo9fI+4Afhwa5RilURjd5lj9otYoRXnq+KJnzWTlI+49Pde
 y8itUc52Ekg9YlFIulIZeY+jwICPJ9NmG5gVDxF7s73g70lc6WlysaEx56EVt855DyC42aZpM4r
 LqezHis16Jyo7xd1pX342PK0oRd8Cf11XisQuqCl1z6dgr1mBeBewwu9O6x1NdNsKVyqzxBUthr
 KFfvILo2s3Sl9qs4gXJ1P2dUtthiekg1i7/X0khjFuGQsAhlzaBga3AcDVIUHj1+8ba24SUa9RB
 aXF3zPQWWJVQn9Soanl3xLRX3gr/oRYHa9A7FVhyLmE7a1pCG/f4FYC1VnsNOb+4gK2FRM2+idK
 n2i4HVxza2SXpfBynUQ==
X-Proofpoint-GUID: virHfz6KMDWtBhUiHXIc3i5GsSJbGbGD
X-Proofpoint-ORIG-GUID: virHfz6KMDWtBhUiHXIc3i5GsSJbGbGD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300060

On 11/25/2026 6:26 AM, Greg Kroah-Hartman wrote:
> 6.12-stable review patch.  If anyone has any objections, please let me know.

this was reverted in Linus' tree, please do not backport

