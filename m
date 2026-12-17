Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519729;
	b=TNvnE2oCR2O1ihb7igzUtZCpD0sjCpKtll8PcgYmT7SbuLnYQXaSpIdTcPw53VtInnEn
	 4PFgY0B5DZNiCUA4p5bBP946czh0XLP2zkoAMmvE5RI7E8ThFGMO2KIE0JRssA3ylyXns
	 x5FD8CEOsJPWbu5ETNyaId4lGfOW2IKdyfTGpKyOb2/GvDO/IdTcVG4evBebLtWIYqkCM
	 YOiFdcvjacQtW/cNaZPMBvjBMmVd7jdpfXBhiQag0Hc+pcBlUj1IFIO5z22HFld8G6Gy6
	 53irOX6RX/0YJDX+NhDLf7dHCEshxq+gYL9mRYfp2L/EOZjIx2O3d7nHtGjFmnYh8AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519729;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=Yf7f6UB6KoN0a4wVCMKa8FOdiblIEB8U3Em+70+Egx8=;
	b=yp0ZwqNfJaeE6IMW6K/7XuSN4QUguPWLTPjGbmbuRUG6bJAVl6EMR3ElSvmT5pzrf9Ci
	 YR/rornxbAMg90u/wiOhNh+vxZksM1BmDxbvEeyoa6Kb13o9cj0uFE8uVXeW9uTtuVIMt
	 bbDUhOLQnSFwGzgWXrsQi2zISaxknPGq1JcexN83hWqlzTLTmDYjoqfu37/v/USGKhIhC
	 GOAXfgmDtcR3CSZDaLr2qLBtVvMEPSJApy8pkZcnG3vX6VxDntCQWgmGVj4ZcYgdJ8DmA
	 0We/P3tlJtkyFO6y0xTzGkU4HJ2mSws15mSJjC/ZLcyyN2Mp9q0eZNbUo715blaX/zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=iOZ7coYd;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA0B606A31D
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 15:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDA0B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=iOZ7coYd
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CF876101FE4;
	Thu, 17 Dec 2026 16:02:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797519723;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=Yf7f6UB6KoN0a4wVCMKa8FOdiblIEB8U3Em+70+Egx8=;
	b=iOZ7coYdIMO/jIeY1zr24uGzUGguv+EjHIZdCyZpOldpJsEqG0ZhBuw3Lo0YZBV0eV8f/F
	YaLmg4kybioMmCNAsNHS0250Dvq815yRzRWSK/MIbMS/MU5Os3kazqZa4axJyS8DvfBYy4
	v5lvka9+FHYxWgsIRuKIHaf3nsKz/uleSmeuBQRvtCM7QXBuA9sRdkbJjQn9uaG3FUYUfT
	7mi+og0qaFeBPURDnOR7tHEcq9BdESVV3G32SNeCA+LqjQW98Cc/kDJcKMFYTe+TgYy55a
	lY5psC2jSq3ECE9HVl8pwahgYw5XyC8vcQSYi+degQ2n1PWU1V9kEcrXucOalQ==
Date: Thu, 17 Dec 2026 16:01:59 +0100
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
Subject: Re: [PATCH 6.12 000/747] 6.12.123-rc1 review
Message-ID: <ayP5ZzQrcJ8QmZOd@duo.ucw.cz>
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
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature"; boundary="JPi/o9YjgRbh3Odw"
Content-Disposition: inline
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3


--JPi/o9YjgRbh3Odw
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This is the start of the stable review cycle for the 6.12.123 release.
> There are 747 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

CIP testing did not find any problems here:

https://gitlab.com/cip-project/cip-testing/linux-stable-rc-ci/-/tree/linux-6.12.y

Tested-by: Pavel Machek (CIP) <pavel@nabladev.com>

Best regards,
                                                                Pavel

--JPi/o9YjgRbh3Odw
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCayP5ZwAKCRAw5/Bqldv6
8rCYAJ96330ZbRaHmsnJS8ceAqEQfGRIrACgiNiqHisSqtdogSzHPSuIyYCFb+o=
=XwcP
-----END PGP SIGNATURE-----

--JPi/o9YjgRbh3Odw--
