Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492807;
	b=FI5b38XmRYTtsaiJntoDZ7MtIsAjmVFrY7so6gkk31O7EA67aDSGO2vvyYN2r8XbZIjL
	 Cwxkapdqgb/TcM52pvdgJ2cHX7w1FuopLzitzCefar0drd5eJOHnrmA3XwNQFoJL/xjFr
	 DSRqSqq693f9/z5kGWFfe0AW7EO5KRecTmPr2RULASG9AZ7uAb54E/FpQKMy7Oru2t9RJ
	 THUJIWrJwl+y7xqp7ADKsFlqpLdL2wxPXaFSm4HS6ME0yDoCld4RLJCjJDvRNWscv1P4K
	 1/AqNNLcd+IQzOVtqoLsBhfvMvnAlm+neHNyRy9AYIpM3/Ik5eWAcA/ILvBCuV4PI2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492807;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XGIDIqNemBRPsYctUrywX41LS7g5nz6+ajvwjLsFVh8=;
	b=QBUC3SjAXkaj/XYU8qgl9L2BVVp2eyvNX0yDiAau3/uzLZ+wyrl9br5W1l1/a1zKqGiM
	 F81A2DaWoUf3eUEqyYePT3x84kNTzV+TqrAoTK7Cgh7uKM+qJkFQRas1k4njYcL4o7VHB
	 ynXtQfJChr8AADn8vinkBTvFEqB2HeUB74qEJsZBjAK1TpZ15tfSSp+Y5b8Nmb+kBtHYP
	 1hSf352CzuX6x6oe7wvlb/+ZeS730/aCBMTMl7/qCucy43czr8lTg8vUJEy02G+s3mqRn
	 jIHCVLikZeGQ0keD7P/jPoREDplXHSfYtAQdbUcbQk+Dx/+Kf6L3EU0RH7Sf06oaceA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGB92CpI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA733606A31D;
	Thu, 17 Dec 2026 07:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGB92CpI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0453D1F01564;
	Thu, 17 Dec 2026 07:33:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492807;
	bh=XGIDIqNemBRPsYctUrywX41LS7g5nz6+ajvwjLsFVh8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hGB92CpI29KdSpBssgB9nZPdrBXRpkZCkxp7KcNXphBPuugDyLvzTWM2DBnq4FuoU
	 YzpDdfrrYXDlpWO3L5sncyonUmQ/XNimYnd/11g/HtIGwcaahG/5kuvM2p14pIvuxu
	 GIjywhZMScxaf7xdobziwKEbCSO1w92AmfZPBMeaOS/kEj4P2z6J6Im74jpezmSx6P
	 TwFf98hZljGLcxo5W2SzRlZ+xS7ZRg1AO1I1Q3lCJkIAtAdiR0QIw0cwyhImgD9cbA
	 wtklf9UhdXCF8GmX+Qy11PFPMhtLs3Lw4B9Sb2FrrtKXEgr0KPVFfnLoMO1R0KVeUU
	 sPoGsdS200oqQ==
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
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
Date: Thu, 17 Dec 2026 08:33:15 +0100
Message-ID: <20261217073315.26387-1-ojeda@kernel.org>
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

On Wed, 16 Dec 2026 15:35:41 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 7.3.10 release.
> There are 1124 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Fri, 18 Dec 2026 14:51:41 +0000.
> Anything received after that time might be too late.

Boot-tested under QEMU for Rust x86_64, arm64 and riscv64; built-tested
for loongarch64 and arm32:

Tested-by: Miguel Ojeda <ojeda@kernel.org>

Thanks!

Cheers,
Miguel
