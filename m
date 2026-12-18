Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602863;
	b=FsBT9nMkZgMMh/vcLxnNLANi9n4ZzNXaGWK8JqKAnmg3PiPJxhjbjH2txxJbG7mt1Xpp
	 cRfTWvwViPXgfWeFfls8jxxtzhv8B5kpgz4h/Bve3AxWkyyif07uM0BtUQPLX2sefa2do
	 gOoxyvD6BuMtmie2B8txYHK5Bk4CtlKrPyFvehGnLOE1afAIDcoUdPQacCaSpEJxXM0kp
	 OTLBOlkaCQ3yKmo/fLjqKRt6hlTb2Ee1PMAeH3hvW+FdPjdSRFoeRsv8JpDBjZINDnsu4
	 yviB2dHggzj7iIiE8lRHwCQrZg8VDXgFD59xHPuwG238UuaVqwdZJOmKPN+AJG6dxTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602863;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=auFQ9UaGPtj3wYnpevzj1YXJF/0f8QiS0VO75U2vXlE=;
	b=R3Cuctfc41FIsJ/71irJABn0JlWNiEfpph3BgTMgj27wAfC3Tv1LPluYIoImRG/jE9n9
	 pmCHcTGeSh8dSADmPEc/kq7rKmUBvkOQUeTST1WIOnKb66Z2qEEBnEiyTA9Nz4bJKGe+1
	 0OAOhCfGyUeGd7gTB1LwS5KjuwOtKvY5fsziww9UyyQI4EAEvuLty0+lC80eOcBC4Cpft
	 0Ir13OMj8NO8cG/RvNuhxEW1hfk2FcezugzbYEoeFahMWHcvXfVMg3ps870iQ6Gp07Nkh
	 eAajqzGN47JOvvODXTW74uLDysf/o5oN14SPOVqFJRAdRodOcdjfzAmW6BSDMX2V5gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4V8XzAQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 724C9606A32D;
	Fri, 18 Dec 2026 14:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I4V8XzAQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7061D1F000DB;
	Fri, 18 Dec 2026 14:07:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797602862;
	bh=auFQ9UaGPtj3wYnpevzj1YXJF/0f8QiS0VO75U2vXlE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I4V8XzAQe6CXgq8rhSc3XNYlOSvyDvTdM0NccMmnx8ecpR2YKcxIbG/NjGwz32cs3
	 s1vho765XE+nYEwtqhSGZ1XBI/EKLzIsY19FsyzNemsPJURwGpgSK7AOIDLmTCD2cS
	 QM+8cD2+tKOlu0l5JxzOIx4jizzvK1Iitey1HgBFLod8LQymeJVfuuG06J3kaRN/dE
	 ug5OkMKfslaL8CxQr6FnDz4oC5VkUb+h/GLWamIVza5rB45/YihwNDBPKg8dMuC5c2
	 TsA5XQ9ZhluzkFJwdKcQf8qHAFt3vl/Vnx/u8A9y7M2iW6mFgFsufjyaxgF40JTMKq
	 v4WMwcqq9UdTw==
Date: Fri, 18 Dec 2026 14:07:36 +0000
From: Mark Brown <broonie@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
Message-ID: <9b8d9294-617b-4bb7-8ef7-352801c6d540@sirena.org.uk>
References: <20261216145342.712504757@linuxfoundation.org>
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
	protocol="application/pgp-signature"; boundary="cnOjTGJPlwbDE3jj"
Content-Disposition: inline
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
X-Cookie: Alaska:


--cnOjTGJPlwbDE3jj
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 16, 2026 at 03:35:41PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.10 release.
> There are 1124 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Tested-by: Mark Brown <broonie@kernel.org>

--cnOjTGJPlwbDE3jj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmslPigACgkQJNaLcl1U
h9CtRgf7BWtzIHVYr5VgHE96SSS8a+D6bU/Cf6/akyYTg9q57SEEY4SWTlXrU+YH
y5Lt150se6C85J00nvG1Br0HTHgvLgPquvnBCYy5hxSn36nBhYwRf3CHrLwZLSgT
qYyaffFNpm7+D+EK2Ho7ixOAmU4ksFihIIy+MGGTcnBVUTkWKwPanTjXPDVc37pZ
bBzgZjS00IsuSq6MmNWyXVtLK5Wc+hZZWe5bhsxVGYjZW+O9rxchWI1Tbkk1xUHy
O2aC3D1yTPf/C03gyU7pbeqQXMlGiYOi0EtkSdlFRP0iMFrmDMn6IMAUHWDUtiNH
rA3dG9n5tB4pVw+hSTrdwYlUJkkbsQ==
=1JNB
-----END PGP SIGNATURE-----

--cnOjTGJPlwbDE3jj--
