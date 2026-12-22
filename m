Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950624;
	b=QM7lB7e8UVSPWePzFXRRhpcvVQPTCTM8I0b02fupyEaYadsHgaSwWP70cRzkjSzBrWr9
	 +JlWeX1ylOsYRLpmKWU6itEIAPs/qyTrJ3LCB2yBmruxRf9tw/PawJsWuHDOdEDP7DdLl
	 5ATSxlRT+JpKfWGNCkSNBrIeicJxzk0M4XUWuDHvg4iko/uiOLhha6sQltmYECq7wpWt6
	 bJwcJ+cIKvVNPWfyOidxEgbCVqHBrYQkErAlxa/9de+8FDQaMfrjG+oxIHSvUNe4/ZWsG
	 oR0RdkwstIO1vCN5s2pvD/zmCexJopBObmC8RPu7w3LX6wJ6RbPEqh2vHFMs9O1OijA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950624;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ON0dcHC7uUxSTtl0GDk+nR3CUW6hRJfUNV3X5CatWT0=;
	b=svEeOlAX7aKpPc5tfR5dmoQH7eFJIwgLx9YjwLi+PJuL2k5W+VuTcbNmSTtL0NvpeQO3
	 Y8rW4/3Q+1yg+7dm6D0CrLD/pZLpaVASvK0HzgbxLkSP/32RyZWt/+xVUbIqREVO5i8gd
	 +esQ2B4/+fHtyYfqZvjm5rrmOVyLn0hjKgn3VApK0GhrDAs0VPER19OIbj40qkz9hHU2V
	 6GmLnL9uOtzz2eRBFc2Ti7X0sLdpKxmnbRHrPagcL4Vwp3HvtyXDjALYLH47+3DnwBTS/
	 Wj14K+bknxQfT7cYQW1iv4s1yMtcq+ljisvUQtnYuFPs+AClXivTgtxe9lvsgdYKnOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="WNTtjNV/";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GQcFJBNu;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D61C060A5BD3
	for <patches@lists.linux.dev>; Tue, 22 Dec 2026 14:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D61C060A5BD3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=WNTtjNV/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GQcFJBNu
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 072E1EC0252
	for <patches@lists.linux.dev>; Tue, 22 Dec 2026 09:43:42 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Tue, 22 Dec 2026 09:43:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797950621;
	 x=1798037021; bh=ON0dcHC7uUxSTtl0GDk+nR3CUW6hRJfUNV3X5CatWT0=; b=
	WNTtjNV/VWQ40VnNkC6bs1TG5QUhWjGKMDfIfqHafBFMNGdTZeykPR991oVKJddF
	lIDlolBr+XFAo6p1C5Z2pY9SgaA0RrBbEHGM0vYXYdXvHxzA1qan0LwWp/t4C87C
	qDnAnqHWJFMd6YxXaX8EpDiDE0UFJ9sDCqt2g9WbEsppbS0jFHzDwxi9EOiVx2lU
	VARix37EFxuIc7pOjOmR6EAnosCp07mA+3AzeR5yxoy0zJuI4GEN5m15XeI3vW7r
	AJVOf+GOJPLSzhqeeaPdd/+QGZ+5g+mujSpq618XfkEBaVzh1fTpboK0QGUDis/b
	2cJ23ZORZoe3TbgQCwxGAw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797950621; x=
	1798037021; bh=ON0dcHC7uUxSTtl0GDk+nR3CUW6hRJfUNV3X5CatWT0=; b=G
	QcFJBNuN3srO0i3KvAkHGLSwzD2Vcn3pQ/BAW9ELmTgOybN0b+IpH5tPFnOe9WrQ
	9j2ZxgioMv98WDjpAu5uLwAOzHIGklnBksd+HuhWPB32Ux9ryLI6tXR2RArFpAhc
	L+tsIUxNCON0GLDkeMaxCZ+Srmd6eFNI/aS+fjI/Dtnfcx1hkYeJk90J/LkrHVDr
	JHZAhx9eo+hiEHhzUl+rkbbkxsBwGVTcgxuXlNOrd7IW3JN1tZ03XFIMxinEF359
	aqKBEWVfaeRZJ1PxdI0ZYAfMqwOPubURA5PaUHi+PGKOV0gCVelJWBQT+2tDwN3v
	UBzWyryg8qAEHoHMiHXVg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797950621; d=pobox.com;
	mf=PGJhcnJ5bkBwb2JveC5jb20+;
	rt=PHBhdGNoZXNAbGlzdHMubGludXguZGV2Pg==;
	s=fm3:rsa-sha256:oA3LLSwwTJsl+uJRl8lbqjPWy0ye84OoBo0e54txbC5QqpI
	cFF9fk9hYFe29dPKyiioMHms/n50p0sHBH5not0MQW0Ei6d8HI3sWErNozrsCRIb
	m09zlMyCbdyvWCoH08groFzTz/RC57PhuX49SUq6aWEQple5Z4eZyn6oaK0GwMs3
	/Iy2y3BV4IP+3ilGzY4FhMDkCYcCk4Vnmm4qAqGY0JQ4FeDSPoU+6URmfjQqNql2
	5ZWdiGTf+ISagFTWzJBeVgbUTVgwe+6pFNJY53sscUoKLEBakatKzZdBm1hMfq7L
	bsY2teasSljdrx//YaVuL2MTt6FsOVJgu4+yl/A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:GNJUjZaKa5fj86vZA1ZYEB0SWG7wR0fO465J/Igy6uE=:zcYZhGxmJnCSocDW7u/+8l88TAWvk8Tog04YA0ELM7o=;
X-ME-Sender: <xms:nIwqa7BzNc3yoYrz-6ZlnyTFgszZdRjt8wvf58WbsBn9FXZ60N7p4A>
    <xme:nIwqa_NIBrWMlap-2K1cBO1z98ubmvhISJOE08cOfSq9F6qrU4M_uHeh87RKqq1fF
    _BLL1UqvtT7xBeAU2hrtw1Vk_ZzrTYBU2M-IUWCVvbe2tRNx9bs3_Bj>
X-ME-Received: <xmr:nIwqa4VLrgZtSmjWk1OiIz5mQbb_2fZKdrX9fDVUXAg3zthUAu_GDtY7akU2V0Uu-ufXEt6MEsD7w162g7tqVip0wx4m4TTY>
X-ME-Proxy-Cause: dmFkZTFcB2gJQlnQrOzMR1JDXRghzLmfTAcI0Ec2oRvwmJ/WBBqAbhtwjWiyo+ZA4Tv+/j
    v9aCRPMlIuOwa/or/3cDkMt6qz7TeNnLi6Mp0vOz0NP9AFnYDuHdfZU2Mt0Tsn4xQQeUr6
    omiQ6FXxuR8ZwzLmWYFR3dWbkf6mrL02t2iCWjhKOCdjSIYY57I22YgNGvaxeZR35+h9sJ
    Dd5RTI0rb4JOtBWNA96F1hKd+TvYWn1dpfxqYUuZB9zRCE62g/PAJ7si2fyrh/W/IjjKg9
    XOJRY9/onFH2uFXSgAtcPCDC+lyXM0AYEj7Dn+BkLLwgwALnw5KYRXYyntPC8u1qtcb4be
    yT7qsxR9ZOtd2feUYUrCFffjh0LieXYFN3bKqtRHJXvAiw35GdAWEO5mcfU4xTQrajzv4L
    VwSP5ZNLkV+vlEcSuc+Fe5nkT39vQEvjNDr+1hZTd/P/lPjds4z1n8oDhjTAONyceWQ9js
    pqdjBiYsqkdBWA6TxD39ERXtUZNABq2O3ArbZMfkPrIOKCKslfMrQXgfXHSSK/8w8v92Hc
    kgx9o2xlqMiwGBhTecPXH6sevw1xBk3bm2A4I4lpYBOOd17FMmsY+BraXwgCPTqDDYD7eR
    kgnL41Mp8q3JOxNc102Qqcl1iO90vAxotExACzm1f+x93MgzDAXVKUc4LFFQ
X-ME-Proxy: <xmx:nIwqa6ReF-BTy_X4KFamgjVWWoNF8BV7YFobVapZOzX6kunaz1zy2A>
    <xmx:nIwqa206hqBz4JK2mQOJpwrS1nhptpoZK5rbLyfez1Aq---8TMCRyg>
    <xmx:nIwqa_jv6l07Lcm-mvkVE7c4HrXHQ7WcEjlmMbE89SZMqKSFi0JEfA>
    <xmx:nIwqa8awTyP2BtEvuP6RlzmfQ7S8I2sWnwrwgP0w-HNDq8Feg11k7w>
    <xmx:nYwqayd_zIXG3kfR08Wk8ooYLwN_y46yjJ2k__XGs2YgaeoucuwPV3RL>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 09:43:38 -0500 (EST)
Message-ID: <eff3189c-702a-4cc9-af26-c01676be6ac8@pobox.com>
Date: Tue, 22 Dec 2026 06:43:37 -0800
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
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261221155105.993400613@linuxfoundation.org>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 7:48 AM, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.11 release.
> There are 359 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.11-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

Tested on my Lenovo ThinkPad T14 Gen 1, an Apple MacBook Air 2017, my
DIY amd64 NAS, and an arm64 virtual machine. Aside from the i915 S3
resume splat on the T14 (as expected for now), it's working well and
I have not observed any new/other regressions.

Tested-by: Barry K. Nathan <barryn@pobox.com>

-- 
-Barry K. Nathan  <barryn@pobox.com>
