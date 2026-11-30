Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051250;
	b=1GJx9hBOCojG+F6WJEGliHqgFc9EoMavTL8Q2j01kbzL4BWFksA03bU59/mjs3gLL/qS
	 AsvxbOapsXesKMjjgNT82cf6nycbxPLeJTUZ4KktJXnUnhqSYzsRbN8XVxCtTDQxX6U+v
	 iWyyHFhY5lkYEseEtuCSBWSKZvYRkQLNy1iHMWBDls30GlU+0GXfMAxd3N9emnBPyyA2Q
	 OAerNeRQYSJIl3uzbN/KqAp84qB8avDr5qvN/iJIZ1Iqcpxfe22Hqy+KHPftG/hXr7TQc
	 gUfN7YXs5o73omEvZsZkwtgJj2ALSixjHqTByfbwJCOFGJHbM0cPN2WLk8kVwVLnrwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051250;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=H0vdYBFDzAm77FuyEkBoroW60Zmwk+k98KOG4Cq1OgU=;
	b=HfiMKdHrqgEIuE9cIEyW5w1UkP0mYIJO/IANVppBdM8hyz8uAiPH8/08CdpHLs90dwKv
	 4zFfU6he43oOte5lWjE9cv4HC4w77ebaeDJWlSXA6bGiGtTPjue9otRAPHhrOKpldHlaL
	 eFf8tYzmy5NxxU8xi4lWTNwFCwgKvRHl6gCMpuiOPior+oYDyslYoKfuRh08AUYz0xakM
	 yXvsMdfXxaRUL6fr7botUChkggukvVqYubPYjzxga9e1jTifPRLJJXQg3Hpko7r6gyUgm
	 2gPayZR2CQftn4FE3mNJ2FPdvjiqUKcftDFHuJ8sYUEGiqL6WrGzSCdKv6nQfgULPMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PzZB94zB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q3FnG+pv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EBEA606A327
	for <patches@lists.linux.dev>; Mon, 30 Nov 2026 15:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EBEA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PzZB94zB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q3FnG+pv
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8H622857990
	for <patches@lists.linux.dev>; Mon, 30 Nov 2026 15:07:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	H0vdYBFDzAm77FuyEkBoroW60Zmwk+k98KOG4Cq1OgU=; b=PzZB94zBAxT0Fl4T
	P0RIGyHh4nD96qbGERpiESoP2WZvRjw+x5U20MExssEA6GZ6snAKVPKAHOF1C8gA
	32X0rrnzX766uXjj3Xxv/O6ZhJivyd6v1Y0o0LMEVZKwf/2vPaZjtwVOqk1g+6Yl
	llYQ+Yq80QaLrSBUWk2OMKGCa2WSNFdlOJAaV7Fo4v0H92If9iuoCV1LcO8hwr2d
	cn47UQRZFJTHv+Ft5EJd2qXnHL5j/1I5CQvsryHDykPvl5tdffFU1zYcMMItiI3j
	44w5u/f7Y3JkdZlmbwPnTfGILgilb6ljzjpvV7VM1dQLGT6WmF7mRm4uF1I5+ilt
	cikMQg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0sd67-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <patches@lists.linux.dev>; Mon, 30 Nov 2026 15:07:28 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b3acec6613so412469c88.0
        for <patches@lists.linux.dev>; Mon, 30 Nov 2026 07:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796051247; x=1796656047; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H0vdYBFDzAm77FuyEkBoroW60Zmwk+k98KOG4Cq1OgU=;
        b=Q3FnG+pvG3OiBQcNVX3ixEctcJMAX55GUe2G6fW3Ue0//+TugOmbP0/UJHGIvB5i42
         loEZBlgZUGbPOVUVGzhR7ZEEgfnqKgyb/i8nzbyVl6c7ICAg4nA1wilkk4R7n6DH/FmW
         ithmJeVWokfF5Vt9/ILmb1kGdknnKbvWdAmXGiz3zRgTajATN1GPmpwNbHehMNvLWgBl
         h0sdl2KrMhO6iqBtuBGtctZPIHvDsF3rtUrQW8Wr1cE32UZ17PBT4bqPkwys76Zi6bvZ
         z9uTC6ZUe1RIxXmgr+AWrcdeYf2swdS2Qzi2YmCEYOcWYrgIeOwPsXXO9tB3odpg5u7q
         ccig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051247; x=1796656047;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H0vdYBFDzAm77FuyEkBoroW60Zmwk+k98KOG4Cq1OgU=;
        b=W72vwSZvIbSXWDMJpv7PknThgQBiHxmeKJKTLkNnxxuXZBsAoI2Oxui3hs4IszU/LJ
         /N42CC346GWAaz2t3g3tQO5jlfroN9HHZyoE8lvhKYKdRyT6Kk3LFU61bHVWKZPc0u3E
         rkfQu3d09p0CY93IJEz1hJB18qrx35beDF+KSBZiXatDh5y3aFgzqW8CLw+La2iTG227
         /hhqTJluCDzFfANhGrGuHdVRi1h6iz40RTdHxYdJB3nSEg8JFhPBzVjzTijS2WdKhTut
         YWEnq+/Ye1w00RH71lSWucJoYA9UX79o8Eq5ov0cfa7O4tMaj10JeOlo4ZYuCV9Mcn/B
         /phA==
X-Gm-Message-State: APuU4Z+Vp1kLHwvRhHiNrPo/LdEcvd5bLUKrjiWEKio+qkb+iTl5l4Vt
	itQ8fYU/Sixd5zMPRhZT2szzG9yQ/nuU30arxn8h1fJFpwgCmL1jximNgBrT/RdhsspfJ+m5Fke
	5JaRPPIcQekCLRqdPvmWLTWmI28Q29vlnCJ1yBZkn374CN5CVp3/gBAZgk1FB
X-Gm-Gg: AZFdTZcxkimIjB1So+IOGND1Bh0Roimbrcg6fO1ozR8YrCQDl862sQ2bnyzPgKGYrvq
	Lv6Y54W2cf+4od+OBTh5dzDZC+m3CSzy+FAXYt29QEKLANUSAgGa4muc3Eqlw18LwAAIL8nJrnv
	xPrkuJOtSoWEiM1i7T+w6rx/e8/+P4i3C7Mcbfn5GAIA/t3Xhs7ZkuR3MkqhunJxVCUfTqvgQwc
	ydGlhxYXqsdRgx5lXN/CuAc5svICBM707Mfp+PPLFXKbYU6rn2Rw8xCXDcHT2W6WgmyaBypILjt
	9DfkXr9qgRbqEx9Gv5h/AqIyIH09WCvlqf5RvZxqbMtxNSwWMCBctKR5mHw2urJdGNoWqQCuchV
	L7WnK6NxZ5nLRN8c/NY8VeYWlOrzUcT0wFO732o4Bpk56yFdIKNDC7gzjRIuUqjaBwCxdPSmeYG
	WR4EMCLDcyoY9wftvodQlrj7eQpngdNTk0Tg==
X-Received: by 2002:a05:701a:8459:20b0:1ab:90a8:87a2 with SMTP id a92af1059eb24-1b5524b0f73mr31268895c88.11.1796051247262;
        Mon, 30 Nov 2026 07:07:27 -0800 (PST)
X-Received: by 2002:a05:701a:8459:20b0:1ab:90a8:87a2 with SMTP id a92af1059eb24-1b5524b0f73mr31268858c88.11.1796051246615;
        Mon, 30 Nov 2026 07:07:26 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b59d8c0cafsm24803646c88.7.2026.11.30.07.07.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:07:26 -0800 (PST)
Message-ID: <91b3b23a-a819-4839-ab0f-93b4511618f0@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 07:07:25 -0800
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
Subject: Re: [PATCH 5.15 028/319] wifi: ath10k: Stop unanswered temperature
 reads
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, Filippo Falezza <effeffe99@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sasha Levin <sashal@kernel.org>
References: <20261126144006.732901931@linuxfoundation.org>
 <20261126144007.376524087@linuxfoundation.org>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261126144007.376524087@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 3ShkeKMQM5SuU4AsEppdB2Xs8ibHUfY_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfX+m6ZjCkfMC8B
 3CUKyibyO2yLYSz+5t030DcqLrEAWO0Aye4YhE8bBn8J63yUrFeBWbQTHyouDqkKdSTERBSarw7
 TWiYyPZU4PdJ+hqSZTIvITSlWgYh8YQ=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d9130 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=AFs2okUD_9vnxiqJAYcA:9 a=QEXdDO2ut3YA:10 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfXxxRPeMsaa8Cq
 5Gu4s8WDeXjWHipVY0OfttURAhqHlluCaUUCr1DJF6WONdDu6bY6Aoqn6VdJNNBD8w36S4KbZGa
 reFRUVOJFTtgi8wRI5gGUAdyC31INJJ6wMN1NzjpbIQUgFphEPt1PTJB6Vb1kYK4LcP6qyFQRMn
 9cg2cyMi2ChFwPLWdg7dG37pnE3AsqF4v1UW96X4oMJxi7tTURa0UbXgJA8/CeZoDaUco1UJwG1
 XVAuaByFEaSDRhsw6FpLlMeA0ZL+nJ/nbcRwshfOwZb6VbUrColx7ywEv2rJvTrBFP/7L8rZG6V
 J2+a6uRGbEA5aC5xG3sv1F66fbYreWtUS7Kqe3Dz4Bpo107dLAr7plSwKKdMk9xftVVgqxaAPQW
 rNEXMlp31tTFah1OZuZGAl2GINNLhT8kLM9h9DaMeY5V1UCQbuRglbYcqhYXKBxeNiKP7QrX8I5
 yf0TYzl9G8ifWHvQbeQ==
X-Proofpoint-ORIG-GUID: 3ShkeKMQM5SuU4AsEppdB2Xs8ibHUfY_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1011 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300060

On 11/26/2026 6:36 AM, Greg Kroah-Hartman wrote:
> 5.15-stable review patch.  If anyone has any objections, please let me know.

this was reverted in Linus' tree, please do not backport

