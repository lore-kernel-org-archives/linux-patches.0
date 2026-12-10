Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937678;
	b=H530DyyGRUWUOKVXcTMRozgb1uMfK8IsvjYsF7JDube5HHNItblkGF+BczX67jMvZx6d
	 rhjc4HIcRJdYqdbkOTXVeCKlOtg+yBNEIpkEg1hIfkKEEy7PqQa0H/MZyohsQWkq+N0zm
	 v5bf79KqHUyeyTNIh/96I+Peq9wnfXAyMP9EVcm89NJJlwK4rSuPw+cVYXx4yO+cNzIdP
	 72oGU/g5CjZEHFY/SYBIccPSKPIRBI5yUJcb3ZruQSvpq1mogu0XXAGtGbYgf5Tt72NoO
	 CLYJKASd2DsBKM5NSzqt/bcRAaSyfYg/0ohGTqX150eJcKoyksvWaVwW8S1hVyGrrEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937678;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=TcwxkG0pLIem1ww5MHFxJq4cHE3zCLhIQIIvKxFpwrQ=;
	b=ncB8buMlIAR3d0/elOKVW2RdOJ0vfoh7NB+B2itfNxdbBHb6q0XBT5576hzo88w21xlr
	 15Ga0bZMwbLLRlkWrXMJTPFfT06STfjWM40XDpvaAiQFB67Qorzf1PDIGaCept7NHXzCx
	 IKaWPfsvybkf3V/cK4qtMe3xzjxN4yOoW3CJg7kX9uzMuzmsaLtGP4HB9aLIo9skrc74F
	 wUmOIU3Rtt+vfmZOx/8s4Aoj+MXY1ayRplM+F/JjecC78e22LbE7/GBMjyunUdcimsAQq
	 3hGmZzaLeBSWRCmdusdON58CMNYBNFR2FIuHmRbHYV/eQciMEgLuOz5BqVCXB8tjI3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=XdAkMH0i;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BCBF606A31D
	for <patches@lists.linux.dev>; Thu, 10 Dec 2026 21:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BCBF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=XdAkMH0i
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5E76910248A;
	Thu, 10 Dec 2026 22:21:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1796937670;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=TcwxkG0pLIem1ww5MHFxJq4cHE3zCLhIQIIvKxFpwrQ=;
	b=XdAkMH0ieNBMtztnid2E5PxqKamgFjNe6/m0PPq2zhzN8yUkgmjDHXkdIIFvOacW7BqeG3
	NSvA/1cTtzZhBeISJa2icvLHMOvpYtPHeMdz3YZejUap1eGvvoE71CYd1QVYjTYceMPsRd
	Ux1G1m07YlLV4H+ytA0ZahaNCJBoR1+zXiVQiY2w7t18xXL+Mzkagw2VE55VdNIztrFdap
	mtPymrijRX9R2GJ875/gJMb9gRvp9vuAIVAueaOnUm2oI6IdnRQrVqnE9Qfklpf2QUHlqx
	pT85zyVZ/vrzSkJkh3mSc8UaU2RUKMXU2fFAT4npJ1MipWSpOuQZxjjPBNF8JQ==
Date: Thu, 10 Dec 2026 22:21:05 +0100
From: Pavel Machek <pavel@nabladev.com>
To: Brett A C Sheffield <bacs@librecast.net>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org,
	patches@lists.linux.dev, linux-kernel@vger.kernel.org,
	torvalds@linux-foundation.org, akpm@linux-foundation.org,
	linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
	lkft-triage@lists.linaro.org, pavel@nabladev.com,
	jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 6.1 000/443] 6.1.195-rc1 review
Message-ID: <axsXwYvuOq173gTR@duo.ucw.cz>
References: <20261210134019.829754986@linuxfoundation.org>
 <axqzBHb25p6Tev8v@karahi.librecast.net>
 <2026121002-automatic-undocked-c98c@gregkh>
 <axq--3OK4tVnUPDd@karahi.librecast.net>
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
	protocol="application/pgp-signature"; boundary="62e7k22cfz9YSknq"
Content-Disposition: inline
In-Reply-To: <axq--3OK4tVnUPDd@karahi.librecast.net>
X-Last-TLS-Session-Version: TLSv1.3


--62e7k22cfz9YSknq
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi!

> > Ugh, why doesn't that show up in my builds?
> >=20
> > Anyway, now dropped.  Need me to push out a -rc2?
>=20
> I suppose lets see what others find.
>=20
> Hmmm. Dropping that commit manually, I get new and exciting errors:
>=20
>   CALL    scripts/checksyscalls.sh
>   DESCEND objtool
>   CC      fs/nfs/nfs4proc.o
> fs/nfs/nfs4proc.c: In function =E2=80=98nfs4_proc_unlck=E2=80=99:
> fs/nfs/nfs4proc.c:7115:24: error: variable =E2=80=98cbnl=E2=80=99 has ini=
tializer but incomplete type
>  7115 |                 struct cb_notify_lock_args cbnl =3D { .cbnl_valid=
 =3D false };
>       |                        ^~~~~~~~~~~~~~~~~~~
> fs/nfs/nfs4proc.c:7115:54: error: =E2=80=98struct cb_notify_lock_args=E2=
=80=99 has no member named =E2=80=98cbnl_valid=E2=80=99
>  7115 |                 struct cb_notify_lock_args cbnl =3D { .cbnl_valid=
 =3D false };
>       |
> > ^~~~~~~~~~

We see those, too, on -rc1:

https://gitlab.com/cip-project/cip-testing/linux-stable-rc-ci/-/jobs/188492=
32206
https://gitlab.com/cip-project/cip-testing/linux-stable-rc-ci/-/pipelines/3=
181228770

Best regards,
										Pavel

--62e7k22cfz9YSknq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaxsXwQAKCRAw5/Bqldv6
8oBDAKCgrCkCl8hYKgs6DJKvw412pqOBxACePotynethw3MBoXDnj4ICXXwgkpE=
=8umU
-----END PGP SIGNATURE-----

--62e7k22cfz9YSknq--
