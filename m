Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595428;
	b=v+4DauJSgzkAMBs4fbCKac98rZFKCdBZDf+EzpzO6B2XOUIyZMgvwY+wvDkXMw7tnZ54
	 I6iy6gdyn/+Hq+W9bQN9YDOZOwTwrj8yS6xnkV7uP2lgQUbq98VkKRQD2YBdZvA/a0CTn
	 fV2p1/2UAtIxJ1ahVCmjiW/zScrpIjR9g+sFkq88zXMX8luS+60MtkwQ3hrWJTTvdvVsq
	 VxK4HV3vvQ1DUqjNNiM5HLNI7631b3gtx5nU40mXUCHMHSypz0Xk5N+uW8KgxbQxXqpsS
	 3YfErRmPLarSw0kHgbQznR+ENwowNEKUG3tMlVl7Kv9XlwRBC5hj0wgnb4X6/jQJg6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595428;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=v/8f1QXS7AT/f5Wdk2drrUew4ANu8CE2mCFMzKxJCXY=;
	b=Re2StdORpgPn2yl9M4BJ27OWUY/PGdyDwfPEFBK7s3SsuDwqVNtDik8l2zd99XlToPb2
	 pjC+jYhw0WmKLnC5A6n9MJ4Zyt0i1AyK6mnhQQWWAtZ4luR/kc7hnHWM/xHn9/r/XIQUE
	 RKZeS1q4aEKW8ZRCbSnwewSYkjiCHhA0uw6jTHWeplw9qpk7DjRUS/8EhLx0/mvW9iPCr
	 4PqhInPS96gltnjRqE53Cco7S7OXzwjuXLThstCKRF7aWMn8u1Kc4bS2edIcNtudBUqdu
	 NJ4iP/Qgi81Kn31ZkoRQAeba55J0nqdCfhjwGfhwl84cjjwMWsg9zkP0F53iiTK0AGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=NOoyo6a5;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4364606A321
	for <patches@lists.linux.dev>; Sun,  6 Dec 2026 22:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4364606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=NOoyo6a5
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 56AAB110F81;
	Sun, 06 Dec 2026 23:16:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796595421;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=v/8f1QXS7AT/f5Wdk2drrUew4ANu8CE2mCFMzKxJCXY=;
	b=NOoyo6a50jlc8D58ijM1JI8FO2EYTPLlxemhCbXDEZGryAeKzgneDZHVKS6QGfaGGN1NWy
	LQkFZjKQI92Ym7UXs7+f/84lzbzA7Ge4FnsqPYg9y0G1nHXmzir79Fr5onp5SK7I9ktsoT
	FoIn5sKH03VQQ1Wf4iQj7a6GidrKwWRcAgA7uHi5DA7Ztl4queyEpRTI72VKt0BZZMOUZJ
	i1naccntZZ51RCxD8EFgJZFa081DdhzoeSV7fVpmd34eBnAq0ru3OnNGREv625cE5NwjJH
	Vqiqq8p4XWNOkucD+pEjImfxpnZmyV/pnDRa0+FZgZ/i7aFls13eZNqNP9QSGw==
Date: Sun, 6 Dec 2026 23:16:58 +0100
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
Subject: Re: [PATCH 6.12 000/555] 6.12.121-rc1 review
Message-ID: <axXe2l6T73V3sxxB@duo.ucw.cz>
References: <20261204100603.988357525@linuxfoundation.org>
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
	protocol="application/pgp-signature"; boundary="D1oTN4t2ARQZqFBu"
Content-Disposition: inline
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3


--D1oTN4t2ARQZqFBu
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This is the start of the stable review cycle for the 6.12.121 release.
> There are 555 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

CIP testing did not find any problems here:

https://gitlab.com/cip-project/cip-testing/linux-stable-rc-ci/-/tree/linux-6.12.y

Tested-by: Pavel Machek (CIP) <pavel@nabladev.com>

Best regards,
                                                                Pavel

--D1oTN4t2ARQZqFBu
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaxXe2gAKCRAw5/Bqldv6
8hPUAKCP9jMEy27fGcryVlE7XZEGQSgf0gCfdTeu5c7aMn/7DERWlZn0TJMWWLU=
=H/G9
-----END PGP SIGNATURE-----

--D1oTN4t2ARQZqFBu--
