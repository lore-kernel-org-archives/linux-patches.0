Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519665;
	b=IHnPisk5UjIbhg04dY+9RonMTo5QRhBWzWuB+f4UwsRg0g2HajQAYyOZPchNQyF/32In
	 +X7wRX/o4+8CU74nwZ0tIzVodhiWI9lRgZ2bX/mgu67k7gtmGstv3VH1Rah4/6/zgr4L7
	 PqkpI615I8UrKPEDO91467qYfZvSKkZvKtQ84tKFEhXUnwCNJczJusvQe9++kqIrtx0He
	 T3CVYJO13z1Lv2e1dhYNCT/eV66HMTbKt88PhR53ZPJP7yCdjDDFikycIpvPe91U4g7g4
	 Vy/nux2VqQdm+/nkYHa+BW3RzpUecSnGhVLyYo54dhoDXNL1hB+vytCT3QplMpBOiAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519665;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=rxuU2UK5YgnWQ4dQl4+1Z9wOpWM+pv0fXFGVWo9st94=;
	b=nWTA3ijxEPcQICOZvEIdBVkJybuwZgQ+RJu0Vd8Cpk7Skm7of6UVdfz+D9207ovCMeWV
	 y90BD25xb+agN5guaJ7rbDV6uJaNFLy8INmRKXcebv5TxsraOMDAO7FY9+XznNPUFLdiw
	 Ik/W3esY8Z/cpjZ0SFYQUWuoon4Zsg9IKPe9AJNeGSp9mhzQKg8jv+b0iAFeKjEc5VBaJ
	 36l3z1dlqIF8l1zxoPvQ/VSkOh4Mu1jAIJaHZCLn3DAkrDDDibUPTQeSMsqZdUsIe86Dw
	 BnFt8lMIhyx7UCM+NJObOYrW37ESpA+/b0anUNqQ5ZPOI22YlMFGU2EljNp6PLAdnwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=FdOvw6Jr;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B897606A31D
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 15:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B897606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=FdOvw6Jr
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5F263101FE4;
	Thu, 17 Dec 2026 16:00:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797519658;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=rxuU2UK5YgnWQ4dQl4+1Z9wOpWM+pv0fXFGVWo9st94=;
	b=FdOvw6JrP+f5T8JLKiegUwJqcUP+ELHZIvgACHnRrH3FD5fVcpeY47frCdfMgLMhf/xgDM
	02DON0MqUWuAjR6CTsBNMarIli+Ekoqrntdcyjt622C+TwwpP7tc6Dx06XXL284CBkaIgi
	MTUNRIv+dh7sDjghBHoVCewzxMfQL48OBmvJWC0KEvFW482NoPzyM/yEl2emMRVhzG66Yg
	MBr5lpK7shEFQhN3NG1qy1hdtDscet5m3DXUEi/XPJtoOyTCXmaL5iEVnxh8iJN9WYbRMa
	Jjsw8Bm9d/nrtKdQWzeSRtll1XPTugJvK5FzWxtyNEquylDg9lWiJ2Mv4X9PSA==
Date: Thu, 17 Dec 2026 16:00:55 +0100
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
Subject: Re: [PATCH 6.6 000/631] 6.6.166-rc1 review
Message-ID: <ayP5J2lcPkZvydNt@duo.ucw.cz>
References: <20261216145253.832805489@linuxfoundation.org>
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
	protocol="application/pgp-signature"; boundary="YstmAyV86CMhwc8N"
Content-Disposition: inline
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3


--YstmAyV86CMhwc8N
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This is the start of the stable review cycle for the 6.6.166 release.
> There are 631 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

CIP testing did not find any problems here:

https://gitlab.com/cip-project/cip-testing/linux-stable-rc-ci/-/tree/linux-6.6.y

Tested-by: Pavel Machek (CIP) <pavel@nabladev.com>

Best regards,
                                                                Pavel

--YstmAyV86CMhwc8N
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCayP5JwAKCRAw5/Bqldv6
8goxAJ97eQ4AsW9c5FwTWLV3d4SRlR+ASgCgtbZTBCoN78RKb0ArgJt1bTOfZjE=
=Ez9w
-----END PGP SIGNATURE-----

--YstmAyV86CMhwc8N--
