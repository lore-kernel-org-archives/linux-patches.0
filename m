Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401130;
	b=20DGf+Ro+4C9edUZ5qFuff2AaFuvbhIMS2QHwyN3LIDvdXZlnTt04689k6qB8mpbvVX0
	 pj2h63xMO4LOD6UiobCjUO33wmJlyJheGO6zCsnxtWE93P30tUw/DQvGsJlcF7i0dh0jl
	 CvVTjY/r/dHzqdwN3tpCTlFTKMGVkor8Hwa5SwE4vlRuTzjpZJHHCf9EQTOXqycBBIzKu
	 3K5K1T7FTfMdnV6KR4K/G0SyUjtnrHC4RwCs1efzjcwF5r3ZAznJe5p91jLeqVfkFbgiL
	 Tml0q2SIAItFaUwadbkeJYwWsMYRoryiByWWHj1CQrAuz5PfnlrFUQq3rvuZo3bg96g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401130;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Njl8ahr90QVSlImsJ/llXp4bPqTC9vaMihMWZITQjKY=;
	b=ZCnw5MLGZUCKy+LSDyM6pMk/I7e6K1dBfO5l0a5piNst5LQJ8fJwCdiMHk5/BO8d1hSd
	 tqLmQ4/f0VlH5+Vppz8ORfyaiG4rLixJhAjheEHdpdUrHLAY9kVWCuSDP+qfhjy9ymeTF
	 LvDrOuGnGcQjfKZjpKJi0+CIW6CIjB5dtZTOZBw6jfefh4bJ+kpvEhoiMLCqbzICcMBe9
	 Gg4CKWB/ORF76RTL4yjhGToF0wPByMuWB1LZY6eept9vU1adNQVYZ+/piiM2WdsvNE5P+
	 otkKvgG/3+A4f6+/fBkQMVERKu1pJI0LHxzHQBfq79oFCrLzF2eHz5n2vp/2YeoBacw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgVro8D+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5122606A322;
	Fri,  4 Dec 2026 16:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgVro8D+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E25A01F000C2;
	Fri,  4 Dec 2026 16:18:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796401129;
	bh=Njl8ahr90QVSlImsJ/llXp4bPqTC9vaMihMWZITQjKY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EgVro8D+vjFv9CAFUhEYnKdI4BJzxEpn/61a08zB2MpiMRFk46Q4QhB710zZnDMDp
	 OrBHcwEWFviZiR7tormQEYw+y7oh8t0d9XLvslmJg1WjuPsA86HBzAn+ZuA28Q0vBv
	 GeuKqJbOIpbYqU91K/oBSed+k4v6PCp2qU59RGBNV42mRvc+EAPaSgtyAzvvZ9525R
	 F5mX82maXEgC90f4KfkQFJA2fiIIf/qcz0s2mCvr3PUfWpn7OQDei7yerSjnuAoPO/
	 OsJBiN/Z8hTOVdbmEsv/DDJENSzqsSU/MDATuvqYDWHMYHpKkZmyx47PGUKIkMf4/o
	 fuLJRf8tWK7jA==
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
Subject: Re: [PATCH 7.3 000/742] 7.3.8-rc1 review
Date: Fri,  4 Dec 2026 17:18:35 +0100
Message-ID: <20261204161835.107580-1-ojeda@kernel.org>
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

On Fri, 04 Dec 2026 18:57:44 +0900 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 7.3.8 release.
> There are 742 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:05:01 +0000.
> Anything received after that time might be too late.

Boot-tested under QEMU for Rust x86_64, arm64 and riscv64; built-tested
for loongarch64 and arm32:

Tested-by: Miguel Ojeda <ojeda@kernel.org>

Thanks!

Cheers,
Miguel
