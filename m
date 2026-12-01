Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104512;
	b=hL8K1m34kRLm7Yf25Dus4lhmfqrnqCWGA6FS2mPUgumlXEJaYQ8tjubOIWMKIdPJ1Zh5
	 mKUdBXTDs7HxxZzK083eY2l0mfXISQkC9G2IKGBnJYMb82Iv8zNheBIGTr2nVKYTTrVEU
	 FmcGohsmm4aJKMYdppVGl0loIbwj22EHdQI7XZYnlS/eKvrlu9n20Mj6D5ciZNdx6ymGp
	 TbmQTlTZX+n6GhXCGwTy/5lvWR8zYrvwGviMClAJ64dw7GVywFOnHjQlLeHkEj12NSy9Q
	 awLhUWNOAA2Wyfrz0mpsu9cDVcRnI069tlM+EuwiZZu78ri+6tNZziqb13F4vZRypaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104512;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UMGnmNjWEx3Q2PIdxnOcZRdi4h9DlbLFtMoxwnbvIUo=;
	b=K+sP9YmOtEb5av1C6HRun6tfgYsdrI+7QNhboyAM/o+K71Fssym+1R9Yvg8m8oSMPEQw
	 co/z/CFionoguFmu7ZZz7TMxLZDiwH4n6n2cUgKxRiGW+awsQh5rAD7Wvl2dWrwOkF0sG
	 zQMuV43dRYSwIDTP8UtfPY39KkdJeMKeRpGSXGKPG/BLxhBqnijDUYzfO9EmnEVwywnVz
	 tP9Vs/R2yGBOggbAL8e8UJlckZW6nzY1RYu6IAou5X52baYUdPrttBI+6PHSNx4+59NVj
	 AtLSpTXg8UTkGfdKEXyLHynLXN461ylFzYY3VDyozpKVvVogrq8AQiCnz6V7F2N4baQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ne4Hq+ga;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IgFk135n;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE2C606A320
	for <patches@lists.linux.dev>; Tue,  1 Dec 2026 05:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EE2C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ne4Hq+ga;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IgFk135n
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L6cP1239106
	for <patches@lists.linux.dev>; Tue, 1 Dec 2026 05:55:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UMGnmNjWEx3Q2PIdxnOcZRdi4h9DlbLFtMoxwnbvIUo=; b=Ne4Hq+gauqkllatZ
	F1W/Waj7+tjxTvM7SfORhQU+wiNlJtp1IbaenkErfl6qgrxNcYtbvVwd97IR73iH
	0PuBoFhW79Xxe1ViiZ2CJOuxJW/5kBkDaR9bXQ9cb7xcRW+4HUZ7v8NTbKKplYKB
	dVb8Rn2woT5+fWFo5H4B6mUSt+umTVoDONCQpojzq0c3c84UDpAUS0/JjNOiG0+a
	eWCgN5p4bnBeZ1vV4J98g6F+z00SJA7ve4Au8LL95eXu2Q6y0t4gfAPdI7muDutS
	pwz0ENTnLhWYHANFSrM1g6kOlEagnr1IXiQyAn+fR6L1+MxBGFnZBq4xgCdSBg7c
	A98/Ow==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb60nnv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <patches@lists.linux.dev>; Tue, 01 Dec 2026 05:55:11 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso11222903eec.0
        for <patches@lists.linux.dev>; Mon, 30 Nov 2026 21:55:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796104511; x=1796709311; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UMGnmNjWEx3Q2PIdxnOcZRdi4h9DlbLFtMoxwnbvIUo=;
        b=IgFk135nIIlNGLfNWeISWMDKGyPjSuR5OHWY9dx0pJaeyGS5udP2H3V2TpojWvj4tQ
         O6TGux66brmpycenbkfNwbChga+ENpLrZYeuWK4TE7Fog6/sPptHxwa7qp48Dc7OCXds
         sllI0qfU4Xany6CR1M2J2nMhGbQslUic/85JAtKw6LrQB9CwRd+cbPs2RdaxqaajavSn
         Ueg3zD1IGeDDEYH2aMyNNHaR0XUy8w/cRZ2ZzF7xzJhXSRaG5gJoj3VxteAFGmV8VwM6
         YQAfZGFSY2DoCkmzAIvgWN9tHQ8knprNf2oVb9HCZ3ZYzhraf1Y5uqlHfp1r95WPupTu
         zvsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796104511; x=1796709311;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UMGnmNjWEx3Q2PIdxnOcZRdi4h9DlbLFtMoxwnbvIUo=;
        b=GZx8Mb1ToNCQgqbU4mnb7LUw8wfBbDyD3uhkMe3bMt2LAVfJ83pSaB0mmZ4UAY8rBA
         YuEb/TnWoNBV1b0W0C3hfy2AJ9/uDVTxxriEfsKn3zRnspGFpdcrdNH8YB5ps7j5hCpA
         9bDW05WZycZvoTl8V0/4Q1XyZuyEUUjiQmGBSjGd6yhQ5Wd8psyKoX2/3piwYqs6N7Fe
         WHzbBi7JH8V8Crdu3wEV0n5BpszkzrF9HcRDxeOEfBj69Jr5IOzJlRWs6a5tZlHKDZJU
         X9YXH1z7px66de/dN8eC8Ee6aJ8LZKaehvjwjE/zM8XsHWyftR7rzw1w6pnvDDDDJM9a
         F+/Q==
X-Forwarded-Encrypted: i=1; AL+hErF76xjdKyYpsHvi3ZyFgZ+xqJ63aQGJJXRTdtD3yVrUvlhTqG4UefGGIdqQ4AF3d+fghKdNudAr@lists.linux.dev
X-Gm-Message-State: APuU4Z+tKwO88md0q9+BBII+1uwaSOyI7t8AjHaTRUvIvBB8TiL8NGjx
	8BF2BslmSTLqpWJPr3MLgYBknWIaplAp0PoEDCs2QaIAPncVCVrvz9rEI6Gzld9GmeKGqDn2jxM
	BYDiOrHmw6pOf2FrWOKHayZXhKs3vG3YufQ0j0RcDH8twn/E/20OxUt+hP8fg
X-Gm-Gg: AZFdTZfPYVVbROpONikQedTfp4HJ5ZWq78xJM+XyQoSB+Rc63JbtD7d+y2/uNOBr4yq
	14jC9jh3MZecaiMl0gu92PD6SVLa4uvM4xRiSB2RYHM+Me/Lgwya87q5gjbuNmQd4bV2Kwhdc/0
	fQk1hPiS1IO4JEcbjH+hONns1E0oXHq/U3jHRT4xm3jU9gLS6xkiCNkdgRjqcvUOm+pL6TjIB6F
	nDy8oUU3JLLYM//2qrQVoNtALVE87vQ4MUo1Ke6kSjI+ytB7fujxle/LV5f3Uv0sNyOHyDdvJAY
	tjYX2z4qrh1KNrHJWDEcCcOIdxJHd6BJpkoVcnMFdnH2mlM42MZGFzm+MlxvKAPSAmCzcMDb72i
	RlkeUddhMXvq5J5JkIg6BvjAYYDosYHUCfkbIW3rn2LSvzbVJE+i3ZWo0PLoXsrCrZ/+WQvVxbQ
	Q4OOKE/xLs/oraNPBycpeQjCOhsEKs
X-Received: by 2002:a05:7301:6188:10b0:386:9ba8:2864 with SMTP id 5a478bee46e88-3869ba82acfmr28809153eec.0.1796104510453;
        Mon, 30 Nov 2026 21:55:10 -0800 (PST)
X-Received: by 2002:a05:7301:6188:10b0:386:9ba8:2864 with SMTP id 5a478bee46e88-3869ba82acfmr28809119eec.0.1796104509751;
        Mon, 30 Nov 2026 21:55:09 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672ce402sm99552434eec.16.2026.11.30.21.55.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 21:55:09 -0800 (PST)
Message-ID: <e26616d8-563a-463d-8768-e84ed17d43a2@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 21:55:07 -0800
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
Subject: Re: [PATCH 7.3 0061/1005] wifi: ath10k: Stop unanswered temperature
 reads
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
        Filippo Falezza <effeffe99@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sasha Levin <sashal@kernel.org>
References: <20261125143821.729802100@linuxfoundation.org>
 <20261125143823.169938067@linuxfoundation.org>
 <c1dde98c-9573-4826-81a0-353115a3aae6@oss.qualcomm.com>
 <2026113034-hash-despite-c818@gregkh>
 <92ad6d85-80aa-4a19-8843-4afb8a46226a@kernel.org>
 <2026120159-calm-elite-25f0@gregkh>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <2026120159-calm-elite-25f0@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMyBTYWx0ZWRfX+a2UPVdRn7CG
 7JXQS9XOYzmf42lRXxk+4socKMDG+AdrI+S3YqsiLf3ooiXMC5RGGLWXkXAA0pEfaaRf7X57/+Q
 Axv/9lWTU5QrabbVYoetDOzOoF1+DWw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMyBTYWx0ZWRfX5BYEylL+piNx
 +xp2NcyTS79NtaSrHH8lHhplmcIA/kQbrhw5S892UkXMawMatmoYRGggPjB3DCakxCVcjHyjhfT
 aFs70RdYxwKohND/mZyNmTQOzwMvFCGekaRrEk+ZCinXKwJB7qGD86Fsv1advMAIoHezukes/E+
 DYmNt6jDrv7hDVnmXGRf+Q4JSbkdpRd/zqPviuaUREmP3waeHjZtP9gEVMi3QSlRVD67CUl1mj+
 7AzY52J0iZRGBeR2kpxhTku1J9wXAmwXz+rN1KN1MRphyQqJpYMcNfMs1madjfxOh+vdUYBCo9s
 1bEcu8YwfmKjTdm/4KIiNca51IbifdxMVgIGKXFw7U/x65uzMFYjM6k5XkldhkUngwnwekNqa/3
 FeuL6t23VPHJGb3FFBhZ9LFjmLKi19Pi9M7SoqSXqkAw9FEeHSL2jzNuMnKUvTcMRnBlEzPOgoq
 caakvGiuF6XRpe8plNQ==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0e613f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=d8Ps1IzyD6xylhJNpdIA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: 0IB-8ybjLyhI-JkcZTSxby9Q41XbBcJ8
X-Proofpoint-GUID: 0IB-8ybjLyhI-JkcZTSxby9Q41XbBcJ8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010023

On 11/30/2026 9:48 PM, Greg Kroah-Hartman wrote:
> On Mon, Nov 30, 2026 at 09:02:22PM +0100, Jiri Slaby wrote:
>> On 30. 11. 26, 16:40, Greg Kroah-Hartman wrote:
>>> On Mon, Nov 30, 2026 at 07:08:28AM -0800, Jeff Johnson wrote:
>>>> On 11/25/2026 6:23 AM, Greg Kroah-Hartman wrote:
>>>>> 7.3-stable review patch.  If anyone has any objections, please let me know.
>>>>
>>>> this was reverted in Linus' tree, please do not backport
>>>>
>>>>
>>>
>>> What is the git commit id of the revert?
>>
>> b1ed5a45b994 ("Revert "wifi: ath10k: Stop unanswered temperature reads"")
>>
>> It has neither "This commit reverts SHA", nor "Fixes: " tag :(.
> 
> That's why I couldn't find it.
> 
> Ugh, that's horrid, Jeff, please be more careful next time.
My apologies, I'll do better.

/jeff
