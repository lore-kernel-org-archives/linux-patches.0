Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796520670;
	b=XJrWrQIlOMb6fiMP2r8cZnndbAQHijM6unC+71fRLxTuxzxyAAtkvt1GOppIze+UFUcm
	 8UrQOIehmXPA2YoVALsWaNcTlnu0v9b69+9ZIKqBzfkqZ3etgFsGUMbgX0q0VoWaW9DJD
	 w8UM6gugeuN+f+fMJUU2WuqycVGGXx5aQQX8FTyIUPp2rvoeQpl7LetYvG/CqDAgktESY
	 BofkKOGQJ00fV+GxgNC+r/6n87ZWM0UbMiXt+UKjNDgiLx805W/QkpD5UzCJ6uO5Q9PQk
	 Vt/nMt8N+t3IBrTZwRLF4IJjKHAUSubsAUHIna0fb7bbGeJjDU6GYY9RjEzLzhE8UPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796520670;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=lXDD8RnAGdbyDFo9Vhc5Pj6uRYo+AYcUZNF2Ql44hBI=;
	b=PrrPTvPYW2ebqcVRFAYvqG3IlEY3CL8n0Egjjwh8UySB07wlF7CaVXVUFdl4fty2MPdk
	 rIHFhlhplXc9ujVhYyAdgIAAGwmBCKARNTmb2gNbwom4ZMXfb3muW/8LU5el/yjMgqjUG
	 wAdbnVdQ2PaNrMzQgBVX0RbQ9WwGOPJxiinbSolsgJLiph+68OY2jYa8nqP1Kp9if081N
	 wlMqo8CHkgOb9aEdgUvdEr4zdHpfbnqd9ChycwqUExCgOcX4sDOjt3YZZqrv1gGjR3S5n
	 y+O2Ytf+wGi+szwYVzOoYKreZwGJwgtMqSty/R+W3xC1B1nQR3h64LQRocn3TJLk63w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=seanlyon.dev;
	spf=pass smtp.mailfrom=seanlyon.dev;
	dkim=pass header.d=seanlyon.dev header.i=@seanlyon.dev header.a=rsa-sha256 header.s=fm2 header.b=LTZxltdk;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=F5YS8l3V;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE6D5606A31F
	for <patches@lists.linux.dev>; Sun,  6 Dec 2026 01:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE6D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=seanlyon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seanlyon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=seanlyon.dev header.i=@seanlyon.dev header.a=rsa-sha256 header.s=fm2 header.b=LTZxltdk;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=F5YS8l3V
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 3C6DE7A011E
	for <patches@lists.linux.dev>; Sat,  5 Dec 2026 20:31:09 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Sat, 05 Dec 2026 20:31:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=seanlyon.dev; h=
	cc:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1796520668; x=1796607068; bh=lXDD8RnAGd
	byDFo9Vhc5Pj6uRYo+AYcUZNF2Ql44hBI=; b=LTZxltdkIA59uMSkPtd6Ga33PR
	RlRIdNVOa56SXatgN7KBPvZv/qxUMCe3oqVNwsMRZujsiCB4ycjakhHBwiy1+o8x
	XTLKZ6xQf22M7wCzITja1/uM90Xe7c6oa9iRgIb2muBHXtWpR+L/4xnQaClavZn/
	3ZkRG5KnSmO03svfyMAwZVAtrIRtkhBuKTEj5uBPE005U65a/I+3JoQ5FnvIbqXj
	rhpgUuwirCekHUCDw1XJGuckpD1vgMS6czuBfSDZyUlL75sIEFiE9fz58iq9YRjj
	Ft3Lb4UYlZZOn6b0WUm9OYIQZL27vvnDkoPHoZvtTiU6kGHL1+6WHxZxDtEw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796520668; x=1796607068; bh=lXDD8RnAGdbyDFo9Vhc5Pj6uRYo+AYcUZNF
	2Ql44hBI=; b=F5YS8l3VKyU6rEJHo01lH8qpDFU3bdJrAWrua/Po9sgKqnp5JqG
	CfBoCIGUSFqVoh1LcseyrUG2L/9KeR6J9nFMBN3FtG078q/GsxMd5gyxggZ9UHFu
	zDuOelcE3gqAaaOPiDEBLD5iTTInV5IeLeb8OURf592eKujGC3VoYbVHTK+CZ6Uw
	5byeZfMm6x2IZidl4hfnXcXriEpYNLa54aS2s34j8lf2daiBp0DZZp7umk0nNFro
	jmYF7T4jsxvlBfZvzcEIfxFG+xXQoJ2gtmhLTd0iClDq3uCpk2GcBWc+pHNSxgmv
	7lMNdSppQiqk2O2wk/gTEkjI8rlZ+lwn26Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=seanlyon.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796520668; d=seanlyon.dev;
	mf=PHNlYW5Ac2Vhbmx5b24uZGV2Pg==;
	rt=PHBhdGNoZXNAbGlzdHMubGludXguZGV2Pg==;
	s=fm2:rsa-sha256:GmEi2Xuq2IyxyjdDShIWVR2w2YxOyswJqso1R09NvsKUnQ/
	JExTRXhpG/v+oOcEqX+uxSORuZCAPSL7LB4XyYisX5DEBc/UijnKP2+JMz2pkOTN
	XaaxZRVaMGkZ48gFUEpRcaSetGQxAOeGVHPtCZms9flJKbmT8+CZHZI846ZOrV5t
	4MzTbvbIMjqWdIQjDIEpJUNWETXC+P40jjPSUtMcfVyTHP+jN6QdNRfL9Gx6UvbX
	Q1dZsGa6eAMo8uX1zLE9sy9gKyeUNsLbAHF6pItkuqzIPIcloI01OUjJ1ciKj38M
	rZxjvkQqABzHGMuqSy32I7xKFl/IiQ3oFJedLsg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:gkpPnTFNP8lQAfYVJqKCB3PihoxRPUH6TvbPpuC3od4=:73ECfKcbZusY9CxJkywikLcL8Td+GnTNCN4GWFJgVWI=;
X-ME-Sender: <xms:3LoUa--A0E4X2O1nLSyjdbCR6Gm9tIPrGIaRt69qbn8Si5ArKp8W8Q>
    <xme:3LoUa6nu9NzFxymu53VmWR5ExzRPztzWnL6TULJlBVyj6_dSKBOAvVw6JvGqTgTtc
    fEmgd9IhlZw4cD92dFSL2cRMOHyr_c3oxr5ZEPavlBRjQJR7XJubw>
X-ME-Received: <xmr:3LoUa_halb2sPueR277HylumpmTwjxcCpVxtckX5MdOHvPn6hvGu1AFYxXqBxLQLysI0jvRFLSjmb5hTxGL_m4kBTT4>
X-ME-Proxy-Cause: dmFkZTGOpFPkMaODXLNdpCSJyEbYX2VFl0ink43sVjl7Wpcd1VOjUxoRBLBS1VP9PsXkZF
    WgnjWsf3LHfDE6vGnyc3zQtw+hdlEaVQXyP/3cbgk0DvGyqcNP9UWNk0d5ndydxoLFmGRb
    bFReiwcvuGkh9IFpABeG+ejxnJUfdb51xMfnx94YBQXvHkvwlsuuV1tAIpFEEzLQuDrFu9
    uFBYpMaedWWioFZc93VRo14OXzCzoS24M+P8FQaYSKeKd++OCc8AVl9AGJXI3xbOsJp92T
    TadmGhTbT+W8oq8CHXS2g2yHjTGSVwkpuOWe//I/DPuSjPC+e4BPNpnpZ8AK6mV8qSn6Fi
    CXm4pm2S6gXXFcb0kbPx9t7dcRbFGRiDqB082V9UTZdyHXBPzkMl1eOU84nyFYbTtDBUn8
    TRjd2SSvAvKUvFg9u+Shi6x1WEVn+nofd7ydFFxV7jlC0e2cw9ap/pFuoIxHET8q4pLMxs
    a/Z4+x8LOhZE0Xa4ERQ8aKWERdrbAGOcIxyjxiKxBsRJ0nRvKWwAt+7hbytrhGCZxcG08B
    WStmIe+6zELChU/i06S1fRVPIqC9gu8iAfQr829Qg73Ybi3ILuLbV/8X3IpEvWUWQSpbor
    mZTl8VeRsoAcj8Zodj+Skva5T4zhGyY1R7lo0N6XKH3tHpXdNqtUbgNf56xg
X-ME-Proxy: <xmx:3LoUa6Z1ZSiaheD5tHqC5-PXymntL4y3WQENTTf8LDsHSoFrgbVhJA>
    <xmx:3LoUa7H0WT8Y7v370SBQHI6XuCBhV76E_GcZK-77U5oftnH52JFRtQ>
    <xmx:3LoUa_bLq5xmYAMJcFE9NPqzZSmt0hSw-vnogtTFGna26ALtLbbtsg>
    <xmx:3LoUa0399nKz7ZfXtFiJPXIH8JcrpI8oX1WDTQAJSCv9RzkvHSAtTw>
    <xmx:3LoUa9RNZICRdkV07lCMp8wk-x55ZqFcKqgEH19zLJZ4q1Dt6t1DVqf3>
Feedback-ID: i07c64b5b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 20:31:07 -0500 (EST)
Date: Sat, 5 Dec 2026 20:31:07 -0500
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
Subject: Re: [PATCH 6.18 000/703] 6.18.67-rc1 review
Message-ID: <axS62_qoZoum7jA3@ncase>
References: <20261204100627.522266145@linuxfoundation.org>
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
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>

On Fri, Dec 04, 2026 at 06:58:19PM +0900, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.67 release.
> There are 703 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Built, booted, and tested on hardware for x86_64:

- Intel N100

No regressions found.

Tested-by: Sean Lyon <sean@seanlyon.dev>

Thanks!
Sean
