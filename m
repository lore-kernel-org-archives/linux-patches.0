Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023204;
	b=HUq+N6WRKECWghfmOvBK2kB0vZBoM+VtTHX3U52s+lV7UmiNVam9vAonJeyLPDR32wYD
	 GpjRqDvxAbR9UtGas6P+CBY2gcQwG2YCS66Gon+WRVDq0pgkZ45VKG6hvg+2t5aqlyDh6
	 FLyXG6wxNtxBS6ISbn9i4tLxheStE+o4lTZ0ve6mO31Tn7kdlZI4CxuLvBVkn8SkcKvRG
	 xhgM3wZIWsjl5ILxzB/e0p0iF33hu4yKs+XA6LVKk9O2w13nRpoqbQFG+70B4ZvCuAJBx
	 yS7T/NB6m5jjlZk1DBGwN+c/SNwDxsmfEAcnI5Zjorn9x1CYLmqpeM2bxyLJiNwVxyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023204;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4tCv5Jn8y9z2TVECaS1kUTRhSl60Ja6RH67M+GaNNWY=;
	b=NTNoganhkzkCsOtzqMMB6UkQDCozPp+XXxpBvzapFJjvlm/xhy3B0Wd2der7O4+v2ZwH
	 EJDidtXONHxQBJ32/Wr2O3oGmnL3QS4CmKORUa/tgaY6A8hGsYXn27kgcBIJscJBljA+J
	 lLMUoGHfWnKXjpbJsKGN6RS8u032bkovIcrAHwQA49eAToj3CE3tLSdXSw1P/jPTQa0Jg
	 NIzA/4DsvkR0nRa1bPJxS1GCb7Ncj9q2aRMLTRj08F/232NljB8JIb3g6/dKJMTkxmnM8
	 Jb50tNIClo7ca7TtkIVh/2UMa4DeNE0smUFvCKOeObqgRMMFxFNjWJzEtMEauJfg5bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5DnTOA9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D891606A31A;
	Fri, 11 Dec 2026 21:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5DnTOA9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA5151F01563;
	Fri, 11 Dec 2026 21:06:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797023204;
	bh=4tCv5Jn8y9z2TVECaS1kUTRhSl60Ja6RH67M+GaNNWY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z5DnTOA95WujwVTH9e0CwjC5OyPHP7tecHMImH+hRKwVxrFl7Bj+r1wH9A0G/hPlJ
	 qXEcdcImWc+k+cKMG2gihT0eOm+PTQTi7L5DdS6mhNtpn4vRNv6YmFrxvPTMrqS+QK
	 40tYVmV5s6J6fm+j9QnEN4qbB0LyoJxzNUPwZsXhalpnYVQ3gUHsHwHlFTZo6K8mc4
	 zKr4KjRxk9Q8cQFYY8s7GamyrcUvcbkxgbg8GtcnvCqqFhYDMKhJoPBG6kZUZFT2Dz
	 Tw9wR0qzEdz4wLlw97c6UgnVdBOGhVk2xma0S8WxsMSFioG3ny1ivUrMl+h8b2gbf2
	 BggL//I+xvDbQ==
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
Subject: Re: [PATCH 6.6 000/497] 6.6.165-rc2 review
Date: Fri, 11 Dec 2026 22:06:32 +0100
Message-ID: <20261211210632.83791-1-ojeda@kernel.org>
In-Reply-To: <20261211105158.476393655@linuxfoundation.org>
References: <20261211105158.476393655@linuxfoundation.org>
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

On Fri, 11 Dec 2026 12:05:56 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 6.6.165 release.
> There are 497 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.

Boot-tested under QEMU for Rust x86_64:

Tested-by: Miguel Ojeda <ojeda@kernel.org>

The `nfs4proc` x86_64 errors are gone now -- ditto for 6.1.y.

Thanks!

Cheers,
Miguel
