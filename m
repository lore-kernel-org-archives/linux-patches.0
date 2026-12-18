Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603232;
	b=Wb6jltguK25zq3aNUOdZoY51y0oSB9aihkovqJIDrUfRm1QIKiWrR0P7LqOqGUpvmpyy
	 enBhd+te6X/2qOEowGl1uyr+uLUIf0to0mCUo4uPu4UBOyYHAKFLKsWn1EwMLMf1498iE
	 x3Iy1hENfA6IlACwS0lxQG/ZLd70HCJQYu1Yo1CwIN3Rji19I+PMR6CeMhuJanfJpZB9g
	 gVdyrOazLOzvhhksUuN6AYy6nR90DUb4rhG1a31LPurMXr75fFPPwFjpEVqJH23qTNv3+
	 7ZyjEBuB8my0ssbv7QpPadyvn7Rq5H6AqKcefafAhotOY8mXKp/183jBlfTU18IzezA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603232;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=PNm3rNw66PmLF9cuISr5NuUekLmbwfzHXTneVmm6L18=;
	b=BYiMopl0rQgm+Uy3qgeYjDUg75d/ZCjLS/q6YOVwt8weLFQKlGIbmVAw2XXQqR8xBQwh
	 nH+0FiI6SmG6fPz4QbRDCcrGLa+CmrPwzvWiokBZ5YL47IyOpkv3ywob4llrVuEda2+4C
	 YlluDv5JXLNnhlsBzDnSAOeKX/sDDA5onaP4ALV+al8Y/knkojsPu0jvfcieINcP2ElQF
	 jEDcdd5jDyE81B2uJBjcotqkRuVQ1+naWnRFUhAppolFr/Mom17zARmXOLMo0fIFIwsFH
	 zJUr+08ftjb6bzpEZGjFGANurTSZu6myh0zIRqf5COWjBwR2I3VDZhxA79jyuWZIGYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5GX5y9L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09DF7606A32D;
	Fri, 18 Dec 2026 14:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5GX5y9L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 207791F000DD;
	Fri, 18 Dec 2026 14:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797603231;
	bh=PNm3rNw66PmLF9cuISr5NuUekLmbwfzHXTneVmm6L18=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M5GX5y9L9L7XvtIF7e0HVYbatj8S83iWqpjvlO8Z+bv45WVeR677kTgFZvEfQatEM
	 ZqF4kDXfTA5MJB3WV/UVpgt30NVyiFLI5QKVPgtzcPw2kg+ZbJ8TMyWPUYg7cd34Et
	 Qbu9FtVrTbgOBI8ZQYfAsunSSu+xvvQ5hfTvMgbD6C4Io32on8R5SrdVT8wgv66ziB
	 tmPv6spGXojmxi0PwuNr4ALXISxgzMtxWjD/Kz+DCyWdlijiZtDMEZXOFcbfzVquAN
	 xfNgXJuk7MnvcvIJxkxpnTV4yBP6qlm4KteKCgxBpNeVsOna+p6Rtidcp/yqMOCjv5
	 yLxm62OX6seeA==
Date: Fri, 18 Dec 2026 14:13:45 +0000
From: Mark Brown <broonie@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 6.12 000/747] 6.12.123-rc1 review
Message-ID: <44897295-836c-4513-8fae-eb2b2294d3e6@sirena.org.uk>
References: <20261216145305.510565757@linuxfoundation.org>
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
	protocol="application/pgp-signature"; boundary="39NNb/PgTpxmYMil"
Content-Disposition: inline
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
X-Cookie: Alaska:


--39NNb/PgTpxmYMil
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 16, 2026 at 03:41:10PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.123 release.
> There are 747 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Tested-by: Mark Brown <broonie@kernel.org>

--39NNb/PgTpxmYMil
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmslP5gACgkQJNaLcl1U
h9BmFgf/blHOYNWUMoa/Av0qycnbodS5/8S+eHzCckEan30jnuR0O6pt5g6/zw5t
1qd4zcl48c5yOGp5LjTkItw6UbgLI877cXUpdLk4SXYu2GAI931Pw+oFcD5Wl9BL
GZ1thwAA2tzdjTojB+EXOIuXYxtP7F6x/kDVtEWibdgFZjg0jIGprRe+blZqHKTI
r9BWBPTQNhZvVOnBXO8/66k/8nnlkMHO7NSWtUkvuN8rZkl7iiDj5H2NlKMhCgO6
xcTdUP8a2xAz/SC013ls8T3KAmMQ4qEZYKUgpRrhlvEEGrgbyPlu4LhwdpmFlgIN
mBXZgzm5Yx1wnbirk6u+XLyfduTqGA==
=xNDz
-----END PGP SIGNATURE-----

--39NNb/PgTpxmYMil--
