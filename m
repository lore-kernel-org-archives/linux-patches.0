Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051232;
	b=seoZEUGuOM7hT8nBiN1eIAteWKvXWANXjnt4ki3XpozKr04q2LIl+bJ7Qfn1PKvFslrd
	 0oZdOvlPbN2swBl7M76nG4G7YzupKzF2x4l8hb862AP2zCLT5Ci/YnwdcRGMZHKYHf5Zi
	 ktpaWX+gM+UEl5KkB8lBHClPMn4UIiQek8KYeltq9DrQRApc6F0wnDf89Jzsk/RwAb7C9
	 JbObOYmDr+AjMn0mEUSqSiFTe4m9d7lS5JscArunOoYtaKED+3/9KNl6qc8if/LeRyvW7
	 COOJaN05m/EYBU37VW0xOyD/B/MjQqqcP3Ktb7Z+Ez4FRD/VlW0H7pDwqyoVkjiWOSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051232;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=t6+z0TB0nR6TnBPwOFJJrDsM9BHuKRKjfE2DJY7jRQ0=;
	b=ZmvwXjWd1DSLHBMoVTU2BSozxNSX915WBWvF0uBzuzlEuPSqgDfCNt/yUPFZbFfLlKcL
	 hIaRBfLFDgwMffcPHKMgF1XDcpj+JKlMz7vJD0PtzEbpfc6M2tqqiUZH3eilPxmDS01/k
	 zxFh9plEBBjG5ddP9iU2mtdTxdvaBl5cS/qPItbSNoe3x1i9I/pSkyDGJQLG1jEQKnTKc
	 IXKHDdx0cnc74vpLbjMNJ3hza5UNon1tMGKKnkGvwf74GnveoL2Eb7LKho0vnn5/G+alb
	 IZkw2YCpMyMFsivbN6hmTobLCtI+xF6p23CgeNTiV0Cim03NJolspSPe29+zbl0hfng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pFWe5S2z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LDK0J7W1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A14606A31C
	for <patches@lists.linux.dev>; Mon, 30 Nov 2026 15:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83A14606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pFWe5S2z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LDK0J7W1
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8HJZ2763918
	for <patches@lists.linux.dev>; Mon, 30 Nov 2026 15:07:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	t6+z0TB0nR6TnBPwOFJJrDsM9BHuKRKjfE2DJY7jRQ0=; b=pFWe5S2zy4tqQJiA
	h9bNfAVrKfYBWVijL+wrdwSx5oJpekHEnQHUq6OHYuTssR3Bq8qPnwWkn2Tl9ojK
	ust+OERDqaiEqwWOOoQAs3gga+688lL+/YNOGnqyvvC2xgn3duUx3HU0XSxVllNI
	7zoSKTqSM9lSdykh7sI8KRqMeEhGIRNYu4UP2VfEBPQx715Ub2DV4bbOt7/A0/01
	nwQ2vXt8ZEFpLo9vZ/ai46EtzbljziRZVeNHWfhSZsJBzrD9Awlx0pc9FJu7Y5GU
	BcfVnGFjTyM2LFZFsDR7XZ36OFgzP0eXwAniamZoY1gLUaY/vT4GrdukHP1/4nS+
	EqjCvw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndskme-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <patches@lists.linux.dev>; Mon, 30 Nov 2026 15:07:11 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b56c696405so1679469c88.1
        for <patches@lists.linux.dev>; Mon, 30 Nov 2026 07:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796051231; x=1796656031; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t6+z0TB0nR6TnBPwOFJJrDsM9BHuKRKjfE2DJY7jRQ0=;
        b=LDK0J7W1QWx9RRbPd7FRLyZwxjSKQLa8stIwC3U2EjXlvNLGvhKf1wRQGqPhGWanNs
         pvyWU3vdxLAQ/bnpbLHQbgHPvCukl6WmWVQ+Sz+dfRTZUc7c5NuS+Yd4tV+jA5QK9DwW
         jQWnKFL/Ce30Iv3yWPcFfdpTiLiJjF7GrSHSInurbv7BFRj2s/grDlNih2ngtFrriIBR
         CCEXywGXSOGPyqoKcyNaOg28l1sLKrGJbxRlruWCw0FIy0C4TYOpviiwHh1aphgC9T6p
         fPWpKLrCj6GtV6co9pPOGoau9l3x6JjyRy78urz+zH07S70WFMoVXgUdrudQc+SuFoC1
         LqFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051231; x=1796656031;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t6+z0TB0nR6TnBPwOFJJrDsM9BHuKRKjfE2DJY7jRQ0=;
        b=YZQ5b15psmeCy4jyypg+/dW9nvwiG4dc4tMA/hqzTC8ze0ZjrVxSr/E2gizR3u5P5g
         HlAtc/CYQ/CDUN7hfHcBAOrxFAwzmShg9beqYojGutF99dcT8JScs8a6taVgR6aDFLvq
         BLG3VyOfxHgBeKLa7BKJhtv6+DpGj3PliAfgMp8/y6oo5+KE7Hg9wqEFTvqYMZZDEfz6
         rvK1B5V4FgbnVxYiPODGMrwT4bbog/fhkH+MurLyRwWxcaX22FzTdl8UfACtS2zswMpT
         QQivlAFWyzg2YV8CMsVxVWXboqT9LfTuWanWXNWNuIacz07wvfiNMJT0eZrxTqWNyYgm
         UBaw==
X-Gm-Message-State: APuU4Z/P/JJb8zBi8jQPfzaj8wDtuUqgIYzGYc0F6GD4X+Av3TZnH5a1
	o01S6Z80tMwLhI7vvS3awgLP//gyNGRZNXoFqscc1SRAgrXQ/aVV3ZjnaJuORi44FSORsU0/8SJ
	6U2c1AdubYlP1dULtHKAVDylqmZ/Kl/88eBdCkQwiO0fk/MDbokkYDwV+ep/VQ9e0+2KV
X-Gm-Gg: AZFdTZdXhVX5FwZQgna88DIuKrVNhi0tVbo7pbuWZFBhwCbaw8Wm06NcGALsBO6YRqM
	gyTL2zkJ4o0IedPhlzrNKvNfGbvvI2l8G+/vUTjbkBFsllooybVsPnDvP5mpLLh28TnIEIpjNLK
	XPrYlaW1jCQ9t3lfUFRd5abgGWFh0x2cVlHzZjZKmyohxu1O8tKMnr+p5AyBHmkcvhJ/cWcsko/
	auozU1wOIoPK0LVg136IBZxYOJVSjMI71wwYblXynGu/HitOVbvvOZh5ZIg5Qv+rzHqWdJyoprb
	uPO4o0+IgPSXnoPQ4exG67JrLwHTaCpHXE+6OGMaNT0yVwNNP70Z4MXNCWR1AWTqceWhqm4Y0SZ
	6kN8RjXB690ZJJLd3SSYTDbi3T2ZUfse0eSeUe3/3rEJrDnNtCreVyroRx2NhPE/y/yxaHgljAN
	knpffBc7rZujK4BUhyL7wNnAvPxvlvK3r/xA==
X-Received: by 2002:a05:701b:450f:10b0:1a7:78a3:bda8 with SMTP id a92af1059eb24-1b56f87ae87mr24882037c88.27.1796051230937;
        Mon, 30 Nov 2026 07:07:10 -0800 (PST)
X-Received: by 2002:a05:701b:450f:10b0:1a7:78a3:bda8 with SMTP id a92af1059eb24-1b56f87ae87mr24881912c88.27.1796051229360;
        Mon, 30 Nov 2026 07:07:09 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm96363987c88.5.2026.11.30.07.07.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:07:08 -0800 (PST)
Message-ID: <69d4a009-997a-4a93-8d30-1fc8338e7080@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 07:07:08 -0800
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
Subject: Re: [PATCH 5.10 029/265] wifi: ath10k: Stop unanswered temperature
 reads
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, Filippo Falezza <effeffe99@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sasha Levin <sashal@kernel.org>
References: <20261126143605.076581697@linuxfoundation.org>
 <20261126143607.121524650@linuxfoundation.org>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261126143607.121524650@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d911f cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=AFs2okUD_9vnxiqJAYcA:9 a=QEXdDO2ut3YA:10 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-GUID: tAIlx5aQwbRkUTPk0bYv9gT_rBb4zVaM
X-Proofpoint-ORIG-GUID: tAIlx5aQwbRkUTPk0bYv9gT_rBb4zVaM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfX4elzUusVnijC
 wHHUa7EghW7DKhpEnk/gDlgnF+/sgyzCRFaY3fi7a1Lw6Jy9mlh9QMxt/pLcifY1vL47ANyHgsk
 +x4IebfcHeIpz5ZWyDl0/6/jhEDdCP8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfX3IApkL8qkuuB
 aairIhpUs2Ho+jV6lTRORLkUodZu+hUPhnfSEend2z04Y0P6/sNE7rUu0St1K/E6VXjoFwLCurh
 L9U8K1ifgZjsahAHJzLcDoq56mQCfNanrtLU0ptKbvktn6DG7eDqQD9DwsoPP3yDa/8Jr6ZpUUM
 no1G0SpHM4A844vUIxjzX3VmHPO3Zl1YxHFVbQ2HN2jsn2pgFyz5LSn8IwGGPtnQk0Vphx3m4KE
 eu7ZEhX+3e17BILNMTaDWXwsii9TevpJM25BnW4WoHg7eQfffbiMys7Be6YzEPrNEKeh4QNamfd
 iEoZX5R/BLTrk7qY0GkKBl50GDOq9sph5SQtOmR9+eKtxdj+k6aZRarcFx8okn/As+4fqb+ATvh
 Z+fyLPVDu6eeCn1UFUtBoWff2phoWc6wPDdZNjXt/fqRKgI6SPcrPX2SiWfv4t3UqCkBaalP8Tv
 0Or3T7aK0FAHWhXsDHA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1011 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300060

On 11/26/2026 6:35 AM, Greg Kroah-Hartman wrote:
> 5.10-stable review patch.  If anyone has any objections, please let me know.

this was reverted in Linus' tree, please do not backport

