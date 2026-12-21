Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797887598;
	b=0WN/IkE0xj8HVc2xbCQ/3IUhDEOlZqWsh+8jl1F/YTwVnCvQd28vjIDlnW4vR2NxUrs5
	 irG5RXlft5YMNrexZAaOdtiT1jtG3LgMeoaEF0vvsb7ySIe1HrgxTjF2b3kgu21g1eeSH
	 ESB/3O6BqOQ6qhog3HVeBrLy91Iz+5jQbaz78gNQzLoIB63j4uvFciwOxLqNYJR3t1zC3
	 8rmsFDzHEj9wpMptM30k0nRaUc4dh2IWN1nkayiUoK/ncDaNtQfhmfevJTFpRzBnG3Nl8
	 8i2BOzJsUdnz0teAZ/m71Wkcr+UV5K+JAWiNf8fspx/+0xTV50dKLAmkVDkYSqrz9qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797887598;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/wRNpIfQTkFrv41daniksVIukn3cl+ey81b3WjSeNzc=;
	b=02Fuv8d88xvAgDmXlpX5Ec+xAsqsN3Lqsj+A3j5DUoRyyjFzkgejwPKKRvbxMMc9DRQJ
	 BpjP7FmlymmowaME5/V39C/iFI5jj586/1y0tR0IXzzho/CR1ejF33d4eXjXfi32y1dY/
	 KMzRCcl6NdbjgKW19GOfFQVDpaWR0zNA/hr7X7QDC8QYZt20m8wR+LsmRzs1NJYrQttJ0
	 M1693tUWFNthETPbK7SiekX64y5l9wuswZERuVVDg9HskQ3dgJx0MuGfoSpp0nB/GcfV5
	 cyGB1j5OmtKnlsHC8wFbXlcOInKejAY9abtBGLAFSKh2aeIWbGhe8prRWD/d/1AT3uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acR4Uz7y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2705B606A31A;
	Mon, 21 Dec 2026 21:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acR4Uz7y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C282D1F000D9;
	Mon, 21 Dec 2026 21:13:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797887597;
	bh=/wRNpIfQTkFrv41daniksVIukn3cl+ey81b3WjSeNzc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=acR4Uz7y10AQ8v0LOF5+ca8rVvRh8Mb/vSwNUxFucIFWFXRhAjt/T+QfPdtxs4lu+
	 s44FIJ8rE4lE2Z+WjM0DfbMS181mjrcN0VE55gYMIcKNSDpGuStAbGNbWK55o/mYim
	 MQpYU/Ca/jWOBpC+B979FrL0FncxljZ2B92zf0MtRyrveGbX7pB9SpRtrIe66OmQ+k
	 41HD1hmJlmUxrJVnKS+4ie0SH762rR9wJ5u7aql1RtAjEPrCH8k4Rfo+qM7Cudtz7Y
	 fCr/c5dzlQNn9ygQp2M7JlhODGEAHvolzcD3qOiylJr1FWABAtL8nvfswPAb6fPr/f
	 GTlTbJleELdbA==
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
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
Date: Mon, 21 Dec 2026 22:13:06 +0100
Message-ID: <20261221211306.48487-1-ojeda@kernel.org>
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

On Mon, 21 Dec 2026 16:48:20 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 7.3.11 release.
> There are 359 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.

Boot-tested under QEMU for Rust x86_64, arm64 and riscv64; built-tested
for loongarch64 and arm32:

Tested-by: Miguel Ojeda <ojeda@kernel.org>

Thanks!

Cheers,
Miguel
