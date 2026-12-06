Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595453;
	b=mQz1U97nt215HyqB5z9GSz0lweQCO11zpNeBe24iLIdXtl/KTwRIcWEu1LzSsv9aIDKs
	 hfsd05lquW6094qDWvqNvh0XEjA0PY0F7xf3Ht/weXQEv9Za69B/K2BEIS3pk0j8jyEab
	 nWiYuah4KIdiU7uoi61RBhncOaIQ1Li8A3IuUaNDfeyvKpRa8KjQRDf26oe+QFXiE4z/e
	 A8T7btbcPOr19AJr18IwRZjeneu1QldChD/2G2Jfg2r4fn5rSlVSm6TwPaMtbp/3sGtj+
	 kiB61z6kUKwvni1qZb70nEgXsj9khJVPvukWVn1+E791FM4QrqLjEhv/0p+PkVFRJXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595453;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=Et2NJPH3CKjPCO6bMWdScG+mal21Fh2jl77Wj9DabPY=;
	b=IdBV1r8mYZjW15EwMbzLVDd+zCPjCYLjq8m3nm0bhF7nyYtGur0uPpHTCaf7FHke8EVW
	 VmKny7mAuMgUFUJ++eoTLLAuVMuvM2TIyP593dvXc5Quf76PIrfi5h9sXwK3KRlpZNaRr
	 vwu4yEor7HxPjw3v2uHFyIa/FWoZyzMn1xboiyaNvVvqUTx71WLuOUEFfeEzZXsK/2EwU
	 77RJnnJWQvtaf2W/XZ6FeV5DLnxCGt49Vkl4xnZ5sTInbBhY2ZCcqvQOVhWvekSn5A/tP
	 vy3GCjkTDSbzbFn1XOQk4rOS3ueHGickmhqSBv2TKRVMNsxUHmBYPLlnd+NPonhN0Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=F3lv1ZbD;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20962606A321
	for <patches@lists.linux.dev>; Sun,  6 Dec 2026 22:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20962606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=F3lv1ZbD
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B37A1110F1F;
	Sun, 06 Dec 2026 23:17:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796595447;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=Et2NJPH3CKjPCO6bMWdScG+mal21Fh2jl77Wj9DabPY=;
	b=F3lv1ZbDoRNGaTHL3oTujEpoQUJ+D3r5+GlW8G4VUxIRGztmfIFzaYpmt8qT8c4UukgvXo
	Zo/+IlAEk+6SSLx1Aya0WDJEvlB394ELDna1yjzPm4vvtR3EZlxwwx7c21e0/hbZLGLH5D
	CAXr/C/BAJJJ509vDLppGLd2jiJkUUAW0pue4Me8m++0tbCv28Wid0vuvjWXs4Ukrj1veg
	2ymBG6eq8YMHaQhKR427nGSXyHFTv05OMM2iaf+O5Ge+nXwWh37rDW0WY4/idse3PmlJm9
	Rg8vZ6WFISeCanE8wCT1mPqNipVFMcPZldKcKTRs+GV6+Dv7WTXyNMQTnaOzdA==
Date: Sun, 6 Dec 2026 23:17:25 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 6.1 0000/1059] 6.1.194-rc1 review
Message-ID: <axXe9Rkm6qSPCC4E@duo.ucw.cz>
References: <20261204100643.980430235@linuxfoundation.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="w/PbqnHwQSdE/ADs"
Content-Disposition: inline
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3


--w/PbqnHwQSdE/ADs
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This is the start of the stable review cycle for the 6.1.194 release.
> There are 1059 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

CIP testing did not find any problems here:

https://gitlab.com/cip-project/cip-testing/linux-stable-rc-ci/-/tree/linux-6.1.y

Tested-by: Pavel Machek (CIP) <pavel@nabladev.com>

Best regards,
                                                                Pavel

--w/PbqnHwQSdE/ADs
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaxXe9QAKCRAw5/Bqldv6
8uo4AJ0XkAkeHkbF1k0LrWufKN2j4r8BgACgnJKXj7PRciy7Qp2bURUHW3pc6RI=
=q7Ex
-----END PGP SIGNATURE-----

--w/PbqnHwQSdE/ADs--
