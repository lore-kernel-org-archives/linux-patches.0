Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008017;
	b=T87VD0mhVx2g8WLjDW7RLrSTxuoVln46NUbW+Gf4R4a5JBCBXLVAQGPmyTA18XjqHRUU
	 /mTA4z4OulGKP93PfTrC4bKnvKri3/hOLLSjkX9dx3xCwCmDZnYqLhgo6PbqSkqbr/MUE
	 p9CrE51D19BL8UAxUN3ha7gRdfJmDrP8iqmxmqbXkn/cpdvjnBgGhtyVRd0NkxuCtsFUb
	 qKY+bgN/tnW6ou9iXfhbSKX6RVvgaVhty20KBrEEzdWrVX29pbDhjqJmUB8CY8BYD6i0a
	 nOX12SQpKuF3KxTYIf/loYtI6Nrx95tVezqUhAflGBVTTbyB+AKtoKZrHU8dGCJs4iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008017;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-MBO-RS-META:X-MBO-RS-ID;
	bh=KaxpJT7u7wsGnFqopK7Pz9fClaCMAubzNC1dKzO8Pj4=;
	b=3CPAlr8qXUBnlOTMNPVA6za0MNRwg7w3WHelxiOeZopKlFn2Dk8p/+CHmmbVN5O1PNGt
	 suYeKbAObu3IFBDFa4n8+sYgp4dlVmsl4HkJhy9Xx2F5ivMR45peGXuB7DLpubr7oJx6p
	 QaDpWb511/e8M02uFVse7TT6Qpj+7t5S/Fm5GjHFOIpW20aBKRtW9UXmsa3CGxOcAclYH
	 ZqOJwdomHrH5bU+se2kuSTAovyL02Ah5wI9PRB0Cvcn+ueVqQP6ZkvF2jzcKE9+zyqIh+
	 x/gLaV6eykDeg88J1FF4IWiBj7aFJhd/TivpL847KgdQQVXZBZR+VSix6QlpfEIoQxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="ua/okh7Q";
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D802606A333
	for <patches@lists.linux.dev>; Wed, 23 Dec 2026 06:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D802606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ua/okh7Q
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jvMn84C62z8vjL;
	Wed, 23 Dec 2026 07:40:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798008012;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KaxpJT7u7wsGnFqopK7Pz9fClaCMAubzNC1dKzO8Pj4=;
	b=ua/okh7Q2rJfDSzo4jbwjofK5/QLmk/iVAWCh8rYeZWOC7M3sQpQ41QhTIMUZYsMW1QPga
	+midxOmsrswZuB43OYhU0H9LvuICwGWzrZ9RcSghBr/FReo4k4t/aoPWHYNtHXBgGFKKal
	SofQozUIBXWPuPOaxxqTNlE5a5VOMyNtcimFFPLFuQRA2L04WOShMK40bPNvlgtgVS5C2V
	KYw36yreGO7EHCgf/iA4Tyqkuxi5PQyZ3Vdxl9afAx17Bep3PT7QX+QX51KcKXKWooSRX1
	mxQJK6qyurtJf25SkX9dguvUssVm2VZ5gQdbGLKblKWFlh1hIfx8s6doWK8m7g==
Date: Wed, 23 Dec 2026 07:40:07 +0100
From: Benjamin Boortz <bennib@mailbox.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org, akpm@linux-foundation.org, 
	linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org, 
	lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com, 
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, 
	broonie@kernel.org, achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
Message-ID: <aytstZdJM7AttUQG@bb-82jq>
References: <20261221155105.993400613@linuxfoundation.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
X-MBO-RS-META: dhjsw9yfpfqthuwusacxnp9bp58wz9gk
X-MBO-RS-ID: f2d3909db01234490f2

On Mon, Dec 21, 2026 at 04:48:20PM +0100, Greg Kroah-Hartman wrote:

>This is the start of the stable review cycle for the 7.3.11 release.
>There are 359 patches in this series, all will be posted as a response
>to this one.  If anyone has any issues with these being applied, please
>let me know.

Build and boot tested with QEMU for x86_64, i386, arm64, and riscv
across multiple configurations, and boots on AMD Ryzen 7 5800H.
No regressions observed.

Tested-by: Benjamin Boortz <bennib@mailbox.org>
