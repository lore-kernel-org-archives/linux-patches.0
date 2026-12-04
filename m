Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400656;
	b=cib7+MN89rx1IpT3dgEnD8BQinm3aqbzgGx+FJkJ9V3/kvBqVHdLGv954GKhvrb4poiP
	 hRpEF2W9Mn4CBv10JpwyOOHNQCbP7v+GEaZoDANX0G6gkKFO9OnwDzZzdETbxLdvSgIJz
	 fQhj9/JK85cwNwKy/coJEKkfGcR/e9WcWk8ce3SLTVoUmaBgijuHzclryUquSbI7A+rXp
	 HbJyTW0YteIUawLClDHOSmpvKQxQ1UMJ+9APrxbXGdJlW7kZhcyGZ9FtCmCGv5FJUmyXG
	 IYLTpGsTUU18zwPANJM+k+WDvsDHisxQCGPLmNuVpEOYn2p8oU3wqphM6Ew29BLHh4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400656;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CYNRNCONFwPu+oxDFo1+qhgoLS5s3eJTWl6OueZMVZo=;
	b=ELw7KGUGPo2bQEaa/xMuXvGJ3trjljgqcCTD+xDqPyOSG4M+5j89+0OVPS10xsBfCkwl
	 dSw+jXMPC6NvKTM7u7GFnwKqgeCWhB+SqYoeOEzfpvB2f8Hsr/hxNQq6aVHbolgZuTgeR
	 ktmIlNOFNa0cg5IlmkDmIrdJVD3v5p0X0WBtqoyRBwJrW40uPj7tWv2ZHDr3x1N2CQNuM
	 bNXro7HMUvdELOkFXgjGYLb7FkcroM9kJJQlDJ/adH3gyK+eJoLCYbO50hlTXzzCGKRZD
	 axELLAy4W05VwNPk6ZyABkNoXUfjmcZ/05/vZ9A7+lnP+g7NVgyDZlzQAZ4pW4jhvUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqfh+kI9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40DDB606A322;
	Fri,  4 Dec 2026 16:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqfh+kI9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 318DC1F000C2;
	Fri,  4 Dec 2026 16:10:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796400655;
	bh=CYNRNCONFwPu+oxDFo1+qhgoLS5s3eJTWl6OueZMVZo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eqfh+kI9ZQ9O/mpSnmIcgetlxxJv3BERCHyG0r8CFh2foLl6ptfiIyjtghrORLckM
	 lVMb2Hn9DCOHtFIxYQMTQatZLne+cNcVpvGEdTQTzPI6DdLRp24XpaqGvmQDm56xAR
	 T5N7H82uzxUAbKxy77beEMfu3GzEpf3ttKZY3iNw8qpvNp3DB5LaaxXxxZOyMC3kuH
	 zFl2kujEDe9RGedPYIBOPjVjJA72wRSEZZbPnNbVpofz4HlOes8SD6JNDAgH0CbndQ
	 ZgK6XGEYHWkRXWATtxIYli8icbx76uSyi7OeBpApeDRm56ctrhH3A4HVKphtPFK/84
	 6k69XOJYXqMlw==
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
Subject: Re: [PATCH 6.12 000/555] 6.12.121-rc1 review
Date: Fri,  4 Dec 2026 17:10:38 +0100
Message-ID: <20261204161038.107021-1-ojeda@kernel.org>
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

On Fri, 04 Dec 2026 19:00:43 +0900 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 6.12.121 release.
> There are 555 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:57 +0000.
> Anything received after that time might be too late.

Boot-tested under QEMU for Rust x86_64, arm64 and riscv64; built-tested
for loongarch64:

Tested-by: Miguel Ojeda <ojeda@kernel.org>

Thanks!

Cheers,
Miguel
