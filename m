Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023787;
	b=gsxA1NOT/kNFBU3JKPE0u8gaG5f0V00AGJou/txxJFyIAh04/VlWnFYKrTpehcW3E/xg
	 4vA81yVfDxG5mSeS9qU4GUBsV6zL/pWBHpnfyL1VpPvB9JInBmOGbWnP6fzLhMENI8poZ
	 YnjG1pj/K0QOSWZ791PGWgq6dbFWFaxOrYYBFNki9COL45VLgFPPPPj7gvfZmvIeQJxHj
	 TGs8ZJzmJ877u0PZCaGJ06wQgr4a+ii36iFXPcAWz/h3aRkMBHOnmcp07y1L71LTg4xyu
	 FHCYzFYoWaMiGxjVZtX8SiV0/HuJqon56rw75/y87wCk/D4yNWg8Gm/5QQV8019Q1LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023787;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PxYvuBBpN+GLVGxbRN/8VjCPJcRpy8kLXO1t1OkYiAY=;
	b=5Z+4pdc2vChg+3UCFtAUuGrpw42docpXLSvYCDKh0E7svDjb+eabQ3FczNPRyttUggT3
	 oo+5GwiptOEfuE9lP4Ffh1cH2h/C6OLneTFIJbqW100eY18AYMJkYLaCOFjZPG73ucrtW
	 gk7QBq7AuaedS4qJLbe1SHB3//V58DiDmuEpwKu1MzPRFzNB/Ra4qFJOw76ibq9bc7r3p
	 UDFBnM9s/wL9fkGsc/dRwMEep4mihUr2kQCKr05Q/t2nZ8mStvPOKShocW4CRBnzK6Qgs
	 U829ffGWfghwGIXZZEB/1rYibGbgzMsTUkdGDznSGS1lZkZNrzVnxcgw4mr4537imTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=niJXyf71;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87864606A327;
	Fri, 11 Dec 2026 21:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=niJXyf71
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40DD21F01563;
	Fri, 11 Dec 2026 21:16:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797023787;
	bh=PxYvuBBpN+GLVGxbRN/8VjCPJcRpy8kLXO1t1OkYiAY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=niJXyf71A4wZFQRYKapAVxCdU3SkEiz3wi5TK3KI8ylnV3H0hc7u/kwL/QQEot3QV
	 NrfXd9iYcE2nT4PLyEpAORzAtvJwNJInzl3FOU3CY9OhsscXtnwlkZPMRw/gQ3z/44
	 tnY4f8NomcjK7yl56v5EY05Lpqmsax8BH9h9aBaR1m3JCSe586HWsz05kd36z2z7gS
	 PrcDw4L9nDNJP2HXEWHwD42wdfcbpZYXAIjn/3BbdM3B8jrhZ+/MQrorX71O+q415c
	 CAR2cYR6AHJuu9iP8ti8kI1mA2lKqXdgU0DwmD1jEn0gVxb7sLfHOAMKWENLGTdKL7
	 N+bLK3iEORgPA==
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
Subject: Re: [PATCH 6.18 000/583] 6.18.68-rc2 review
Date: Fri, 11 Dec 2026 22:16:15 +0100
Message-ID: <20261211211615.84871-1-ojeda@kernel.org>
In-Reply-To: <20261211105211.123655142@linuxfoundation.org>
References: <20261211105211.123655142@linuxfoundation.org>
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

On Fri, 11 Dec 2026 12:06:14 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 6.18.68 release.
> There are 583 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.

Boot-tested under QEMU for Rust x86_64, arm64 and riscv64; built-tested
for loongarch64 and arm32:

Tested-by: Miguel Ojeda <ojeda@kernel.org>

The `nfs4proc` x86_64 errors are gone now -- like for the others.

Thanks!

Cheers,
Miguel
