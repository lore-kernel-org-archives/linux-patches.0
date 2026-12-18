Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603547;
	b=b/uGQElgM7KcM811DvAy67CQTTjzz/+wZQJ7s8Q8TCgfqgxO/KILnRrGy0BDxdw3Szi2
	 GTtA/RK8mNgR1o23AH9Svgq8lKfmUQxmsbTr6Bbj9LDE5oEyLw+hSSzelhPZhIfJaBuB+
	 5op2u6tCyFEEEABdMJYn26IAcL/TzTL7C46Z4blQz9uVDO0aIMtL/vWWYG1v/NmO/tsqy
	 mfhvozLLFVpCxnB8rL0pnSYI8JS5T3b8+YyxHEkd6vZFn0uFgOhm5q6MMvIzaUZmtUnN4
	 oJhSeLOVmWsCcGMIFbj6xGz6Cxz5lVnJACjzO5UPRAWNOmv/2y5Z31UeCV1OeZUNzog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603547;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=v/KeP4uG+XKQEqormdjkletGTp5PrjvDvxIuekUV7ak=;
	b=478KxAvi/JWEZ3XXbJ18SeMfNpvFX8NDioZ+txtPIk7DZCD7j/0/vZdLfc1qiJh182AC
	 l3k9uQMyZIDa+FImQ/dqdeTpIHEPS9ohJdjzLXhgSlkMLJdMUMEZ+kvsSkaulcvVTc3Ky
	 nZ9ISCk3T92SPcEZHO5VVtqnYSot6Ead6fzpfhMuWK11eAPlugmGcW1TsdzoAfXq8Dyfv
	 OQypv/Za2asbQ1yWyq1Uvs4S63c0BJ4Dk7HnDr+sHhySqvsy2ZoMWATstd4STF1kwewmh
	 rf5PCotMnrQPkP4MbhfyX/VGtHpM5xxc6jnkfm0Bzf1WGLXVbYnDt5lGNv+o+/PQ2hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLTwRctg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2FA7606A32D;
	Fri, 18 Dec 2026 14:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLTwRctg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C321E1F000DB;
	Fri, 18 Dec 2026 14:19:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797603547;
	bh=v/KeP4uG+XKQEqormdjkletGTp5PrjvDvxIuekUV7ak=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mLTwRctg8wr7jjIMzAI9jIGMeSmybGds83F1+5rEDc7JjRZc4I6C5aav44yrTnYti
	 1xNre3P9wGJSLFNk9k0yArB4hDJib9BT3npu9CrmBXzwP497Rf/l6hOeF04OJoV6kt
	 U16nDjcf1tfx91xdUjtvNBLmv+bg0ztgTAXm3Uo0/SPUGm4hLMfcdpxY/taMjHclWx
	 2DYcw55jdpYyIkAwBc+ZAG8VMWqwFrcHzRFasdGr/homROQE5DSVAbLMSVepvcl/8X
	 LNklq8uGkawKpfCIW7UjRwZ/fESxSSUY63RU/K31gFqJl4D6hxKUIV/otYjgiOQRv1
	 QOsphWMEMc5Ww==
Date: Fri, 18 Dec 2026 14:19:01 +0000
From: Mark Brown <broonie@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 6.6 000/631] 6.6.166-rc1 review
Message-ID: <4ee8a621-268a-4d8c-9080-da913f861f61@sirena.org.uk>
References: <20261216145253.832805489@linuxfoundation.org>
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
	protocol="application/pgp-signature"; boundary="cj2LN2e/N8jokskH"
Content-Disposition: inline
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
X-Cookie: Alaska:


--cj2LN2e/N8jokskH
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 16, 2026 at 03:42:56PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.166 release.
> There are 631 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Tested-by: Mark Brown <broonie@kernel.org>

--cj2LN2e/N8jokskH
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmslQNQACgkQJNaLcl1U
h9DdMwf/d8RRTfVIqNwynmMDYXwGuuwPNsQBNABknUVVVAe+9lEGAV2ZNVAUqv/E
8239cE5HMT29KVjq9YmwtgswTfXiP8hzviMdr5Fv8bcERJWV3Ri+3WRJi5AUGeD0
1/WGIQZ1YRDtyiZKQJgMobf1uvNzvXNcjpZUbtBd2X7bbi135XWPmyrJYWfiDLBB
wQ0OkE/lhKLl90MtKdMwQdD54g3/Pw01avjOYF9UxQsnVr8Aw+UxUuApvZT0ZWIa
rMzC5VyltOYViQOjImKFQ2zWz8vdoAMgAx79pHhBBLh5cVUYY5hHU8oMXlt3GXsU
+loh2dQiz63cI2tF1Arj/nyv0oBy/Q==
=xsoF
-----END PGP SIGNATURE-----

--cj2LN2e/N8jokskH--
