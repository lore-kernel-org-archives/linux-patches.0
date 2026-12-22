Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983751;
	b=SNp/K5RJ1kvAt6T7k39r6Wd4sF/kvthL+MwuoX0Y8OlJCoEXw2mkyvNFxziHuyCMyrnG
	 tJGKZCDNoLvUWe3hwH6QXrOVK9dAX2YCOwe48+7cmmzMxp+z1JmF2YYnUGo5fBsX83uzI
	 yNNlMcCEuv8F9ZaLWxCAaFgXA9qTND+QanMHYtApZ6O0S3CUFgWhdtZRYbJNYdlwHfDi4
	 4I/84xAaWXDtkVb7z9b/OzBI7RlZTyDeAvhSrbZeKd3q/FCarCPZzb1ezIdhM9/slWegW
	 UyoEBZS8OB2aZ9ekfiZ2GcA9fD3LRx2zFqivNqwJNxQiQ8gkmR4c2QluirxRYtb3Lvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983751;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=a974c3b4a+Dl7qaWP27jcaa/7wroJo+rKtbVUnAojOw=;
	b=4YyORWSPFaghBSHeuTmHDFQkPw6AS/aP9PcfonC/xfgwhVcfF7uMssKucUL3QTDfPujU
	 rw9pxWl8zcv542Wp2KtfY3XDxaeVjGHpm+RO5IRGymGlqV32KUt8ajm1DkfRtcsd3nHQI
	 lx7WabXSt+bO0QzxQpLLfQoclZweW8CPjXgGt97wHNZR7L5xzuLaMw3iqqxHIw7Pcffe9
	 5kJdrQvaNjRoeIT0b/vjVGHnkHAUfdxH8uXq8nkr5PjntATrYsb6KE3jg0EhTlK3zP21e
	 jagegwYZjOfF7sI3W6W+NNKOFir9sqSiiheHf6689s6lbIgUkp9vNtbo3dvJO6PuHBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMLJyCjy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E48606A31A;
	Tue, 22 Dec 2026 23:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMLJyCjy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05DEB1F000D9;
	Tue, 22 Dec 2026 23:55:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797983751;
	bh=a974c3b4a+Dl7qaWP27jcaa/7wroJo+rKtbVUnAojOw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kMLJyCjyyFWqkKbIpZl1j1Co3s7rXooOiytllu9b4ycKwsYeWrXy9ykD45G3bABZe
	 A2T1chfpX6F4iqX9a5eiHBpn0aUfRo3AUUo10+ZRJMaBKQS1LMw4nSDQuKw0fZlvMq
	 Gu6ewyqgl4hoUmR/0irY2Vfp/VmetPUB8T9IFgKAPdscHxIHYUGQdFd/oHn1yFyMyv
	 tFdh9vcZHLFJL9FUnCUkiYHE/wp2dW8BPqSd9rSx4FQixALEAewLeeCZzcxEykM7Hi
	 eUVXuet8aSRj75dt6RQz6uH+igGTFhirErTNqHWbHIphNyPMH04+4TH4ofRFg92fmB
	 aCErtrgVgu0mw==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 93CFA3AA9FDD; Tue, 22 Dec 2026 23:55:48 +0000 (GMT)
Date: Tue, 22 Dec 2026 23:55:48 +0000
From: Mark Brown <broonie@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 6.18 000/336] 6.18.71-rc1 review
Message-ID: <3d646393-088c-4cc5-b0d0-489d3f61e9b6@sirena.org.uk>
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
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="k8XBKf192l0tE0fg"
Content-Disposition: inline
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
X-Cookie: Phasers locked on target, Captain.


--k8XBKf192l0tE0fg
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 21, 2026 at 04:49:01PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.71 release.
> There are 336 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Tested-by: Mark Brown <broonie@kernel.org>

--k8XBKf192l0tE0fg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCaysN+wAKCRAv73Ows9A4
id6uAP4yZfiRMzXovHkTHEE+4yQgH6DqupGTIt3PVuHWECGo0QD/RojUeyVniCxo
lSK0o5GVB+jchl2tUsv68Ip5V+JxYAw=
=cabj
-----END PGP SIGNATURE-----

--k8XBKf192l0tE0fg--
