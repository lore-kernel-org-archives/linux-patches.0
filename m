Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168632;
	b=CjeEYoLSG882aTziQh+MMBQpNmkTop+XTv78H6KrbTW1tyA/RyEx6jV8cw9cOyM0xObO
	 dUVk1KsBL8JMXv3c9C6S7yIKTzyzBeY90b8K4pLwibz9IzTW9U38mV875fsPiRVQJ180X
	 xsNkgPw61BT/Qn8k5EFBMuNLGPjVLk2dhPzkOjTaMJ05gPqINXPZOco/EYdTqZjcK5Qpa
	 qBlEujGAkq8b1vVoMMhRibaIBwjm0uulAuZ8O2q2NYu5nparM1xx2raZFomZgGIvmmwRc
	 f3xw8yLU7v9h2S5tE8DoDju6lybiM0OjVROIxd2RHkOpetehh2bBvj8c10wra3iEr9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168632;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MQuW2eG2GRFRSnHBWRJbZOvY/+cxsKPzYCUPKalGTMk=;
	b=D0csAiIwrbE4jNqvWZg5iVDsOf8ZZHdOXGf8bXJ1En/K2OUvdH/q67v8A6EhCPakkYG6
	 wl2G04hUBCNBoDE8qqlWcknSY8PQCMpypdXq+E0JwAXELF+HQgHNr/EYcBzD3FK/HFIkO
	 VRLS4RZJUTfNbEtIDK0B6KfKgsPKYHL9FPshqIfSHUIxDHc1w5XSV4HoSgcvV+rqf0wv/
	 va1/yX8smqwFHePhjAkkaUb7Ib0rrQ+UuofetFxKr+Z+SAAPFeDfc5j7dVeDcEMUjyC91
	 U/42Y0GShQScIxZ8mxbRzQRPPuuz6dTFfsm71seBTXwEVfqGAJR48+6kPJ6QddeC93w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=iJNynGnY;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ki0GOPhG;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0874606A327
	for <patches@lists.linux.dev>; Sun, 13 Dec 2026 13:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0874606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=iJNynGnY;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ki0GOPhG
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id 19CB91D0020F
	for <patches@lists.linux.dev>; Sun, 13 Dec 2026 08:30:30 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Sun, 13 Dec 2026 08:30:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797168629;
	 x=1797255029; bh=MQuW2eG2GRFRSnHBWRJbZOvY/+cxsKPzYCUPKalGTMk=; b=
	iJNynGnYkYiNav4GVO9UfEzwBEDuisiSttlW0EunmLvXeDATDwzu4CV9fD/sJ58n
	BWZJpnxBegDueGeCkYNVN7mUv5PFI1amQER0eEtp80h/MyMTvYsFUzfvh+rfpo9S
	BENjnqJogPFKGUTqGRPhHNS0LbzSK9XjwvdHsg6cY6AGvot72ZTB/smRINm8MNEC
	GxT5rk1uLiglazEpCpsfkCbJR2kObwM22nZgEpU5wkgvL0uCoYdVmZD37fKTXSKc
	drsbX2wocBCSxupuqN70Rz4Klm123nEPA0UH+BZty+QboG/rkjA+ArVlagrwbnSO
	5y47YBXe/5zG7kN8fuk6Wg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797168629; x=
	1797255029; bh=MQuW2eG2GRFRSnHBWRJbZOvY/+cxsKPzYCUPKalGTMk=; b=K
	i0GOPhGdhXn1tpGnFpiphZ7Zr/khWmd2xjgsTfgLKH/ZBD+G7AtkNksKNjQ/Gb+5
	fdZKUDk8EhfGNW+NcELZxNKAQPIrmKgPdERF/EVupX47FNdk5kui4hfZY3XLwG4f
	Z0fwmQUGW9g3oc7UW0Voo8wSOOv7dsXgvZNCZI3OhY8QRfQQroriWrQOfJms4B+k
	0RSz/IvkcZM6iSH5FUmzH0Lx8imsi0B6IzBQhoAdSrrI9rjJC4nuqgKAMsmBCXct
	4fyg0zWdyz5lmve7cOzgUPvH7YtTi8Sv9Me8x7yIuKq6ujBP9drG0frg9VWpSYsq
	koAdRVOMzdQt9TkoFVeLg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797168629; d=pobox.com;
	mf=PGJhcnJ5bkBwb2JveC5jb20+;
	rt=PHBhdGNoZXNAbGlzdHMubGludXguZGV2Pg==;
	s=fm3:rsa-sha256:MyOe6bqXa0VKngATIFHXDrSg5Jt0HX5z5VVIdwZJDG3ceUa
	xS7y0ys65aUWDSc2LwjR/tSth3+33dcHWxpbeSX2FvwVQIo5s+m+WGOeKVaLIfvI
	2OI/BwEFPRkJOH6w84wguCoY14iHiINmbmChu+lamC6Ee8JLwTft4WN4c4e/pxeg
	+BEZYqR+0Q7PNCwyfF8xIG0EDG/5nZDTk48vv1OTHItWlK1xfQEyRBNKVQJKCbyX
	AOG0J6RX1KaEN2K6k/QnEB6bEb01RfGw0IXETloBvQ6UlVIA0PqqePCv51RQ/kpS
	FBO5xBnaaTi7SzHKm1I4dDoIpsaNAK0gzDAsnCQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:r9AKVbe1nQCXAo8NGhyvzkwgUdvtHgvsFS6seoabmiI=:LdW4yCXEO11EeVzFuhhR/cGTGoqRWzH74pdrxG1IyPw=;
X-ME-Sender: <xms:9J0ea6MtaxDiQw_cZw5y3zHY8DxbwnTRBuqtfMtoGUygs4JVFtztsA>
    <xme:9J0ea00v6pDBYrx9NN2cDigd4KQfZgsOXVlUI8OR7ytog15ulinSQOP8qooqNSWOs
    Yt5uemGLnuT8njP2F715HE0tBH080IaNxYEN06DsXMN2_Xiy5nqhzRX>
X-ME-Received: <xmr:9J0ea8w4RYR-rAvnkHTt0ACNXx5qAeccWeoNWqzrfTBkJlY3fGn487siQ56g_to-A8JJY-WH7prco2J8QsUpbz0VQ89t9ieZ>
X-ME-Proxy-Cause: dmFkZTGz+c3uEbCXbqO1daDMUbbg4aujHckZZ5r2LGHmgyIb88a4wOjU5AwGxKzSUli7cb
    kDk1tu7LkuoMYTnkuj9I/meOyDg1S4NhnD0HxFSuhnSI2ojaG3pHIaR2oPes3KSR+ydBqj
    ZucoRhu7Xu3xrfmKVBZ8bkBX9ZyTkIaVjIz6wBsGc8A72yoMda0xV9PsKAITJluyVrv2BF
    WBZGH6GJK6F2LUdVykNRyIFyG9DNaZHE0swV3ZK2L/zjFBQfE+CYl4btA9IoUwmzUvT1Re
    YesPFRT6Bf6g/by6ONIkFgfmeuePyKXOFO942lY5CTQjtidChPvOY9+qopKNWPZGvt2km2
    K7q4e2pI+RcMfi1IzdhY+2eShn7YxqnqnlszpbTIj1EhoIqwblwhv63f+Ik8hTUJqBqjAj
    D9l8clNYECJZ83Ubl3wi8DkUWUGhurg3/AOVWxJZeL+ysg2cvftZ9uzBwssKgUyocUbiOc
    Z67U2V675jGmf4OlZEqJIqmlOkVkZSnSUYwbfZEFNwzJMgqPiQqg2rcAoTFxMwYlIwCrgY
    NTYlFwX6iun3vuXvIsgxU5sbEZ96f0n8QX73vjue/qaamJOZQuHNDPvHAupY/2lJYE1WS7
    YlXeXEcdtv+bu3kHMQ5HE8BAk4sY4lJSSn+kGumsWRxzACHabjGXgAvOyRiA
X-ME-Proxy: <xmx:9J0ea-pgAxpQ2VlSg27QW0oVIJIOzH1ebQEaP0DXhKTuAyR74C8_6A>
    <xmx:9J0ea6U4ptvQ1LoDn7cvpPha_8bmHfCvUa73tNOJZeISEdpPMpb08w>
    <xmx:9J0ea9ryIeuV-35DNO5SrIDslPIEAKoo3YDlw9yHW9E51u4ad9Gdkg>
    <xmx:9J0ea2FkZpQ1VRszURUikjasqRfNWJ1EvPD00FSEPLJRiyw_I-unBA>
    <xmx:9Z0ea8jX1G2usZz3G7pVbMPTolLzq9kzfT4dqmXiE9f8GY0vr4WS1j59>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 08:30:26 -0500 (EST)
Message-ID: <1995db5f-4311-4f27-aa8b-1ff1b234a9fe@pobox.com>
Date: Sun, 13 Dec 2026 05:30:25 -0800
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
Subject: Re: [PATCH 6.12 000/588] 6.12.122-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105209.181041834@linuxfoundation.org>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <20261211105209.181041834@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 3:06 AM, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.122 release.
> There are 588 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.122-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

I tested 6.12.121 + stable-queue as of commit
9b23eebc5a2dcc7b14acaec93002e5f32512064f ("Fixes for all trees"),
the latest as of this writing. This includes the changes that
have been made (so far) post-rc2.

Tested on my Lenovo ThinkPad T14 Gen 1 and an arm64 virtual machine.
Working well, no regressions observed.

Tested-by: Barry K. Nathan <barryn@pobox.com>

-- 
-Barry K. Nathan  <barryn@pobox.com>
