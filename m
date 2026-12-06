Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595480;
	b=S+83K9o7lveVLij5blH/G8f+LqwQ6vCm3SuPdC/9MTSjWg6PLvKG6Lf77hW3eqgeLYQh
	 ODWofhSFqBMwrTmqmgaB423/LhhPnK9wKX1SU0GegZSpNusmsMeG+fyS0iFo+8z2Urric
	 3lcecq+p/7J6JsCwtlABp/VHlYsUehHplfVevoSWNX6C/2tfEs2WoIcgTWVAZcZLoSIiT
	 gzJGOFsGe44Sd3Po45dm0AR7A5fUrpMO2QeMfliog3Qbgpl+ZXHV/AsmAhu578JzgaL8e
	 /6X9CKb2BOFoQBAk2qARe5jYfXQoWzHsU2pghV5VDCTDM3/IBY9gkvRL8oNuvrpEhUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595480;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=M0DdyRp6TjL2jcPCBImk44Rj3b6x3kwqSCQo53iE4FY=;
	b=mh96dkYD+YlHoBdsc9sC3TEsgsPsc12MrXCZ1OKsCdAh+Ftn/UqGOWm+rNhxOSgx3+1E
	 kUvxjGlq4ZnFxtkQaqKwY/UrKUZ43G6h+ETbpSNEeUWojtnYpF8N2RK3NQyBZaphrxUEn
	 D6GufNE6a0NooPd/ScaIWoxRnVbcwhnnGy9RJXIyV7cMo4+xyxX5p9BETXQVfLQB+WbOt
	 YVbuWvjoyeamObhE3QcF2VnHeoCN2axjiwlFDkxp3k+nWxzVlxIVt2d93UgpY1ksXhnAv
	 YQmrb8P8QKyXjFKjuXyzC+GxZibB638wRsVlLlZfIIxL3LbC5ALEUlR0wdBHVRukzHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=JR42XWVK;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AAFB606A321
	for <patches@lists.linux.dev>; Sun,  6 Dec 2026 22:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AAFB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=JR42XWVK
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 23051110505;
	Sun, 06 Dec 2026 23:17:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796595473;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=M0DdyRp6TjL2jcPCBImk44Rj3b6x3kwqSCQo53iE4FY=;
	b=JR42XWVKO9apZf3HYNTr8C6yVA4y0bZYlorr9a8fM+24Dp92hBe2CdeSh0wg3XGub9FYOZ
	HhzVjG+CEdO3tW6OuoDQ2pw+JQNvLXyD2lB0Olvnvs+JMXb67ccL6xfi4PL2iPfl2uKabP
	EOacXw6yDqJEOkVMGIiT5RXPvqSCEa+jqkHwKMNxKE4ts0Qboly+THoew+5LzTE9Q1YxlM
	zaXyOchp5dxxj6CINm2VPxbqG7FannKNZDXFFRNMk19u4OPNV2nYs0e0a+mHuqisr0lScT
	02vajMrr+5wuqQcP9sDXUo/yznFxBg5YbXuH4zDDlxXDrJks5CZlwe1uif/P3g==
Date: Sun, 6 Dec 2026 23:17:51 +0100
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
Subject: Re: [PATCH 6.6 0000/1167] 6.6.164-rc1 review
Message-ID: <axXfD1S6WMqYGO07@duo.ucw.cz>
References: <20261204100702.047403948@linuxfoundation.org>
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
	protocol="application/pgp-signature"; boundary="0WKUlLUybuDrYBa4"
Content-Disposition: inline
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3


--0WKUlLUybuDrYBa4
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This is the start of the stable review cycle for the 6.6.164 release.
> There are 1167 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

CIP testing did not find any problems here:

https://gitlab.com/cip-project/cip-testing/linux-stable-rc-ci/-/tree/linux-6.6.y

Tested-by: Pavel Machek (CIP) <pavel@nabladev.com>

Best regards,
                                                                Pavel

--0WKUlLUybuDrYBa4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaxXfDwAKCRAw5/Bqldv6
8msgAJ49wRHAvrBqgWe4NMMz11lXPGDCeQCeO6ru2UOFCy8Y+0Si/qHWu2p/Pss=
=H4Cz
-----END PGP SIGNATURE-----

--0WKUlLUybuDrYBa4--
