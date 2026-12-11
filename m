Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023051;
	b=xAp9VMYrKLbP4TQ8pKh9OKqMWq22sh/jBrWhQ4M+0zcybXbmZ3ij0lED2wfDv4aoA1qQ
	 3JqqZP1gchGDIjJZslc5VoDy8hRmf/JpUrLMhCN8aBCw5IN2qQMGBd8bZ3HwxV8Q4UFTy
	 3OKf/yikaZLqKW63CbM0LNDD116Owh4aUw7EhVqG4qcuYm/YdUUQ4Bvxmo0HULzP8QvYA
	 R1P1hNj7/KXR0o2YhmIEmUJCk3X0Czp4y6m7fg3PRO1pfogBXPI2LEFAGsKwoJ+TAa0jU
	 Oe1OGGFJ1a+KlzljeA5mv4pIiixF5yPraHI5MJVhuK6WrWfDH3Q6gPxdVQDTMyl1KSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023051;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FMXXYH5aamkS0BBhmhy+ddedsmu51S+vt/eSVG+GW2Y=;
	b=K2RlssxVqy97xVev8uwMeIKXmQZQlcaYVjRn9O4Vy8Khxhkvxo2cBxUgpvViCKyc8v51
	 FddQGRQyxqIpa8irXhIeAmBP5Urci3lS2ncp90whDkxNDG9v37UwJK52EX7Rv1CfIdB4h
	 h4dIDhVtlU+dGpjMOYavbC9pv0TG6hUbb9La/0RSozncOWdDXBBpw7rA1nioc9MRxTzd6
	 JNq5mXQaag1cLKI9nfTq/JmaGsCHS3TchpBt/BN+GWdqmZ3ZGrv1CQsEYvUxgLABovfr0
	 Fab++oKyZm9bwm7dcV2XeH+nzvBjRdi1mn7pFXKoJZ1yBzZaAhCgIkENNDKOKK9VjWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+hv9vKu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95530606A31A;
	Fri, 11 Dec 2026 21:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+hv9vKu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E22671F01563;
	Fri, 11 Dec 2026 21:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797023051;
	bh=FMXXYH5aamkS0BBhmhy+ddedsmu51S+vt/eSVG+GW2Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z+hv9vKu+N4o9tI6z6/Qnn1kf/+eUAgnEI1+MNsTCQVTUX+9q07LgEGVXjD6tg1LF
	 5COsKIx7b0RvXXVieiisNwMyIOUZkpvdmmcsz/Juh6HCBaA41S5rPxZRyYSt7EcrsC
	 +8HOdJsd1ZsY8QB9we4Y8bjzd3Nv6s/MrOBbYI0x5X8WT1TVzANusXagM09nrENlHp
	 NEq8VjfwJIUuFxiflzMK96oeHOWabK41qK1poJ7f3yhqu7dBR5qjd4XOvUyWme8z9G
	 k1lJFe67AEbYCkEb/7jEmJo29RIEuKBsDvfBAMUo9YpQJ4oV1ckhwgQtb7jd4ERugS
	 gUg/fXC4TR5mQ==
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
Subject: Re: [PATCH 6.1 000/436] 6.1.195-rc2 review
Date: Fri, 11 Dec 2026 22:03:59 +0100
Message-ID: <20261211210359.83514-1-ojeda@kernel.org>
In-Reply-To: <20261211105151.464985274@linuxfoundation.org>
References: <20261211105151.464985274@linuxfoundation.org>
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

On Fri, 11 Dec 2026 12:05:46 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 6.1.195 release.
> There are 436 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.

Boot-tested under QEMU for Rust x86_64:

Tested-by: Miguel Ojeda <ojeda@kernel.org>

Thanks!

Cheers,
Miguel
