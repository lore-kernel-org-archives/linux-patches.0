Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996929;
	b=eHUd1hh2YgfAA1zRBFN/QmcTV6Krh9kEMA914xfwFXKgrFRQJwxBSs3Nu2pZLhjcHPBy
	 cDpozZInWPsxixNKzH7gGnoz2Fc8MKNrV67hxUodqsxUdtsRFDAlTx6oJWK+c+7bcXGYp
	 g/HnNu8eTnybMNq4R9YiRtCqSjSpDXCHfJqNPy8CEKMzTZZhLDV924GwTAZc/INzqKBIP
	 Zl9ZW+sEClI9k8qjAfkwSsSQZhVBLEgDLnEtqzfBN1WmseHIgombyv8RjGPgGOxx5ZfhC
	 LYcQOg7OmwTrjSo8VNaGJjlJbBTlwTlOw0WZeYNciItg1ALenUHoTtNiaGnxPdGSpNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996929;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8/6uECHe7nPC6oMP5kT+sIB9VfbFqyG7CpCWIPvk09E=;
	b=ejatRPmTk9+zFOxk5zKNGvtZw7EHYQLzsbn1/oMsjSBhgixulsA78RvGFsmn8TYTi+Cm
	 SIZwOxoFaDxirXvNUnWJ7PaYoUqZSQFF5dBX5wKp+b2dv0S4OcW/ejUw8StTKo+B27SpW
	 qUT8yYyRDFTTQAPlq35U+Do8Cc8zrdRFWRnPt8GdNkITSvzyjQB/PcYmStlAn520DfAtB
	 0LaVyV9XrGR7cKbsQzTMUzmaeJMdKrtykuGEzDZmAKfbqD6PBEGRQtvql+199CSIN4AXJ
	 /Pk29zv4tX0GnnU9IMiwYxrNaB8r7KP+x8qW2FFM7DAHd+uiWcfd7vQLUjS7j/7m8pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ouxtyGZt;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gbmUe94t;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76FD3606A31D
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 13:48:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76FD3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ouxtyGZt;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gbmUe94t
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.stl.internal (Postfix) with ESMTP id DB3351D0034A
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 08:48:47 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-10.internal (MEProxy); Fri, 11 Dec 2026 08:48:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796996927;
	 x=1797083327; bh=8/6uECHe7nPC6oMP5kT+sIB9VfbFqyG7CpCWIPvk09E=; b=
	ouxtyGZtUzAeA3P8T/GJksvW5qD5joGJGpFT80FVKay+3539JxDB2r36wmBOOPGb
	XhXCkbvXktcW8VapKEnCOVSurGgQRwJbWCxWwcNmuSR1oefiwwDW+7vZIZXsvqn2
	Pg9Gvcm+xfmJ6MVDKEtE5+1464KJEhIA5RxPh/dJzZuwDK15T3LV1sr6nob0Uime
	jI3Y9I99wmWeiqftAMgZQqv4e3g6BZmww3Uknpn7whCkB9oX+XFW3A0HpAjLzoFm
	sAHJ+O6SMTXD+yiLtKCs4r2VKDh2FlnROJEJfWbErtH0Jg9z91jSHWb6of6dBwbA
	Dje6G7G9E85vbgSv9lLlzQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796996927; x=
	1797083327; bh=8/6uECHe7nPC6oMP5kT+sIB9VfbFqyG7CpCWIPvk09E=; b=g
	bmUe94tb8LKqPKC6naJVYnlZwYFET9sJT3Xwtx8igrCXVgwd/GpLhryBliIul8c1
	ShFbjcWIWFJ6pbUEj0AnnkP0JSseBo6H5YcgrZ3c6ofXbsYr9xLskUQnWkE/wDNl
	JvMOMCMzWJKq5jVISrhXD8FbbFPU/cVQs9BSRv4lMOXgJRcJcxc3/QBHdN49x5Sv
	TM4zSSm7oeqte+QWmhPexOil/OWcsFxDRgZCSkMHkkZkBApFZMANlwMEbbaKtBor
	ifiSiUlEr5cMFQLEOWui/KY2ZsdWgnXp49Pu+bu8sv0jooiMeyTdKy666ePrBTea
	Bm4YY4ocuO4MHpbzklaCg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796996927; d=pobox.com;
	mf=PGJhcnJ5bkBwb2JveC5jb20+;
	rt=PHBhdGNoZXNAbGlzdHMubGludXguZGV2Pg==;
	s=fm3:rsa-sha256:je8fyeX++bTuoADKKMMCyX7iikgjtls3GSWqXf1cvYR48Wf
	3HXp+qnrIVLrDZ3mePq+mFQxcXjl5dJD3QN7NfkLnCnQXGbynx/5nNGajLBtU3XU
	9xQk9fljOTKWK9v7M27KI3MElH/jdqkUiyjFHAj/fmhpwZhEHYTRj4Y/IRkDVc9N
	r+Dx9XRxWsNP5ykHDvU6h0WyUCy3JBKduCbOsIyONTbzBlkdIftpfJXY14P34DwE
	7qMg7EyyV8TqSc2TtbY3gb32eM607hL4TsPXlxRaZ3DuS5QiFyKJnEh15/NEKHmk
	wsCmYYBArEkQzVaGcYz6I90nw94rj0gPCcFqK+g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:/g+WRw8GcO4u3uIMC2ZuBKr9/vGdtVKgl9rR0S0lgOA=:VlZhCOgwsgzuLLEqz7bfxdOhuJP9RJ3T7M2HaxRhROw=;
X-ME-Sender: <xms:Pv8ba6flBXvzbwLh6mhgtVUk5bipnyMOxCaCaQ83oVLMfCaRnA0pdw>
    <xme:Pv8bawEhzhFVpOpYG5eQC1PSFxTEVFZMUhC-9YcYotHVdxP5XKfujVJtwjHnX3CA8
    Cb7eFb7U2PYeNVLCgYJ28w1v1DZul961Ir9g6Xdm_xBeeGb8Az46WRh>
X-ME-Received: <xmr:Pv8ba3Daaho5qXMoMWgaq03t07aMB4AzGOXoYkujhSdQOjnIsby6ynWIhxWh-n9fbjVjB17aHeb0J4X8-wvItD7Fpvv79urz>
X-ME-Proxy-Cause: dmFkZTG4kn3rJiMAg/sc3Y+yyBwCVx90C0QFKLJgovacmq56g+kc4maPGjhKWUCZ3nLVXU
    BlvSikXhDkZNP3hcYw1+P2LDZLJrQaSpaE6+IFKGtk3wvQSf1uIZmjeTrOxxVMJeYoVP70
    +O4FAqSvPlFT6SsTSP61ZAmWo5n/Yh3jK1G6mrnvvaaHAfNunXvrJfSMBY2ElN+m1ySc3R
    oUJSiXyGKe3S05ImhXYpd5LOOyAf/UcBZnD8aeTqOuLtnUENJszPDMnCITcMsH/xGjQw/a
    gEJxFa8GUp4pxEF1gszLzU7d7S05zg6vBXh22AMjDdCZCPaGjEM6Rb0PN3NPCuNQUh42OE
    PVOcPJ7WslnInDUr9aswJB8J1YO9Oo2KZfRzGZyyk5HPXQg9iOatUG+ZX2PI/Oe8yLgQdo
    /iil373b+2jzicodIRHsm/9SORXL2GG+3ruw0slr794Y3vFnd493omPPeUI5k4ZRz57cAh
    7VPrsC65RpjqEzGlisl7VyxTIWrmxK/U6Ic9rAEzRslqFmK8Bxt3CVZFaGjaf2ktc7dNvg
    /2jkbGsyTewH8iyEhVE06HLKb3v8QQ3pWqnbQAC9o8BsaAOVhP2BsCVR8UoQ6ZImZf611M
    oRC/lyyz2ISQI3aN1YFuHo7AMZSipxhht+J/7AtLCL7BiQeFD8dZeeDB77UQ
X-ME-Proxy: <xmx:Pv8ba76LchLIrQd_fnlbb58AL5mUEYHNp2bUd1vP0P3Iq0_Nm1madg>
    <xmx:Pv8ba-ns5dZz6j4N48tQi1HJ_-igQRJn_cOqshpjyAxvUc-_q9YAUA>
    <xmx:Pv8ba87L5kd5FEn51O1hXrzAaPxRWDyJ0mDX-5AZHM7PGwBd2uAayA>
    <xmx:Pv8ba0X8EYiP3H0vStMNVfbjwU7NfpQU0VB9IkiriPnJ8UQzOfzLoA>
    <xmx:P_8bawgw1xesUOoaVPQePxGQfjBka8RByeBJQU6W7YOW-O1XESMZyX2Y>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 08:48:44 -0500 (EST)
Message-ID: <11e7218d-94fd-415f-b943-51a2f82599b1@pobox.com>
Date: Fri, 11 Dec 2026 05:48:43 -0800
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
Subject: Re: [PATCH 7.3 000/509] 7.3.9-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261210134023.226654407@linuxfoundation.org>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 5:32 AM, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.9 release.
> There are 509 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:21 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.9-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

Tested on my Lenovo ThinkPad T14 Gen 1, my amd64 DIY NAS, and an arm64
virtual machine. No regressions observed on the DIY NAS or the arm64 VM.
No new regressions observed on the ThinkPad. (The i915 regression from
7.3.8 is still there, but the decision to not revert the patch that
caused the regression is reasonable enough, and a fix needs to land in
mainline first.)

Tested-by: Barry K. Nathan <barryn@pobox.com>

-- 
-Barry K. Nathan  <barryn@pobox.com>
