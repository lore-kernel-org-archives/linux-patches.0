Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.227.220.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796515371;
	b=DuYk84Flmqb0X3DZYDC5jPB/AwpZqiJGiu7Nyq7VYE5mJKGy7rdkwoFk4KSBe39wO9O9
	 FKWifTYowIMcmnjA6lbIuXAjnPrYhhSHJ3GEfsMBHGV1jVKzbofBV2MEcDersRHMttkW3
	 Lx+DrB3x8SG1ZiqdVqigiNMjkWiTnVY4brXpqFTUpAsyDnZkcX7hLTFf6UT1ScVp/mov+
	 oF1TyVVzXr+yGpwVkWUgbpejdSBXzZlAbEf1TwnibeBoeNH8/kbMHZDWEGoSf2zSeF7fY
	 YLkD3odKV/5ls9x+6Vy7xqq3kCZFDafuQ9io0VVx42l3bB8HWzzx+l1sJqGVlzYYiwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796515371;
	h=DMARC-Filter:Date:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=o0sYHCr62BK61BWzHVpNrG3YDf7msBSh3y7fpD56G+E=;
	b=yw0D7SZpMwbGYQ7zNVRqPcsLJB8tRjOrdOSJcOoyN8rOChxz7iKhgnIK9/TAi2bbRo5Y
	 OH7sPisTQi6a/ZL7gYK6wH6sCTBnv6HwkvPT3Aw80dHda6BOHPa9G8tNLo02Siu5VraDq
	 U6U9awoi3oG2s5MheC1Q4DmPKo3rNERka3qQ+BeMnHDzuGXLDXkSkcjkW1irKt5mbalbr
	 SWZKPAiB9THBXpyfi5FA+rATfETxI75k7EMmqo4HjwyFUPRG74yA/h2BI2PiNqDuCyFFL
	 5DsguwY2B7Tt9U0Feo+Eybbi8KEowd0qpraJ3LBBEzkqvU/ZRD2i0RMJ8vkFfq8OTMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mareichelt.com;
	spf=pass smtp.mailfrom=mareichelt.com;
	dkim=pass header.d=mareichelt.com header.i=@mareichelt.com header.a=rsa-sha256 header.s=202107 header.b=LcCpOXkQ;
	arc=none smtp.remote-ip=91.227.220.155
Received: from mail.antaris-organics.com (mail.antaris-organics.com [91.227.220.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06768606A322
	for <patches@lists.linux.dev>; Sun,  6 Dec 2026 00:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06768606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mareichelt.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mareichelt.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mareichelt.com header.i=@mareichelt.com header.a=rsa-sha256 header.s=202107 header.b=LcCpOXkQ
Date: Sun, 6 Dec 2026 01:02:41 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mareichelt.com;
	s=202107; t=1796515363;
	bh=o0sYHCr62BK61BWzHVpNrG3YDf7msBSh3y7fpD56G+E=;
	h=Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:date:
	 author:from:to:subject:message-id:in-reply-to:references:
	 mail-followup-to:openpgp:mime-version:content-type:
	 content-transfer-encoding:author:from:subject:date:to:cc:
	 resent-author:resent-date:resent-from:resent-sender:resent-to:
	 resent-cc:resent-reply-to:resent-message-id:in-reply-to:references:
	 mime-version:content-type:content-transfer-encoding:
	 content-disposition:content-id:content-description:message-id:
	 mail-followup-to:openpgp;
	b=LcCpOXkQuN7moePNCZuO+1g0Cw5cEiBUTCZPhNsBtgnuPJ5+EaEUYsL6tUPZX7ork
	 ZFGDr8c/iWYHRKeu29K74+onpBJEf72jL9S1E81M96YLyPNURHhSVljQ9bXYS/FbZM
	 Vl+fBLkd01IaquE92UvSE0Xeh/5rmJ05rD0Ny5/Uljri0vMny6B6WpK9k8a6RRT0dG
	 po+KecPD3PnTJvVI+ADsSyp2HCKqA3pibj9nNN9rI/FIrj45Gtvjavc9fCTXXXsOAR
	 yS6UGAuDN13EpTwwgCC62w1TUUxia6GnIMz6fqnccFZLiPo+Pr/S+Wgq1rhgO6rLnP
	 oS5zmVDRmRtPA==
From: Markus Reichelt <lkt+2023@mareichelt.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 7.3 000/742] 7.3.8-rc1 review
Message-ID: <20261206000241.GB2942@pc21.mareichelt.com>
Mail-Followup-To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
References: <20261204100635.034361255@linuxfoundation.org>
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
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>

* Greg Kroah-Hartman <gregkh@linuxfoundation.org> wrote:

> This is the start of the stable review cycle for the 7.3.8 release.
> There are 742 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:05:01 +0000.
> Anything received after that time might be too late.

7.3.8-rc1 compiles on x86_64 (Xeon E5-1620 v2, Slackware64-15.0),
and boots & runs on x86_64 (Xeon Gold 6142, Slackware64-current).
No regressions observed during boot & my custom tests.

Tested-by: Markus Reichelt <>
