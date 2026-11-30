Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051277;
	b=uFv7qFsO+2HbhNBs/zrQRZ3jviGSgiWYJ1bELeAmiaduvyQiqYTxtHILJsQbIM04WZLn
	 0IxmYrEBrq4C+QF6fvw9QJDZZuzi6KjSJHqVfxrk6s15SeULgJGKJ+KvIZNH/lNGaW788
	 F0Wp97xggG2/hLn+vz01e8OJvUyNy4YB6R62lPMUFIyba1LA5QGgCGuxeMyHtooptnqr3
	 2PQosOTIvl7Il7T20ymrVTebGIL6kPBhj05NqzXCXi7U/hoxOJ+eW5Z8mnZB53rCAYGNX
	 ZfrVoKbP58pt5cO39zG3hSL2C0OGaRZW8ebAm0Dz3P7UpICZMNBmAUBtpLrAjZeIxwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051277;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=neTo0zoHvEC8pZ/+v1uubj54x+PoGwoiUndupkpz+T4=;
	b=ZFGDwwR2YAKvI5kKRiXhaOo18zuNZyQ08Sih2glfaUoOZLUV9KDMa6uwp+38oBge9Hay
	 BSqxg3YM5dSRDDaBX05lM1ZnkpcuZeQamInQ8LDB2ojr0y3vOYMIFzvcTjBPHDbHJy+oP
	 87xlxq9Q36f271VCXGXK7TEwoHkTm943ygkzS+HF7+k1mVpOCGr0+sjvxACGVYYZ3OSHa
	 xQPGnoyJr/Dj9M9axknDDkR5Ue6kWL2oPhyGJe0zHalb6FPz7Gbo6fCEf9Kk3n08RcwYI
	 K97yspKpWh9ir1WDGOLfCLydkVpdQYBV/YvYwEHFDgVvDjhyZJZ7wzdkFdbnAxZnlfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="LU/YcA/q";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OUNNU0RM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E48606A320
	for <patches@lists.linux.dev>; Mon, 30 Nov 2026 15:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5E48606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LU/YcA/q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OUNNU0RM
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8Gi72857987
	for <patches@lists.linux.dev>; Mon, 30 Nov 2026 15:07:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	neTo0zoHvEC8pZ/+v1uubj54x+PoGwoiUndupkpz+T4=; b=LU/YcA/qJVnQS2IN
	oOBLMqz9SxUKsLnOAP8wQ0wvdyWCKlSw9w835IY6tEsP+FEB64G+lSyACum0wo4l
	NeOv1GxFwx3gBQPHKNrAyzUGr6cTY+2W8g3SkGBdJkr4lrf2tx4sRhY8bAxqNg+f
	g9GfrxIgzMmfUEz2jEKZpwdaADFW0p3Y0tnMXls8eDd1KafufvPCKLiqmkHkPf+T
	bcUNZRb0n2fGsM+bM2ONP4pNXRgTLG5CIRyTKNCNHpR4OvNGuA49dm5KmKEYzT11
	GVsi/T2sF5chHYYicRGc9d5N5EY6MPLNl87pUW4LWUSOurixTkqVcg0d3MjND1J7
	5tsNcw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0sd83-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <patches@lists.linux.dev>; Mon, 30 Nov 2026 15:07:55 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3846d5f54c1so11530079eec.1
        for <patches@lists.linux.dev>; Mon, 30 Nov 2026 07:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796051275; x=1796656075; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=neTo0zoHvEC8pZ/+v1uubj54x+PoGwoiUndupkpz+T4=;
        b=OUNNU0RMFdTpMOsxgZ70jOZyhMbXv7v3hxZiCzq58mXkKPqONVbrolok7rx5m9ULWB
         mTKb8ooeUxBoHQYxP+9NirwLQVrcDlsqFu2ToZNRrCHndFbaG/2oNALYzYVYUI4Rp2Xx
         ENMHZ9YUa6ueVBkEm2M/fdLG9PbmC8tJZStG6ByI7oYgxl/mwTNIOZwVTlsScQmn6Ia4
         Iyn4pRdu5V5oMT2R7Jsc/IPGAtMxGD/cKHKIo49RC7NMDvhO3X4QQYhTzCTkG7cRJiHs
         cIeLZS43G5nnKXsyzSCuuqxxhL0DhaHn1PxPEIbcHSCCOMK5qBtjHToG+utjtxoG+yS1
         s6RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051275; x=1796656075;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=neTo0zoHvEC8pZ/+v1uubj54x+PoGwoiUndupkpz+T4=;
        b=b/KvKihkG0QVZnI+N9mjbyH2WjXo0cBzth6y/wr5G+nAx1Fs3xVB4H+FfcwsSxgeV6
         rtboQ0fpa3Fqf9+uXSj5gvZGXFr4yhrWcgca8lOf7/MVsT6+E7Stu1i21QZZQPYED1lO
         3RyKp/edCSXDYGO79MwfFsAjLKywHI9cDqRGbymGlRR5PagL09w7vKDu3d1Q980JeT62
         OrNwHPgD6wh+Zb4/Xvyufz/AhGHioFEZkGCNSzqFG9G8Pe3KVqbNTpK5Kz5N54k0kiKN
         uGRe8CmYdAS9xrU60xFNUwvNRM6aoO201+V0slmeTgorqyJegttq/PUQqRLN1yCCfw6A
         SREw==
X-Gm-Message-State: APuU4Z/mzdTDbQjHWQdsg5IHydXmCe7l/S55O1u30G57nhefYBLS4Etk
	TqSeB8MR05B+SIvg8AyI41UhX4k8qPdauqIlxpui6uO/gndIBNJljwyM5m0o61nKA68RZ95cm4M
	iUBy8GoKlX9GAnjXGJ3XcF1MgLCxoMKlfxstbtCkWa1Kvg3TkA2Fr4OjdEX//
X-Gm-Gg: AZFdTZfZYOejcxj2JnbGmJgZFlGy3D3X9IZJvV941vWFOTd5nBUNp+FJIRuaA9rwYyF
	2NGZIa28N5H0plM1ZMIOddBYmTJpzbR1JKgfEaCd1rjDcFQ8PzgP/ZRC2fohx3q9sGirAtVjGx1
	1JEgUXiGFA/hBOTsDBoFTX4gN+K/YCR4Y9uyun8rUxGs3MeJdXAP7kPnshVdKqi2gCswAfAPm3R
	WqINaWiuYUfazLpRU2tYIjfRWFVYODoSx275O+TwifC+z5ZR0h+lfeKf/4Zvn5eUt7yLFNAcTrL
	q2fshRLy7M+LjDJN9rpgG0yeelaU61z8p90IHkh8Cp1V1GNRPYB3JTptihyu0RqdSfnUx0z/5sR
	liatBL+O6d68nGVvWGQvE3dw+pWDZ2p8JuFvGioJ94XbScTe21i/yFeDOR0I2yUFpUbudUl6o8p
	a8EsjhqQK3uTus7nIDEjJLYtg9kf2g/aR5vQ==
X-Received: by 2002:a05:7301:4309:b0:385:fa10:ee3d with SMTP id 5a478bee46e88-385fa10eefemr31300350eec.19.1796051274546;
        Mon, 30 Nov 2026 07:07:54 -0800 (PST)
X-Received: by 2002:a05:7301:4309:b0:385:fa10:ee3d with SMTP id 5a478bee46e88-385fa10eefemr31300320eec.19.1796051273879;
        Mon, 30 Nov 2026 07:07:53 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm67697733eec.18.2026.11.30.07.07.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:07:53 -0800 (PST)
Message-ID: <289448bb-4a63-46b1-8746-3908a4b31bcd@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 07:07:51 -0800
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
Subject: Re: [PATCH 6.18 082/990] wifi: ath10k: Stop unanswered temperature
 reads
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, Filippo Falezza <effeffe99@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sasha Levin <sashal@kernel.org>
References: <20261125143822.072087159@linuxfoundation.org>
 <20261125143824.011476534@linuxfoundation.org>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261125143824.011476534@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 6UTqbL21gFfIHali7oEursPshMEZNCce
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfX35Hezs1AE7hP
 doKnZBk7yA+7Nbu8cvthwLzd9IcdpBgU5WixblCpa3OOnHrOg5jjFfyhN/gzj8kvGDkWaNE0+pr
 4Ermj1jVfiJfZyb+GE1/j19NRehhYjk=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d914b cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=AFs2okUD_9vnxiqJAYcA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MCBTYWx0ZWRfX0PVKckYDY+nk
 +3TGBb57FJAlHyizkIa7ZtUWY8FCqW5ICApyfetLjLGryQmGsnGQ+zVk3N6o1toY6iPIkASNE7+
 t9AjTdBIkFjBYBJ9+jV6dAzsUsx9m9R7DGR6vRnUQPAMzTl/lVwQ5BV4dYmtJ66ygLEDlZLjH/S
 lXHHq7ECIuu4ijiq7lMpHyWArLj+kOXp3MY6Nx5Ncy6CeMaCvdKiv6BYZBLeEgC6TrQfDsY478/
 7U4sHhqEfS03ARPcyFgWCIDsY+1Lus62TgjyND/yo7stgofS0Ys4UicciXDOA0H5jxdzpwxu1Lq
 eQnpuVcm7aLTtGbqyQFcxcx+hdsOtBfRMTdb+GusdAWBQNWhl+YRbIr/yltc/LBYk47fxP4i5mn
 uN605MJbdftnY4zoyujO01roLORJNmcJLIPaT3P5vLJTi0lL/V+xfLioHekYkpk7JpQhUGS+cDP
 UaIK/K8n5HZVDU0wWFg==
X-Proofpoint-ORIG-GUID: 6UTqbL21gFfIHali7oEursPshMEZNCce
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1011 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300060

On 11/25/2026 6:24 AM, Greg Kroah-Hartman wrote:
> 6.18-stable review patch.  If anyone has any objections, please let me know.

this was reverted in Linus' tree, please do not backport

