Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950695;
	b=lLU7jS8z+UzIwQv8diaRMSOgzI4xtWwKaD8WFI47wjEA5iCLTTMolkgMBzCPcRGtTHgg
	 YNthoi/HOA4uSr/kDMQiOZu5f8siC4VYUUboU1p6Cki0lpt19cfwE3xxeKIDvh0UNwywc
	 B23rSjQVpjZs67wb3wjQVSUK6zTCY36FYW0Houdfx9bEnKiMeEOZf0B8LCIjaF6oGw8QZ
	 NDzqIO0+Z3eOECCZLu2VporXGFTPFydxOkuF5cCr4SDHiBrUtILlXegv+mIzPOo3H5ozV
	 vS8sVTUmq41aaKPYWXaYIbWzL05IBhHWbNFe9g2vKXrkDwGr96FIr9vbigRr/wTVftQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950695;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DlBH8OYpYByX2QOrZx+uYcV8w/gtY6TYVZYwJDVzUpU=;
	b=2XG/5+/z2VnkZtHcA4ANWbBDOrijcSNBSW5f6Kp4jWLjNjI8TV3TmcyZMkFv1MUX7bkN
	 8G8C8j+1bU6RTHT+fTWCmewn6JwwrdFy9ra5GAwLSimjqotYUEFMQ1jsLZTaBf3F7BfBw
	 WcFtUdGCiGiMyC67ONgHmEyZ3a5Yd7vxBh4X2JN5qY2IIsnDyGpCCXBfNjTBSPg25B+X3
	 I7RnBcTtleIuCOrjrQvVrBOPI3WTkSyCsGpzuzd2dr2PdV052LF62d80QB+fXHjIf8oaO
	 hQ8jrkMDfKNnq71b8UVs4ZngbhNct7zT5vJd3TdgJ/Srau2Tf3lQeOebcBrxyg6ceNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=h6FgDNai;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YO3b5FxH;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B71E4606A338
	for <patches@lists.linux.dev>; Tue, 22 Dec 2026 14:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B71E4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=h6FgDNai;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YO3b5FxH
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id E692AEC02C4
	for <patches@lists.linux.dev>; Tue, 22 Dec 2026 09:44:53 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Tue, 22 Dec 2026 09:44:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797950693;
	 x=1798037093; bh=DlBH8OYpYByX2QOrZx+uYcV8w/gtY6TYVZYwJDVzUpU=; b=
	h6FgDNaiNyPc6QP/38s5fcD7C9Hbna6WsNX9T57K38OU8ExjNyRjnrErxYhTenAr
	7T/gEgBnq70LKJKjXXowm+TxpnGT2df5wfGD60mZ2raGTYR1HZ4aRfMZ/EPFC3zH
	Xb342+FjMOl2HuYqggtNy0QU22YESnWr2EMaRu96iNYK73JcMhU4VIOcKlWswWP0
	zqAlOq2keUaE3YZiuZLqUHhPiDFBamM9nSKN2qH91pOriZxxv90BC1o2KVE+zn5D
	ixu2KsSIivdaghiGnOs9excDwQ2t34KSYJvj7CTjvNYm4hnfhnOy8pEf7wzVl3Vb
	s7bCbr91jlYVWzC4wwcIzg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797950693; x=
	1798037093; bh=DlBH8OYpYByX2QOrZx+uYcV8w/gtY6TYVZYwJDVzUpU=; b=Y
	O3b5FxHED+RPUTQE0wFrKrcwdHYteKRByzBPOPMRswRtyXt+hLoNMkx9o/Xn+n0N
	Gwp8sOYsdSNUXMXEnpAaIM3V2pmIAUesTN8mCdTcRaHNIMnj/uhWv21e3jC8OHpX
	U4YBJIrR+ll7p79UiaOejPDCCGRj/r7JEhn/0el7XWYw1A1p3BYbt4OgEDfFzQoN
	XewZCbKhT23QiWF3StAy+7uS25cyklsKgXGauTpl2/6mEhuJLflVVANluTq4fGC5
	3xXw5F7KPqT4w0ld+I23tMmM/eaRNJ9EhOVIxUQ6ecJBsXiScHaW/PRaz+Kl1U33
	w9oVWEaHA7waSIWsMrdtw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797950693; d=pobox.com;
	mf=PGJhcnJ5bkBwb2JveC5jb20+;
	rt=PHBhdGNoZXNAbGlzdHMubGludXguZGV2Pg==;
	s=fm3:rsa-sha256:VaXcYONnyAjnjv0BIuplPGc+4VcxJxbAqpP9b7tgLGVLF/3
	avvGRISTCBbM5MBRpVRroa5ZZo5J8fcgHXcYRke/4aU9zTYbkoDQzuJ7lzCfn4Pr
	93flAEvwuh4do+9ns2lVHw4pXU1tgi5JZbou8dmQGcdNzhrhibXjN1oGWEEUfSv/
	MaOSPwlTH4IXxvyd2E77Q5bg4QYHu6JGT16F54OvDBPZt7rafiC2kbIhjgKabHax
	rOrLHSaNXJwxge0okLKc6lmzMibv7shvbcqOjddSHnVIeZT9N5g6yq2/VfhVU6xK
	qI5+vecG9l9sd8c0oc0gGJWI389a6sHc65llj/w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:KVXgkr9bmkDjXkee+VX9vyZ1uBEvCzAwqb9Z5Ou0UwQ=:Fi/fV5fpShOl3tfSTMb9IW8+NOQGJImyb/Mzb8jiWmY=;
X-ME-Sender: <xms:5Ywqa_lYuhBt5JZHS-CdvDTEnkVazn_JuudkvDEQK-A_uQCbbwigXg>
    <xme:5Ywqa-vm1lplfRHGUVIHaLnr5QWgJzV3QVjfXKFCfFAUIdtmNaJIBrz72uRXRejer
    XaaxZeBMc6Xa_qNDQeXES83CXfMIWZK-BAYIdJv3F2v_agEXXIFtIoz>
X-ME-Received: <xmr:5YwqaxJbr3QNuIxU8vTscwoT1MhUbOa9enDFUsRffINvWG9pbRdgl2soiRVKpNY_5qrJpkatXQtxLOm6X3_TWyizkE4dL3_N>
X-ME-Proxy-Cause: dmFkZTFcB2gJQlnQrOzMR1JDXRghzLmfTAcI0Ec2oRvwmJ/WBBqAbhtwjWiyo+ZA4Tv+/j
    v9aCRPMlIuOwa/or/3cDkMt6qz7TeNnLi6Mp0vOz0NP9AFnYDuHdfZU2Mt0Tsn4xQQeUr6
    omiQ6FXxuR8ZwzLmWYFR3dWbkf6mrL02t2iCWjhKOCdjSIYY57I22YgNGvaxeZR35+h9sJ
    Dd5RTI0rb4JOtBWNA96F1hKd+TvYWn1dpfxqYUuZB9zRCE62g/PAJ7si2fyrh/W/IjjKg9
    XOJRY9/onFH2uFXSgAtcPCDC+lyXM0AYEj7Dn+BkLLwgwALnw5KYRXYyntPC8u1qtcb4EZ
    9KK23XyyaL/vTVa0OxPTCj2T/Sufzdihs8LpjCriqFhhEPhrRzKzotVVHPoWvACusrIIeA
    U/2IIKmtA0HZg4L9+q6pxXbc5yJTRyWMUdv09g7FIQereV6JONrWtoQ6rvww8mTwTmuCe4
    eax82NgsobIJwrAV43s17Y6AQ2cfb8WIEKn3CwIZ0GK3aD9VXiaCPQ86pqePZxH+lg6YXt
    xOgBgBT6Y4rv8SF5O+Q35X+WQEO/Nybn14Z/r4Orp/OT2H3zLIGZICxZvMbhywghShr9x7
    x6BLKcn959G3XfNkSm0nSW/1xBaK2q/88hS/WyEVyxAs8bi3lYvTF/APn+SQ
X-ME-Proxy: <xmx:5Ywqa7jchh74goSf3uqJWPKKBWn0r-5_d6W6vZDsAr8wdDpWoKjS7Q>
    <xmx:5Ywqa1sDxa6FKFbG-Fxl7sa5FQ_onHPRVX5ON_r1QAfGkDszwSihUA>
    <xmx:5Ywqa1jGJS2aG2RGYYtgUZy-G_iMq6EoTRP3nzwekyV-u-Nys9fXRQ>
    <xmx:5YwqawelMlzwxuYyeSJfKLJ3ik-DsfwZDBJq-wKubRB_xWIc9bGOaA>
    <xmx:5Ywqa34n-k8YYMjZS_IVIzYICop7Zb0gZMRucG-QA5b_GnU52sXMg7ls>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 09:44:51 -0500 (EST)
Message-ID: <5dd5d2d7-a627-4ace-b32f-99509a572302@pobox.com>
Date: Tue, 22 Dec 2026 06:44:50 -0800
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
Subject: Re: [PATCH 6.18 000/336] 6.18.71-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261221155103.306125005@linuxfoundation.org>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 7:49 AM, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.71 release.
> There are 336 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.71-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

Tested on my Lenovo ThinkPad T14 Gen 1, an Apple MacBook Air 2017, and
an arm64 virtual machine. Working well, no regressions observed.

Tested-by: Barry K. Nathan <barryn@pobox.com>

-- 
-Barry K. Nathan  <barryn@pobox.com>
