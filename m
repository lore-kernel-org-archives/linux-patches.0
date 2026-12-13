Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797169098;
	b=buhbjYXbE0Ppg8PttfQ/mYEHvNMuXH2AwObBRS/UyBu2ycP4CazBVumTFyrrRsk+WTNl
	 Wqzo09jPmll+Ta6PQwO1WNa6wFODzMiWPC4JUJUv8hzbQooDXvG10R73HPd4s39C2nUXQ
	 vMiX4LhW52F45aeObw/YIL+bsnXeAyL8v7qWkcGA5cfAyCEXhLSR9A1yS+OnnGX4a2xgB
	 qcLqEb7LPPfqSCzbD1LfnIR3ImiKZnHfYTAWiGZtVUW3TpJBDV5AYY/ja/2FpEeeQbeLT
	 KSE/YiYONqncoo1qdPD+/XGI1/6uMqYU19S6QRwVWiVPyrr7ckdwPIPw20hol4qVKYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169098;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8INCZkqwuAiEHtqMXm+dwAn9eFlEL1VKNOEAgLBILzA=;
	b=Vh7dLHkhylyNHwgnHi4nUKDvpUy69KrI1BHI7zIIfB2zI7HgYaupCvGhpm6sRKuOprL5
	 FDgcuzYwkjjKptBMLCBVjAjrPLFv7poSNzRbNnESOZviLnJ01cSWjBAedrEFsQ4nDx/vv
	 Yxf5ChGWY+hRwRbapCmrZrynU9QNoq4/tea9EcJoVAgCs+zGBN8tCqtrZs8SNrog+WxsY
	 zhMuhxRzSzBoQGVqhpLIbcLPM77uOT3n3IKCOtbMOTejze9GhLZJPPsG9r+M3ENwTtilS
	 DuBvcooMdB5UnNETkAijKAe3oGyi1KGAVTxhFA5guhIVSpjTySUXO9ei+zekXzSxKRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=L33BGTfI;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dQn5zNa4;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2D6606A329
	for <patches@lists.linux.dev>; Sun, 13 Dec 2026 13:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA2D6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=L33BGTfI;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dQn5zNa4
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id 3CF421D001E8
	for <patches@lists.linux.dev>; Sun, 13 Dec 2026 08:38:16 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Sun, 13 Dec 2026 08:38:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797169095;
	 x=1797255495; bh=8INCZkqwuAiEHtqMXm+dwAn9eFlEL1VKNOEAgLBILzA=; b=
	L33BGTfI0Sbk3AIaLpiiwNUApQp2Fyg2N277Gyce9qdWygL1uOds+I+pu/fo8Ypr
	vCX5obEohtCLgYnBn0wH7r546fcweDFVaoLxKb3cMf+nvemtHue/lTagmpp7D+RD
	a+h1B79qKsQonDE7gWcT4wmwyC7eNmXVptj15gYAbRE9/kETPZ07YUTAZbXvge9H
	p6qNWmN2yhcv75SUqWRPqmJotX8FuC9p1/KSd20wMiXNKsN8cJ5ZPJ/+hlDoXO+z
	FrpdMUd5T5mRW8zxRyl8mjC2coRJNO5eiOi2qHeNobe4HHe/ScLGCvNz4/hP9bUx
	v2phZVLOcUbo+z6eWnTYIw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797169095; x=
	1797255495; bh=8INCZkqwuAiEHtqMXm+dwAn9eFlEL1VKNOEAgLBILzA=; b=d
	Qn5zNa4/OAZMogq1Hu0YIq60RYLRalBfdXzCoSueGf3X1GUrib2U5s403zPZj46d
	uGLrbr+BUOjGxLp1MydlRRrZe8c40LXdRYld9wAsTqnYups0NfZuJCQORo2d5Fik
	AZANRiju6kMNjyjpOhKBf9RGY+tphm3M7hIDd/HLR4BT06N7gQ/gimhKgdonrXBr
	SnMFg5Djx4IslQDU+HiW+Zt7upTNE4A7gprv9vCUzcWa/xEdry3UJ7IMhoJ2MHS4
	Q5xl1ITP86gqhvipuYJHwXS9FIWKyrpwA2Drd17GHBXvR9KX5AogCtEinp0UC1WA
	u89Ah6jUvlPgiE/CBdwiw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797169095; d=pobox.com;
	mf=PGJhcnJ5bkBwb2JveC5jb20+;
	rt=PHBhdGNoZXNAbGlzdHMubGludXguZGV2Pg==;
	s=fm3:rsa-sha256:QA6yoJ4Fs+F0VIpMNX7M6NtYHFd+S2ZKK+SzJCkEX2WhzG+
	+ZVV4LiOCfxpgsMDmrS1GHMGNbvFGD02kyy1qgbWGkjwZaQQ6tX287z1yIfUkBQm
	I8C8MH6037JxRtCaVxI7AJ0RW+lgG8DLgZrtpPiwx6lQhrq4sOEY1DDh79EC/Ity
	4/sOegeNGbeIKHkblYXnINdaUjl811qD1l3ZMQ4P2lj+Uy94kZ73FBGh+3MXCbNP
	te0VNvIFGZjtlglfqoLM14FpAuSXa7O5vx2JgpfLzTyA4/8RJrWm/64msDDBdhvu
	SYONjgjsSA+MzbYtjoIdzJcu+GEwCQhpgy3rxlw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:xBLpLnyq2Okp05SzkX4KpSle4K5YaZTG0hDOFxdgsWo=:f1Nr9yQtHXhCK/n+R2CGzsOjF6zNOBkVm7qabiCML70=;
X-ME-Sender: <xms:x58ea4fHRC1us9JxlTKIRuuG2_oQFO6jl2FAlpqx3W3sTFHVMCrqPg>
    <xme:x58ea2GNA_CSkA8yt26DX3Hmo1GGz0OqQ4q7F9n9lyB-WggE7uu-2pB4RZKF8GL1X
    lQ5QjyehKj2SHqIrlAyaoR3s133Aw5MLs8mOaO9Gs1iC7zdzqyuMEcL>
X-ME-Received: <xmr:x58ea1A_CN8-NcSEoxkeVqcI4Bl6Zq4YThnkvp7S9-RXnm3zwPRIXPGqAyE5pyohEEeJc7igiRyVdvaZNwj7IDqsrJ9GXZ4G>
X-ME-Proxy-Cause: dmFkZTEHMiFGB3OuTdLNvBYa2J8ZtzVYOHU41JTJM/vEMuS4kfKxUhFbCcSLaAYQhUNKK+
    DOUNzMzWkjVC/RrSm6iBAMWH/vUyCYJj+lHHaMUiuhcJfogILnKVUsOieFmrZkl3FYogS8
    S+dpeTGMFLrwZZ5lvpzIrGHpH018HUTTM4sMQMAqDOkmA2Umhyu/u1+FBf9q5k92g8lHIu
    36X7J6vDdPjuMlTRntVAw263sBxW+fjXIbFuC80C7Aecv0eNlA/9V7nzW3EC5Spxkp6SLj
    iGA9C6mUXZI3EsMMxbQbQsTQnZxostyClnEwHKYd1rVy2WaPm/rgmvkQo4KEgwsHeci2Jd
    bkjDBfTDeCOYxARjkkAhCqw5RFt+RmuKHez5CnCSb7Ov1j1UIMiu8ygmh0iWOaxe8QT3aD
    SWOJ3enLgmfAnql1cEpIk0mYalKL8mmiuAL2DLDc+znm85uIrZBybZCq9wHFYmBAVc9M7+
    tWv7zFQ/UEUqmsJ4h/NrbJcTOKJWA+OMsqx9aZj/yQePsDnVV4qE8uWCkwwo5eVl1rUvc/
    EwG+WBhv85WJxmyylmCvGkVb/jJbSrDdUdvzxJinwz7yZRfVyt+Hhq3NL5ua5YRZ6y2jgU
    VD4Ku1cjcO//u4lN3eZH1iYzWfCbdOSGlKC7gpL0vmizfWBo8V9cJyhq10KQ
X-ME-Proxy: <xmx:x58eax6_l3BWp7OkIOpN8jxSjwl-hfbTgCJg1In8qNLrVVU4GvZDOQ>
    <xmx:x58ea8kMZfXGKiLBAJMkC2rx-_mOYkXtUCiIN2yANUVsqjOPSFxTFw>
    <xmx:x58eay6eKh0JQ3lWNwx7MG9bFtHSXMeafJ0Pcumr35aQaSFo-aEvwA>
    <xmx:x58eayXPdHVomeBd5f5bLDrLyts4ntaWvsL2ANCG1QtujSC71dYM4A>
    <xmx:x58ea-zZVrSn0OdPLQNPbm_P1L-2DqHlhCH4i7aO1z5RFr-OIfZ3xule>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 08:38:13 -0500 (EST)
Message-ID: <896b9590-0887-40c2-ad01-36fab40137ab@pobox.com>
Date: Sun, 13 Dec 2026 05:38:12 -0800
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
Subject: Re: [PATCH 6.6 000/497] 6.6.165-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105158.476393655@linuxfoundation.org>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <20261211105158.476393655@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 3:05 AM, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.165 release.
> There are 497 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.165-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.6.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

I tested 6.6.164 + stable-queue as of commit
9b23eebc5a2dcc7b14acaec93002e5f32512064f ("Fixes for all trees"),
the latest as of this writing. This includes the changes that
have been made (so far) post-rc2.

Tested on my Lenovo ThinkPad T14 Gen 1 and an arm64 virtual machine.
Working well, no regressions observed.

Tested-by: Barry K. Nathan <barryn@pobox.com>

-- 
-Barry K. Nathan  <barryn@pobox.com>
