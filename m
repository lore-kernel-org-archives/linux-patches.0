Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897465;
	b=rxofy0Ee0ZLUMQMFjXLeaT+mDUYkt2QfOR2Mw2S6Uc9Yq6b9fwCiAZmiIb2ZTZ0+/+Y9
	 kdR9MUwHv05MTqfDD9a2qSov/71uedOFgKdZ6xltV2/8H+bSAP7V46jV6BAzfKODbD1Lg
	 3VgLsMk/t9k8qgVCkgq0RbEVDK6CdsYKKyxUT6FGNxYmRGLfJoMxZopCitRb5/afYOI4t
	 UMQRGcq6/icVyUJN7nY9TZztDN9+e33Y5Ccj4Sk7ShTkiHCvOIG5pGDowtTyDDVhsXKGm
	 urc0NgJa5+i7/+AK7yPcnZW462Q/eeQtI7Wyc+fS6Wu468EJd7SeGLWhsHm1L4oJggw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897465;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qp3CBAENHfzNkUkFA+Sa5+xpzlL6Za5avfvn/8GA1GM=;
	b=paQ4gpvi6534S4vgQ9EJYYWNtOAuIt5U4xFlwNuScSsab7TZktlVo3Bs8SW0ALq6sJD3
	 pArzQoSgyCXtXJwpCISgl0Sav4ThA9rBHUGOS2t69Essu0om63nvlRbCDljYoXOwz6ObS
	 Qt+ZgDp2DfmJRmJadxe4A2Cdge35F0TsQ5gsG5xIeWthbpKKkGJftBAjB0fjknCnPkypR
	 FgIAiKdMnpzDmzy8vfmJEdC9BgBHt1nB+3GhQwR7Wd/fEYWIMmdGk1T2oAQlKtDaPPRA0
	 EIBo1Fg6zt+UlikEgf+zDMutyhjJJKXSbDpKse1WAKt6pOA7qxuDAZeHSXFcqYQUSYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MOTZzFGq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3CE606A31A;
	Mon, 21 Dec 2026 23:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MOTZzFGq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD6301F000D9;
	Mon, 21 Dec 2026 23:57:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897465;
	bh=qp3CBAENHfzNkUkFA+Sa5+xpzlL6Za5avfvn/8GA1GM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MOTZzFGqXRoSM1mTg2wiFBS2j1Uma/+ahWq+4wQiuEo3hbitq3vrhWSjD3qrKp2ST
	 YBNGuuzFbrTKNXIBxh6IaNRqaa7GPvWKxz5OWtcceZj60YBz6zD138OihAiD050ZGd
	 ygeA0htZapgfHV/dT4wj27pU+QQby153EwvVrI5LKBAuX+Z3cM3DJoOc/Bvvhdd6QH
	 YCpqgwvWAwrZ62gGVPZ8nB/WjNDbr+uAqM0GnnN1HDbNGM8ndlXK9OOY0n6UwuZWyt
	 BkhBUp6Y3gSapDIz2EX1TobuNyHcYPE6M9Ey7noFTKFeRfsH08gRrabobjfnwMymvL
	 toOTzqDhM++fw==
From: SJ Park <sj@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: SJ Park <sj@kernel.org>,
	stable@vger.kernel.org,
	patches@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	torvalds@linux-foundation.org,
	akpm@linux-foundation.org,
	linux@roeck-us.net,
	shuah@kernel.org,
	patches@kernelci.org,
	lkft-triage@lists.linaro.org,
	pavel@nabladev.com,
	jonathanh@nvidia.com,
	f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com,
	rwarsow@gmx.de,
	conor@kernel.org,
	hargar@microsoft.com,
	broonie@kernel.org,
	achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 6.18 000/336] 6.18.71-rc1 review
Date: Mon, 21 Dec 2026 15:57:37 -0800
Message-ID: <20261221235737.26055-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: 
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

On Mon, 21 Dec 2026 16:49:01 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:

> This is the start of the stable review cycle for the 6.18.71 release.
> There are 336 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

This rc kernel passes DAMON functionality test [1] on my test machine.

Tested-by: SJ Park <sj@kernel.org>

[1] https://github.com/damonitor/damon-tests/tree/next/corr


Thanks,
SJ

[...]
