Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567848;
	b=AIjlWg4vieKqgCvWcR/gWm6/UZw/ce9JJJdOANZANk5vnzigniQhv+hAcdCnZGD6QB9r
	 wVZi8Y1f3O+Q7axULgDSQPDh6y2nZEDO26Xf4m1Fm5knVnyC/T6Pa8mDg8rVQhGTVBEft
	 f6Xw5rChQKruWRKwZ6+pIRIgaXhi8RrEzUbFiD+yLMqoxnveG35UPYdkSUpugaRKmBwyK
	 YRxIFmCcbMn+17Uji0K7UPPvQoEUAMoLp3C9rr4CJD6AxlsihhIsmQwaKlc9hH2abHAo9
	 bmoexkO9U1MCJAfoVZgqkpjj+5wkYWN4ljwOQYIU2CEFOxhaRwCFgar0rcoU/Q9Tbfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567848;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NU0GFnh1qDXXSmK8tq6dzrde67SZSOxtGkZIbUxnmGU=;
	b=ai9GT4R0ahDCgCb6HDBSPlkFBXj5rsBUPcbdK5BPOB7tSPw27856Mi1VNul1SPCOWmgV
	 NP93u3Vv43i4K1esA0EOV3IjxY3LdfNIf46Uamp148KxbcO8o9k147JZNWMETD0xVHXh0
	 pD5gwMVZvZ3DzFhmabDNPR46XE+GvL0hK7K76lfZPWYJii1Q6eE3pBAPx68IlZlVAuFvL
	 GtTX44J7X5Wij9BJqqQ9tNmHHf5X5Z40NH4hQl4DbXPsmMTDpcOom6YIN5UBgXJke0CwW
	 lSG9nzH/TzxDyIJL7EOXP6PRMT+0pIcKUFKseYy09UTHERLUJRaMoCB3ZRIv3/7hYpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=UDxjAOBD;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=a8MYZd1v;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A01606A31D
	for <patches@lists.linux.dev>; Fri, 18 Dec 2026 04:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59A01606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=UDxjAOBD;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=a8MYZd1v
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 883637A0128
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 23:24:06 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Thu, 17 Dec 2026 23:24:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797567846;
	 x=1797654246; bh=NU0GFnh1qDXXSmK8tq6dzrde67SZSOxtGkZIbUxnmGU=; b=
	UDxjAOBDoE3FCDS2rSAbgmPgC9//Or7Mx3TTlrJ/rlF9eQIgNmPkB4RReelZ1WyT
	uMfuZC1TLTwGDtkCXOBU31m0nqEtDLDQJwVuhhZGOHVf4fDcxyzggEkdRIA7g9xg
	AV3Nyrq3nzMZXxbe7Z9DKdROqecjBZbyKgPPMB8j4fqTAB09U9sLJvLdNQvUt/pS
	XjBrpvB+QAPIW2ebJBMUcsGWrdqTfcGtiQvDsricAsVv5jngb+IXl5mknilY8608
	HRW9NHIS0zuGFHC5HcM+7aB/ee5zRssmDhXvA0rUKcwdF1iArf8hwNUKp3oM0ybC
	fYHklfyncsfzwTR9JCpIxQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797567846; x=
	1797654246; bh=NU0GFnh1qDXXSmK8tq6dzrde67SZSOxtGkZIbUxnmGU=; b=a
	8MYZd1vPIQ+PoaulOmXufR5d0dnb7iaoQqvmmKwg8YW8i34mrIPqga18Qhddfm0A
	gj9mXpUHGok/Z9VuweVJokqonArHs3yP3H+5HvK76pGS893hHEg04qAZZLqIBwFj
	UkNABXwBi8LEtFvfw09abhE0gVVi8S4AvxKwrRvlmJLiz5nvmMS1NCfS4AT+hDXA
	Z4KTnCXRbIX5RWHpBhx0AzlHB0QkpDjy0u39oJhx2BVShR5+GmJu8PysnhHkFFzY
	tJ/C1hWzGdyPykL/pC6lkJ9g1BcnQ5LosnlUsH1gW/wn9y9NpoGfh/JopQvV2UjI
	ZsL93KxKqTUDJv8MSqmOA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797567846; d=pobox.com;
	mf=PGJhcnJ5bkBwb2JveC5jb20+;
	rt=PHBhdGNoZXNAbGlzdHMubGludXguZGV2Pg==;
	s=fm3:rsa-sha256:fkMcaXlXg0vMCXSEJn7xDij/9xmvvgkLhaRMhsV7E9JLIYj
	k7cQKU4YHQrN6TVJyTZJwP4R2dmoWvH/fZRkfO6GphJcfczYVieBmTXgyw/U2YNG
	B8ID1kDdar85IDSdlugN0BFN1iT0jRzDtONts6R/bPC6vikxgYdF3I1UhWxmRAhP
	WYJamRHRcJ/rUvPYQKWtDs8lwBNaaq1YOZ6H6Ez64JkQKtoFEZ4xfno6mGkUOzA7
	CNUr2CnQwQIg88Og/Wa6igDh+mUqeZ/oACIk7BdKg990ffC2AJrby/ypi5HfeBB3
	Z/uwMuiHDie4Q30ksDJ9UF2unsK0FKXU4gzLnuw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:gz7YGPIcraH+L3FDsWM6QZ8woxjVqbz5a4siH6LdbU8=:QZeuapS54nTPdVZ7f46XzxIvE1vDqWQzMcJlYqTnpOw=;
X-ME-Sender: <xms:ZbUka0ggxuKkyVcpCDKoHYE_FrREesaQRg-ENt2Bb2jV5IAXHHe4nA>
    <xme:ZbUka469v51vc0fHHuN079-fJJSY1bNFk4L-HLV1YbRpWuOsSPVK1qxRse4H5dk2e
    wwFjSk0B4nPDZ0iO74VUDObJKT61DMkD5XKpHUlmp5HMHd945eXzBEn>
X-ME-Received: <xmr:ZbUka3kw7Vr51i3w-bkHeGHnFlFS1y21YWemdmUqywUqx6o7JyzhHc8oEyFbOFXDEVJYvn2hvrhfNZPJDNCUVNfKFiK5RxVI>
X-ME-Proxy-Cause: dmFkZTEPjtDMdSsi3ZRt2m3Fs4PrRUKqSgwdjsOjqde0h0v/K3D3q3t8PHj3Jy2J812faF
    louiSxUX7X0jKwnojm6aq1jVjA2Q+UblZFLN2ibXftVIsbtJzphPoc9L3yMHgv3IPr2N81
    ShV3xSTKH4m2GYBE0tl/swLHPF7EYUvZOMl012hpP4DaLw/F3TT9lauhqn1CCdRR30VlO9
    KBS6hEB2Xjd2VZn4hwiSzHw0OiR1tcrkgWAPwhDuSiQCUtUCzLDoe8h2ZsB20VwAH7d7Wl
    3zrb67GcILteHHfbzKkOvWKyvwBTvynN9xA2m3nh0kIq3g0+WTEghQvDcKe0MeDXHxwYXa
    Htod2FkSTkvYoSB1j3F5s6ax7uNpM31AuZyv37cGvuu6miSzBYgay0XCDovghcFs7moYTg
    vAqU89BctSPR9uwm+U9SUiPdR9MwxXdnBmoASmKugEHEJPxZN78Kpn4yAOvFnM4C4e9tkl
    DzRt4xkKRsRjJqmfxab/qcy3BGJC78Fi1F5agozRMpzeIO2h2efdFOBIIDpHOaWE9bXIel
    zQa+lWgAItfg4M16+5eqEfg+f3MMvPXPGxk+Pg4XvMhGCsGN4pU+XnxziPGFFWzvoTgjpu
    on9Ldh+p9SjsPnduAMRx06WrbwHtqHaip0rl4GAzsGWqwh/dkmdTWPtprmnA
X-ME-Proxy: <xmx:ZbUka5NDicFDKe_bBfzyE7_wqNTJsWhwjulvCO2QZr_5LkcWXvs3sw>
    <xmx:ZbUka5qQF_veo-NlQw4S0AbuCxGX1a5tFNmKdZTbyTfMnl-6PGuiIA>
    <xmx:ZbUkayuERq_y00CKxJpCDUivweZMWjcQsBrtLZc-PXNexT005nQqow>
    <xmx:ZbUka94JMyfuWD8Dki14QoZq-wZLnEtp6onCGDHmVWHMC_vvUW4tVQ>
    <xmx:ZrUka-VJqkC7yd6EwK59aV0y7jha2EHJIiADPfLEy5VTX5SrMSPWnsAh>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 23:24:02 -0500 (EST)
Message-ID: <4c9a00d2-9e75-4ab4-b1ad-dff3f10d5018@pobox.com>
Date: Thu, 17 Dec 2026 20:24:01 -0800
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
Subject: Re: [PATCH 6.6 000/631] 6.6.166-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145253.832805489@linuxfoundation.org>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 6:42 AM, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.166 release.
> There are 631 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:47 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.166-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.6.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

I tested 6.6.165 + stable-queue as of commit
95259355f232ede26fe41f554afe7978ea504738 ("fix up
queue-6.18/rust_binder-validate-handle-in-get_node_info_from_ref.patch").
This includes all of the changes since 6.6.166-rc1, as of this writing.

Tested on a Lenovo ThinkPad T14 Gen 1 and an arm64 virtual machine.
Working well, no regressions observed.

Tested-by: Barry K. Nathan <barryn@pobox.com>

-- 
-Barry K. Nathan  <barryn@pobox.com>
