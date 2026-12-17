Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521146;
	b=Z0A2E76pJk7tAhR/58JeZ6tCQaKdHZviUHujjnoQ5i2iP4NHun9jlRi3lAAWpez3mrXx
	 pOl6SjbgR62wnuskKP847taRVN+atCZnBOtT8uwlCntI5bhlc7QGhDT8Z9VPVZ/a9ITO1
	 QZvy5XYxb9CA/LJu94eRIhMZBk4RwQW+XxCHdVtcN5ZA91TvYR3VcHmNlfdk7X4TIIX69
	 yr+F/GdT+MAWA5ORwL0maL6VGHVwCtAJTE+rv3cvDxuTsR3EPzJwEun5cRQCV5cuCvW/Y
	 dz/oI1Dd4Q0Z+5Cm35yWCnELqqI8miWZ5dBmhwzYPAyYBc+h8baPcXYSZS/rZiyscxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521146;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=eXiBDU5OW8YEbk/6Y6Smk20VQc49C9bAlBjNZUrZHTc=;
	b=JdX0GL0d9MdULLOPrsLVWJbelycgTEYA40AVSgaPm6O4ppWRigGb4UtYMmUevgnIXU/Y
	 k7HLteIZRv/UMTtWPAm/yWGCO535eX6v2ipVqhziFBPx48yUOazt0DuXFc0Np/xXe7bKP
	 6U+6ncnU4v9Mot6qK4YI/PdbqIo1lk4likW1Akmq+WS6CfKvffuaXWd3Rw8hs8VAc/eO+
	 tfKDwr3AWoSQ28FWjYZX+kQE45mJXNmlwpPsOP+uOi7N5Gj5qvWJPGXUdZO9YalxfUtSG
	 GkZ9lDcWhgw41YaHoXElAB65qUYCGWmJxEVWewAmEUfxBjcOGA0IMMEwkSY/9O3khIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=D2LbqgXd;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qHCohyan;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B7A606A323
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 15:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34B7A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=D2LbqgXd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qHCohyan
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id B51E87A015E
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 10:25:45 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Thu, 17 Dec 2026 10:25:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797521145;
	 x=1797607545; bh=eXiBDU5OW8YEbk/6Y6Smk20VQc49C9bAlBjNZUrZHTc=; b=
	D2LbqgXdPBgxKyw7dLyeA5xNO+5FYgoOzw0iefh+WeXqHr9cjpN/Crxs60Z5ydZU
	nfzo9AhdXpWv/SAVg0vcGMDFaop1H7gotoAN29c/yWOtgS05K8eyIdcTiCiyDxQo
	kYvvhqD8ujOgxF2Ub3oby+D0NqwYMijlOfBDR+gfg1CYWYc0wsZQV6BeninkjCpW
	1pt/ujMc61VtzeyROQr5npe6vKrTE8osEzz4M6iOn03JhrIjSYBl7vpwklY8mcOD
	e/FCWLcJ3HC5yjIDkOY36sdbgiscnh5oat6S+1+YUYjZ1isvwOjdET/Da1XXqJ2L
	E5FW7hgepWF89R3/5CjQeQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797521145; x=
	1797607545; bh=eXiBDU5OW8YEbk/6Y6Smk20VQc49C9bAlBjNZUrZHTc=; b=q
	HCohyan7s6cnUpAc1Wx8smSaoD529bKr+uF5mY+pC1FW+SJZ4gRkk+jspXvOgZcx
	GXxz7C27nPBgtmf0G/xeLs+6pejGt7ZNqRWLONWATtuyh8/BF7Cu2H6pIM54Xe+m
	bLlWa7etwUI5hI9v2RtG9VKXtgDM/0LhY1QtD4vK5ScPLOE3cH9GwSoSyMygdYPt
	4NagfRA4wlXbdbsXpJY32SE0m4yiSM4TSXu8Dql9WW66znqzUOWw0C2a28XTUpbb
	QRZhbPaGr590/rJizr5Jq13OK3QWj6Tq+CjsFvUX+tSjI+HQU2RKAWcgrdjyA8WR
	GG1qxMM3ltdgRMvbJxgfQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797521145; d=pobox.com;
	mf=PGJhcnJ5bkBwb2JveC5jb20+;
	rt=PHBhdGNoZXNAbGlzdHMubGludXguZGV2Pg==;
	s=fm3:rsa-sha256:V7boHuaxGnDc4YdNVcl4nhne6tA8pD5hPvzjFCOXVQIrv/a
	z27A0xS3CeDHKn/+Ep6ToFG5Hxx68tGFebgVIygCplTKl/M9eJg06stlGLFVGK/V
	ET10XKEcKx3PYxg1bx42UNW81hw27CzYkA7zZ22QV+0wywWfg2Q/BNbp2VjGTqW+
	6G/oKVaNsl+B2dOwjrjFCRCiK4IMfTdfa4kyTSLdXbRa35DIA83kC4N36dPICcij
	0scw3GGoRElQELKMaZCMSCoG8GofoFyn1QmwI+f+ybD0FGQq7PrSpmM0Mz9d0VsZ
	a4tfC7zvs7awBB/ArD2WBaNYxUuinBk6Z9zx/Iw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:HNkaE1nwsxZzk4tfqD2OasN9EybBhcin/mykO3EcMvE=:A3LbWc6JyhtrFXdRu6jYH/wMuupYG+OzCEkJDuLX5h0=;
X-ME-Sender: <xms:-P4ja5jMNjf4IVfNymKnMNN8f6W_ud-MH_WEDIYf6wgp1PD9W9kggQ>
    <xme:-P4ja577SAb9VO_HnANBUaLHzGVlaG-bbGLJvGMz_PdvJnin6J5HTNB-R0w1bocnC
    ajOdq3WszDQRJjHtzeb7AdFipzpOF0ceJEFexfTuBuBkB53URYyMtSa>
X-ME-Received: <xmr:-P4ja0n93kFdi6MWoUu-cN5Tf_Rr9e-1QBtv3auuidn51x8h-XaT4ibT03HT4eGSzTRCEeZwWSJMom3imWsiqqpazf5QGzI0>
X-ME-Proxy-Cause: dmFkZTEcFL//uldE+VwPBSttl11nZnSsaFA3/YLQQhFCYEK51uaowGNdM/JBLTznFjFtJ6
    PnY87Z7dBb5srJ1kvVRLXFIoewReQ6vlZ+9HgRh0TTN7JtqKZzZkhL3rspDAmjmv7wCPfF
    OK/Yb0dGnm4f/VUJgBvl5ipvIJXrNb8z4z7HTazOYeN/kI4wwBJAisNRFWlJmYFDPK1aW1
    iXmAPkdzIaJcyU133rwnaRCEM9fCZ8Dsl6m84hadL1nO4TDeB96nNVAH37tR8PlmxyDueu
    HSg+ErPxUkc9aXNfOjol/kHwEjeq24fCnG3W3+kz3z5pztB4tc7immjn8/pTKyXPqGL7ft
    rHgPiUGjMZYdCO4dvXa05VGI4clF/pZKAsI6rjXgGNu41JZ984QOey1cs2CLtBPACux+8v
    xln8UmRSPfGJHEBtJH8CTafmKIfrYNS9SnAyOovsBgRoKM9XwAYo3VgENp5pnkowWlDx+b
    itprupJH3F+jZDvd3veL/DcJcKZIfDBCBwIWgVWzmfUN57wRaOUvl1jfTsve9QiQrJLRlq
    KU//5LZJ0JC2b8b0PSoLNXFsThwt1NssmW9CnFe9nRSvojFlRbnW+M/DVLjuV87Md/rxn2
    1YGgh1bI+DwTs8D/FmldhGYY0vPsE45eU8HOU6q0zJYweBidi7B0bMcM+jtg
X-ME-Proxy: <xmx:-P4jayNYQIR35ZKygezh0ANzI_jbQayQPWvg9rv3LbBJ6UykHUNi9A>
    <xmx:-P4ja-qxRDRcq4tl687vsSrz_Z7d5LSJHnQavN2hA8Iaw53fZ9nQBQ>
    <xmx:-P4jazuTK6no7DqnGhvci0bQW1lbngTZPGkaX--F1KSz32hQTST1kg>
    <xmx:-P4ja67TAhy5bn-p6OGor9UOep_Xa18p2eV16gMy-Hg3ep6g0GTMGg>
    <xmx:-f4ja42-YpnSu7oDLh7bmv4WDMTgFiw7qkVptoHn38qh3rrBV-f3gSLa>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 10:25:42 -0500 (EST)
Message-ID: <89957071-eb68-4dff-9846-bcba526267d1@pobox.com>
Date: Thu, 17 Dec 2026 07:25:40 -0800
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
Subject: Re: [PATCH 6.18 000/986] 6.18.69-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145329.350441726@linuxfoundation.org>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 6:37 AM, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.69 release.
> There are 986 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:43 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.69-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

I tested 6.18.68 + stable-queue as of commit
07859b74e53236b6364d6d210db8794dacc63c49 ("fix up xhci patches in 6.18").
This includes all of the changes after 6.18.69-rc1, as of this writing.

Tested on a Lenovo ThinkPad T14 Gen 1, an Apple MacBook Air 2017, and
an arm64 virtual machine. Working well, no regressions observed.

Tested-by: Barry K. Nathan <barryn@pobox.com>

-- 
-Barry K. Nathan  <barryn@pobox.com>
