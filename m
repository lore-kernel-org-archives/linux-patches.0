Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797469260;
	b=CdDoEfPeZk2wunDa+9h96k1RQf38WMWw2UqwKuKfb2ixwu0RBvDc4pnrpdFaQGdyia5G
	 zAKBDZRgoGrlpD7I50i5anhmKKw56otso9tmz5QcZMamhy4LY3yxLsV2/WTa4vrxZPbqA
	 g3JxcKBYc0gOEG6ufmTb+b9jfMSzEJjUk5aPRsV0mnsXk7KmkcwisfjnWZXMM6Bt4fX5U
	 ohk4YBddZGk9qpt2Jgwhpl/H8LdlphHzErBaSnHxa3p07kT/ifqHq41Er7FS7qqUZrMh4
	 6MgiO1IPiOw2eykm1a2Y40j6MIi/dK5iVrnSGXs7R+USwOCjSqQI0b7rZrtqv8ySo6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469260;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VOJ2mJq4uDEyAuyvXzOC/1IANVVc6drp00P4ggfvBok=;
	b=mk5O7O3YYjv0bhC/JGEBtFMrSB39rOL5HYdjOvbtQ3nYO20c7JSBaA8IYCoufj4Q6EUG
	 qYiAjfWrmA61TdP07KFYC6pLdF4jXz9FyUJsOQbAczDYdTb4iQbcBHq5F0IWA15tYb5JE
	 vewdoMcfX94YM5Laha1suZfAaaUt5N14U4q6r7Pw8q/v4AllZQdo/SYqow1t3E5xcrbAl
	 ckXQuWpp1+BwSjF5l2t2bY40zOn6/EWkIgUQTflqwtCvK15Tc/X2y6HpfjxYErgc85ZRV
	 hLdb2OGOFM+vQfOJpog9kW6xTEPxMjFD6Etpmj1o1dtY6Uv8pWjhJcFlJScs9KSkdNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WH+qr3n2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943CF606A31D;
	Thu, 17 Dec 2026 01:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WH+qr3n2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2A241F00936;
	Thu, 17 Dec 2026 01:00:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797469260;
	bh=VOJ2mJq4uDEyAuyvXzOC/1IANVVc6drp00P4ggfvBok=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WH+qr3n2qycOtdYRlSnHfGDDHn3cvIjgZZcjqDL7JpDaVgPPMZ/gbpRP4t89QN/zr
	 mloyfSaWSFZpl58OBF8KplIDiZF/Q140SM9SpgyOfMv1GG2UkTYDSaaotX/Czy6Nzn
	 XQuvxB0+MxKCP8FlR53CiH7dcuSaG50Lk1pBRE7x9mRx9CY2LHQJZNW1wXg8FJtUX3
	 VXNQzuvtvbd0AxK67w2Os0IftuOwR0z4oey3DlYXiLHKGNQgPLt0NkQ51KpDXBipT7
	 QMHzryre4yLq0jEf/aMi9X43fq+Zq1QA/vry5EDuK+sOlub5qAv3hXcZah8ZpjdinJ
	 FPUDJWYYICwTA==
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
Subject: Re: [PATCH 6.6 000/631] 6.6.166-rc1 review
Date: Wed, 16 Dec 2026 17:00:51 -0800
Message-ID: <20261217010052.154379-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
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

On Wed, 16 Dec 2026 15:42:56 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:

> This is the start of the stable review cycle for the 6.6.166 release.
> There are 631 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

This rc kernel passes DAMON functionality test [1] on my test machine.

Tested-by: SJ Park <sj@kernel.org>

[1] https://github.com/damonitor/damon-tests/tree/next/corr


Thanks,
SJ

[...]
