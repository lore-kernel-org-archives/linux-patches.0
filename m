Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934113;
	b=JXCt5I3km0ca1CieH9C+sXf8dxq/c/zsIgLEfdKwEitC8RIDQU6xYowCSgyY7tcW+vRo
	 iBRjm6LIgpJI5JwxYU/+FbXmO5sHdU/kCoYRbIr6kQCbykUPaVMUv7xOv9KazrCVb4kMO
	 5Px0JN1XAVXQ2Uwg+4MWkmjGoWjkCD2uUs0jE7vR9YJo/JY2pE98sUND3NtAQ9b3sYo54
	 zzxJUtsOhK54iqtqAzlVDySqhmHuD9WaVsgW9HuxX59Ip5h1Bnpa758N0Hfg1EmZNLqTb
	 kll4pcwk0s94gatV3Hs6gi0FqXaD8AqQVhSWqhLak1zAlLyqbGReBqlb6x7iAgM1wSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934113;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9CHmBz4QHfuPy2yhNtcAbYXVwTcIctgQabIliUER8Hk=;
	b=AYwcqFEQ+7Exye/kc+z2pUqaNfr7sUwn6CYDRyOJpppMzcaqD+GHricUCaZEkJGH7XLO
	 xt/lKEz2MsGJFPwyaW6rfcJHw3XL7uOyq1j9HedE0raoP5W9BRklb5xX5G/h2F3up5gMX
	 r1p2hZV4mvfHlJZ6TXSIJVRZqw7SZySRxjtDfQAkIPUvNr5n62FvSxItpaOGrfNrAsk//
	 lMBFMYmymbj6d1hlO2+fynMS/ps/U2HTLZSHyaVvpNS8r9xPxoCnACJPB5x4T8VnOFzZQ
	 1MNknGSs0noNhxc3Ib62k85AZ3h3TRlntjFNTKcijvabEiBXXgB3ZrQ9PXJwvSZmCdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQQ4akKm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32BD5606A31A;
	Thu, 10 Dec 2026 20:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQQ4akKm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 921D11F0092B;
	Thu, 10 Dec 2026 20:21:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934112;
	bh=9CHmBz4QHfuPy2yhNtcAbYXVwTcIctgQabIliUER8Hk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZQQ4akKmd21YBMUNoBOfusBMJ28mlKPZMtK20IuRDmd49/P9HcnDOVQeILO4x1hps
	 HqficHHqalLsnqMK5AAzo8yCghA62mDElQuxlRDOc1d5sgjIHc+kR9/M3gnJKbs+gr
	 4DAxr9yQSECj8JqT804qYMirki7q5FbnUhgfQDjLjO11h0s/hIt/EHcPe5cNMVWWTy
	 Enwx8rhTshUIGwy6PgcGB4b0cAJeXPg+Odf6RurXl7NiSrPN7NmBj9mkoqjjgxQK9s
	 l5x7gtcJy/bbngh5ByqZuvzhvFNctDinpJsfXQ8e4GP7+qthFZi8EY1CD4l7NVIOyt
	 wV+txVJ8Njedg==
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
Subject: Re: [PATCH 6.18 000/588] 6.18.68-rc1 review
Date: Thu, 10 Dec 2026 21:21:39 +0100
Message-ID: <20261210202139.47275-1-ojeda@kernel.org>
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

On Thu, 10 Dec 2026 14:31:12 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 6.18.68 release.
> There are 588 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sat, 12 Dec 2026 13:39:23 +0000.
> Anything received after that time might be too late.

Boot-tested under QEMU for Rust arm64 and riscv64; built-tested for
loongarch64 and arm32:

Tested-by: Miguel Ojeda <ojeda@kernel.org>

x86_64 fails to build in all my configs with the `fs/nfs/nfs4proc.c`
error others reported (they have `CONFIG_NFS_V4=y` without
`CONFIG_NFS_V4_1`).

Thanks!

Cheers,
Miguel
