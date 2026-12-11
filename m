Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024658;
	b=YHGSmWsqrxAbdpui3nn36wawBVLqCKeeWprFlGvdrQ23DIrVfWs5ySB6Q4Oi+2RAJvT3
	 6KulK2JuqH+ORfaeJz/d5LEza3vv6xJyKMl4qtwlIeHH5WsCaSG5QGaJwBFymx5dxwpcz
	 UZrO5poPoXNyVx7SAWJCRnUU5CJAdn0noe17diKjOM/cS7VhPzSYo7SW0F9m4YTk3k3Ql
	 KuCWY6xZ4E9WRnJy+fMrWPeThYZ2f5bchhca4KTpdMjP2zrL7pD2fQZl0gvTY6GdEG5NZ
	 +OJ2N5a9ZC/7V58Ru7tWSWwTm90k9PStx3jZAzxe69pWUP/r/O2SFez76pCE3rMmtvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024658;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=t2qd5NgtHvOVTX9qk/fro7DM5M6RR6Ve2u4HJOumoHU=;
	b=VQrx7Tgeb3FnSS71CHkJuYuf/ew7wEFxc3ybPgVIWh1P4ezhqM6eqg8f2B2ninQ9iued
	 a5tJuiKufG1nwkQypHGBfKvIOJgWFTUwoQc84VB8HxJM3Kp4wxziLF/sTRjtyeH89FiaD
	 EGv2d4KFdtqwCRWoOFUPC2Y/Z1spjJbkg0ObVw1V+RR6wJByhJOYbX/05NOpkru+cshx3
	 dIFDVRBh1mXZzh2oH8YBKqF/HZOzVCKc5TgItesNV3EVquVxdCawEbQJMce875XNv1MdJ
	 JKGb30sR29Ee6YnGhANPAalhZ5kGCi36ASD7Fqece42Bnus/76+YBeJuTKqZn5nyNyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=X7I4GauI;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97310606A31D
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 21:30:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97310606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=X7I4GauI
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DBE57102794;
	Fri, 11 Dec 2026 22:30:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797024651;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=t2qd5NgtHvOVTX9qk/fro7DM5M6RR6Ve2u4HJOumoHU=;
	b=X7I4GauIPhVhgmeysuhH8nQ7BlTYV+hSOQskhdjbrGRAUz1EmbVITCPmzI4FNEthfXWtHs
	3egQcsobMVWK2UC+MtsTHfNNBgFNvdY3g6rjvjTMP+/DfBkcB/NyPPrT5VRmv6+yvKIPCa
	M/BDe0+2CDl9PGtS5kOZhFn3uA/18D2aPTroQIZe0LvFR+QlltDcaQz+WBDmcG6ql6uxAd
	mqar5xJxslngEyhDsBwt5xAk9gbeU6S0JO5ClIQLHqqpiUQdGecKHre8Rt2wTrWMqt77gP
	P4M33IAaqGB7Xe0df0yTd0myzQZ7ltDT2LqfyseNIMDIo5dRhPGOsvkWSmn6RQ==
Date: Fri, 11 Dec 2026 22:30:49 +0100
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
Subject: Re: [PATCH 6.1 000/436] 6.1.195-rc2 review
Message-ID: <axxriQnHv0mgVEGL@duo.ucw.cz>
References: <20261211105151.464985274@linuxfoundation.org>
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
	protocol="application/pgp-signature"; boundary="Cl68LXfeLskR+zyW"
Content-Disposition: inline
In-Reply-To: <20261211105151.464985274@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3


--Cl68LXfeLskR+zyW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This is the start of the stable review cycle for the 6.1.195 release.
> There are 436 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

CIP testing did not find any problems here:

https://gitlab.com/cip-project/cip-testing/linux-stable-rc-ci/-/tree/linux-6.1.y

Tested-by: Pavel Machek (CIP) <pavel@nabladev.com>

Best regards,
                                                                Pavel


--Cl68LXfeLskR+zyW
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaxxriQAKCRAw5/Bqldv6
8oLmAJwK5D4CmLtk/Z/RO17kko2TPWAfXgCdGBJH+NoLIzXLzwVkOh3Yf8CpK7A=
=l2Mk
-----END PGP SIGNATURE-----

--Cl68LXfeLskR+zyW--
