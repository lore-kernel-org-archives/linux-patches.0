Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519624;
	b=A4tehFanpO8+ZKllXjYwpNrMaKStzcTUmNqp5vzjFFEarEZo3x342WMOQ1E+pFMhkKgs
	 FpPh6l5QsUZ5dkSayP8Z9RoU7hhJQUf1qwbdzwRlBLmdm5lPQFpe3SvB3HSY6heGc8pNo
	 7CTHR7q8Uvd2lQSg6Zz5dCHnV9Lh7feANV7flPsSIIeEc5yv0bvoX80sT4se4WDOMslFc
	 te/j5BD0lrevaY5tTPKEZSdNloXfRYCqwB+7VpqkVci/qf2PdQfYMv6jcTmsYPzWU8U/4
	 7x7/lkHwclVwWrbxzGiAYQOuZ2I8Swhw9TR/qi6MNVADezjRPts0z1Rt7LpFg5ktpWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519624;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=nr3gLipaVqmmDaB2BvhndkKZsLMu9of+ULnk8ihkV3s=;
	b=sADClwnkfnPl8bSsh9JD6Aex1OdouOl9wszUAmscc6YehLPlcfNAg6cc3SN5vIH3Tvsu
	 /6hftsmei+kMDDeqn9y8K/8bE3RcaKH/pBP/h/KZLO+b+jrYk2H9o6RNLENkz5ahBB+nJ
	 7q8H+yUJpx4fpqUmK/aqvUYe7Sq2N58Yfd7z0oE0H4KZEYpsxpmdP/erZGq6GdImIpDLQ
	 vexv5BOJFXTKWzvns4McewOvu16x87W+mCTG6xUou/VrDh4ShA7/VxyPwDr85aS/35Ujo
	 QV+UJ3F2QZkDUFUcr7w8l5qorrggSjrBEZSunsF1leCxXnezrZmY3wpKb/kMz3oazOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=C1dbctyl;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B66606A329
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 15:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40B66606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=C1dbctyl
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B97E3101FEB;
	Thu, 17 Dec 2026 16:00:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797519618;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=nr3gLipaVqmmDaB2BvhndkKZsLMu9of+ULnk8ihkV3s=;
	b=C1dbctyl8XGEy4eYUhcVUnolr7tuaParccUNtJBaJDIqjcNuP/aV0+BW3PSO1yg0D9UPzA
	Ez94+z3jGPl+Yzh00Exzq/C5IYJt0r6Gc1bVRM8WH6mIBJ8CXHq0qeqKBA6oybAvW4CEsE
	/FrRZ09VLIxRTRCelB5xLUa5tC9iZ5jVXqKkp8wdDUqQnJBPLd6Lt7jWXyrap/Cr0G1pcV
	E36BBQmU2+jEhlE+25zTjPvwjWqXQxgFAovIY5ClI1wfNC1nZZgVctzbVfWVlB0NmQLUjP
	mgl7JagpuBIoad0XSl7BfA4XbnV4I5DaGrJJ8B1Y+rRbKT/yEuwuE+oAkxbTwg==
Date: Thu, 17 Dec 2026 16:00:16 +0100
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
Subject: Re: [PATCH 6.18 000/986] 6.18.69-rc1 review
Message-ID: <ayP5AD5iCB0qDmnq@duo.ucw.cz>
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
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="mJf7nqFfQvzfQldz"
Content-Disposition: inline
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3


--mJf7nqFfQvzfQldz
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This is the start of the stable review cycle for the 6.18.69 release.
> There are 986 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

CIP testing did not find any problems here:

https://gitlab.com/cip-project/cip-testing/linux-stable-rc-ci/-/tree/linux-6.18.y

Tested-by: Pavel Machek (CIP) <pavel@nabladev.com>

Best regards,
                                                                Pavel

--mJf7nqFfQvzfQldz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCayP5AAAKCRAw5/Bqldv6
8jbuAKC+FfJZSJWpP/PMdqty1e86jZdfWgCdFdF77trt6MW0eq/pcl72RuBIOSo=
=Mq1m
-----END PGP SIGNATURE-----

--mJf7nqFfQvzfQldz--
