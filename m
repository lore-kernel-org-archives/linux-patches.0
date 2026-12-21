Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887816;
	b=xiAif5ec89P9112NbQV/jCqnYr+S+OAFAeOAlSogwskwKtBdR7T56I/n5jhhKSW0+6Vo
	 a+/4P4H9zG04YOfQ4KiJdbIBjp4o3q+IPRcaFKN3/21o6cYk4ipjriWZn3EXcjbcWsgrB
	 BvB+DB8zO/x+i+qkNqJvmYti/p85tz8Ya0Wwc4B7nFJ3X4pGOpTIdgR2yYknN8ruOUmrx
	 R/HP8cRfh9IITecpBvD6JxZr0ChMwxJtALbJYbHTBcqPGTpcfnRSMayJnZ00s5NxCqEPU
	 mFBn0ECYxe5nZr4dqNlJYmXn6qbekdM59KtqDtdRUMsxrrRoVzamEjjS8EMCvT4TyIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887816;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=lHhhzfLsQ2BNelVD5n0lZ9HaAszWE2ppZ1T3iDVms3w=;
	b=zbdmnGoBYIqvx927eBgs7PVBNxzCAznojfjk+GJS9OqZmV0sznTS3bDxKLDO+SAs6zmm
	 GuKzygR5zdPBir2uqirdEUKtypFYrr0fhEHmgi7fllZr+iAPFnIxdB93VcA9siHiSyMLs
	 sv9MRRQKqggNnjgYXD5xP8khXlCr8klahGNcfOlZqpNx5bIU/Y9oXUl75HF8EjV3eCTk6
	 TIva/+AK/XoCa1vNbart39Q9XjembeJe+Fmo3gmboiE2ztshPJCTIwdVYIcWyVN5QqYz9
	 45XHQJ79Dv90Qj9HQQv5t472Q2q7wLiU66jtlrhUUlGRD/fuptHOiOVrppqohxzWRWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=aXF3mHw1;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA228606A31A
	for <patches@lists.linux.dev>; Mon, 21 Dec 2026 21:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA228606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=aXF3mHw1
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F177F111A11;
	Mon, 21 Dec 2026 22:16:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797887810;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=lHhhzfLsQ2BNelVD5n0lZ9HaAszWE2ppZ1T3iDVms3w=;
	b=aXF3mHw1KPuJVDQvxRfcb0g9H6+p/E5158qkzNKULz6aT8riZpN/Lr550cSbqitUAenDLD
	eK+j2tehQiQIYmQy8bSldTe3k+pISRqGbKnWs8lSW7nJczijWch+mg9OM9LeLgVlYbVMd4
	HbtrP5Or6rpaD9VZkkjwdciAlZ5q/g+j7EjInodeBJC+/x503B4xs8T0RMixtHUC2KpX52
	mfVfvEqUbUm1hPCypb/9Fs4emedY9SaqO2z49wfQF+GVKylIUp6xIRJIq9kCUfUTgL0GUH
	kKUU1g+y/YDcW/rQoC6zZ5X5qeIhZ5D64uGGIyvIQyTDdMaxRM9lPvvWU6oKMg==
Date: Mon, 21 Dec 2026 22:16:47 +0100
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
Subject: Re: [PATCH 6.18 000/336] 6.18.71-rc1 review
Message-ID: <aymXP3HhmMNOyIXU@duo.ucw.cz>
References: <20261221155103.306125005@linuxfoundation.org>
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
	protocol="application/pgp-signature"; boundary="17i9CGZVRu68nr95"
Content-Disposition: inline
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3


--17i9CGZVRu68nr95
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This is the start of the stable review cycle for the 6.18.71 release.
> There are 336 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

CIP testing did not find any problems here:

https://gitlab.com/cip-project/cip-testing/linux-stable-rc-ci/-/tree/linux-6.18.y

Tested-by: Pavel Machek (CIP) <pavel@nabladev.com>

Best regards,
                                                                Pavel

--17i9CGZVRu68nr95
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaymXPwAKCRAw5/Bqldv6
8rB0AKCe+slMjI8Tl188tn1tasz41PgBxgCcCh+sj89BUu/+1Vn6Q/fNgVz5UNA=
=L+Lh
-----END PGP SIGNATURE-----

--17i9CGZVRu68nr95--
