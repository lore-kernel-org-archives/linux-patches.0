Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024596;
	b=5DhRYBnbRHDgrzHvOeyS0IGahI4pOX4+1MM2QLR8MoHVvm455cfC/XO3BpBJMvIYhTWf
	 m+ArJ42MppOdBgHju0w92JKriRapKzNm2IvcmgbbCYbztrWzzdiWDvCSo5rfnv1S6rClg
	 oN8ZfOmRDi02EoAFNUtVlUcBBzXB87AgfUoz7QU1aAocv7sBFLTHtVKYOrldZZnk8U8Tk
	 SHIXFbOvNN0rJMjnM2KeVh9aupNE5zO7Pk8STekUmAwRGUgWAeqDhibACEY+tTVq3nenY
	 IZLwRxZhLUCGRjD4WttVqzdQEJssgBB/lQcxZ5ZVL99S8pgrdRxgHpyNvl3K55VTbOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024596;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Last-TLS-Session-Version;
	bh=G6tRcjAjsCD0iYAGqCZv9wXyRlQOdHRhYt1uZ1IsFuw=;
	b=MFKr2f5o40TvcLwNSjxWF6PBKabwQCk/l3t6vORzP1fZP0yhmJYEwd2YLkcvOdH/cOaj
	 56U0tf7roGr98VgAXaofGnKxSq2fhfHz8582Z+LM6+k6lWUgNAOPhPKiTlKAgAt6iruk/
	 8YtTkedd4DrOsTMwMEeGTnE4pq49ZeaFg0axh7eI84NCw9InqaAj6Nex95aJawwHw6YRk
	 tWJMhcUJSAevwMgPTG46k7UmZYljWDj6qdXThKhTlciivTVNWP7XQ10vqu7gDn61fPsWO
	 fcbv/KyS6TdkYpXNu21pLcpu0Qm87DE6/GvmomygEC1lBdeC1LrAAkLPVcjuIcQ18fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=cBnu1Wxa;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D0B8606A31D
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 21:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D0B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=cBnu1Wxa
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 14611102794;
	Fri, 11 Dec 2026 22:29:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797024588;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=G6tRcjAjsCD0iYAGqCZv9wXyRlQOdHRhYt1uZ1IsFuw=;
	b=cBnu1WxalIeYT8DaV83l7aN6dWmC6zIlNfKHfEU0ytcww24FfZgJCK2xywCJCPunVBjkM3
	Q2DryeQsmfI1wTpndDoHAcJi9rS2B7ZWprqDh8GgK/EWnsUeiFgY6Z7lFxx0g+bRye+RBy
	BI2cUlJmtWeYW3QDpRel3B1AIJfTnlrmFnfBW04GwSszM+MS3gee9UNylhI5+1r/lw3AKD
	bVkgfDthcr5z4ZF/aIKi96k+0klLH6Ik0VMfheXifF/KzGDEo/JZz3ryN83g8E6O+PIye7
	md0cmUNYsLvdH0DP/v3g6jRxCZ7zslaS9djzdaVz4COgvdypsT/5ZkuHFHDJhA==
Date: Fri, 11 Dec 2026 22:29:43 +0100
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
Subject: Re: [PATCH 6.6 000/497] 6.6.165-rc2 review
Message-ID: <axxrR96qjypQtr3U@duo.ucw.cz>
References: <20261211105158.476393655@linuxfoundation.org>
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
	protocol="application/pgp-signature"; boundary="ZeXn+S6yiJyWC7xx"
Content-Disposition: inline
In-Reply-To: <20261211105158.476393655@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3


--ZeXn+S6yiJyWC7xx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi!

> This is the start of the stable review cycle for the 6.6.165 release.
> There are 497 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

CIP testing did not find any problems here:

https://gitlab.com/cip-project/cip-testing/linux-stable-rc-ci/-/tree/linux-6.6.y

Tested-by: Pavel Machek (CIP) <pavel@nabladev.com>

Best regards,
                                                                Pavel

--ZeXn+S6yiJyWC7xx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iF0EABECAB0WIQRPfPO7r0eAhk010v0w5/Bqldv68gUCaxxrRwAKCRAw5/Bqldv6
8mNtAKChnfBBrEHJ5FJrLSS1dRR1RQmOmACeI9Qk5zvWwdtCK/quDhtRaVTtsec=
=vURO
-----END PGP SIGNATURE-----

--ZeXn+S6yiJyWC7xx--
