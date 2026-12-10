Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914766;
	b=Cs6YHPDqc7eePy4E4jMFX4oP3Oc5R8ifLfX8Zx5IxSDqAsMo7UO4559qpnvKfScs8Gzx
	 MhEwfZgD6RILyQvNSpitDcMDyDhFKJxeaguWziqleQRAnQLrulDAAax/lD1LibxisYa3V
	 gqn0CnbtMuRQ4IE0jSgWMLll6SzypagfvUVslpe/GER4yNH1JIjONFEaZuIkXsJiKblH0
	 kMpeU41J5QAUGa22rhItIkYuN7AS9s1cP9jU53hn61VzFWiKdCTQfBYdmmObJuqq1X1mJ
	 8HlWBAOrycrSnB4UYQUHZUm3zmPNW164JwJ59TT7B3ySUJQwwchIjYkFKRk8UwAyriQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914766;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x76vzi4eahUVyo8i4I03ew7jHUjid5yB86v5qhE3s2o=;
	b=eTxf41PuXwcsgBlS4e/mZqZSPquaw9SzYyrUxnqQiZ+/agXypIcOr0iiBuTTUw/oSbGV
	 A0UT1VgJH0ulRLLE73cO++mWeqoVmiG8F2koRAYpW0RE5bIhPyKfHl+W0Jn/zZsPWNoRu
	 Arcj3UlPfc+Q/UmTE93nsh1MIqDdBorflTS5X49lHqXZpEczLzb6oZl5Ry7VqvwBrCQJ6
	 WaYsm8MFD/lIXb9yxzS/GLOuo3oRugLU3kBtjNYGIef9+ZUk6aSP+5+HoR/JMU7E330MX
	 ESn1Z4ZqHoSMbUBw+2fkt4jB+i4KeDXasBFe5/QlviehVJ3jIsxr7fmnB29Vzmx+zgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=axzMkyqE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="A/9kgwLH";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD2D4606A338
	for <patches@lists.linux.dev>; Thu, 10 Dec 2026 14:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD2D4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=axzMkyqE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A/9kgwLH
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BABw7dE4012929
	for <patches@lists.linux.dev>; Thu, 10 Dec 2026 14:59:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x76vzi4eahUVyo8i4I03ew7jHUjid5yB86v5qhE3s2o=; b=axzMkyqE51yiioy1
	gEW26rjOcDylNLmgmC1NRbXNxC40b9EiyehhUBH1GeFD42RxIA1Q0IluMNAL7PFH
	ulP4aQOX4A2e494HaUzsBiqkCPIi+8FQN+bzgwJJNgrVm+COYkPdV+6RFFEhaFY9
	g6fKnXJj7wE0EmRK9FYLxZ13W0VVmwAXQBac36aLsPAy3FXSQoRGE7yv7kGdi9Kf
	aKP5xXDSSS62tDqvPRJaIX4X1k/Nl7VanSTmhVpxToLS+wn161cO0Viq089+4Lct
	B79I8ZfuzLMdn9AwR/jv25lio+HYZlz0p/ktrZebx1aK9ZJOrTB9iRxL51Tny9eS
	SL9wZw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje9yc4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <patches@lists.linux.dev>; Thu, 10 Dec 2026 14:59:25 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso3799904eec.1
        for <patches@lists.linux.dev>; Thu, 10 Dec 2026 06:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796914764; x=1797519564; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x76vzi4eahUVyo8i4I03ew7jHUjid5yB86v5qhE3s2o=;
        b=A/9kgwLHV9SuXkXhhSZ7j6srToF3bFmNnys7OYE+89N/aEot/MyQMceNEumMmj4Loo
         tv329g29O54u1hqd6lFH++UgIpV0RdMsXh4sQQaK5WOwPLIu3OcsPTkFBuPOu19Upb57
         jTbG818cnLUwg9o6pgslRA3T55DIc+Dw6zxUdRYO2E9a/FUF4I9H+m0OyJ6+0r488c8M
         4eVrYjl+7xTzAWOcgHGqlWu+DoYV6+jN0UYRRBYb/D7eDAu1sPFnpbzW3FJPYdx70iJh
         xtOlbmbyfIRVAdO1NJmM6lQvZgdDSfr/O8cCcFvGbAKvDwa2fDwJSe8wj/EZLq28FUtU
         B2JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914764; x=1797519564;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x76vzi4eahUVyo8i4I03ew7jHUjid5yB86v5qhE3s2o=;
        b=YEolbn3RpJfDZFBeX6uvcjIIEDtWbCYO0BiZM2OCfJwc30a2GLYjVaiP9BHB7A1gYp
         c7JMcCSLeFzPUKtpGgWKaKV6P7zd55Aqt5mx+yU9MdcRu2uhz64O/4BkL7yuS8R1igP4
         arUSO54hgwAaOd6pnZAgwZ07awHwnCFH3JntxiI1/fI4hBcaGaIASDiMYW+c5fRUwGGC
         B28A207Ba6UUzNhSRZywOhBdWBzslUdxMcSflDbuisVU9Bo/Al45kACVL+B2yCDQaXO6
         SplPMEAq7IE/r6mbSaboi7PERVxcTicozw9HwaNZ5gD6fZXiWw9/EtAZdXCMj8Hc7IzS
         li4g==
X-Gm-Message-State: AB4q+uEzgVnjzJ7/4O++dsC6H5skw5EexrBBPicc4laTOSvfjjFb/OuY
	Ta3x7GBZ6AxGF0us92TrsZx99r8V7TBfmbgVHIpqHnsjF88GOh0fGh4G8yr5JIDGVIunfXt1BET
	BaggYKZ9T1HZkr9/Xa4t8isTNbFqZWpKMn77qI//76bP+cVbZ/R0Pj+L32PVd
X-Gm-Gg: AZFdTZfDcRLPMyzONA0t44ZjkDrv1McFV4vBKQGovvKj39iJzGbsmBiwcKGRhitGIDW
	VxP1Nyv6YlB1uj+ZYDe21oRzD/hyqzOoiEjdbyhPfAqfqcrrSQ/Q22oq7alW1BjBXnKFSxQCtmI
	lfNCO6lLsIQqvsIKSb6fu1VWC5CN+b0j5FPMgM/tjb8seL8y4oBbdlbGbT/IoBJ414TAR1fsGpW
	80xj31Rw1eifLcwkojI9GfEVkd1SLorqEEIvP9lPvbp6gztd6Cfh3b+wM3SeWxT6sS2p5F0+c7c
	1fTEvLAPv2224r9oJpcRUdU5u6ptgZCLF/QRkevE7JcYAm2uDxzfAgmg+M0CI9veNNkHBLgj9fY
	RvKKtqVKJ665mWfZFOIoaZKl5A7yAStSwD6FqgPiYHjTFlW6+qzBIcYpdqXxF8w+5gSWEJgCC9g
	Y8tIekumQ7pfS9qIWUjT836vW69Tj0
X-Received: by 2002:a05:7301:690f:b0:385:8aea:11bf with SMTP id 5a478bee46e88-389bc3c6f43mr6039688eec.41.1796914764182;
        Thu, 10 Dec 2026 06:59:24 -0800 (PST)
X-Received: by 2002:a05:7301:690f:b0:385:8aea:11bf with SMTP id 5a478bee46e88-389bc3c6f43mr6039657eec.41.1796914763491;
        Thu, 10 Dec 2026 06:59:23 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm21821463eec.17.2026.12.10.06.59.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:59:23 -0800 (PST)
Message-ID: <4b4d26d8-aba2-4b52-9689-23f78c8eef3c@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 06:59:21 -0800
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
Subject: Re: [PATCH 6.12 321/592] wifi: ath10k: Stop unanswered temperature
 reads
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, Filippo Falezza <effeffe99@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sasha Levin <sashal@kernel.org>
References: <20261210134032.263532301@linuxfoundation.org>
 <20261210134040.558042610@linuxfoundation.org>
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <20261210134040.558042610@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1abe4d cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=GNVoQQIUiimSRrlMce4A:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: kJ8PyRJePHDi8BwhEsM9MbcdQzRuOHJx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX8/gLNGXl083c
 /fvbJeNBgCMDSfq4tXxKyh+uGOZhwybloZ0s8gKdl2OlkAyQcHXk/RvFbr+Gm5cm5fJNKyazRKr
 TZKQlF4JPlRwYbTJhOoOJKpu8UT+rnyiF/I/HtJsJHx6BdCiSkRTkNfIFJGDdl10D8sKyCP7Q3u
 5R4Oe1emrI3Pz9jC8soNl1xGled3LcoG/QiEGst8DU/3OFZZQNz0d/mtXe17Os4+x73Cw7yuivH
 bhL7IKIlmjuffKuQECLcKpbVmfwb2s1jTBPL9mYWMRHoPmSmoUVrRCrPOsUrhUBr035eSErvvbj
 JsI4dFEOgs75DRIVAWhuSAXjvrhoEcxTiE8MKzJALW3OrTTaEPLyxPkKD9AGCICd7i3aZm5JeXS
 9MDS+QAntEluC4ourQUTyUueGPUmO5YABiPUUQ6jKO4SbL8/F73h0vzY1QHiKOjcL6kGUmhRELf
 /uZ6DRN+TkB77o+n/TQ==
X-Proofpoint-GUID: kJ8PyRJePHDi8BwhEsM9MbcdQzRuOHJx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX4xyOTBhLa6TL
 71H2JYrA9YBEqmKWB5LPAJreq0wHP4E+6XzldT3a8tIpI1q+LHZgnTCqc8j0jKFvWUr2dni55+T
 qfSQwY06pv79Amb16pQ0GzIu4syYLiU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100059

On 12/10/2026 5:36 AM, Greg Kroah-Hartman wrote:
> 6.12-stable review patch.  If anyone has any objections, please let me know.

This was reverted by commit b1ed5a45b994a6473ca1cf34f35a1bf87f1d8e2a upstream.

