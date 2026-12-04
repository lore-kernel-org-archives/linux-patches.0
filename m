Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399308;
	b=vxlwrEEtLZ3MOJzdI2YkZoyAZeNRHYsdWXy/Wc8EsCpnyT4NUU4y63AqTaBtXVav5DrR
	 kc6yIG3Der3iaZVKd7r3dpXSHUvw8vmsKgE2KJZ8NOJkqErbgg2oHnc4hedYOiESIbPJe
	 QuoAfkNFWeEJA5f5eZ7ZKtuZjFJHvZ25GnwOvWKvpE/3jMka60cU0Aijs7wEqK2+eMzJE
	 eY7Bp+ChgO+GnLv/WpjAExupFOT3D2wvhnY6mLzixA+OMUXpQj3KdEAGEowhjnuSHDOC2
	 5Nx8M45gDBqpezm3VH/qizXKcAlNC+yYmMVfEJveQ19nybomvFT4JTkMdjTFhYi6kXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399308;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DLABd9kzvWaLvHzpfqh9ADcY8HMunrQEEQ3WMRl06rY=;
	b=BWYOEMdXBqgysThfK9Gw+hG2Jwb7F9u8KD7VT9EM5k7i/At2RWBbWsfGOC9jp6wBX7Th
	 ANIsfIiJvLfLVAZ1vke+yFlVLVY+o0DLeDsk+dRGvpH5xLK8eMnYaWD2/fnIJ/H1Hy1WG
	 CihjJrdb3+JhSHbnBDZAkpUt9mg8k5iAqZRtYOMi0bVTqvEZfikNy9jH9zZy70M+keuKB
	 kIOsKJmPcmrMQKyEZS1+qzgxrrUcaPvebCbUFCvpq+vqM1q1GiLYMvyCd/XqaLn2VLAAb
	 ZUAL6lJXL06kOFmDNH7HymLm5KwGhHNDj7AysXHjad0tbipx9uxFhyZdpKjYkoIytbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1LWy1o3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79648606A322;
	Fri,  4 Dec 2026 15:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1LWy1o3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5963D1F000C2;
	Fri,  4 Dec 2026 15:48:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796399308;
	bh=DLABd9kzvWaLvHzpfqh9ADcY8HMunrQEEQ3WMRl06rY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k1LWy1o3VZUEizXMoc3o1rnpe5yDs5IWRgwbtY8+HkjLjhUFjPmjzGaLD6GIp0nwf
	 LUNk7Lc3R1TOGgckCKM/2sCZ0zIM9UmRzEqUHY/DLW6UTehEL+oAAJTz3OAiBtYHkl
	 U4RhQcaX5FkZY1FuO2BORHo8gnpnKObIRD81m2GoCRaI3ahmp8n+hKgs4KBvYDVy9s
	 8+ohb72A4tGMvf4AOI4UMyoXggcsQimFLia9YKofeYvm65y51DwPxhMIuG/QtOO90b
	 g303DS9nChzpvcucdK5aSTn9na2kr7UGKAe1EOmrA6ladvoqyq7fgWzPTocfNCDfMi
	 Dk0F3m8uxRAeQ==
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
Subject: Re: [PATCH 6.12 000/555] 6.12.121-rc1 review
Date: Fri,  4 Dec 2026 07:48:14 -0800
Message-ID: <20261204154815.24944-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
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

On Fri, 4 Dec 2026 19:00:43 +0900 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:

> This is the start of the stable review cycle for the 6.12.121 release.
> There are 555 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

This rc kernel passes DAMON functionality test [1] on my test machine.

Tested-by: SJ Park <sj@kernel.org>

[1] https://github.com/damonitor/damon-tests/tree/next/corr


Thanks,
SJ

[...]
