Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492267;
	b=EuMgoBeMgYNX2p2iq4JVeZvdF7iDAyX/JJfQMMnqfgiiCeiAoDORKCzB1kaml6PvA16N
	 rpKq2Otap31gNQF+KnGWPMeJyZo0KZI95WtDTKBCeVvbd9Tu/MMrRXeX7mwdI2+WWaaSq
	 OZFGaAV260SarM/iISdD+TY7qPyOuTBdU0kdDjb4wLQD+hjPW7ADrQO6HidDrerLi7Wpk
	 zoe18cPLuIYl0bi1KUikPA6A2gJTVb9ewZM9beJlz1B3WAsM1wGge9hv3OL3tU+HZgdWf
	 QkkFMCPmEVt7j4m1zwh58ZzQRvgociRfT8Mq0RIep202dH/Z5lFab2xS1tDCHrcAMzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492267;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=LQoB+A0/Ui7mBeojyLEOyHrY4lvSc1/+18n0TK0JSGE=;
	b=qlC75OzXroLQWPCEoY66ech9W3nVLyHCgidRCnRC+8gD6xGQ67qI3KDde4ri6cT7K6MI
	 ZFr9WhkUudIVq/xIPZWZEqgJ9wde+aP7FM/43OLa6lwwdb0nkTEeJz98QgEBCnO9ZIUko
	 iNBOoCAg3lWUcxgpkLgwnFDDzlsAO8r2KWcn0zzNq1Xq95ylKfMe5TIJLY7ebSdbbp1W/
	 wt0LDtJP0A7FKwwb0n5bMUY0So+4+a6XFZZ+P4ZmsozrtI0C/im0FGPkaZ7HDHy0PTjlN
	 duXTm9bDP0cUM32QBfM+fSSkaGp6VTd5Tq7qv2oQAVhPeLK3WG34S9CD4PVF9IQ27Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=kZzL+F65;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D36BA606A332
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 07:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D36BA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=kZzL+F65
Received: from francesco-nb (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 81EB31F939;
	Thu, 17 Dec 2026 08:24:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797492265;
	bh=LQoB+A0/Ui7mBeojyLEOyHrY4lvSc1/+18n0TK0JSGE=; h=From:To:Subject;
	b=kZzL+F65zFgGqpWIbFrWgLoPuKG6B4DsFhAADgQvtWQ7Z1oXzXdU99lcrFubKiuwV
	 HSLQGrNr+gR1PSF/JjZ0T1Re4itERnahcn2mymYNndeDHf4XrLGHRkbmkcnoP07czX
	 5b46rhWFoCNkhL9YqASYa9pXNoSasFmKGbCjw/GbjORe8sX5vWbviEm4ZKpjr8/aoB
	 5245j8Lx1HFn6XSJ886m2wRPmjfs423IQi6Kaq8N/e/Kh9Hfed3fpxFnxay0pKZJ+d
	 dZuVLdcppL27LZd9eoCXoSnE/Gl6Knt+VUKRpUd8x9fC80hLhMTmrL+8n9zdzh+ueE
	 j4MYuGTI3liTQ==
Date: Thu, 17 Dec 2026 08:24:23 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 6.12 000/747] 6.12.123-rc1 review
Message-ID: <20261217072423.GB16118@francesco-nb>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>

On Wed, Dec 16, 2026 at 03:41:10PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.123 release.
> There are 747 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Tested-by: Francesco Dolcini <francesco.dolcini@toradex.com>

