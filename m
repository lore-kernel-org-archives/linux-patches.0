Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024735;
	b=i3wl1jMwpW30OfBPrr9LNOgYEm9HYiSiru/X1nPsK7/OG3B3FuEnuKIDXp1fFlFuQq1Z
	 nVzkMgaTo23bsyf7wkBNpZpsJE5ssv1RLxaVW+nmRVsA9gEcr+JeORkQWrxinDWH4Tm3d
	 eHlyL4Ggn5nzvkdPnoQON2k2lMTdnFpX2YNksOUpNg9G5HIYevg6X9LkczVNx6QQ2OKg4
	 eucoAYVkz+x5W5Jy/8QMVVMwHCJxkF8+f9vekKhHUa0CPGzIxSARBRkOneJqssD1pO+BM
	 VvY2Sh5/IfkRME4x4KjxoXxGC2l+iQ8snO6YAQyvj77q++ME0CkVIzfYJr6YLSer+pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024735;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=6aa2UgSlPCjcl2/Dl1zRcwmuispkSYQa3PKXd1dn9HM=;
	b=MilZAhBNxcmUZoVe4jvgq5RDuvMGTQOQKud7OxAPzFCGXJg+g1URVQwi9cRiy3RweiOy
	 Bko2N4Ci+hHWZMj4SYeEy6dKyLPRbZ4pNwgJaeEcv+1tvcp4uVRl3jtBtyAXw/iadchn/
	 nY3lWviXeOYk4UVJZgAwlILsBNSwQNjiZe5a1bw2Maseo67K3wJxS079L+NYBF3VJZtqf
	 AawIyQ49lSiRdzz/DMiBPpjfXWmK0wHQKkC/SFhvvVd+FZOuDrP5sHjRXSZih1hA2Bo8n
	 YVL4sXAUFCpGI7jS9kFJHInr7xaZfX7d0LpHffUEozK9nWKsb7yekPhHE9BhyuNnsdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=SnljADMR;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52134606A31D
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 21:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52134606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=SnljADMR
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6B505102794;
	Fri, 11 Dec 2026 22:32:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797024729;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=6aa2UgSlPCjcl2/Dl1zRcwmuispkSYQa3PKXd1dn9HM=;
	b=SnljADMR/VObY952wdAkzmPYe8BmOKCL1/VJSBsxz05aRxL+kz7jm7PSgr5fTMU9mHUoQr
	tNHZQNQa4s83lIfZPE8r8wCMvAv1k6B7O6r+PhTxxUv4tl+4YnHZbIP3RHAEGK91Dz6ldJ
	KsFyVZyDxYX8vwdlSUW0WWkkHRNbMBbFnTGwvcLWLSBAWd2sZIb/o6VsKVDtzzps8MMo3y
	5MeXcUUI1pRZCjtuYKBkWuHFEl4iJEU/Jb7IHtkCa/JCFoOiHvgTeb32nnI7eS7Zk+Bub9
	WHFil+QGWCrtGpaxm5UPmRtUYDVK3ljGVEomiMUvRzpXzkrf8fqpFYh/GtJlwQ==
Date: Fri, 11 Dec 2026 22:32:06 +0100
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
Subject: Re: [PATCH 6.18 000/583] 6.18.68-rc2 review
Message-ID: <axxr1jhin39aW-gj@duo.ucw.cz>
References: <20261211105211.123655142@linuxfoundation.org>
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
	protocol="application/pgp-signature"; boundary="owO3YFnCfHhHhSQd"
Content-Disposition: inline
In-Reply-To: <20261211105211.123655142@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3


--owO3YFnCfHhHhSQd
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This is the start of the stable review cycle for the 6.18.68 release.
> There are 583 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

CIP testing did not find any problems here:

https://gitlab.com/cip-project/cip-testing/linux-stable-rc-ci/-/tree/linux-6.18.y

Tested-by: Pavel Machek (CIP) <pavel@nabladev.com>

Best regards,
                                                                Pavel

--owO3YFnCfHhHhSQd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaxxr1gAKCRAw5/Bqldv6
8n/JAKCbpk1f0gSVSzeXIGS0HjrHMXXotwCfY+cHRAz9mBYzD+Wp+Y7VAb4O9Rk=
=KAST
-----END PGP SIGNATURE-----

--owO3YFnCfHhHhSQd--
