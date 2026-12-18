Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603666;
	b=mMBbEK/ZWVcEwLzY6MSLc9rk/HMoaMIJFY8QtWOaubSDBisCKtbDuMWejUEhZzbChn4V
	 xXgWRNg0cli2T2vSBxFS56i2D61G2aGc6i8vm2TCgEfrhzrL5wwkDDCuN2v5fl9betj5E
	 8hkmN7MNT7eKttlHqQLJLxqbnQhanef2wfTbsHbSwYQiEMWn6U8BCwHDRJ7MfraM+WoWq
	 lha42E4/IvenKenBwQhDZAJ7iRPGxGrQSbU2KtJtBuakW+4PHexnEb0y+Uus9ZF8qpprG
	 zbLVuEaMzY4uszLyzlXYUxHkKgwT9cH+UbDWlOgB/WtfMrkA3mgGtCdfHD18e3u1rMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603666;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=mRHblhVj/k08UUBGjzKOa9NdkQsvRmvEbTAZ34MwC1k=;
	b=jYwICuemEbK1q+Q6Fll5h93HOn1Ip5k/l/ETh/fXECcNWKz4movCWFSALihpqgBxPFq2
	 ZDyPzQReDRDQvQkZoBc8kEJuSn9e5HxNW6bcxaXRQ/1RVQffsPl7Phbssa8lQPVE3Tpja
	 vfvj4ax977DAXzoZxo48gRICq8T/a+fKIJ+UWu5x1PAVWdqAgUrqeQHrfcfN5uzmCSqxL
	 YAaMrhLoSPFnm/rBLY01OWbdyvBSOXjey2xjLVBh09rGIpcW11JTlphhJdFY40Vq43Jte
	 rIoOcpXfhW5cfoP4/TVcA5EYAQk4Y+Dzh3VLUOfdHgDIFXuvKFI6/2JPt5Tvy7SPFTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OqyqNT2R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF47B606A32D;
	Fri, 18 Dec 2026 14:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OqyqNT2R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C37921F000DB;
	Fri, 18 Dec 2026 14:21:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797603666;
	bh=mRHblhVj/k08UUBGjzKOa9NdkQsvRmvEbTAZ34MwC1k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OqyqNT2RCLVBk2wrZb8UuNkBZb5t+nSAs/We3/UTocc2zRyyYpVXbmx1EpcjcC2V9
	 Cno95L4NyAS+KNAfT5yu6Ig/CvAOh2SITInGShcNhqV0ocFTrqaN3yZdX2X2QO4THA
	 ZVwon1AbbumNp0BtgbArnvbrMeAangnfiK8upnage23iBj33dftUuMC4vGYddWRMmT
	 IEP6eVOx6HbQrkotS9p6sGdnijMtzBX+p1UVVs4vWpGdcsUqaK2di8mvylwXV2oiUC
	 UeEnT+3xGAVHaIZGcHtQd1hRUIiAVxolx04NBe0K5kgSuebmQEla7PYp+uHEs6QC/v
	 88yIJAINGeQ2Q==
Date: Fri, 18 Dec 2026 14:21:00 +0000
From: Mark Brown <broonie@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 6.1 000/540] 6.1.196-rc1 review
Message-ID: <09a03928-ff8d-41d7-bc3c-976b9cd6d0e2@sirena.org.uk>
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
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="LRUud/1beZOrVwzm"
Content-Disposition: inline
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
X-Cookie: Alaska:


--LRUud/1beZOrVwzm
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 16, 2026 at 03:44:17PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.196 release.
> There are 540 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Tested-by: Mark Brown <broonie@kernel.org>

--LRUud/1beZOrVwzm
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmslQUsACgkQJNaLcl1U
h9CNjwf6An5twg/dJSfUerOO4AudcS27PVri8RrYthI3qZRuypemK0FBHpPvapcE
AQtuZ+R3fy8WYVhLw9biBSFmL9I53Ltya/iL1vVG6WH6Es84IxjW9gkkVHbrSlbf
tKZWu/nxOXdV4R4AmNDvoG+b3P2BVokEN7gyc9VG0k2m2kjtYQ0xTxIPY61PPQND
cnM1KF+lQJNTTZkhPb6FvXtSHJNLkJl2gvDe9UiIIpCycSR8OVxv+oxkA9YkVZk6
dffGVM5GYRs510CDvBaKBtc9sOb7Q8658zLeqrgVNkPCoU69wpCjCQafxiXMzbEd
19WDSbSP6kz2/s3ZwiqHHZ4O7cf5Rw==
=WNOC
-----END PGP SIGNATURE-----

--LRUud/1beZOrVwzm--
