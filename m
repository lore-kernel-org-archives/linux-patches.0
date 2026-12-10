Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915123;
	b=jjHi8KtfyDP1gBZ/TSoslUa2rk+MdGTYT+v9/yDCE/qXZcLMYxQ/BQof1qZCiB9cj/gB
	 jC+utJpc/6qOzjZ9jcXprsd0GXCiaEcmS6JBgJZB/mfUh6jQrcpsQvNRNrtAZJJ8OArW6
	 wb4iJrHWJtQ7iTFj2NoB3bHnNG95w0AwNQfvSyvRRsN8LMfneJyo9XtmSWqnbZafWcXEB
	 WvkkOWmtvzkzGthVs3AVHDIZEfvn2C1VvNGsqF/TESWqioDVTVFqSjHBb1T2J/rZuUEcT
	 CrgaIfGiCTO+RNmCIRaYDYsKGEd4UQ406zmTf2vSA805z7zjddSg5CcLkaSfhfQV5hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915123;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lEXJra2OfmPxUv/CLRd6vby2Ln2Ol9nMt7vtcMLnPDQ=;
	b=4y27E7nQlWL1rl7eSk8A945WWdEG2djRaoT5sEHIi7UGW60J0T4EjH14qWYnLqMjBdxv
	 zWgtXpan7+Pl7CjlQ7PR49ZUBohgbQhoILi0lPT3CxubKeuhhzGnxHmtdajKVcKunJdwu
	 Tj66MSrPTtbZxdfIaGOON4dFU+gpLbmC0v8g2pRwcE2RZxK9vRrkc47Nd3ON1ubmnSYsp
	 h+uEIJqgG7nxmmyEuwuM5gM/ZL0TKkh/eltLz2fJn7nlr9qVry/QRsLhD1imMZHAL+WFK
	 e1Z66uWMN4juDDTLySmESjocvhbbdy+0VlNV3xBMIBv9UyT0mE3zCdy7WBPbcnRV10w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QyQeKF2S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C713B606A31A;
	Thu, 10 Dec 2026 15:05:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QyQeKF2S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6CF61F00936;
	Thu, 10 Dec 2026 15:05:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915123;
	bh=lEXJra2OfmPxUv/CLRd6vby2Ln2Ol9nMt7vtcMLnPDQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QyQeKF2SNOn5PxRtyna4CGnsKUbA+VtVMM/wDCvfzwsZpNyXP0ROQwcI6eDBnMI7R
	 9zAGfwscZJmXpKbXKSGp6Qu3T+NEloZP0A7+gVPYIxfgs78S7BSIYukafY0BtQJwEy
	 nDSxpEzNDdkN1Y+1tAYgehqJZCSdGI6+czeC7UzKMm4TVR4INdX7xQYTLA0mP17cnd
	 fnRJqDcRjsoP9ziaS7ejlYAWUx+SHftbFh32+7dZ/bIp0fipXdkgdqaVsq2rZpqfRP
	 63N/Y1HYHlDcNEOqI9CXnR3xFci/OFjmlk5aTeAWN0WUHQ8rbyIH92WR2nYyptzlOs
	 8w+/8eU7myKag==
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
Subject: Re: [PATCH 6.1 000/443] 6.1.195-rc1 review
Date: Thu, 10 Dec 2026 07:05:15 -0800
Message-ID: <20261210150516.99327-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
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

On Thu, 10 Dec 2026 14:33:23 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:

> This is the start of the stable review cycle for the 6.1.195 release.
> There are 443 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

This rc kernel passes DAMON functionality test [1] on my test machine.

Tested-by: SJ Park <sj@kernel.org>

[1] https://github.com/damonitor/damon-tests/tree/next/corr


Thanks,
SJ

[...]
