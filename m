Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796520473;
	b=d3f6SXIRgnXs1hCMc6QQs52ARJyfElSK3eO5M7dvpOqa5oAbgZTcJ1PWDguLmD2oNAAP
	 GH4CjcQPEos95Ri7SuFZHcBo0UikaEXXFf/KSe6q2Eh10SeYeVfhsevN7GWCz4adeoFAd
	 rCBl+R+CIPG9iBEo/5Sra3XY4O7TPsf56Rs5FQvF/GaR/SaMeB87IG5LFPhAaBNmbHv3p
	 sp28Gq6he67k473Vrxe/wqfe59Fu9UMo2SJn3+P5j1neNU+nfzxaMwzidTU25I8pTUJFg
	 34p+WhtCrdIyv3sj4FQ2EJ3cBF4fpL5gi+RT7Pd6tnbEb0sTrgKLSD0RaGR4KQ5m//w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796520473;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jqj1Ud0U9nXChcjlmvWTlEQNiZPcWzMTUS+SXxZc5dE=;
	b=CVz48ewPjM6ff5eAjd36qQMRd6DqgQILIhT86n3/bKb9vorLjv1xY8YV4T4vxBVBFA7K
	 n6K80LTy+cW2DcjPOjfZSUCc6R5Qqj+Z1di0z18JfJfApkPscrpDHZT7CaF6CZPWIRKoY
	 bGfMl7wJLrmoI3ZMyR2eUOn2zZgjUl8Ip7OGLCTEf5SGZkTZ0XEAItddZ+u7lJ7eNhmzV
	 9WGR8Vo6+BMiijgrCD9/6MavqcQqqBxcdCwWRvApU03SzLaBvaXjYvNY7i1PIAr1zpO/a
	 1BQhsVpHdvqIJ/kBR8TAYhYtYkSBxlXOcZY3ER1xVLiu30vXOhxzJXHrRv6+VIOeXCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=seanlyon.dev;
	spf=pass smtp.mailfrom=seanlyon.dev;
	dkim=pass header.d=seanlyon.dev header.i=@seanlyon.dev header.a=rsa-sha256 header.s=fm2 header.b=jyCAEsXb;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=l9gOKtD2;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB544606A322
	for <patches@lists.linux.dev>; Sun,  6 Dec 2026 01:27:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB544606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=seanlyon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seanlyon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=seanlyon.dev header.i=@seanlyon.dev header.a=rsa-sha256 header.s=fm2 header.b=jyCAEsXb;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=l9gOKtD2
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 35D491D00103
	for <patches@lists.linux.dev>; Sat,  5 Dec 2026 20:27:52 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Sat, 05 Dec 2026 20:27:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=seanlyon.dev; h=
	cc:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1796520471; x=1796606871; bh=jqj1Ud0U9n
	XChcjlmvWTlEQNiZPcWzMTUS+SXxZc5dE=; b=jyCAEsXbSvjwh2DvTVrXB15w3D
	TFvqGLCrCT1u3jTct9NcRXZR3OZfZx97U9VTda6iU1oBA96heybb64WnSCi//i+J
	fWvCxmpcVHyaFtirR8JTJ1VDq1y09vpXD46Yst9izlYPf1iyCNBzejIolstrj9T1
	AJzK8oHo9mUsBFMigyYfFofHkvpsZYvwVYXOXyvWMRsAOACWRMWYItM1G+lIpdbp
	1iQ63NZ30cSLD0J31zGpfCWelYCjE0y9iSxRGMhq77nDfvp2GO5cgCvIo2t62TAn
	RL1Zaw3jKog2Jkk80g4uXNc0UH+ov8qQX+fMt3c01XBPOd3IJ0uK5LRPtV1A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796520471; x=1796606871; bh=jqj1Ud0U9nXChcjlmvWTlEQNiZPcWzMTUS+
	SXxZc5dE=; b=l9gOKtD2KUfxOp9wVc8d3WLGlD8YrO4FSK6RFnW3axAyaoAPYN7
	Qe682WbJkbbmnax2hRsA7FkkfnWnWVwffgDrxUr7Pd2t7mNKy9yB1VluFaSUdeXX
	Hrryas0BGRdCHuDjMCtKtb6mtV2zRqZgT+FvGnZXXclWqWkIAxfaUccFcWjpc9Sy
	nWrG0LLfedYTNE9zzOFxt5xUCg9/PCojtnD2qCumSjMNrP2c6RSFoa+1wj9ISW3m
	tZyzYd26VD+ySKFnW12znVGNOxPxAO0XF+2H/od9qtbkaxmf++W/UprC7um56OyC
	hBoA1empnElfVZZJbB7pojR6jWh3NclLA0A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=seanlyon.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796520471; d=seanlyon.dev;
	mf=PHNlYW5Ac2Vhbmx5b24uZGV2Pg==;
	rt=PHBhdGNoZXNAbGlzdHMubGludXguZGV2Pg==;
	s=fm2:rsa-sha256:wUKuh5Djk7FiPdM48Zow0hFeO9LTwaAfa+SHvj8Rjf89urf
	OpNHnPk5RiZEy4G+n0D8iZNFuz69F/W2vF7pjWF15GLjbNDiYK3Mal37WN/kLRwq
	P46DS0gAIQFSXiMiGkvde9vaJBT+HiDPyihYsuYBHLWLzdEOAfoAAPC3/WBQceWv
	B1q22EejNRX7UkxeG0jSfrwOXOrgH0J8wfXI5GBHG1N0/6S8CJMB0368ZoLF/J5M
	Cc0AIJK4sXj+0JrZPjvFwELLFeaX5onKdyii1vjDcyWnDUhN6NhLimDLn/X3toU/
	qzZokQ/imst2tr/IJ3lAGz7fmTreNs8qZn8+5Dw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:qAI46TlCNa0EktMjVR0ccjyUpiBv9jOleLRgv3R/5yo=:qHBBR+F2E9kxhOPdvoB7IPf9VxKSQB62n7yOZKcNkws=;
X-ME-Sender: <xms:FroUa9DpsQhB9N8GfCyzNEgvS5iLuEH1AcNmLOWNoGk4B1qTTQlq4A>
    <xme:FroUa3a8lFOGM7jEdOwCHun6QHA_QRNjTlQs9QteGeAfmqOxchentgeTQ7gs5B3kw
    akXRlGRbixmy67l-jMwFRtdFcKiyGxJ4plo0PPhVizKDo70nqi4ZXjp>
X-ME-Received: <xmr:FroUa0EpglHWdvlEf0L-X2mTXntpecSUQJrfUCOINB1uor5fYTp8cRf0kVDkShfI9wXik2-tJllkMVYCHsw09Q02On8>
X-ME-Proxy-Cause: dmFkZTGOpFPkMaODXLNdpCSJyEbYX2VFl0ink43sVjl7Wpcd1VOjUxoRBLBS1VP9PsXkZF
    WgnjWsf3LHfDE6vGnyc3zQtw+hdlEaVQXyP/3cbgk0DvGyqcNP9UWNk0d5ndydxoLFmGRb
    bFReiwcvuGkh9IFpABeG+ejxnJUfdb51xMfnx94YBQXvHkvwlsuuV1tAIpFEEzLQuDrFu9
    uFBYpMaedWWioFZc93VRo14OXzCzoS24M+P8FQaYSKeKd++OCc8AVl9AGJXI3xbOsJp92T
    TadmGhTbT+W8oq8CHXS2g2yHjTGSVwkpuOWe//I/DPuSjPC+e4BPNpnpZ8AK6mV8qSn6H/
    8hJimIur7QefpL2PtXfZYF0v4dtCxACuB7V6h1CZN5ywcgAOK0RCHuESZhnNn4lnwAHsk+
    xhdQLgSwazSZ8wXaOEfNlec77lG+Pf+LD5oeVZJRlTDfNCoYPy4zpab0QP7Ay/0URHerx6
    en+Aw5z+XgvotK/pSG4K8LERKX4zQkEZDZrb3cYE/QO37hJMBLxsk1YhNN0SSOjOnLn/0m
    dhhO3piRkVcWHY14KcRu5uDYJ/qnt5fYPMrZCdHx73Av1qroVVCvgjvG2CoYYk7Hfao/i+
    APns/DLC5eJ0i7nKNCve6j4QaiFrK+OMbQWuMiuRFrAcvs84sAYMFIfnqxig
X-ME-Proxy: <xmx:FroUa7vg2l5EYAxGpUqNPIGZI3O2k7VKYQ0bDUYfB2TioxqE9jsebQ>
    <xmx:FroUa6Jq6drFzUjhKXkur1S9X-MEF8_adzbmsqLlsmzATrxLuHVS_w>
    <xmx:FroUa5OJ43Q6iClTeyv_GaCldKHQnSyobZcb-ppRNyPeFOE5v2fCtw>
    <xmx:FroUaybHyYmUemFH1e8KlAsU8n2zULC74xhj-OVV-l6gwAARBLfGew>
    <xmx:F7oUa0WbIJjjTH-lXkhr7aatE5g99tE0jKkdm_wid6KFtE7UbkWHyT67>
Feedback-ID: i07c64b5b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 20:27:50 -0500 (EST)
Date: Sat, 5 Dec 2026 20:27:49 -0500
From: Sean Lyon <sean@seanlyon.dev>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 7.3 000/742] 7.3.8-rc1 review
Message-ID: <axS6FUGfvOj4rBsU@ncase>
References: <20261204100635.034361255@linuxfoundation.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>

On Fri, Dec 04, 2026 at 06:57:44PM +0900, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.8 release.
> There are 742 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Built, booted, and tested on hardware for x86_64:

- AMD Ryzen 9 5900X, Nvidia RTX 3080 (nouveau)
- Intel N100

No regressions found.

Tested-by: Sean Lyon <sean@seanlyon.dev>

Thanks!
Sean
