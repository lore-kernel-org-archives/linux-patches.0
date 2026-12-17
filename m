Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519753;
	b=M0WjRigbofv1DOWoKh88XIhrRzjjV53afXb1xjG36GuRMgpNXmPLvvnZoBaMH0/fzXN7
	 rCCeVPAg7I3Dhh1WTzq7YYsvuS0zahIbEWu5qw2GZsh0LnkDUT9/I7YptorVECni1Nznx
	 PQ0D4DuKpru2LlLeKEFTgZs08TfG5b5meLfwhFQtJsP29zYy1RVe3kYRg71MUJRTo8XgP
	 +L7H58LMmr0BvuxTOnZiczGLZT88ZsS+WX1oEqgwMVI4jx7SWOtm7HG6DYbDKbUOHoAB9
	 O9MaEBBxw5BC+43BGTTJJrLbjWf5zuYsrnCxUiEJCLkAxRhwSPfnqMQx2RsVXnHJ3fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519753;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=im3CF1Odq4jcMKOiBcGcuoXZSuMMCdxDsBQ3wuGQzKQ=;
	b=cVHtIariod841iobUd5oMr/IS+39RF00hny1DulEvp9cIYOwY+j+QtKEVGYLMot+XAcu
	 pz+y/gFuNfdBK9fq4HA869qwgHiWypJIk94sKsl4KlHZ2ymwO0mA1gKwrwRReP8yjGWht
	 v6xrojlaTsIYLWYBfPfvEg6MVbI1BbIAfEQh8lLVpqTKfGM5p8sPIRbiy7xBAyWcUm9wc
	 Q+jg+wdqhaZTFGIGnaPHmTocp1tnGd0axlDmhI9XEXU2v2NQ9/JNWGiw76b/ekXBusr2O
	 ZuFOYwVsAZwpxslsW0dniNS61IJKNs+jJT1VCSRY5/W5CpJuU7mbDOXDt+egN8Gyarg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=IlTiERL+;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB1D606A31D
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 15:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DB1D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=IlTiERL+
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CD97A10209D;
	Thu, 17 Dec 2026 16:02:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797519747;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=im3CF1Odq4jcMKOiBcGcuoXZSuMMCdxDsBQ3wuGQzKQ=;
	b=IlTiERL+F7n6A9WIHf3E/V1S9vC5tD25V/cqmIomebCiitc1SmE3LiM91ZHK7qcXtbubJz
	fPUbn9+nYpTGhyIu/8kOH2C+VYS31q/B1+/YxEKP3HOUUh5imTKmHNfXJDpT7Uq6tWMyOY
	BSnC5rVf0cckq0+I+sGo4Z298cTcVxXXWAXoJtDdaat1uCLbY2fESchRk60GcSmgSzuQDN
	B0sJD6ucGHEadIek5DamR4cvNrN66iMfRTUckMPa30ToZajZ8+ZIIinGt+Rn5VbstfTtqA
	FBteZNK9rEsA4vHZ2SIv+1I6O/OVUV5wJ4qc0PogQnnZRxoRwRSJhxfn9DGyJw==
Date: Thu, 17 Dec 2026 16:02:25 +0100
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
Subject: Re: [PATCH 6.1 000/540] 6.1.196-rc1 review
Message-ID: <ayP5geWS2qwAvw7L@duo.ucw.cz>
References: <20261216145245.998752809@linuxfoundation.org>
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
	protocol="application/pgp-signature"; boundary="7bl7pEUeG1vLQFTl"
Content-Disposition: inline
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3


--7bl7pEUeG1vLQFTl
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This is the start of the stable review cycle for the 6.1.196 release.
> There are 540 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

CIP testing did not find any problems here:

https://gitlab.com/cip-project/cip-testing/linux-stable-rc-ci/-/tree/linux-6.1.y

Tested-by: Pavel Machek (CIP) <pavel@nabladev.com>

Best regards,
                                                                Pavel

--7bl7pEUeG1vLQFTl
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCayP5gQAKCRAw5/Bqldv6
8slkAJ9EXu8PG+Bxo//Tgf8HbYSdZZNThQCbBiISUvkk+tjV9Qyh8PfmFEwjnqY=
=jBPP
-----END PGP SIGNATURE-----

--7bl7pEUeG1vLQFTl--
