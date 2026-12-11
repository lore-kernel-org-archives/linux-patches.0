Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999205;
	b=rCpAz14rap/xuEc89Ju6/D0/YCpXsQx/0/jaNY4KtqEyp5sPqifMkBtVa22raulTzIL0
	 d32bjxdMJ3RoYQWjsXQKx+VTCndjbaIOAKA9Juxx4XkRQUuwm4GxzhR5VRJujIf4TVMG4
	 C67RNe/m/5swWgjQJP+xAn2zEZudmC1M/KhSD+AZ7ATZrvtQtIZBIr3Ju8qAxXM6hd3g1
	 +SggbhMHPgMLLC6qfglmZrNpWH40mS39It+VU3mxkAFqexKrnyPRVDO6Vwc+NR6ITJPOd
	 XMjt90v68oCd8qeSWo5csnRNVSWJaoMOu8IT939bCZoKYXwLnzlTIEdT7RcER/z9vxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999205;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=3Cb5SlKiWf6ieAx4SdunCtdGW7p916N/21L5kUxqoHc=;
	b=DTmHqSmEOqEJLsyGeUl5yeiVGJFAkPw1vcN3RosXggdBsFgnbt20+a+Wz6cHwTqZOb/P
	 6RvCquKDcunqnWLHHjoAvzw0nA95vLMfQK+kEZu/FDGqHqEP5XQaTje2ttzXw6cxBHclZ
	 8idi6egSTKjzJCz9I9ov9SDiylOYgTKVSd5hQC+7RDUTv3twC98E8JsVy33pWJ1FcsJRE
	 c6dqON5jeG+rbCIxMt8GRSkD1L1lQKosMHDlH/LnR5eJuB+vcMy4CbTqruQZ/Czv0y7fa
	 HMp9AcTc23FdUcUFUK6+wO5S83VNqTV4sGwqDy2e8tAE15SGbEAP4bjJ+bqKlLzbR8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=tRrTxINE;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB34606A325
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 14:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CB34606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=tRrTxINE
Received: from francesco-nb (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 5819C1FAA3;
	Fri, 11 Dec 2026 15:26:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1796999196;
	bh=3Cb5SlKiWf6ieAx4SdunCtdGW7p916N/21L5kUxqoHc=; h=From:To:Subject;
	b=tRrTxINEXRJspsnMvzhOpMR5mLVwMlvn3Lnzj4L/TdH3axOBZJzbQyvqArOl5Nw7H
	 A9RWAzZZyOnww4RKO/nCJySqkcVmga8o3OP2FPZ1F9yy0lEGSnSkK2KZNeGgoQX2vJ
	 4V34aYWlDOXko9CYljwb8AAVq+PdhYUhp64Q1padHkv5E1lABINzyQoCeqk4aHekUl
	 ukXMsEG5rt0fQBydRKSAMdBPyuYsmkHlD9LiUvVksfavQ4gG2B3t6KhuMXqR8NghXT
	 4NdFZ+yHqBErc7cjt53XFmLfFii+I6cFvIHlefhmAu46qu1l2mr4OKUGZB2iJueqWT
	 FpAOQxiqqetUA==
Date: Fri, 11 Dec 2026 15:26:31 +0100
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
Subject: Re: [PATCH 6.18 000/583] 6.18.68-rc2 review
Message-ID: <20261211142631.GA160938@francesco-nb>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211105211.123655142@linuxfoundation.org>

On Fri, Dec 11, 2026 at 12:06:14PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.68 release.
> There are 583 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Tested-by: Francesco Dolcini <francesco.dolcini@toradex.com>

