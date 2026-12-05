Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472638;
	b=OjHCM1k+5jQJ34OY5xC0C1U4Wi9e6FkrTuYNU6pqFe86dfCyzznHuKBOKkTvD4u6QuXJ
	 KOnAc308KioxoKsn2ht34XgcS9Yk8y981Gg/cOG8CO4SNxEhg3IrfKpHmQ3JxWdNg9f3/
	 4SPU1BZBfgcfaLILFRw1AE6TVyESrYIx5luCdx770ad2gKDwHeit80wWi+OXaXSV14TrL
	 bSEK1i0FZ3C/srYKdqmQOo7OG32IY+UG09Do6Gj1E8JHagRyONRmwM0eZLB9pNZ47zqBQ
	 /10gM2UvvLO31keyp4yZ352b0VjCi+tM0CChfE9KSv/oGtgKu2bWT1cj/QmqpO8OsCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472638;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RjuU1R50X4dq8cH1vwNg+E/TUmVQqdfssJn2JU102iw=;
	b=zPL+HyBR7OgdcS4LkI1qvrHgHS7/eaVJStvznJDtr7IJF1u+Y5ncxPBrMwaa6ZGZgtPz
	 qH7tAMwjjkylXftxtEOJgohBWzX4NPZvEuVaUO+1K8h9op0sfqDOQ2GUdFiRoDHU9Gmza
	 V8XM/U3OQbC50Z3hLU+ZQH/41/3FLt4RPy4BQt0xomSosJLRkUFBcb42jeYRa9CyiVOHR
	 AndNWacnH53Iq6PlThUMKnQeC+UVnxba+5iXxtLxTDft8/wAUNQGELdqnyWBe/IvrHTg8
	 fID+D48eNyC6BUsJUONLl91jcYqS68/B0YwlRvp4wrUDIoWqEfbRe/pWy0vMuioJA6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ErgMSerj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KZn3ml9W;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACD8606A322
	for <patches@lists.linux.dev>; Sat,  5 Dec 2026 12:10:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ACD8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ErgMSerj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KZn3ml9W
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B59696o796447
	for <patches@lists.linux.dev>; Sat, 5 Dec 2026 12:10:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RjuU1R50X4dq8cH1vwNg+E/TUmVQqdfssJn2JU102iw=; b=ErgMSerjQrbeB7MR
	MlcVnSZCAowFD9gU7BNv4CTj6NiKWQFKsm/J6XBdu45F0LiCV5m9NO6o1dlgxZQN
	Lbbvopa93WKpcafjuj2wEHe83q5xiobp7valqTKQRfEMM+sHsuPVmx4OWBSDzNhI
	oQ/lLXpC2IvTk0Qcx5nQw+pCrS/pDynDkWtSCf7c6hP8d9jQvKVVpdjg1ILhmxXH
	mtEgksxxjrwTg9yVYFVBXcpkJcmuv5cgXDNAXlVQ0pF2I39wHR2nim824X71gNpo
	0jwugA1DB3kdSZooO74v5YgB48oth5l6IM02lC1NrJ2pGXYi8G/h3Kw0SG4pWdS1
	n6g3MA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs0v97-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <patches@lists.linux.dev>; Sat, 05 Dec 2026 12:10:37 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b46af583b5so374560a91.3
        for <patches@lists.linux.dev>; Sat, 05 Dec 2026 04:10:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796472637; x=1797077437; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RjuU1R50X4dq8cH1vwNg+E/TUmVQqdfssJn2JU102iw=;
        b=KZn3ml9WC/b8mxMRP4vSzSGoYHHAwZyQjNALA6ll3S91Rtwa5UIVPSZpelq1WjxE7g
         IqAedOS8OsE6+lU7jmgcSqDza9I0T3E6aDPw5949LVqskrI+gzcrdwp0MuTQcxiV06ty
         qZbt8c3W7PDbtJSkD7R0XKInn+xcLApEyGrUc+pnBYyLGx2MNV2Rjas9mJfefk/fom1Q
         Rr0+snzjgUt9v0D2+w13DjHsVS4Tx2Iz6pAXW9QwDeR5remqkngycVR1ph5zXl3acrjV
         T+pCzcBfvrjME4IscWl8KZH4ZK1Y2VkfWRKvG9tdRAgAwW6BwlPr+LuLaoopUcS0+GK7
         L+MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472637; x=1797077437;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RjuU1R50X4dq8cH1vwNg+E/TUmVQqdfssJn2JU102iw=;
        b=CRlrpTe8zxOOBvqXjBVSQKhJTNc8atc3gcL0auec99CSbKaaUDkCW8cu+MKUtW5jTP
         +WLbrLfjl9iLPsqdcOgF7fWBX8PST/2SBXLpRY6yrY18S84vR3XhNheMpecz/IQzCJ2r
         qcGkjOAIhNEY1288hsiBi1F1XEApU1xZD4oJgG1tbrtmKOylExZUleo82fsST8WU8IKu
         xjmo0RfOnkUG/EQ6OKfIbQflBuUaR33ksjeb1UPGSa3bPDPkxvE/NxolHKXomGkexbUI
         ZPe1pJqZRH+r0CTCuYfPkILdx4biVdpVSbczHeMryGFHbEEc/nLApLlU2miS8RU+gMSd
         IPPQ==
X-Forwarded-Encrypted: i=1; AL+hErEbxEYlCLk5GqFcmIW7lV3e+UcGcc8RjCXtORal+OHhSVqf3PsdpJ1U3PMzgH2YfL2gNF8J0teE@lists.linux.dev
X-Gm-Message-State: AB4q+uEwlTo+zSJ3G3oNsYBY5/BIioFe8QlAlTHhzLVtKjwKxSjFH23a
	npHOqrbo04+iKm6FsajnCFY8Z0h708pbxw0wd5G30mPc9EKEoiwN7O/e45niviadbbz5jwskAsD
	5/uMo/gXxnNmmP44EObFjC0XylMeVFqUTITAoucyTeXnXD8+wbZUDWstSnK2s
X-Gm-Gg: AZFdTZeuGcu177vQCpBrYDockWsr9FeMeXnX4kFytzcMw7hDwbev5UP1VSt6gIqIHip
	ojhmpvDe5UgDpoOtIzKOFZtO1pvPQIl3+4srZCi4cNfiTVxcN6RmYaYqfukcLiQdfRjHeWJQTXi
	d6EStMwVa2KXM5unfaNTPdgOzfoc9H280cVZq1MmH9siNcznMPnEUArqK+vGJVuBwSNBowoDFgZ
	+da7uD8hvQ7HVfgCThCILfTDS6WOaAUxZASm1mNDZ/VIsFzi7ObKpUj1+2Yjcqt4iFfobjRpJ0O
	uC0NI/fTKb5iTqgfyZksKVZr1IJU8oCG+nhQysmyHBFwvKwcEAAAgnS6FS9c/9/hUWCCauNpXmc
	K48l14JGHDkqfAKcTpHFxiVntbUDy+AuYNZnGNAKmHqM2dXYLJB5tcF1qzNtWdKwyFGxwaEQdPZ
	FPRjJVk5ZQSKho7x6MsBrjjmrel6w7jnwZ1Sr3
X-Received: by 2002:a17:90b:2646:b0:3ac:73c7:9c07 with SMTP id 98e67ed59e1d1-3b60df5059fmr3871786a91.0.1796472636571;
        Sat, 05 Dec 2026 04:10:36 -0800 (PST)
X-Received: by 2002:a17:90b:2646:b0:3ac:73c7:9c07 with SMTP id 98e67ed59e1d1-3b60df5059fmr3871729a91.0.1796472636018;
        Sat, 05 Dec 2026 04:10:36 -0800 (PST)
Received: from [10.249.8.198] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d32fe5sm14563990a91.7.2026.12.05.04.10.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 04:10:35 -0800 (PST)
Message-ID: <dce6ba32-bd35-46f7-af6a-84936fa2b7b7@oss.qualcomm.com>
Date: Sat, 5 Dec 2026 20:10:32 +0800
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
To: Thomas Zeitlhofer <thomas.zeitlhofer+lkml@ze-it.at>,
        gregkh@linuxfoundation.org
Cc: luiz.von.dentz@intel.com, patches@lists.linux.dev, sashal@kernel.org,
        stable@vger.kernel.org
References: <axFfOf7RbS51mN8S@x1.ze-it.at>
Content-Language: en-US
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
In-Reply-To: <axFfOf7RbS51mN8S@x1.ze-it.at>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA0OCBTYWx0ZWRfX/lOhPfZdoOva
 mJOx43KItDqLlctP/ZvHoPwX3/cGsqzaOb/4fKPovqOS43CSXf4RFNlMDgwTSi/psgBQmQaeGDX
 YYw6MW9IevBxEP2g9i1gy1uy5+hteDvf80k3vE2iWNHl4OPqXTtdl9hN5BNt/DAzgcUdpmlkzMR
 dCmoKnfYpg/nc63YECXjEWZkzTCwNtkGKk0n5rh9hQQMBVnCO6KIAWUfcrz4yQtU6XjjRp8UIzw
 WPEJv6hrdcSofdwjBSOsHdgC2rOLAs/0l87MaQe6QJQijTFrq66CylxVwDGKhxhhz9lrUP1fq9+
 67c/gEMsJijIlZZl5s/bxLr0q7eBnZp6FrW3LJCYlfF0biUCref1SBXi6FoeX/8c3CxnkDJwz0g
 FFUNLFue5heuWzz0m1S/ZXLc2xD510V+hOFnx7cH82attrtPgRuty3fVG4LxCySCNIakL3ShRN9
 Ng8NoGW752XG7xv4F6g==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b13ff3d cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=newrSpWusImc6tSTaF4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA0OCBTYWx0ZWRfX0O1a7k0PRnvY
 K9FfgIrVnZKPrado8DjM/0IXcnZT1z5FC7nPPUVnoBe8V12s44rR2R3OtsuOgKj7GDysvi9ldQ1
 K6sBWpnick/bZ3GBePge6YkCG9IbQs0=
X-Proofpoint-ORIG-GUID: QtXCN7X5XuQJPVeEvA20BtNLm1mNbcOH
X-Proofpoint-GUID: QtXCN7X5XuQJPVeEvA20BtNLm1mNbcOH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1011 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612050048

On 12/3/2026 8:58 PM, Thomas Zeitlhofer wrote:
> Hello,
> 
> this patch breaks the HSP/HFP profiles (regardless of MSBC or CVSD) for
> Bluetooth headsets, at least with "8087:0a2b Intel Corp. Bluetooth
> wireless interface".
> 

This change sets [Input|Output]_Transport_Unit_Size to 0, as required by BT Core Spec since at least v4.1.
Only BT firmware uses these values, but we don’t know how.

1. Does the headset software include this change?
2. Do other headsets have the same issue?
3. Are there any additional logs, such as kernel/btmon/journal logs?

> A2DP works, but selecting HSP/HFP blocks audio completely, i.e. no audio
> input/output from/to the headset. There is no related dmesg output, but
> pipewire and wireplumber log:
> 
> wireplumber: pw.node: (bluez_input_internal.XX_XX_XX_XX_XX_XX.0-67) suspended -> error (Received error event)
> wireplumber: pw.node: (bluez_output.XX_XX_XX_XX_XX_XX.1-68) running -> error (Received error event)
> wireplumber: spa.bluez5: Failure in Bluetooth audio transport /org/bluez/hci0/dev_XX_XX_XX_XX_XX_XX/fd39
> pipewire: pw.node: (bluez_input_internal.XX_XX_XX_XX_XX_XX.0-67) suspended -> error (Received error event)
> pipewire: pw.node: (bluez_output.XX_XX_XX_XX_XX_XX.1-68) running -> error (Received error event)
> 
> Reverting this patch in v7.3.7 restores the HSP/HFP functionality, i.e.
> input/output from/to the headset works as expected.

