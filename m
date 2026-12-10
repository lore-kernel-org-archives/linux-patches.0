Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933883;
	b=Pc90Qw6Otql1vOE0spfbyvb0smRKDs/yzkxREGXorUIk8DmTpXIHGJ2xhF3Sub2IWp4N
	 S3OlrEi7nCMZemBbI6fZgnltqgQgQy/PJ0TySZLFSFkgkoJmCXmHbDcsrToilpcaujWty
	 8aLIlxibEaDQkfE5LPfkBcPPDVCLPlYHurdRp3/RdFq3cIuz2D94TtqHxypxRojQCDSqD
	 lLgkr/N4zmgVzuHWwO8pWi9vQZib0R6BTmE5uKmXG07OFuObr5sHOgRyricZ2SF2rM8zP
	 1zV7KKzTQNiy+KXcDxoL29Rc1fSkHxBQQNEx7aTX8unNXE2epQRT1/EwYRdTA8gsw7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933883;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xhSDOmNea0NAeFyNZR3NK2kLQi9pdVTzQyGj0WPUpng=;
	b=REvLhKYUNjmYC8W5RaLJALsDKGf4TU0CkJEC2sf9KDM/3zo9xl9gGw3fleyrZ4+LrwPQ
	 /wfUG9WR8AGVAAPT/YQMIAOH/LhpC40//w3SIP5Sby7bdxzPc+4idlXu2kCwPvERxWo5N
	 ON1s4s5AeRigkCfaGogN0ZueLhBeJlVjHwbHvFYVcIysA035QJN0l4y0amuwPu8vGERs6
	 55rStKRiqcFeSTlpxBHdBt8Lh+7mxIx7HrKJk9ZtgmWwoHj1/Tw/DWkFIZz+hz7kn+JzD
	 LcUSVBDexld7PW4P/1a2mMsjBM6mtNofkueTwTPpfTwJ9ROYVorPvkmACYOuYyf46Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RKPdRi94;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C49606A31D;
	Thu, 10 Dec 2026 20:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RKPdRi94
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BA601F00A14;
	Thu, 10 Dec 2026 20:17:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933883;
	bh=xhSDOmNea0NAeFyNZR3NK2kLQi9pdVTzQyGj0WPUpng=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RKPdRi94WEiJ18ttSkV7BUsbrclOIQkyG9Zw0h9CFyp621ltq3P0Qdm/jMveQufx+
	 yFRkC8RGkVaQpjwXaUBPdYHs8hbuBQP2Cxhw0AVMYzaaFTCZHDaCCkQZligxAVXqLl
	 KpkUDI6CdztiKAkhwN1uPl+NIAE5Luff+Tubtk5jFpN4QXxb38piwCYeTIfV30HLye
	 UH2XIiFRNaT8FIoR98IJFkNHW87YZQma7MNFMeYbsc0DqLUKtelES7eHDlBBg5QxGd
	 l9ltiGO+n3iilb8AzMz6fiY3iemy5/sU4H4eRT/xq0lvM4rxvlBAn+MwmZ60KbiEGe
	 FPQpJv3v+sLfA==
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
Subject: Re: [PATCH 7.3 000/509] 7.3.9-rc1 review
Date: Thu, 10 Dec 2026 21:17:48 +0100
Message-ID: <20261210201748.47012-1-ojeda@kernel.org>
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

On Thu, 10 Dec 2026 14:32:27 +0100 Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 7.3.9 release.
> There are 509 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sat, 12 Dec 2026 13:39:21 +0000.
> Anything received after that time might be too late.

Boot-tested under QEMU for Rust x86_64, arm64 and riscv64; built-tested
for loongarch64 and arm32:

Tested-by: Miguel Ojeda <ojeda@kernel.org>

Thanks!

Cheers,
Miguel
