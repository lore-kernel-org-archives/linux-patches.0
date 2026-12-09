Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782263;
	b=GmnK+mnNmxKGqd9QdFpUt57JiHC5FvfEu+LF2xPid/sBvCPhwzg9SVAE5/e0lL8PRD/m
	 WiDeALkFkVSoFTNsZ0XO5Y9YBIPzEpc2L4cT+cyfav8Smd6jU7+RZlJS2lJlqb5mzSk6u
	 mef3z5oNZnLRAFJekdtezh1nIzHSMUGfqXi3XCpnOqwB0uBkR3wk3IOILfqYd85YeCmkI
	 vQGyUVGJuKJPzZq0uQggwmsvVbvtOCzachtCnIe5t3NEXV8sbsTMe2xAIOdI5UG2YVgn+
	 +uL6S9gXtaw2xiTZhLe84etQsNtMF3zCz0OIj8sVf1q6uQRBKjhRhaA3k4Q8HJJxgCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782263;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QW6ZqyHpO/c2fOveHCvyWCWKeSLrpmD8n/r4QSwnKeg=;
	b=i5GaDepAYpoBt2J/iDkYC/q65EPj+UAW/mGAKkqCzfFWFh8MsLMOb+JUZvKDAkzHJK9l
	 BOGrlIApFrjWDFN0kdTooAjfDU9FAozBnAdxiWPitTcMXTWCxu/xDyKxQIUTPmlr7YCjI
	 ggTl32vyscCGuj3/0ibsPHJLQL3whaJVslYFp8FPfW42OHgTqSMxkTUxOCKaCTK2YyYW4
	 MPDWMPaBzdNDZno8ZMtpYgznz1CQidgAxjl0xTuXBZ8cKGuXwm6AyJ9S8rjneQo5ipkVl
	 5FjpXScTu15WhKmR6qOu7iUTkGIAnnyiCRqmL4THTmSOodt6TTgFVF+T91MOk3c116g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nyz3Z6zE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Psi2LvIT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82BD6606A32D
	for <patches@lists.linux.dev>; Wed,  9 Dec 2026 02:11:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82BD6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nyz3Z6zE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Psi2LvIT
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KkB0D3466771
	for <patches@lists.linux.dev>; Wed, 9 Dec 2026 02:11:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QW6ZqyHpO/c2fOveHCvyWCWKeSLrpmD8n/r4QSwnKeg=; b=Nyz3Z6zEsWw/4tqU
	wXsYd+dSTxNgoCar9VCGKcIIYz/UHnxKdBAg9xeqvAA3GZCzW7gl3Vycs6oOiP8q
	S3eneS+c9jXARYHDcbPgTO0uJlPgMlO80T6sdgYp0F02rBZvJa2oAztQgnIcoLb8
	kdfghNWJx/B6cCmi1qcDMDicxPQt45GIyidRxwn9lUn4jXrnLsNbw/Y8jhqWVvpd
	SFqGvM6+jo12rCqeGkYhBbl5E+qOSoFpdkcjFltHkM8dUk3udcYryskjCeOuv3LZ
	Rw9oJ3+V/iuaGt1wjMaCfxzjWRQUbupBxYAQ0e5I5w03QBcP8RtjYtbahN0g92st
	xT8HVQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh915u0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <patches@lists.linux.dev>; Wed, 09 Dec 2026 02:11:01 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f02547a462so899115ad.0
        for <patches@lists.linux.dev>; Tue, 08 Dec 2026 18:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796782260; x=1797387060; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QW6ZqyHpO/c2fOveHCvyWCWKeSLrpmD8n/r4QSwnKeg=;
        b=Psi2LvITOaCgKgXj6RcWwnwnIPqMExdJq87XfxoyJYpKuKPnFO4zJ0gNwrH1BhsKSd
         oHW/PBSgB1Dm3C3ZT5MnKWEGHXTh9SZWgKNJ284mJGXSJ8G3EMrDIcA2u9EMxi1JocoW
         9pPd1yx/D+zXGQd2elXYLSHz5Qa1T5Urj7jrYAIkds2OLS/YchQ5rPpwQ3S3nHOe6q/c
         3wSvEQm8N+X3GL5SUfmYEPXvsIYIpoq9IFx6JJjQO6kxhe6/dulQ9bxTzwjmjLhuJtjA
         12w/wSvfE4HQPDvsy9r9gmucbVeYJExKKGZSlVdFFUcQgvKFJiezqyZyw0IEhNwccKBp
         zDbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782260; x=1797387060;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QW6ZqyHpO/c2fOveHCvyWCWKeSLrpmD8n/r4QSwnKeg=;
        b=a1doNBtK3caZ97cXdEzFy81Ykl6QW21uuL8V6iBMnrE131K/yJ19D1Iq3nqrzf3Ziv
         9pFuvTlMK6ciYoTtPz7hl9W7oN/tnMEADC/TdgNSUCGQD8d6SNPJ3/WP4J2haHtRNgLn
         3baZWu7qv6JGMuxGmYX0zPjUTpEqCMjo5C338IsNZcnx2JRSxxakeZ4lwD4BguyHYd+g
         M24JY+T1T01xQSxG7u5ZvBfNyopuVe1rZybfLiu9Y/hfiXQ7WiF/uE8WOJdSHmT6nKkH
         wT2X1ybn5Llvgh2q1NutbupqwVsxjwyar/khAdpTCPNkgIT9ydtJeHv2aaeOb7IwMvQ8
         UqlA==
X-Forwarded-Encrypted: i=1; AL+hErE9HuCmGbVI6pUybmzCdl6HH0brialtPrF3J/Xk7Q3EVNJfttiOy3JXP+FB3xzvWWqnp3S7uVhN@lists.linux.dev
X-Gm-Message-State: AB4q+uF8tDVavZ8bUcTOND0qjhOkeSxqY5pfnBHfWSofWt5hlf6kAgxf
	k0lt7BzU2YPe01swuMLXOToq1SpfgXe3Eeq1VW0TZ8xEIoB4XgyLyeovir+lbg4A5QHkBt7/8g5
	yA0TIkLlGpmxTrlXVJSn6Gwlw2axPngb82SmMvtyhG3wNUYPNjPkW7b/iqqBX
X-Gm-Gg: AZFdTZfrFhagaYreJ0PitZLZGSa24mfFiiBFS6Ucb/4u3WFLnoejvVulknrnCLC8JGX
	89jo4MIA5GytG5QL7vfy+TMS00v2zebwY0YjW7DF9zBx4BQkfeQ1ZB/r8APgAlq7MVzgs3B3jwg
	/G8gRcRic/47SBj261Wup/0mTkijkH6H6lb2kesS3ZCBfJALLII/RE5Udkdtv0k9INXP4UJ/kRq
	EZNpJOGPc1qFAvZWqyot2jAsC1thgwhjAADnn1bilmROTePRj0CFBNqZv/xwIFN1Mn3IEORnGKS
	/4T1l84eL2NXQPSx4hFZtMHFLHxpI6BEy2oWapsOibm9qduBQGxyvg68r8s/YaPEQVE+4ZjWfEZ
	LgOUci2l47KDFRCM8kXbITHi/oQkjVBNP7/AFP6c6cm0EIkrkjfaGjEAbxgpcgqkGdBDArsY//e
	W/HZ0TO0aYAXXwmtyKbk+ZR8AQ/iFAlYdF1q13gQ==
X-Received: by 2002:a17:902:da8c:b0:2e9:9263:a58 with SMTP id d9443c01a7336-2f42c33bf4cmr21875715ad.1.1796782260205;
        Tue, 08 Dec 2026 18:11:00 -0800 (PST)
X-Received: by 2002:a17:902:da8c:b0:2e9:9263:a58 with SMTP id d9443c01a7336-2f42c33bf4cmr21875365ad.1.1796782259697;
        Tue, 08 Dec 2026 18:10:59 -0800 (PST)
Received: from [10.249.16.126] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5cecsm5002495ad.37.2026.12.08.18.10.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 18:10:59 -0800 (PST)
Message-ID: <b7a2e639-de3a-4023-8a1d-30f3799a7424@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:10:55 +0800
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
To: Marton Toth <marton@martontoth.dev>
Cc: Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>,
        Greg KH <gregkh@linuxfoundation.org>, luiz.von.dentz@intel.com,
        sashal@kernel.org, stable@vger.kernel.org, patches@lists.linux.dev,
        linux-bluetooth@vger.kernel.org, regressions@lists.linux.dev
References: <20261125143828.554045091@linuxfoundation.org>
 <axFfOf7RbS51mN8S@x1.ze-it.at>
 <dce6ba32-bd35-46f7-af6a-84936fa2b7b7@oss.qualcomm.com>
 <1796755965.e9e408db17dc@martontoth.dev>
Content-Language: en-US
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
In-Reply-To: <1796755965.e9e408db17dc@martontoth.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b18b8b5 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=_k7rTUOjGS7FmVsflXsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfXwe3Kx32mbgmX
 vyuJjQC8hqUzbCesBr9PvqJGb7xiRsJ4dwdHQQX/WpKPZedS5wvsJgliyd2UiTnjsCmoZEBAg7C
 pwHjiIei7LQBsoGxirRvxS8tJ3R8VzjKTAPX5IDKS6YkxOZXEHsf+2fknS4TOKEZ1mH4IQo+thk
 9DD2qKdGNUUR9oTpXovJsC0GHy4XKTsXuSSjkhdamtqnX9XBm7uV6oThCPAjnLGsoRabKH943/u
 cNqdTzqDSLLQ6q0hey4+hIzBg4oEjU31M+Ds2wA/z+pZyr8Mqqd83XrUNNqwOUbLHLMd9EO87Tv
 FYJl+5Gla/TRUfqa09qccBoj10OPj80cz5optoHrZNuN9brl267wuBuSlb4ZMG1u4ZmBu4w7740
 VER+f2RRG19EUpQclm2+7nijvqGqCcfRlvFeU0vFEasYouQ6nWThdEj0iIOhy40Hoy2oa/HDONU
 TA5Deo7RsQTmjAlU6SQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfX5qT8z1SalkJ7
 VDmr7oQVunZX75dc1W5rMBjuSUGO//44l/vllFuXjgS/hA0YHMroqjiXWR1oGv/fREhrGLL8IJN
 eYZ0RmGHK69ASq+pPnPBLKIchiQ+JZ0=
X-Proofpoint-ORIG-GUID: pjLo77iMi7zDhCVZ_eLrtbf4txQj7jJy
X-Proofpoint-GUID: pjLo77iMi7zDhCVZ_eLrtbf4txQj7jJy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090006

On 12/9/2026 2:52 AM, Marton Toth wrote:
> < HCI Command: Enhanced Setup Syn.. (0x01|0x003d) plen 59  #382 [hci0] 1.728987
>         Handle: 256
>         Transmit bandwidth: 8000
>         Receive bandwidth: 8000
>         Transmit Coding Format:
>           Codec: Transparent (0x03)
>         Receive Coding Format:
>           Codec: Transparent (0x03)
>         Transmit Codec Frame Size: 60
>         Receive Codec Frame Size: 60
>         Input Coding Format:
>           Codec: Transparent (0x03)
>         Output Coding Format:
>           Codec: Transparent (0x03)
>         Input Coded Data Size: 16
>         Output Coded Data Size: 16
>         Input PCM Data Format: 2's complement
>         Output PCM Data Format: 2's complement
>         Input PCM Sample Payload MSB Position: 0
>         Output PCM Sample Payload MSB Position: 0
>         Input Data Path: HCI
>         Output Data Path: HCI
>         Input Transport Unit Size: 0
>         Output Transport Unit Size: 0
>         Max latency: 13
>         Packet type: 0x0380
>           3-EV3 may not be used
>           2-EV5 may not be used
>           3-EV5 may not be used
>         Retransmission effort: Optimize for link quality (0x02)
>> HCI Event: Command Status (0x0f) plen 4                  #383 [hci0] 1.729700
>       Enhanced Setup Synchronous Connection (0x01|0x003d) ncmd 1 #382 (0.713 msec)
>         Status: Invalid HCI Command Parameters (0x12)
> 

This looks like a controller firmware bug

> The retry (#386) is rejected the same way. Transport_Unit_Size is the
> only field 3efdadae3a25 changes, so this older Intel firmware refuses 0
> there regardless of what the spec says. A spec-compliant default still
> needs a fallback for these controllers, e.g. a quirk or retrying with
> the previous values on 0x12. Otherwise this should be reverted, since
> it breaks HFP on existing hardware in stable and LTS kernels.
> 

I don’t think we should revert the change since it follows the spec. Bluetooth v4.1
introduced this command and states: “For HCI host transport the Host shall set them to 0.”

We already have HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN, which falls back to
HCI_Setup_Synchronous_Connection. may try it.

> I can send the full btmon capture and test patches on this hardware.

Please Also add links to these discussions for context.

