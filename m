Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411537;
	b=m6IqThCvZRQRwwLX6kRil3Qxn0ZpJDK+pYa2E2mcxBtoO10xz0G/D0gXrG9wMkkOsi/X
	 swLE4xSwyj8auvzljpZt2R1L/KrlNmeUIDqA9hNIQJzuvQz5ol8Ly9v5KtQ53oPfFhvjy
	 5JjKEkMWLWn0ZESgWihZHug52FTXkH1sujGA06NNXofMn8an7XX3myNDP1/E6xny22hGx
	 Vve7gS4iYccawMa7XfxHScR3tpSx2Jx2jgIeF8P71BMo43cMnWFpUKma6XptCyp3fhHOi
	 3bLEZqFHNaK28Bah6kCd+K1o/mLk65K5HdM1AyZWRFNsY8wOvXkbaHrH4GOfGUXWsOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411537;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sl+GjOr74mNDrB1zHGhYC2gijJOeXUtE8WyvE091uQA=;
	b=owsfN+vo2AfqEF7Tz7AKaEflrztePlvGEAX0izXwkEOmV1gpjDHh5FXhqrgJnbjd2JjO
	 LG6alZtAr+ZYZbv6jUjzjRyyVVZlC3JNlS/UsHdP+kvRI0NTBsZRk8iLAiEHHIStGMPMM
	 HAIQaCaBniAM5M2B1ABQAkJJtT3qdDU4xtkpG541wZ86XDgnxde6DiTwGcErTw6M5fk0I
	 QcW/PUpIP7eyl3TV1suAXVMifeBrFm0x8h7aKJJCAAWk/4Bz60U3z9J0eToGMDwWahTh2
	 s6cp+qO6RPqM1PIfhwOIHq/gRvW8NwnLO0D+53+sCrUCfIz5rE0fx+oK+Csh0DfDeog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=MTgy6OI1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jwcUysZs;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9572A606A322
	for <patches@lists.linux.dev>; Fri,  4 Dec 2026 19:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9572A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=MTgy6OI1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jwcUysZs
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 89F7714000F5
	for <patches@lists.linux.dev>; Fri,  4 Dec 2026 14:12:15 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-02.internal (MEProxy); Fri, 04 Dec 2026 14:12:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796411535;
	 x=1796497935; bh=sl+GjOr74mNDrB1zHGhYC2gijJOeXUtE8WyvE091uQA=; b=
	MTgy6OI17x6ttcJkVPGSw7AinO7b8yAT9IPWujfc7j41Pd9pqZZuRItlQNeINfVV
	zH+hW64NCnZ/pgh6cH+sz7yYNGYHvdhQpp/w9rxCe/trnu8KkscVc+c2517tQftD
	whUR4ECBUdRRa902t98MXPirNXQYkSatb16XIFpO7//GX0xwS/N47RgfWZNQVytr
	tRp8ZJDXZtpbVop77Y9RnsNHcFLD6JuG9GvkjVK37a4qaF8Sr454GdEptYDFD6mt
	akGUOZsPnEJpMj7jJQhzUDG/hQC+c1pKF1v5f8L+zcSTIq0vhratuXo25FLe23EI
	+hWj9RS7tMkNQ2HDWie12Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796411535; x=
	1796497935; bh=sl+GjOr74mNDrB1zHGhYC2gijJOeXUtE8WyvE091uQA=; b=j
	wcUysZslYSGp6yx6HvRHYC+xpb+XgIIY5oWBScqG3wZ8RCETkrv8z6L+kekCif7M
	LsaCxCxU27zkUrZ3KtHYAVF2gRCyutgG97a8yMmTBt2dbw5UtvlP43R1+v30ssIY
	hVPBnkY9yuoZ0f6s4Ry76fMCkNaYsIhFCeRvil2R5TvSuNc4olSErnYg9svsaFey
	uXzprW3Ea8N1PMgJnl/SSz5sYO17xLVycJKwJKtbmRoNySVZjvGjoauVpy08VE2d
	woZBIwxr+MPfl/lqH1XPBpTQFgIueTdBZQm+3515LiTobgpXaACmGhE2aLCIdInv
	Tj6nBIvz3xC5fvsqOFNrw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796411535; d=pobox.com;
	mf=PGJhcnJ5bkBwb2JveC5jb20+;
	rt=PHBhdGNoZXNAbGlzdHMubGludXguZGV2Pg==;
	s=fm3:rsa-sha256:WMxJvfAKtokYnVo8XHxHpkLRQD+0GJ3maaTHMEKATgzFi3x
	/eM12wAfWEf4sgMhQPb0LE0FSnnCofYzw6+OZL2BZSFMclcVlVjvXO938lxId/we
	zEJsMfM95yLaFpJlQ/0KG2ZwNZrJlpH3KKjTuLMAhsJTHFCvA2MiNLT/dRdVExDc
	JRStzL6KYX2uG8S2K+mMoy6XyK8dpK15N2wKmFSmFzlCLReX9fJM7SNpUi94RzG2
	2FKb/sHT3UsS0qr9TPrvN/Lfu/Vp1fjzyIF+jtYHGfIE0w9d78K18ekoMuf0jaUJ
	3nN2iWfjewNQPSFQVM/yzwi6E0I+VMXo5nQcGzA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:oE0H+6HwCIVnwmEyHYJ83/4UVuiYAdHslZp1xOXh/co=:+wtpen+Y99pbFENJ/90sqmnF1gE9yd3rqRvoy5p4h7Q=;
X-ME-Sender: <xms:jhATaygpj_XaU6QAIm-rJQcvcath0-BDbrOLVaMGYvNG32EYO4P6bQ>
    <xme:jhATaxZgQSH0QCjVKz17nedQhS8u9-rHfi1D9npVKy7rY_hF_CIyb58ds89bBKvMN
    Z6sajoFDwb-ZkvGmp82QFWeegz6VBsfWiVwa4W6WA-w6ke9UujR>
X-ME-Received: <xmr:jhATa2Fm3Qgo8vNjnFR4yXhvWMtLyWzYg2qY3QfAtOL7ZJhv-zjrUTSj3mIQoYrnmq7w-m4q6v8PJ_VOpFOd_za2uQBIMQaQ>
X-ME-Proxy-Cause: dmFkZTESNwm0ZvHvh5DJ965bJXdkxLTc670il18QyNSDFUuixKuOfql9oh3HCcBoIlyGaQ
    7A/s6msHeF57qfI3FRq+uUm0vilUjoFEzsrWxB2V1h97NIkZTJB3wlrrcbjjq4YZlhUIPq
    qXc2flzwjfBz/rPHW81PqzTH6P8UzI0Vx1X2lA+lfk0pC9pvjuehiTIkt2mVAX3EnUtrcL
    A1L8yKscPfqv4/aOHzWc8f0xoNYmWA4mE0iow+UnaQMXhIqlz2F+ic2sZAB5CUtZnkmnfI
    36tVSL8HR6maxIvrNcQrVcqkHy2UyLpwQ71fhCH/rsQ+CbZNCsQt2JrJjutsz9S1In5ioU
    YfYwb+Nr/HpEAvCH2ASjqBLohILKeNcRMSlcTUPv1ptPtXefx8TlRXotkLjD1/772PMK5l
    uTtIThLkAQKjAqmSHgEKcJpkTy+MaNNIn9InjqLW2i73CB6ovyEUhTeDVwFJn1SJ7MYnxS
    MR83HtDO4wzT6r+rOQ2SENYI90i4nN2fV1DO7hBDytq8Sehh8XkgCqfmbTw0J3EdjsyU+/
    j4R3Y590vm9oaW5Tkt4ALifgcIoaSktv3PPE6/HpKfKiuzHu23phYyOHZZDJpJbgGlNE9x
    UShTRWLsdZxgwnMKr2eOSdoYn44ubQY6XFGQrU2HyzxMhXu/mmEnhyjv2ngw
X-ME-Proxy: <xmx:jhATa-ZTB_B78J0Z2aSMJSvbBPwj6YXwxeB1dPZMvt_K4IbWPP27uw>
    <xmx:jhATa31-UZ7CBVvKnVjrI9px1E1XsgbwznmL7WRXzfRGt0rHOy9FZQ>
    <xmx:jhATa2fdoWtNGN23bi4DzwPhLTeGqRV0LTvowNvfHxJPCpMeDWh3iw>
    <xmx:jhATa5DcgyyPBVnVPcBeegOGmBW2hKlh205JN-yT5elJxpPSAqeNiw>
    <xmx:jxATa_cRu9FSHjEGv4Ww594cihE0h8WxRZY9JKv-L528NcIE_i12IR_R>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 14:12:12 -0500 (EST)
Message-ID: <96711338-452f-4d8e-abdd-58af8fa47558@pobox.com>
Date: Fri, 4 Dec 2026 11:12:11 -0800
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.12 000/555] 6.12.121-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100603.988357525@linuxfoundation.org>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 2:00 AM, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.121 release.
> There are 555 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:57 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.121-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

Tested on my Lenovo ThinkPad T14 Gen 1 and an arm64 virtual machine.
Working well, no regressions observed.

Tested-by: Barry K. Nathan <barryn@pobox.com>

-- 
-Barry K. Nathan  <barryn@pobox.com>
