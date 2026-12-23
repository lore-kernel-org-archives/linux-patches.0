Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996803;
	b=oQRSaZlA8ln7yPpiXq1+34APLU+Ewxnn9UvVluKz/3ImfaqueuC+QNtp/jn9lyR2XZUE
	 AZDEoQK8jYlIQEv5cXDvI4SsoFOqZV5eNN4iA0VDDAa6IriAhvmtUd8e5fg+3xhrZzN8f
	 fIuQ3tAc67OxhOW7iOO9vUtJ73Ye1mOZ2tB2GswMIMVFnn5H5goOYALh4XFyxncckcVNc
	 aqg5SCkORILT8zHozNAwDkz8oRDmWIdzx5ied46oIYJtMFfddTPqP6jGgIt5wAG7JRVD3
	 /h75boih+AKqM/CJrvlGMQdUFkybSGvjz2i0P5NVcT+PWAjpm1+fTUnWtdZjP1MkXkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996803;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wDnoZE6qWvFzRGg1yamQ4sjlocnhgRRVYmTu2YwmOb8=;
	b=vYF2fYxWQptICRXfmCGokngLF4ZrfIkdeW4WK1MoX0yC0nCXgPjRYEXCeKs5aTM9LfVO
	 ZXWKsthNuExkOIsX1Gml/niFgyw+AyencfUNf1pgkv012zeOagFzRFnIqRm9mV8siswpH
	 XKX9TWUGKITQfCCE9qqpaEmHFiUG4yRKKDMf1T+SvFOzkDklrccvnInCv++f4WXE2C5tN
	 8NxzVdahLpzZ+Y/EchVZXWSevyHTqA5Ubdknib4MWVCDvJmoNCJqGVQYlW0COU0L+U2AQ
	 vfYP9lZlKE7CUL8nQMx8+guYlAxY0WJptnCe2O3W1Mn98lk4fXdhJibvWGcrS1HjHaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=seanlyon.dev;
	spf=pass smtp.mailfrom=seanlyon.dev;
	dkim=pass header.d=seanlyon.dev header.i=@seanlyon.dev header.a=rsa-sha256 header.s=fm2 header.b=YBadCdbC;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Hpiy6kMj;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69DF160A383D
	for <patches@lists.linux.dev>; Wed, 23 Dec 2026 03:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69DF160A383D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=seanlyon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seanlyon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=seanlyon.dev header.i=@seanlyon.dev header.a=rsa-sha256 header.s=fm2 header.b=YBadCdbC;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Hpiy6kMj
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 9434614002B0
	for <patches@lists.linux.dev>; Tue, 22 Dec 2026 22:33:21 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 22 Dec 2026 22:33:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=seanlyon.dev; h=
	cc:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1797996801; x=1798083201; bh=wDnoZE6qWv
	FzRGg1yamQ4sjlocnhgRRVYmTu2YwmOb8=; b=YBadCdbCOjui08oTmy0x2ak1Wb
	u1xsUnyPeP3wIU50lame0QVUrU7+E2NwmzG3HB2hwrdMkT8fnm2W0SvJW/pru1N1
	Q2vdikvm+SGba2bRG6IY/cFs9gxaijg7z/X6/j0+leVsvIlhAy11ECPslTPYkKuR
	zUxmPhtw2Qw4QH/iDbIm9x6KuA3KOaTtW5u5TN1FuM1KwGf0vg/ZIgykjNVZbsIB
	fY5PWna5JmhU5AVb2jNvOUb3+miv6vKD7/SeWgZWt2xwpykzKupyeCCBIfAMVIh7
	MYWksOjiN5yr4mx9j5m2cHySBKjYesG4ZNI969YLqup6dMHqnnmjmHDh9GFA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797996801; x=1798083201; bh=wDnoZE6qWvFzRGg1yamQ4sjlocnhgRRVYmT
	u2YwmOb8=; b=Hpiy6kMjlsfMTF9S3+C0kZ92ykz3br7zsTs51veJs0rq85NivVE
	FDWkPttUiYXdSYeHf+yspcazQV8g6azdc42goUFdlm7vbj7fQzxcIHsG7mnqvxPa
	1G+qDRp7B7eOz2NnRmj2G0zJnvZFgcPEZ9d5Tbsy6ziSxYmZcTcZyxQIFC+ix/bZ
	Tu6s3UopKXbTwjo2AgtGzTpL6db6izMrvnDgPNEr5E0oqFBsGBlPQr8nDD6fnTnV
	/EwsQei9kpU6xL3IkB8ym5A8H9Z2JpEawOUpjoeXmEzYZd3GjC0njqgn4j2att6C
	yGJt13eOWIH46K7p4KyTDqRxLYFYKPEV1Fw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=seanlyon.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797996801; d=seanlyon.dev;
	mf=PHNlYW5Ac2Vhbmx5b24uZGV2Pg==;
	rt=PHBhdGNoZXNAbGlzdHMubGludXguZGV2Pg==;
	s=fm2:rsa-sha256:pap6eNBcCparteLk4nSfbEg/mWOQ8/HTeIyXYc5Had8K9r4
	hKafupkbuONvaNgJL87M5PGZYhA20rdelhkw3BuiuwAyAS89M8IOht7fHZ/AiPn+
	vrLAZzimc1F6pp7C9tp3ihcQbKGVTHZoBO6ndRIXgq/hRrgTMUSzAG1rpu2V1FCY
	sv46kZjSzlLOXmgXmiEfgOrFbg219le92Q1jArGG+ybgdkrbKQuomZGiKhNNO2zY
	HwFw+RXcO1EW36oAy2P/N1BppRkzRCGBswKCh0Vs+10NT/rlJnSnOe1fA/l084oB
	9OWS8WgY13P8JDmcpY6ZT5qO+cq6C0In2Onuetg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:xBHbSvfVNEEON6PUZ/GUxK+FDdVcAb+ZQu9mGZIOj0Q=:p1bTDv3a94aO7ETGhYov1j/K4uhAPztIZZGBTg6qGLo=;
X-ME-Sender: <xms:AEEra3rbuJG38n51l_8d1tzQaSliQTo5H8uvPf4YsCj7OLRuVcN_nA>
    <xme:AEEra9hdYB1qA7gi9O7PWBqZgwVnoq-P0k5s9WWJreIBLBknc8ZrGWoRz82cjc0Hx
    HTuabXUVeiehOO09MRNPuHQVRYVTbVWD0MpekcQ4RQmG_nyRT82RJMY>
X-ME-Received: <xmr:AEEra_vri_IY7W7LxFqYYhLEIDQeHSbPuvSCAQeUuDtTywlzNnl4wN40T9uRtL_IpLQp6g1b1KktxtPiRqGkipUKVr25zQOhbKgS43vgpk89gV0O>
X-ME-Proxy-Cause: dmFkZTF+OOkXQDtun63dqmfHJaSm5CFboAZnayJTn00exeBhlWngBGeEUUsDZF+emsj0yv
    necN9I9ClNnqoqvjp2PtU0+WH60dDjf5cOEECQDOzRrL8RLu9GU7v6r/TEdqftwT0k2rgu
    oIKzoLgiepkYKGoZqEY+iVnNTg9t3rt+/pxhCXRTDWjN5bY0NHE1kAa4Qe45i4tT/8JET8
    ur8TIsKkrT93Ppm/ZcCxyJayDz2WUbHUjt5sj8lYRZY/gY09wG9pNCtuGi1jn0X60bRvDp
    71m4gbG+76DvraDU50m9QrVI1SqMwoLBn9eSOxSZGZE+3jjFfnAUsV3b2DxoVzTQmcERti
    ZBSbHm/8fkacLTFQs1zggAOCk091wbZex1V2jDZY3h+mcHTO1w6UixeeDn0PpGq5j9zdCw
    4pZMOtCc/sNwHkRa4+h/YBVes/S6V3NGcHj7ZgLCSVFhbrSOe43RT5PwmVw2/EklYW0Lz6
    zmJuxDD40xHB6g01aNaUTpK03qjaswLap412D53WYqQqF5CuZaGUGowVEu4nyewkHQm/uR
    729Xg8msTjdU+5fowDnpTqTrcUwl8jtcpBSOi1+pTVF2k6vaMIwSnKCw+sZAHQA33Mkdqw
    qWSzgpnRI9ewxiVDRAWLaFE9a6szb0Gpev3utCsuKo7m3UvkIHGZQ9TbTuCg
X-ME-Proxy: <xmx:AEEra-3lbYR0lKB2KrHGGoFjwT2d9CPozfj4L0A4mS8f0aQ6TrKteA>
    <xmx:AEEra-yMRRdvZCmF8S3fOSAw3IWw4ExSDBEY9Ar2kFGIvBe2Hq4h3A>
    <xmx:AEEraxWfJLergFj9xGo3UjdshWFDtNN82_rDYetTzWd0x0iN1BJ5FA>
    <xmx:AEEra4C7qsilcawOqMdJJ46DqDE_NKxur3qLI8V4BMM699gurWxouQ>
    <xmx:AUEra4-4j6xlXGNPqX96MWMaM2eWShxh_gnHQldptjhS00PTYb7OAX9V>
Feedback-ID: i07c64b5b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 22:33:20 -0500 (EST)
Date: Tue, 22 Dec 2026 22:33:19 -0500
From: Sean Lyon <sean@seanlyon.dev>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 6.18 000/336] 6.18.71-rc1 review
Message-ID: <aytA_2lKUre5B4zy@ncase>
References: <20261221155103.306125005@linuxfoundation.org>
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
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>

On Mon, Dec 21, 2026 at 04:49:01PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.71 release.
> There are 336 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Built, booted, and tested on hardware for x86_64:

- Intel N100

No regressions found.

Tested-by: Sean Lyon <sean@seanlyon.dev>

Thanks!
Sean
