Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934854;
	b=0Op4BP/6wFh74MMH5bzExZKt7vD+RH7OE5hfQohOFmwK0QuRWe0ysKDe101HwmYzHUu5
	 m2dodnxC0+Z5fxsDrdg826NWC3GnNb6TDXV3ytEXpb0pv5og/b0P7NCRTEmOdlAhKbnjW
	 4X+LnFqncJ7QGgNCq9NCy2zIyVQCjD3RMZnEL1UFPVKMFMeO2KVCRbUXSnpVuHvkgP9Mc
	 TE7+VlU6r6J8B4hcK7aPeBiqyuMjzIYAwR1nJ/7PGqwK8JSOS4CkbhMBOmOI3aEvtLWzL
	 ApwQqCTk+p3BqV9xl3X0QosFde3dJ6fQMziIO/ipdRiqGE0MA0UkeES6s57rKlPYdYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934854;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gPiLggWy+o8u978Y3IJ1r8fYLAhY2DTdOyCejncKhqA=;
	b=1F+lxDypBLqVEebQWHP6bgCbZW/KfcXueRHLPViaJc9NcznmzWcSCd1iaVYfIxNabfhx
	 /oPZiMWa6turpO5EHriG+kUt51+jnK0JkjILu0U+g+umwI2M4dWx6ELk13Wx8m8Yv5psV
	 ONoPN1w/+W+fRFBhvU7DMdbRwwLJMz22V6t0G3uFdND6P9KgC2cc4p43VLTrznqdOrPnP
	 +5Jm1Il+EO5yRuH5Yvp13VEiT/xOPNE859Vt8urhFefxadELUunARxcerDOz2noGD06dr
	 dob0DtHt/+cXggH5tIj+28a/+hL5qg5q/ivKs4m1ezFJZleAqeTcUO06691hy0CAdxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDJhuXtf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0FA8606A327;
	Thu, 10 Dec 2026 20:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDJhuXtf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 525331F0092B;
	Thu, 10 Dec 2026 20:34:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934853;
	bh=gPiLggWy+o8u978Y3IJ1r8fYLAhY2DTdOyCejncKhqA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bDJhuXtf9t8hrjGHo0lUmUPwcnSn00yHU2pO7phfCBwt54vZFA61r8Nx6bpEQ0GRA
	 C40N8YSY0pvJeqi5GA9ZBL1Wul6M+4v/WGqDZX0BF3gmBaWkPyK3wUNFFsGz0XCFCj
	 CWiL238wYot6hxR8cYt5H/KQ3tVu/hSf8l7+Z9MiUvgvs0bTkvFkPAoT4O9a8j/gNm
	 mNdWJoYRx5+eYNKkunQk13PQMGktBvf0Uap6ZMtUucoefOVafUbm91md2VtjwsWnqJ
	 PGB7lzMUKzM+W3erk8dX8MQIUCSqZwLC+O/GHb1yoe9BKH8UXqYzcTX6Jergd5UEOj
	 1C5ESz8WG8l+Q==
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
Subject: Re: [PATCH 6.1 000/443] 6.1.195-rc1 review
Date: Thu, 10 Dec 2026 21:33:58 +0100
Message-ID: <20261210203358.48073-1-ojeda@kernel.org>
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

On Thu, 10 Dec 2026 14:33:23 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 6.1.195 release.
> There are 443 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sat, 12 Dec 2026 13:39:30 +0000.
> Anything received after that time might be too late.

x86_64 fails to build in all my configs with the `fs/nfs/nfs4proc.c`
error others reported (they have `CONFIG_NFS_V4=y` without
`CONFIG_NFS_V4_1`).

Thanks!

Cheers,
Miguel
