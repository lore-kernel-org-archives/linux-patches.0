Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091575;
	b=pQqtyapWQ8uob4ITpOcUtrrlvK2qOgMD8SWR1doMBm8mUdP3YkbH7FdpebEQYjuMCgFw
	 1hs0+lIUIyPZ3GOFVASbcps/6AyERLGShR6Dp3xhNass/fUqmmxBhoz6mleVR3mEUlua6
	 9sgAb2XdyXaeh+Av27YWV9nUJCMVOFVEGluJa5pM0uNl38YLlowSPjp043XSaGi8tw7FM
	 eMhxZN8oWw0D++n+q3lrmTx9m4fgQtbPrOd/WQ6djk039sC7sWcPnXzRDQRfDS/40L8xC
	 wt7Yay15O6lMiARPZt4MdiNx9GsMKkw4ED8HhVh2WtPPGnUpPWohMid4S8AYrRQStSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091575;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mmBNxRnIfFrKCiV/uJB+JBYF7WRH1tkSuHsZ3IT8L/Q=;
	b=tk6l7KO55NLJmpR799pcZonC0T4eG1FeAlZOPvzVXQV10XOTNbo2q+KCfvJHjzVXNRPJ
	 DVjqLa3NLukl4t60dpvV6linErET0NYF0BGRVeTQ/+9hgQLFNLnars16crkIdTxH0bkKg
	 GTdHuZueK/Z1/I7tf3KsAn+keIoFhUZlrQ1w0H6sLQk4q+2V3qpw770wJLQH24mofog6C
	 UAJBFX2N0P5Z+Et0oevbbVbxQV9WrO+lVgucIeOowq80RRGNHaFKU6PR68WiJckS5CdVQ
	 75QFBTMbuSJNQPhsEzyeO2jizj7HAvOjgOTANjx1s6+adsFqFN0ctbt73N9qyGnW9BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKPp36Ti;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6250606A31A;
	Sat, 12 Dec 2026 16:06:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YKPp36Ti
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C982D1F00936;
	Sat, 12 Dec 2026 16:06:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797091574;
	bh=mmBNxRnIfFrKCiV/uJB+JBYF7WRH1tkSuHsZ3IT8L/Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YKPp36Tiysz39x5EyQRiOQa0qT943fejaV5mLjPrmnuaSocZg6rHYxUSmKOQCiZ5y
	 Yh7hoq1miUmYrksl5/nbLY95TgmcMLUPoF69Uz4WhzGTKEEsMBqk5o0XnDOHhISjO6
	 MWjTMgRal025ryc2xg/URDFVLw+csPyv33R8Bc2N6c21/WsGyoStnWET3uhMEQjexC
	 FkPMcgku+dVmZVdA4yeDZyTvmMdvrb8Jwg59w9wcU6jsBBg9u9/FDOLvxbKt/Gcm98
	 60SbevO9M4mDCLqtL9P/A7Xlr5e4Y6qzn1m2dMfgTLo9iRDCAI9WbN1Hpc1yRZW4RW
	 oagOXKY3eZQiw==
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
Subject: Re: [PATCH 6.18 000/583] 6.18.68-rc2 review
Date: Sat, 12 Dec 2026 08:06:01 -0800
Message-ID: <20261212160601.159923-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <2026121213-treadmill-veto-9357@gregkh>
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

On Sat, 12 Dec 2026 10:01:45 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:

> On Fri, Dec 11, 2026 at 06:49:28PM -0800, SJ Park wrote:
[...]
> > Maybe we need to add another dependency commit, or add a quick fix like above?
> 
> Can you turn that into a patch I can merge with the original?

Sure, just sent [1] it.

https://lore.kernel.org/20261212160448.159894-1-sj@kernel.org


Thanks,
SJ

[...]
