Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603114;
	b=qQXrt9RqYWYxWeKraM7h6t7uFt42IvBqhVyFbizJL4PxzoN6TaX4WhPFN5y74FseNl2o
	 qCP82VRxNyMAmCSqDnJwEVCLrVX6E3E+rjtJluS2DNjzQqjUOZeCJS3YZ8jR7jzhXtL9i
	 Md7sdxuDWtQv4QjpWjMeYC2onLC1e5yH6E5ox3iGojv9zdeYQDqaylD4sAY9VR0vy1PlG
	 4jMDHc6ukKWl05TbsRIWKgIUur6YfTgeW/w94VSU+5teqHbw/gKZ+rSa9IDC52HpbY3iV
	 DOBw4Dq7R1AV5NW6bqrqgSiq1BBw/hPJrr6NQd4Zce82ODM7UtqtZwxHDkkQCT7uVAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603114;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=nnR7bfqYDnFYMqwJrhEjvlH0TtVFGHNHAdW+9WS2mfI=;
	b=08Ryxk2l4CaZ1IKsceT7Z1fdIEgzswnOcTxxxOTtVzuJ5NjiPpEdWXmjS+iHMTbV1pRc
	 1X3GwDQ8PXAeCRni6/4wMNuzayNLyndTTP+tjvL0FPqhOCZjrYpdfDVpDwxPodVv0La6P
	 JVvPewjx3hICb1O/arq4Y+ul7Pk1PNO6dgP+8b/ZCG+hUNslyGT4mCJYYy4J3bFL++lAL
	 ksbLc+90fFh9dCoPRW/xDyv3SW6bvEe+vtm6xDuxADJDv32/kmP5zbvduwN44M/ds+3SW
	 tCR/aCBr/ppPQtY4YIyKmzeqY9r15/mKBx35SpO6Crgo2LCZbAJGJMT3NPE5t0vPTRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgTLACTw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91000606A32D;
	Fri, 18 Dec 2026 14:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgTLACTw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A487A1F000DD;
	Fri, 18 Dec 2026 14:11:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797603114;
	bh=nnR7bfqYDnFYMqwJrhEjvlH0TtVFGHNHAdW+9WS2mfI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dgTLACTw1nuP4+gGO3Umyhuvb1RCzZ4AjGCtbOWg5EpbE02CKyOmVvVzWh1QECI0g
	 j/H635wUiQqOSqCv0+wlLi4W7ULHzuFSbdeApCWWbuosicwaf8UherEIE9aVxzlp/s
	 6U0vBfsiAiM/sOkHWjW9hAAmkARI+VRwN9tKfYWsyeTiE/8wxbCBu1CDvNgYYHA/s3
	 MlPXdi/XJn+6PUm3tmv+JBkTwCoRuy5K5EdF/H5mq1zLTOfIHVDIReg8NLPjiWHb67
	 EjKMtRjEXXhobS0B72sBKPynXqIAsZR+s1w1DYoaQTyuL5RGD8ZWERl0J/DI/sRM49
	 /jB+Iq4V9HDRw==
Date: Fri, 18 Dec 2026 14:11:48 +0000
From: Mark Brown <broonie@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 6.18 000/986] 6.18.69-rc1 review
Message-ID: <89ec9bb6-ac14-4d57-abfe-9a856663b398@sirena.org.uk>
References: <20261216145329.350441726@linuxfoundation.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="c3/nD6JJ+ZFo23GJ"
Content-Disposition: inline
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
X-Cookie: Alaska:


--c3/nD6JJ+ZFo23GJ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 16, 2026 at 03:37:39PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.69 release.
> There are 986 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Tested-by: Mark Brown <broonie@kernel.org>

--c3/nD6JJ+ZFo23GJ
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmslPyMACgkQJNaLcl1U
h9ClgAf9EQSHdFstxTyZR+tZdLsarJLH35F9+go/HpEhKAf3EK85Lk7lncYzAH7q
WhZ5TentabzeGdzRpoSHVheizBld/xYSsdky9CESSMABnZLaDxyZW/S8fp+2wLxD
7hInFkeS0XvqD/0XVio8CwVZMWpOMTUqMu9NIqXXcjxDl8eDuudSJauKH//yWcGF
dwi4AsqlPKqD5HJsJDwRgYMPEjSXgZaZ4GSDb3DU4KpycqaBeHp4/VksvoVe0jhy
Ijnh7tnBIiyuowvVJJ6wVtL5c7hONqzZi1zQ9A3f9xncULVgE7RmeyydaMDyS+Zd
7YVDvOqaWeK/nYumbQZLEctMketGPg==
=ezuy
-----END PGP SIGNATURE-----

--c3/nD6JJ+ZFo23GJ--
