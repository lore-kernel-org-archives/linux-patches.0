Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782767;
	b=aNVhAGUwJON2YHJ1IYYysbwYnJ5b9C2Z74tdjGoz0VplVPJdX6TGiiGgBlxFK5oXFyeh
	 wyo+3sfSf5xbk0LxoymVjAXGP8RticsvcgJ6EBL5EzppkODhwRPT2ElNVlxoxgIHfnaev
	 DqfHCTzLhyS6qLFQt2gBTq+BGi1Q5qNCTvjPkU4nK0Vm4HxBxWsMzZcZHlrDugIZQNTCS
	 iQdYkF9WDD36oma05oKojppMbR2hUSy2YHAzO9Ngl5edAz0CuFdzqHUEiBQwuSonfgekQ
	 0PPHgHxb4gVqMqeCNywQAJhRMYuivC0skWa9uhaDtFdQ9e3yLwmEdtf8lhONakxBjNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782767;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cBQaESGPfNfDhRQO0fJSzwOM0IZkZhXFuZC6pZYYIGo=;
	b=de+AUHtcOkAJVMA5JsV/70+2NMKSzEHEY91Ek3Fm0iUDF0zx3np9XcP6QoMsUz48t943
	 9xctQcv0aOoVbLnSOJvKIOAlypa6e0meRCWuX2BB2TXwvP2EaKSyGg51gHKkKmoKMlC4e
	 Drl7WPu0e0aIkds0HEhtt2nfa+QrJQ6vmCQO0h1azF3Dr/WOj+wy1qPDl9vD7c+FgBpgn
	 WaVr1ii/LwZZKalo8nX3HChxG11iu9KO00DOF7njBvR/Pzw/fdWjOkCEEraXZj4yCPpsP
	 mxCQ/NQx2ruVJ40r6wNEhhk+E+b8fVRQXxKOOwXOMiMiOcb5f3ZDYdFUxRJ3crKG2JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=peZxK8bM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pz3BE5UB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C21606A31D
	for <patches@lists.linux.dev>; Wed,  9 Dec 2026 02:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15C21606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=peZxK8bM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pz3BE5UB
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B91xMnR1092334
	for <patches@lists.linux.dev>; Wed, 9 Dec 2026 02:19:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cBQaESGPfNfDhRQO0fJSzwOM0IZkZhXFuZC6pZYYIGo=; b=peZxK8bMB3rgLc9v
	URhl7nhQK522i89syHdq/mjwoKcmsXoeDuLVjyVwWLYd4+y+mfAegQa0IpI6X/nn
	SoZIZVjUGunFLumQWv6e0+DZ/HHsFe9f9h7Oxbki3Qwoo+Kft0KpGJchOZeG31mR
	ExdwzYqrTPUMpqVIXihCAHVmV/A6YFr/d9FDohMIFg64vznShlAUFyzKQvKhHudJ
	ofTibO1+obIMXPlNiVHLTd+7DUh+ucywitDHHxg6v7qf7cBK9odQULhmu2qcQcyh
	8DdMhItKJ2S0NCXH+BCsgmRfOJp5aTUCuTEp5u2UjHN6PahDqFGpj2IoHEcoB3aX
	4wytMw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcg2k2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <patches@lists.linux.dev>; Wed, 09 Dec 2026 02:19:25 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4748e93b0so70390a91.3
        for <patches@lists.linux.dev>; Tue, 08 Dec 2026 18:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796782765; x=1797387565; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBQaESGPfNfDhRQO0fJSzwOM0IZkZhXFuZC6pZYYIGo=;
        b=Pz3BE5UBD1+NFqX+fB1lpDZxfkZBeGq6XoObQGhuk5516lVxg2laBdYkzttkpkp/wb
         P5A8Cf6N//glIhLUa40fwFvZtKII+mWP8FjwCGoHN23BRJZT3CkK7KHTf6sQ+OQAek8B
         ryzOTCg098wPA55Dq37sILFSA8ZHC+l8GRjxl089gz9h+DvfTkZDUOGZ8aVi0Slkct76
         yTY8kUv2XgMdvzm4iMGkkWlmSujCUIfFmQnehUqw9foIJvNvqrPhxB9VqyAPm+GhtgmG
         tZhncxCR5P9syUW+TvqiOwYyGOnJwPAyqsG7O5FJ5WNGVHVroKo2JDzBU5YJgPxke+Pi
         wkrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782765; x=1797387565;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cBQaESGPfNfDhRQO0fJSzwOM0IZkZhXFuZC6pZYYIGo=;
        b=xSwls4bxn/TI9cBS90ycQUAL63N3BVvdaJCxKSdm801WnVe2+TXzPaVPl2iJ0XYHMv
         YZ0eGnfvkNrmeQgg85x+ZJuWOspt795z0naAJnq4B3zQ2VK+pFggzKOfbEqJxpchhLlp
         PoHReEdIEqpWoW6M/OfRYYNW4+VHVHhT5fA3zRL4CBP32u5eb2cDZ/MLbAq0FFZkmk/6
         PHIt00JXePKUWRoAvIy/XuDQATxTgrJW9OYZewGj64pC603CtLGf5rdoUFZm/jPUL1Xb
         yuKrMiEf0OQt3M11VJfR5WyTOxUtazKFXD0nu+CxAsLCgiCK8s5/sWkFkUnXWi2pABF6
         9XFw==
X-Forwarded-Encrypted: i=1; AL+hErFz1QFC9/1FgxTvo9oJkKg6FpFVC1xE5YYUJnLpFUbNQqNmvsi1sjrEDVait4g+KSAQaezpdOCf@lists.linux.dev
X-Gm-Message-State: AB4q+uHtymN+brQqaT0Qhkd9VvBxILRytxnIMNUgth20xaDp+bmbKPGC
	zZutEBwfxDlCTPBalt57VCuEYSJUvHVZs2o2WSAS0rYWD0yl8blHh98XGZ3KYmVi7reTTRLV9ji
	QLvyc0Ikb+LR2GvyUH/vsarBd2VgL7q6H5XOLEhCTOE0/v+CELU7jEHYOkgkV
X-Gm-Gg: AZFdTZdlh1yxtaOVUH5E+Nrc1Q5LQBqPkOb2V05/SiKc5yy1jX13EIIFOIRuGcNNl0u
	D5Se047y0ZhuQPlnAPQ0nhUeRwT0DlWtSw9WEy4K8n/F2bxfIFYNCofTyvjrXhxdtPUtKhutJpO
	T1MMIFYXj2+/Ba60ih6SZLXCH3LIUchUkhBWo9MyP4ts5u836mdJm/vXS2BSvS87KKhub4pr6IH
	UaYVJVVv2TVltWB2MDu2oz8YCfuBDvWx1sjPQ8XSheO6mPVHZBlso9svO8s7U5LLGc0i3Mrg0il
	Fvr01iNac4wWN9Ke/JrJ2Z/4mvcxHtPZMcfjxfkWxPu4wt6IlvAgxcqPlgr8kbDaVUEc9Fy9RW+
	XGJvh+sB7HGiTpBPAohu20EtfEtqDFyRQm4K9JVtv3oMcbcjge/tAVyWT/GcCBwD/4hiIzd7wqn
	S7vm6s0qXvXKoMiFakjt8kXvLz6McbPE2V2t1oGg==
X-Received: by 2002:a17:90b:4c09:b0:3ac:a7ee:6785 with SMTP id 98e67ed59e1d1-3b87039fd91mr2434353a91.1.1796782764885;
        Tue, 08 Dec 2026 18:19:24 -0800 (PST)
X-Received: by 2002:a17:90b:4c09:b0:3ac:a7ee:6785 with SMTP id 98e67ed59e1d1-3b87039fd91mr2434318a91.1.1796782764436;
        Tue, 08 Dec 2026 18:19:24 -0800 (PST)
Received: from [10.249.16.126] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7fd9sm6652774a91.12.2026.12.08.18.19.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 18:19:24 -0800 (PST)
Message-ID: <95e34964-e961-4aee-8ba7-ed974b27c2fd@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:19:20 +0800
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
Subject: Re: [PATCH 7.3 0291/1005] Bluetooth: hci_conn: Fix SCO/eSCO
 Transport_Unit_Size for HCI data path
To: Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>
Cc: gregkh@linuxfoundation.org, luiz.von.dentz@intel.com,
        patches@lists.linux.dev, sashal@kernel.org, stable@vger.kernel.org
References: <axFfOf7RbS51mN8S@x1.ze-it.at>
 <dce6ba32-bd35-46f7-af6a-84936fa2b7b7@oss.qualcomm.com>
 <axX5pp14eB-ackyi@x1.ze-it.at>
Content-Language: en-US
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
In-Reply-To: <axX5pp14eB-ackyi@x1.ze-it.at>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: O4xAbNwzTnZGjb5yHogx_a5Aal5q34ck
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX45zbIZxX/yuC
 sc9bwcigKmnuBPUMTm3aMhNTtmwkyYzQN3aYjAWUaWE62aYCLNEJKVIWiDeWd0GZKmcjYeIkYLE
 tAv6oq2G7T+kWHn5G22TubNc7El6NwM=
X-Proofpoint-GUID: O4xAbNwzTnZGjb5yHogx_a5Aal5q34ck
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b18baad cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=LW8bSSmbKsFAw867QmgA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX1aUAqRZ76R6m
 sqB3eSLN2FVHVl+FQLI1SitQHh94zoH6yhZuNRF/c4VeH/+MoFfejJ1xWnXN6CB+Ul3VEChk03R
 Z6ZB4Ow5W+Ms+J2pgRGKym+PW01cfavBqqN8qVcBmO3EoiWn7HyAdg8wAb8KQnJjBNjn/wKVPQh
 RLJUGvu75IhYN18T1PMxCXcQlb8QU/WaARzVN0ore3qXK4aLF3WX2XzSOA1IyiLSRuBsRCYydGQ
 nkBBHqmOl/1Tciv+/RwuhgFZGxvyQbdisb3flqIXG+GonfkgA6LUasXGR1lSjuH/qfFrPefhGdz
 TvMXAT1us1yo5plZCKuaZ2/CvMWkurojgfyrhHcajXMToEedAp2z7IC+SFIg/9q1eHHnB1/RlCS
 ez1S6YQdY2S2CK/twq9rn0OPRO6dKXUhym7Y4By6LU9T9bQz14a3r+uVZJ32wDtCrXV3eYNqlG0
 nTC1kxYyvb8eH/o6rSw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090006

On 12/7/2026 8:11 AM, Thomas Zeitlhofer wrote:
>       The controller rejects the command (within ~1 ms) with:
>     
>       > HCI Event: Command Status (0x0f) plen 4
>           Enhanced Setup Synchronous Connection (0x01|0x003d) ncmd 1
>             Status: Invalid HCI Command Parameters (0x12)

This looks like a controller firmware bug as reply in this thread.
