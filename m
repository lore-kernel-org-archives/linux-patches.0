Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399204;
	b=1Diumw/O8zuXTYW8WS6TeIc1FDNa2RH1aFUuVCqp2wyspX7jCWmyCMAqQu/GKRnfdVuO
	 Sp2jsdJwqmDwZoFwsyjubakcN1QdIo56lqvNOJrHYh5ZSWC39QXt55CtHSL6mXuEuZqXR
	 WHyfj8Rkx3UfhU7g7wai4LSB6hNrKu8/tYf9Vb3KmxtA6AWknW2avfO/ay6ZznX303zFN
	 n0EGFFvf1Dg7BN6OmTZROlriWd7zu5K7TbsSkQcZuCS/dl7YO6pu9Y2qCq+3J80GieyYa
	 0CRrGeaOyBzc06A1IaTjikLguUUA6KTpDKe2K09M7aWERVkC72yQF27PT6bB3G+L5MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399204;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZyS6J0D5Fhen8NwDqZy2XGjoEEiChluOe5DCdK8F5LU=;
	b=ddvoFWheRl4P1wnVXHHhkPKY3E2fNXL7c0D2Rmw16RU7Ht0LmQLRhiJ4OwewjjvwqoQo
	 +vbBDpebc815lHZ/t3ZN1Ez5U33JsEzrXgTIm14Qyw4RCHBA9akanGBJ/NG0V9yeUWg1F
	 5e68Vx5Gfns9J+CZzGJB9sxJFXhM9UrIWoC8UP9bz1PEQmjUZRs8qOhTKUBoW97+fHg6I
	 fJwJaKKbt2nhlR4DqnXC1sg1rvRhCmeKdcjNK3J8eVXAPEYTzeZ2jDt8MC6qbH7kAliIC
	 i2raH8rQEhB/bUdO2xGCoJsVwCrtBzFtAIuqCYJUXgS+DgDbyjYOQrAl50SV2uK/58A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTbeVwAo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42275606A322;
	Fri,  4 Dec 2026 15:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTbeVwAo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E7401F000C2;
	Fri,  4 Dec 2026 15:46:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796399204;
	bh=ZyS6J0D5Fhen8NwDqZy2XGjoEEiChluOe5DCdK8F5LU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gTbeVwAoG94fRV2/t3pkeXumMgRpzZMXEID1Af5K2v5Dk4ysKbbgvBbnbK3LFT7qW
	 GDxxa2LyiR3/gJQseU1nxhxPY7cx6Y51tmwVv34BZdjWytDRL0LR/nBM/TqA9EpexA
	 PYj73ChByHlUL3iGFfcsL0wjwBcXLGU3FReRgkqrjB3nwazr0jI8muTpde305PoV0v
	 eKZNrZ4KciQf5P/2dyD2WaYY83yoDH4CnVWqFUo75K0j7y3fjWF5BMmmsKXQYQM/Kx
	 QcAE2H6Z+XuuNaWWJn9ub1Aqt8CZV5Rk9Adh8nhJ1Evz5WtzZIpDGaUBWoGjlZANG3
	 kEFGT4eNxVnUA==
From: SJ Park <sj@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	patches@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	torvalds@linux-foundation.org,
	akpm@linux-foundation.org,
	linux@roeck-us.net,
	shuah@kernel.org,
	patches@kernelci.org,
	lkft-triage@lists.linaro.org,
	pavel@nabladev.com,
	jonathanh@nvidia.com,
	f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com,
	rwarsow@gmx.de,
	conor@kernel.org,
	hargar@microsoft.com,
	broonie@kernel.org,
	achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 7.3 000/742] 7.3.8-rc1 review
Date: Fri,  4 Dec 2026 07:46:35 -0800
Message-ID: <20261204154636.4657-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: 
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, 4 Dec 2026 18:57:44 +0900 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:

> This is the start of the stable review cycle for the 7.3.8 release.
> There are 742 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

This rc kernel passes DAMON functionality test [1] on my test machine.

Tested-by: SJ Park <sj@kernel.org>

[1] https://github.com/damonitor/damon-tests/tree/next/corr


Thanks,
SJ

[...]
