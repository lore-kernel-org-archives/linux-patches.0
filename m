Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023565;
	b=YjaBW4+j+Zr5AOxDhzYrnZp2VeTCNyAF9+sys2Nc3HkUKeC4H2AgjYROysz+BbqwLtpc
	 qACAjJChcDiDSc6jGNJpvu/ofYG0zAUa5CBTowejmQO6LnU1Xb9Q16pr7bjX5j0/a1NT0
	 PWxpVDMOScy3FQMsBKs85jsA8G78xU1MxTy/KfYx+TIqLRjtTL4natTVe3OOHgNwLy+Bi
	 UVHeOk6sILTsAPOgdwPCYcTR8w7Vad0YjUCZ6HFrLCiDW43x8jAVRjveMU27txBp9Von8
	 9rSlPxJUCaktjRbk2kRST/deXPnYXJjbTWu64YONfseS61pxEzKqzH1p+ZdZCi02PdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023565;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=soHj0tqr8qdp1EQY3FztH3IJhV6xU1wspUiztohr1us=;
	b=StWK5kRCFkDrQxR14p3FXaO+opD4Qc7EbxoP0+lm1zo69R1s9ZqZeKDyHajpa6dSOGqV
	 8OQ7zFsyQSD5eAslNjm3TQ5gW6anE59L196Lb9RRBbyPccpN+tfFNMoA4Opi/BIc3nckv
	 t3TbpxmCJPfXu81HKIni219LSPK59oIN2BPNdF3UWcQAQzUeav1snbYgpBEUEStBzG7GG
	 4paOPAV8+MOIwDAH2b/oH/hqXRj7DuoD3/kk1+6IKkXzRUgtow8U8Zn0S7J/8nJYsvyGH
	 jAo1luXKir22P3SdLLtKHdvuOGuvjIX8oVFU/pgkPkfHEeh9OWy2I7sQfgwzn5OJ+tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWn9BHAM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84EED606A325;
	Fri, 11 Dec 2026 21:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWn9BHAM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7AA71F01563;
	Fri, 11 Dec 2026 21:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797023565;
	bh=soHj0tqr8qdp1EQY3FztH3IJhV6xU1wspUiztohr1us=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KWn9BHAMDA6lFseyb6cfzxUtbNzGHgQhlpf1zgYX8K4bfQG+ki11wsYBayFu3cNP7
	 rp5VhheXVcmZlFk/Gw/L2yk+pygGzwMXwpTJwBLBcCM1fWa0Y7ZGpFN70wnaHC3+Fb
	 2lhapOvw6w3Xf9iFglXyOrFkrgZvMpKfHEgkeN19fwoJoYOK0mameWMQtDj5liBEon
	 E5HJvdipCEwNSAv1GTGBJ3SWzyKYgGlIqyc1zDdnhOwREehZnukZe8oMVc++QU0Rwe
	 ZT5rFhfCPeiDrEgQm3Bc2RF6GuleCoH3klqlYZ2Jk5dt/8j+8v20ZYreaqSy1SjrZk
	 qrBCzmWsHHQOQ==
From: Miguel Ojeda <ojeda@kernel.org>
To: gregkh@linuxfoundation.org
Cc: achill@achill.org,
	akpm@linux-foundation.org,
	broonie@kernel.org,
	conor@kernel.org,
	f.fainelli@gmail.com,
	hargar@microsoft.com,
	jonathanh@nvidia.com,
	linux-kernel@vger.kernel.org,
	linux@roeck-us.net,
	lkft-triage@lists.linaro.org,
	patches@kernelci.org,
	patches@lists.linux.dev,
	pavel@nabladev.com,
	rwarsow@gmx.de,
	shuah@kernel.org,
	sr@sladewatkins.com,
	stable@vger.kernel.org,
	sudipm.mukherjee@gmail.com,
	torvalds@linux-foundation.org,
	Miguel Ojeda <ojeda@kernel.org>
Subject: Re: [PATCH 6.12 000/588] 6.12.122-rc2 review
Date: Fri, 11 Dec 2026 22:12:33 +0100
Message-ID: <20261211211234.84315-1-ojeda@kernel.org>
In-Reply-To: <20261211105209.181041834@linuxfoundation.org>
References: <20261211105209.181041834@linuxfoundation.org>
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

On Fri, 11 Dec 2026 12:06:06 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 6.12.122 release.
> There are 588 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.

Boot-tested under QEMU for Rust x86_64, arm64 and riscv64; built-tested
for loongarch64:

Tested-by: Miguel Ojeda <ojeda@kernel.org>

The `nfs4proc` x86_64 errors are gone now -- like for the others.

Thanks!

Cheers,
Miguel
