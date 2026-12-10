Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914786;
	b=Il30EE070NyzSFjciOfg85O+0Lm4ypuJ2Olicg7GrZKrZiJfoGTZN9Qkm/JcCiNvxnJT
	 vHIWZtHD542zLRQFmkGrT0KO3EUAHZEPvMU249AEpCuA+glmMdMfHL4sF97NFZzsHaGEI
	 pWLaYZAF3sskwT2vRw2slRArFtnMFbByMSvaLgeOJldi0BO+OPein2W1pEOgkxFla/RDk
	 ZHEPVApF81D1DbMi3zoXqYY1o1dRphWCQ9+lseEfIoFnp3SrzfBwk4BDC4e3VQdA/aVXM
	 mAsBsABDufJzGlP8KXHBD1ED0xCrAE3Dj+otBVehhd+6Y99RUvh3DesKsnovEeJqZyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914786;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k5i4aBTKv3SN9imYB1OlYeYKzDxkagEW8NcQWnqPwh8=;
	b=qrLUJDBTLPviqj4apGRdb7cPxLPz0aEOS1zPGCtlti3quBHxKKLu0nfV6bKrsbAdIgnk
	 U4JYLPSF/JgBZgkuTVfbjimZBZ5uEQHx5VhFiMPtddcWUNPDOJdCGuIJ8/3GJUShh73Cc
	 u/oWuuLnQFT5y5SaqZjO9BMzwC83qoKwBgcnQofOk7knLy3jRX4c8iiK7gV/ECu9ZkWoo
	 QYVAapR0T8s4rnVVKbWygwzrIIrWjJ3wfak/ZNkqRrrimn28WL+wW+Tq0ZlZugad8CVRN
	 h7uNE3ds0PJAC7EJGbl8wowxyM8vDHerqiZ2qHyovZqAh1QSNzfzPzTcUIrShmE9yaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRgUfdmw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hy+KEnqQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D792D606A6AA
	for <patches@lists.linux.dev>; Thu, 10 Dec 2026 14:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D792D606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRgUfdmw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hy+KEnqQ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADrxtp1715497
	for <patches@lists.linux.dev>; Thu, 10 Dec 2026 14:59:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k5i4aBTKv3SN9imYB1OlYeYKzDxkagEW8NcQWnqPwh8=; b=nRgUfdmwBXPFQTpf
	zTmATNCveA1WiE6cvwvtAoM9mqrrovsUyE+KvVdKSXZA1LgC+c3FwUY0d+HqMxf6
	DVcpq4lfSIMfgXQDHiCFhWdwoi8TMFxxgNXHhuk4DAsTAkRvAzWY20dpeY+mEyk9
	uoAwFDDRh9/gNlqUqAMrVOKaz3R6Faf4ebak89gd+8BCXDk2ho+ffu4FDxdF5cWY
	u/RFSNlDoWIF6DWksFg9wfgUkrc/EKRgQGKhGX0wVjnuXLFnhSZ7xfHCq7dG4tf7
	Zq98rfJ6N2s0qaTJuyaG+qtSgbPl1JjMMbBjZLsKe6SUuD02xXIcjGlFK+MiRMPF
	lYO4Pw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcd8a1v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <patches@lists.linux.dev>; Thu, 10 Dec 2026 14:59:44 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so1344223eec.0
        for <patches@lists.linux.dev>; Thu, 10 Dec 2026 06:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796914784; x=1797519584; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k5i4aBTKv3SN9imYB1OlYeYKzDxkagEW8NcQWnqPwh8=;
        b=hy+KEnqQ8FX6ygRkozqF3R4QmS+0pc+aCzvC49ZpwUvH3wzSr3i0kS/Irgdwnb0mil
         wmZ/pr+ei49wpM2gIHmCBFeOnd//BqIGLwFTfWRjtW2HfM3tkTBAnUXUIi7lXZwH8T5Q
         6Zk6YMhxyVo/WLNSng62U3zRAkcgO+s4bDdSiug/SeI1iis/5pdRuWlDGZm8TIM4gi8t
         Xr9bCBNTrwAmlOLqgacrxPMXsAMWki0J7gW92aaQhlSGZXZ2PcAkX7cvW/FRE6CPusjq
         9ujna5O/XYonz2IULArDz6mie1XWZvoKUHSIg1RaEooD6byH5io8dRHCm8O6YkKBAGAp
         Nhhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914784; x=1797519584;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k5i4aBTKv3SN9imYB1OlYeYKzDxkagEW8NcQWnqPwh8=;
        b=HyQW/ccwS5y/yDeM5SN+pgHr+kNqr7XSZNZPWMoHq415lTDXkkiPTfSwErTLyJ/YDP
         992qH/sygzjmqGYgWh1KQRMg8U02IQo8P3uuVy3AptGbcsYf5P11e6N/YQ+5dsQuUvkO
         KxDRt9Ua+xEY6d0rRgeous5lT6y+vyuDRhro2fZfhlToorWEaYRnZKJ/U/JuhygIEUgD
         o6UupWjBsGz5jVuWUNGo/+o66lc3MJBb6SFjoS08Z0s0qzi6g13v3VzaNmC1z5oUfQ+n
         FDFcnp0VilfcE6dpQxzC1JqSpRfxdgup55JFlmZ4nFBLZJkxXvKjZT1z6O7MdUbnFgZI
         Or3g==
X-Gm-Message-State: AB4q+uG4f3hXu4UdLoBqN/BgyX4OMjGeGqV+8jm1otJf+ZgsPAc1r/tA
	ADMFTBLbD3RrOY3S52Glhdu4Y3MOQXuG4Q3WU32hjdr0zkdRwH8cR4MQ+qh0ELPbsNfGnA6Tpqq
	2VIYMdvwmEM9pHcYPt3n8gdgfiiiFPjXuLkST4QkAvo/msxJOl2nHm57AiLXK
X-Gm-Gg: AZFdTZdEcUZV7KLlIqs6W2LOBA2rnNgIvkLn/m4J2dSNAJ3uOwOPH4EfTEC3/IfmaE6
	S8UxXfOqFfM4A9GvVg36gbLj6yOg9JFUTr9pNtGTncSpAtveAzP6fjZdi6phxJ6l0kHgvMMj1Dv
	f5wDgqvXhDbd4LMgD2dArKC9yYjXtFX4094TQNxtNhPbzMXwV4CPEo9rKniM6IdibwbF3CaXfTX
	0O1geu79dtK2hOpetOL4G/Zi1fuLzJ16xqydvH3kdcK9CQivzeuyayRxV4fm/QIKckHfPwamHyf
	wjgxb4OGAdTNc8TtjyLTYpTbuOpfoG3zGifI1noGfmDqowzwdrEgaK9UEYh/si6+d2rLUYz+fKO
	38WlErgSegjb3p6w4k9cYxx9XuOf3WLXBhzRfT+Cw/iccAf8iM3Pqn17vxRvaXUqbhkmJtQkTHS
	qgN5qIc5wCektuY16Or5qFRuSfnCwL
X-Received: by 2002:a05:693c:87cf:10b0:386:6c8e:b4f7 with SMTP id 5a478bee46e88-389ccb28aa9mr2865345eec.12.1796914783724;
        Thu, 10 Dec 2026 06:59:43 -0800 (PST)
X-Received: by 2002:a05:693c:87cf:10b0:386:6c8e:b4f7 with SMTP id 5a478bee46e88-389ccb28aa9mr2865313eec.12.1796914783065;
        Thu, 10 Dec 2026 06:59:43 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98d97sm21220775eec.18.2026.12.10.06.59.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:59:42 -0800 (PST)
Message-ID: <5d02177a-7636-44e3-981c-262fc03fd8d5@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 06:59:41 -0800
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
Subject: Re: [PATCH 6.18 319/588] wifi: ath10k: Stop unanswered temperature
 reads
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, Filippo Falezza <effeffe99@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sasha Levin <sashal@kernel.org>
References: <20261210134031.977578958@linuxfoundation.org>
 <20261210134040.210902359@linuxfoundation.org>
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <20261210134040.210902359@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: LJ54LWAVkQtTaJ9pKb7Ocj23rWi1IAqW
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1abe60 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=GNVoQQIUiimSRrlMce4A:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX6klvso6qXWag
 pCo+WO2l9pNbdhE5ZxxMDXfCi7+SySY/qy8+AExB3acE4sZuijJ/7BQ2CCTZG6QUsTmY12LNGaa
 u2xs602edQPx9OqWQ1QkoChbSdMdD3g=
X-Proofpoint-ORIG-GUID: LJ54LWAVkQtTaJ9pKb7Ocj23rWi1IAqW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX3jAeIlNRBfvy
 jockD3D4Pyeh1umNsxDs5cgvGkSuEByceZbacKjHevrbYzgvo4g7G06O1Sgsj0bnXWGBtdGZCMM
 GLgdpL+oDz1kKz5VXotzuBLUYrzYzjKAIAYho0MUq3LwoENPwthvnHzP58mD/a0wLtNpSwPN3fu
 v1iHjaWmcJmFLQpeA3qn+YIVDOVvM9OIb2DU4oMZorg8EyfxAKRbfprpCCrJJsWyRls7/vtZJgm
 2wiOxmz99UjtI0T85alffHP1ziMMwq4Jf/RgCyp6fYxnm6aKXtZ2pln3FY0Ynx9t3PUl+X17tsl
 cv4x9ajEuz8cTOpXVzcCHlzMbhJtZD3R0wkePhm/WpT3KaT8DVMvzPv7MHSz33JplacOO72HHqC
 wHPC8YAzLCro5UnYxU3GslSLGt7vaWlIXDfie9jr3S6zAJk8cpduoAHPPmsAMJeENQfL2mR18Ow
 zMFv3HWrJzZg4YgaAcg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100059

On 12/10/2026 5:36 AM, Greg Kroah-Hartman wrote:
> 6.18-stable review patch.  If anyone has any objections, please let me know.

This was reverted by commit b1ed5a45b994a6473ca1cf34f35a1bf87f1d8e2a upstream.

