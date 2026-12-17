Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497583;
	b=vYXJTXLS3YAkrJcwNbu9p2CsKsefyarDm3Ms3/2EUVwyhzEdRWqKw2er10ngbRioai7e
	 p1ydPwDOIPv/LRVTh/KfXGAT2ClFgj1xekLR4o/EB/cyxOmIfXI+zl4fxdCTKRjunM2HL
	 qfULXLHJhhwBTi24jAvo/ZfWxHwLNsZ+bb7kcDSnirSLOePQX+XwhvxBs5+GHjJXbVMBe
	 3w02omk0cMFpn+gvA3m8ojXL8E2CQEBqKFNquv++4r+QakZh+biMTzBsXN55S0SjC51WH
	 WjeOHj/ESHDVpb1+2pHqi6GjAwxG8VsVsheqDS+BmFpIRvopETSITLehRRRZaFNk3gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497583;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iS+qfRdXtDPkIlVgGAmkm+ML+UtLlVLEWEjodCt7ids=;
	b=z4GnoLfyai24z+8uxWbmSmgwoNOiySLEovHdX4QrlGGbX6kmw4Yj4CTqObrSRDr8AHIC
	 +MPz+MJrhTI6hxuwoSKMLcBAHBDPulmEfAygIeSTmmL7NG1W7ghVEA5ND8wNcS8UxFBYL
	 9Q6aDswA1oTpYXp+UnVVR0PbUPRq3sa4iV1Q8aS0ZeXQKdpO7YPz5uzbewrv70LkY56D9
	 b8/1i9kPndMbXjqKlfTbArV2ZNY4GYFHQ8OgLJq1/kN8n6JibVYJbqh5HhvUgTSNddDJ9
	 LygXelzSLfD8YR5CrDGBX1sXlMvXe3h0IOQhi0McgCmPf1+aNyP4oKmzQ44zqKnWmZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=WyfJaLtX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qAFMmqpj;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB17606A681
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 08:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EB17606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=WyfJaLtX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qAFMmqpj
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfhigh.stl.internal (Postfix) with ESMTP id DF44C7A00FB
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 03:52:54 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-07.internal (MEProxy); Thu, 17 Dec 2026 03:52:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797497574;
	 x=1797583974; bh=iS+qfRdXtDPkIlVgGAmkm+ML+UtLlVLEWEjodCt7ids=; b=
	WyfJaLtXFAIXW+XR263AcxVkAV8NvUAzevH7W2vlS10cN8z67+N4mLQhuDJb9nJf
	A8CJS3HTW6VHQiDKxTtzi6jX6dtSR5F57Ntkd+jh15csvgtjb558OiUnjQV6rvgq
	tQx6UIgpOsnKSpXX7D79qQdnUpj+1CqiXYbhItxX9RTw4l2EvIovfWyudCPK8n4V
	UORswwfoenGwWiZH72pQYqgp1HJz93GO7Y3dUhZGi48vP7SBwEiAodBg1q6H/5qm
	MarQKKoRg1u6kGpNK967uSNjk8lTjmelhhm/kYdkCvnoagYk6LSTVW4uMP4BBIob
	bhc2eCWIvkMOUhsyK7S7ZQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797497574; x=
	1797583974; bh=iS+qfRdXtDPkIlVgGAmkm+ML+UtLlVLEWEjodCt7ids=; b=q
	AFMmqpjF5DjaRT+EIoKIGPyRMqsRnVraYtn9pg9Ed1FvlO1HYHvR6KxGmbSGP6he
	4OTpbQG3pAio56KbYsBqkR1rh44mDTP698gKceGCG9BNsEiW8kB30jgYw6pLEpdD
	606WSPn9r/373LmsoQ8Uib/6L7mlcavCHYj4jPc9aFTybIv/wh155Ihi6YjOkGpl
	NP9FhNByOEwNtHq6jTbVo6KT2KPV9tR19DP/m+17VqMqvOHRKw5VawHU8SyjYs2H
	Eekg71pp3juhF/fInAV6IEEhKE7zvinWbJb+yBO4Dk1pOSyogenAuu6dNIH86uO8
	GOVMVo7YtdC/FSrgCW5BQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797497574; d=pobox.com;
	mf=PGJhcnJ5bkBwb2JveC5jb20+;
	rt=PHBhdGNoZXNAbGlzdHMubGludXguZGV2Pg==;
	s=fm3:rsa-sha256:VVcnsIuqaPwblUzcLir/iOkrlGiG7zEwIQBhHXWkNvqRCaf
	oS0C0LZvnj4oxEoAEwj8BdyjCKgEfomBAxTitv9yxeIincC7Csi939BB7Fs8OE4k
	TkFz7S3Lg0vGNyt8ZcsVcXktH/FLuTb8MJX0T+azHyQxZ5oKiznjKyOa9dux6Lut
	eMJDFJQmg87r0KvcEPyMzxM/TCIS7r6zjIxzafJMP9vznizvn+2W6UazFN7DIMTt
	zSR3Ph+YNLclgYaYG8Yy/Y8bV60qtKVJBZabrr/SqItj3uAEAdJxL+Su0Ka0vZ/C
	EgULU7JwtjOvxOfS/ezDcKMWhi5UyMZjglKKAtw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:/7Z4ZlxeuwwfV6LvJ7OAv27zoiTb7WTjLX94DnqL+a0=:OdNDBGM6azUeejijb/gsCNnq6RMlJNnVLr0fhfmjky8=;
X-ME-Sender: <xms:5aIja-iredTd4Cmf4BrAJIlKvw2FhhGuaOXpqvmfo12NTs442a1M5w>
    <xme:5aIja67wI06ete_MUugdm5gRQpCN0qU_Jd9BhAzYX84C4tLkYkNuQ5iapkH9BQSoL
    VIfjsNg31X1kbU9mPkuv601uJjVu4CJrwAyzyTqGiV3CXk8U4h5u7ZT>
X-ME-Received: <xmr:5aIjaxm1BV0CqkCR19mUHnoBfSyTHjgnCz4SuemiZmBFqbBPwGJ756mikdBFdrgLKflJcUWk-B72mthsOl-LXpRn45bEFVb_>
X-ME-Proxy-Cause: dmFkZTECqpf4+97z1Ul1v37K8TUdpt25L6tgD9K6x3TU5dHs4hJtEPWcDJ0kmiAasMQJpz
    nPy6na7sGxOUTAEThKyixhJdtZI0L+bJDwn3Z6zXqJQ8iAvm3ip4hnHqk6/gBDVu+vnId/
    E7VErnhjLi+b0UyoA++bnFUoXuTAoFTJcCvREhlsukIyptrutDwoqE0OK4WXxmkzPX8Rax
    8cC4sZhUldMrikwGbYqebd0z7Ln18N0oo02uByJEY9VPvGCGM8xAtZri2UOiLpHjF/M5sP
    3HGRF3hlC54YeywAjila33+PiMEq6zeEdvw94qZXz9w8JCxv3WU+mKYJYPvE7IvPYKLmFu
    eXz4FkJhRAzqokLMwGSj9ZRPecSA2FEzK3kT84t60Y2clfRpqVhYQ8YGtGZYyQNInmHKz8
    Z1J8l9LU0Um+56/bsnfdJbkzcRo8qL2hx7qDqMFKFw27X0roTwf9CQD8gAL/8jfa4DHKV4
    V9hjJYFIcF2aB4HB7TWPlI9Md4HYvnyZFp356ba+w4QFCJs6hDdG2I4SHLPdS/cUgiYak6
    V2hEmKZSDXiEMEw+Bv9bcIYK+pKRJmj3qvErzYqGI0d4JGu9C2zlEk8HQ9c5wPV8qFyCYG
    CHYvKruZX9ADfhKOccwOLBEqZYNsgGR5bldJ22eYlhNiSUktkPDFrcIlQSxw
X-ME-Proxy: <xmx:5aIja7N7obD0aClC8PQ29BdJSeBV5OSr58q1mNUPYQD-G5t_gwkFYQ>
    <xmx:5aIjazo2VAhlW9ggS22Xycjdk-VO7Wk2Chq_L4HtKrCv6JCFfJK28A>
    <xmx:5aIja0vJZj5BSrdX9isXtcOwUZrmE-gT3Lo6r0YEWxehkPg2rG2YJg>
    <xmx:5aIja344i48_CV89ZKAY6Cq4bgeQwEnvQKkQNcgyaStC_Ke_HCgv7w>
    <xmx:5qIjawX_UUbKM3xTIk2goBLirJuorS2jIoMbdYRqHXHrF0vkG2RRUQN1>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 03:52:51 -0500 (EST)
Message-ID: <5b0c525a-85e2-4236-be92-5b5da622332c@pobox.com>
Date: Thu, 17 Dec 2026 00:52:49 -0800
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
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145342.712504757@linuxfoundation.org>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 6:35 AM, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.10 release.
> There are 1124 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:41 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.10-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

I tested 7.3.9 + stable-queue as of commit
ac050406152a1e564a64355d3430e2aba612d01f ("6.1-stable patches").
This includes the fsl_ifc and kprobe patches that were added after
7.3.10-rc1.

Tested on my Lenovo ThinkPad T14 Gen 1, my amd64 DIY NAS, and an
arm64 virtual machine.

The T14 is still experiencing the i915 splat upon S3 resume that it
has had since 7.3.8. However, in the past few days, the fix for this
splat has received additional testing and has now landed in
drm-intel-next, so there is progress.

Aside from that one splat, this kernel is working well and I have not
observed any other regressions.

Tested-by: Barry K. Nathan <barryn@pobox.com>

-- 
-Barry K. Nathan  <barryn@pobox.com>
