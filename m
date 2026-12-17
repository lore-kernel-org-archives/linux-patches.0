Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518827;
	b=iHxqu3oDNK69ytdSGuhNFOloN/WvyW4mfjjLc6p5xUEWsN3TlONixw8uQOyxtKQGHK0U
	 Q1YVuOszofELJ0I41I9mIc1Lsslb4T5Cs58Y7TU2cmwuTzIKJIqP8jLg6fxNcfSr8ZUY7
	 EpH7rBylZ/nmo9mOSg56AOIEYrM8wEIgOnAPVJq2SmjzosrLDMGm4t7nPlrfWwXwrvF1i
	 Ysxgmne8LBytpvKQZbkTBTLkqLBWL5argCGfd3ZV0x1BEjFFT56uV3cvTxvxUbWE+qaLr
	 uOYmsAp8aaVzO5tMZnZm+9chSnl9N5R6b1gfAn9MiL+dGGdKXH9VUeqvfcIpT+CdTug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518827;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RVhWnbwifTvB6XsZM1+YCryIcROS/7IckPHBkOV2WiE=;
	b=35lnr5TvfFe6V4AtWK7E4n7NfdW+zGxqf6RolTgdMNJ0q4CbTer3v9MErCn6NUjPM9Gd
	 cI8X2OEGKV0PLRsLol+0DsNeB6HD26aoRMJFtFfX7cetd6TQCMk+OQxYpFWbrKzp/9k3a
	 EiqFUHQFrb3OUQ90SbR9QFidklqphkc5uMWYJtd64z5HJ26mcFVNWWgs+JdXyOYVeOIet
	 o3mJgFr+dL+yA2v8qA64TrMiQtrOXT0LQd01mvyfvbFSbapesGmlFdaN7WLNmcQC40Xvj
	 YUFZFFYGKtB6iFqei1FJaFcDr3fu4kNefVmBaUYPhK4bUqxqPIMSBbYXuYGRnyHoMlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FteaX0zD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 865E4606A31D;
	Thu, 17 Dec 2026 14:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FteaX0zD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 146671F01564;
	Thu, 17 Dec 2026 14:47:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518827;
	bh=RVhWnbwifTvB6XsZM1+YCryIcROS/7IckPHBkOV2WiE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FteaX0zDAf2LpJEr4nw1iOVXxt47DVstd/a0Ku5ZgsgIoO4NbAf0Dr05PWrtp8Xmn
	 yDwC/W3CQfzZPCb8xwERbjv83injeG2INU7+F2ZuEDg4VZRAUBCFHeXXFQqmcsIdE6
	 RainA52Tj4kwmGJwyU+k/sIPHZRYKvsomoOMrMeNh0Eoy5dBnsVeO5R17Xsd+vOAox
	 cu8mRE7Zmj7oihkvK4POKk6pOHqDGVGZ/3vU9nk1JzWbvVvsrDsrADlo5s1NwpDpQO
	 MKPUomoCb0ZiSp7QeVGwDasylf3rJmWp+CI7rY30QFa1Ow3eIy6B74rvubjy69/S/o
	 x+/ksQ9aATcoQ==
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
	torvalds@linux-foundation.org
Subject: Re: [PATCH 6.18 000/986] 6.18.69-rc1 review
Date: Thu, 17 Dec 2026 15:46:55 +0100
Message-ID: <20261217144655.38943-1-ojeda@kernel.org>
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

On Wed, 16 Dec 2026 15:37:39 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 6.18.69 release.
> There are 986 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Fri, 18 Dec 2026 14:51:43 +0000.
> Anything received after that time might be too late.

With the Binder replacement patch:

  https://lore.kernel.org/stable/20261217094940.33227-1-ojeda@kernel.org/

then my CI is fine:

  Boot-tested under QEMU for Rust x86_64, arm64 and riscv64; built-tested
  for loongarch64 and arm32:

  Tested-by: Miguel Ojeda <ojeda@kernel.org>

Thanks!

Cheers,
Miguel
