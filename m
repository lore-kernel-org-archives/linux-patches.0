Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492587;
	b=Tj82mlqIpHPBDLPazDTAZarbcHowvNkxyl6tejenqZYBhIBxVX4wQ4AiMx1xob4oMmRj
	 0IvXHqBjEiD2mQBELPEZnej06csixHqKgDWmaYwgrGQUiVPmWSkL29Pxll41MwfvLlpVi
	 WhZ1uC5HZ944h9aFeBvfzcjtUUvLMRH5rk3KInGP9axzCxJo3kNV9kDMG1ikspqH69ZqO
	 uMzSGm5SXoFMVOvjiecpV7ETHGbI2bwGmFcQclf7UwGuLuw+ae5cNMwrjNVijthDNE2tL
	 z3eAzS/lazXOulSG67Ra/D932OYTFfqqM26l/i+ksH1wWsBgQycTTegTKKE6FRhuh1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492587;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=idC/vbO0jMFoxxx6E5p1fYn4zWli1u+UymIS21vnrxM=;
	b=FIlxOpFgEC9EuDdf1f0w7rkTyg/p8ZG+Ld+6aDLVZ084uJ+NGVGQTs8p9CVVXatNQJJO
	 SgHyBMS+Due/K8cEMg1f+JiDpA5dPWjZPvuzWgCQIyKtRw6E7NZy5ffR6TDxmIItg9+mD
	 tpuCXZxWTv1XOdznFoU5PwMxJ+Awy4wvP9q3Al1mv8w37aMcpityqPs3ED/12WLDXA6pt
	 TvdvW3/7qsf4fa71Eyzjmr173jRBURxw7ceVs4aHlR6v7k9odMEC3YUlNJ3eiDEEb4Xwy
	 jK14QDdhPj5d2e3o6WJWtwGnvvouexnU8NSUyIFi1q1TZuyCnVXyvwrHTHqA+oui3OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i2Joez6/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B267606A32E;
	Thu, 17 Dec 2026 07:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2Joez6/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9483A1F00936;
	Thu, 17 Dec 2026 07:29:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492586;
	bh=idC/vbO0jMFoxxx6E5p1fYn4zWli1u+UymIS21vnrxM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i2Joez6/PxpR9pQVTrJf9Ejl8nB84AlkSMBh64pEEom394jRj0rsXGLkcgYOQwW5I
	 ouWcNmaJpbC1k1qmLuIhzRHYzmGx6bEZNwvhDR3wf1FI44PmbAfhfTvq+OGr0u55Ba
	 JHuZnh8MVGMhXlHrixRy1xE5zP2vcRAWSdEIV/SfQh6djm3V3yrbPsnarMRL89/KVm
	 s7zjwclR4A0lCySGhj6Behp8W6rnuN9FfW2gnMorxWYY/ZbDcrpsz806SwIrgKVLiI
	 2Oh8z2sUC9gv3Y9rM1mIjX1yTyg1OGk1pk9tfj2rdn9V6/lkcuDKO2iw9ED/DJJKbZ
	 fKySusMpY2nuw==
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
Subject: Re: [PATCH 6.12 000/747] 6.12.123-rc1 review
Date: Thu, 17 Dec 2026 08:29:34 +0100
Message-ID: <20261217072934.25742-1-ojeda@kernel.org>
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

On Wed, 16 Dec 2026 15:41:10 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 6.12.123 release.
> There are 747 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:45 +0000.
> Anything received after that time might be too late.

Boot-tested under QEMU for Rust x86_64, arm64 and riscv64; built-tested
for loongarch64:

Tested-by: Miguel Ojeda <ojeda@kernel.org>

Thanks!

Cheers,
Miguel
