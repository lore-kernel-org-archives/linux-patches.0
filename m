Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934607;
	b=YBu2rdDn0zZgKpv0ZXcfxUtFrCy2bcAmTa3mdLi90k7HDmJghu2mGALKf32RUflsExnn
	 UDRtQJidyyGDGAQ6z33dmbmja0oLRkNNJfEtxLAlRlrgS/W4yjGR//OewHjvaTkwQrGTV
	 PJAWL5yzMmk2LneKtcc/iZDHXKxlr14xiM7hOd3gs+1SMiOo6sqg+hFFCtKUXJGvIhvXe
	 glTrW3vTe/IENCJtUFN8VpddtX/4PbBrbmVEzHy52DIJMOiF42OQAMaiEHAVoi2Bs8yfw
	 A4GnH34nHSrfvdo/qtubnZZbT+1elCJKR7CFdv4IRpGI62AAGqBv8NNq7/gBsTsG8Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934607;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Tv3LwSlA3hmX+ryQU7UDeN6/t3fyKp616xl9RVW0evE=;
	b=jCIOmaiKX4JNghCn0BsB3zRW/zo3vr6aUIyK/w8eqftVAU3Gz6VH7DO+O/tKbsdYOpdo
	 y54WzjwpJ715A1O/VdkotF4iCxWlUn8WNI2MT+3xa+5MGm32Xkdh6H/0JKIDDA5bl8FU3
	 BhYos6DyYYinABpgOWNPoV9mr44Gho6yq+ETyp75pZjlEtgoeHE7Z5rNRdO2mtn6A11Y8
	 ocNHY4ZC2DM+DsPA24vt3y++IF4x/oaK8VHPb6F6lZ/BetMgS7ApkVJGS5XyiUaoaC9SQ
	 D0Sa/47kY4Q8qKSIoRmKxB5H+56O82wh2PHP4/dORYMlsWH4zvssau7w/e/gL1LWPIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jl1G1L8w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F2F606A32D;
	Thu, 10 Dec 2026 20:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jl1G1L8w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ECF71F0092B;
	Thu, 10 Dec 2026 20:30:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934607;
	bh=Tv3LwSlA3hmX+ryQU7UDeN6/t3fyKp616xl9RVW0evE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jl1G1L8wxrMAA3qI3RYOgXzsFHT76kiW5qFQGVIBgiIXF+PysgHigcNdeRzueVj76
	 FdCONs0rKu1cRPK0WW9gZWqxhgod84CGZWbsap0AKrW0vr3PZJQp7rGgiIFw6MZZ0N
	 OyG4A5V+byvSpiunbcW0nGbW27zHcD5UcY2sj2X4HYp/YpL3xCBw0Oq5qFAEJHpJ8D
	 jBa1ypUUiaZKAk0kd7q9qrftNl13sn2AwObVuYU7pTnT8uRycGGXoeDTbL3s8KjGLX
	 jPHi9Kyuxf92f3BWQSkuHzIZxLbiHCxibtnAavltTh23i+SZ6kWWFzB12e6ro8SBn3
	 uTR2bxFcCe9jg==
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
Subject: Re: [PATCH 6.12 000/592] 6.12.122-rc1 review
Date: Thu, 10 Dec 2026 21:29:52 +0100
Message-ID: <20261210202952.47670-1-ojeda@kernel.org>
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

On Thu, 10 Dec 2026 14:31:11 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 6.12.122 release.
> There are 592 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sat, 12 Dec 2026 13:39:25 +0000.
> Anything received after that time might be too late.

Boot-tested under QEMU for Rust arm64 and riscv64; built-tested for
loongarch64:

Tested-by: Miguel Ojeda <ojeda@kernel.org>

x86_64 fails to build in all my configs with the `fs/nfs/nfs4proc.c`
error others reported (they have `CONFIG_NFS_V4=y` without
`CONFIG_NFS_V4_1`).

Thanks!

Cheers,
Miguel
