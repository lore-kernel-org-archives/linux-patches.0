Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400930;
	b=ovuJ+9LKWPtbO/34KDLks0T0jh2UZ2Pbx1x44cSshh6m/fQ6+7CAaaO1cvJsonjvVOKS
	 Nog8JG3OMmgmrb7LvzokPslNNmcYk8YU46FFtyVCP3Aup4Bn1y7tTvzvS/LeCwi/4u1VS
	 292kDk9X0+m/EZdWIA6F87NjQ95CkvmKn7aPxkHa3YDgGnsm5X4z/80QQUoLF4el0hui6
	 cxTOqLqbL2wpoAS31hmdVnyjbwCCZkdBCTVwgusEUxwXvY0zS0pVJhI6FmLf/kwM0a6ae
	 KlEV+2jjIIvcxvPc+Vv6dVMK8MxwaweXng/wiYR57ewXmA7SnXOe6l8JMPlzheGXJnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400930;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cr7xXrWXNqEzmd1Mm0JyJmP8g5tO290fb8iFMkiFMQw=;
	b=YTXBo5G35EupTU6qR/8aknEKrozZa/8xrqRlRFqi/zX9puC32+2LGik3ajZ4y64dwbDB
	 6Jf5F4VUThX2JbJPr8Wu41viDH+Fb57tRGMZGED/8GAQUstgJ+NgWCYLvIsGKZ0EUGpO1
	 S6h982NeEVp3yPb9GvpH1gWPL68sYk+KEYJj9qPC88bpiGeBB+iAy3xvVM7Yl2bRoiHYF
	 ler+RlZ9nYmXNoc0X9vsthNmg5IKjIXWg3VH5jTmFwtbKgnf5wtLCq+o9syr6MggC6Zz3
	 0OR+XNYa44ZtHT9U9YiDFJSDwdcB6InIhTaOITfdkp3uufk2kk6Bdryzz1pgUqI9IIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngApcXHz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC6E5606A32C;
	Fri,  4 Dec 2026 16:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngApcXHz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F047F1F000C2;
	Fri,  4 Dec 2026 16:15:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796400930;
	bh=cr7xXrWXNqEzmd1Mm0JyJmP8g5tO290fb8iFMkiFMQw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ngApcXHztHuEuBHS70UpNJ/pMyryk4q03PRZZ+zmUC8RfP4CvfZFX7ZuczvcRnAN1
	 imkIhbgw47H9QV2JIL4RKqSd9yDvEDT35dZG+iS1553r4agQ7hc8w9FBQDD8zUxqO/
	 oBSxwzHtcsMT8EKXzWSRjcpFoyy2OTScSmwz5BZHICLRysSrO1egDtxyKGFkosj8Xg
	 gMIi3H4Mpc5g9pvnjFJKb9ieBQHdRm9m188zWRJAIaaH8bGCFWZ3ABTHaVEIx7Elpt
	 cZKjQklih7obf8EKGqIghQ6B0j7Xx2ihlPxXc/fLQtYi7C66RV4vFPQciAR5HK54P0
	 sLbPSNUHBqhiA==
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
Subject: Re: [PATCH 6.18 000/703] 6.18.67-rc1 review
Date: Fri,  4 Dec 2026 17:15:15 +0100
Message-ID: <20261204161515.107317-1-ojeda@kernel.org>
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

On Fri, 04 Dec 2026 18:58:19 +0900 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 6.18.67 release.
> There are 703 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:59 +0000.
> Anything received after that time might be too late.

Boot-tested under QEMU for Rust x86_64, arm64 and riscv64; built-tested
for loongarch64 and arm32:

Tested-by: Miguel Ojeda <ojeda@kernel.org>

Thanks!

Cheers,
Miguel
