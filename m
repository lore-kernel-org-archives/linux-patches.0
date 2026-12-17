Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508572;
	b=A7XSOEAbH+stjLSoWZaA/V7G7d2cf9YtCYCvNKEedRr2yUkRlAseC8N3p/nFswfbLb+h
	 FvSfXOwXKjZPwxsYw8E2cRNzJ5WwNforZZ4Z+a+8zwtMXa1c4MdgxknwanUT6L3HmvebV
	 FSvGL7fyylWDtJvzqbOZJiQNyFsQ4Efdp+7kV0oD1LXJrjEnw404JxVIkujTR9nNr8bs5
	 OYAkT0HHwGgZ+g0JuauGMY1QIbKnIujfonhsgSpA5WIs/uVjKhhj+Q+RKRRFTXu8EY6p0
	 CzqJFd73yQli01kS1tR6OGxvpQbAaJAaYf+jw8pe2T6PE6siyd204gITQR0bL2Amq4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508572;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nP7bbD1Cx/V7uy/+058wyNBTkIPSN74WOgGEqMBZfZg=;
	b=o3XWhkg8pnebgPW7K9AcIFARhtGEhym0vz3ok+fuifCKDYE/gEBsBBJlrV75rbO+Gd7H
	 VRPTUAGpnnn2R6EphT+qWQAKQsZxKuZOi5qeAMqg/A0lSs0oa+6pKuzHN16L5tA4vkbtu
	 i+ZDYC31k+eC6isFCb7hthvPOp9G7SRKelY0fwrrq+J7ofLJFBv4CuBT6XmE9qLIBwPZW
	 bxFJC+hgfjvQuINQYiVJypcT3TAw0HTHaANcoztzumZ9wMPCut5eh//RRhrHFXLm11L7y
	 3wEQU2HJRmw2eG9GrzvxYhec3liWI4s9ze37LcH+R87YePozU4OJfafghjibTC3o+kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=IgGfg99m;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="SrGByF/A";
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC5D606A31D
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 11:56:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCC5D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=IgGfg99m;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SrGByF/A
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id 51BEA1D0011D
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 06:56:11 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Thu, 17 Dec 2026 06:56:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797508570;
	 x=1797594970; bh=nP7bbD1Cx/V7uy/+058wyNBTkIPSN74WOgGEqMBZfZg=; b=
	IgGfg99mE0Fue2EbCAVBe5WHg0JI1ulzggV8YwMU+k+DEn4UcXgpTVC0uD06umcv
	5OgUEnageY9tXWckjFq9oKpp3Qqzv8BRSA3ZcjseieuPAnA8bMvjmsBGQ6u/2mtx
	rJvhfBA+ylXyLK5hgBPswiZWDfsaRAaqQhtFUwJpZvMsvrciZNB0jpwpNKsV7SkR
	EYM1S3NPEkZOxoCS8uob6VeXMGxGwlUvg/nC+bLB4NmAp/8Zbyxcy2eQ3Iwvd597
	vR45eJzLaDIenb3Q/a7bFbCcOjGhkzO7LKQJlsDV9cvkNRkkdPWPb6jQ3J3oeQEH
	UeCmFgw3gt8fF0qlxLMevA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797508570; x=
	1797594970; bh=nP7bbD1Cx/V7uy/+058wyNBTkIPSN74WOgGEqMBZfZg=; b=S
	rGByF/AbHOXvLP8DwjsKmEpVE2d7uBq3oI/8/4l5aMuMQmHcww+vrws1/PXUBDFz
	nfwqF6ZqHTnPl21FZoZ8phAvnAMeVHX5s6Y5gd8dgZcrVXwO2Un0nECwX2w6oH9J
	1xB7vc5O9VADKi9f7ZRxgpyFzdO+jJnKrWIfwrdF5a8imwJPTNCeCPQ9LJemg6uI
	MPyMVk69PvH0/uapPzoHM7diwY1sxRrwKDRdq26M2cWQZO8Nf/lNJ3+vVjny90HR
	XpKqGJ2cDrg0mEk8m08ADe1M7SauB7O+gF6Muzypnrx5EBwHmcAGzNZpraFDgyRr
	3ZlFYvJl1C3I7qJGDF2wQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797508570; d=pobox.com;
	mf=PGJhcnJ5bkBwb2JveC5jb20+;
	rt=PHBhdGNoZXNAbGlzdHMubGludXguZGV2Pg==;
	s=fm3:rsa-sha256:Zj8T+CHHi+lmNtHIewDi2xR6q00NOn+t+zyJbGU86N03i/s
	r0sqlrFW03j5eIpbe6FVOpRmPEiXvWY0U8tpCnIhMWOZBNuYYeg4h8BTd3k1sjui
	H3noXQt2pkFmrgl4JXNdJUDFXhPVBbPYKnhW1dwwg/PjB15Jak35GUuoA8UMTzw0
	5I9w73A61qTeaq2ui6QmwXplPJkdifQP0tFFzgYtKh0gL1AWrOd0rb4EDi6JtBtr
	osMwdTsSdiDJbhYD2MqUkiheIPLjAlMl7f5ERUD8EDYsMioAC2VSCsZ+Es7mtSu6
	FTMWtRl6U5NKxbJqFLhVReeJ6nrTQIJet9AzGyg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:zRNuCoXNblPzTOPJ83LfIU6J1UNrK6g3aEGc7Ddw5vM=:JHXqaEiNAomD0TwdvnQNNToqUFv54rEatg0+6o2fuSg=;
X-ME-Sender: <xms:2s0ja85V9mNRky6LBKUr6ZRyYIDyTrXuZVnJ1ZmAZ0IY1ul_8pp0sA>
    <xme:2s0ja5zr5HpC3OqhrbNtiqZ5f3VWX3R9vKqGhS-GU2LshVTYs6VvKhKvgPlasFTQg
    GxiW01KSkofaZRq4YfmYelsme-pmCW66a6hqoVy4QqNMs9wZR_KOqHn>
X-ME-Received: <xmr:2s0ja29gCoSpebP1ow_1g69eWzxBfa2EwFymMk36Fhh44UYL9XVPIEds6ukHumD_ZfKGWf7Lw2P9ucU94KGzxPzDDgjsq2hP>
X-ME-Proxy-Cause: dmFkZTE6D5Ci8KJq2mEXFQsrHz0wvVpPdKAwNFYo6ucaFuMnIbKiDItxJQLS6H/NaVZ2s3
    aHYvVY8wnnBydYcuwpVDWE61BXPf29rIB6KBIPbUWEJd6X/zegyjCUjLTx22mwkzVuwJO5
    ljkxqcHaE/Cf0wX0cKn4mt35X8YDOJuSe589vw8alWJmYy91/7eruPKU+vxgaL6HppyowV
    lecWcdipxqH366DaWrqKjolvTBjpI4ihfsE7mL4IBytGVd++FtSpLVB1+LvuhbWI9Tfouh
    V9hnXjc3WGdirFttSVgux38cvuRdLnYfqdkHEvZZQA1y8HQvEj4DKK7tgytqatZ2wsBmi0
    tEu14z0xBuRyJizPS458+fvM0VFUoV4nP3kgEebVKskXVZlzwXzYU4AeQiKzeCGV7hR0v8
    nId44nyKCM3OALqbtZOa0IEUc4IGfUZdc4mPKkCxSjxXEk6xpe4GVEe7HcC6FGFyUYrlJd
    p2cZo5XUFRezrLPqpVRJSpVcQe8wVRfEmM6qnmZjRqpSzpwOF0wEYbr4sZh3IoblDZxk0o
    2zthiNoBnintwgjClAE7QTD5t6/RUn6ivo2jEEJgXLRK86+arcYdUTPV0XkjcQojHiH8oh
    QULZ2Pmjae5AuggEuJVQoL1guVhMK1dnT0oypdRXVIOE1aGwX7fqaepdfAcQ
X-ME-Proxy: <xmx:2s0ja1Gz1QYH9Y6sPnfC7wSyh9RYQjEmmiYAkvP2iBMmNVL80WXp4w>
    <xmx:2s0ja4DYL_DaIv-ML8tBituThl_9Sd8X-HQZFi7Mn50shtPPJD1b-A>
    <xmx:2s0jaxnFPZeQyogxJHxL9lZm9t9fW7rj4x8f4GDrPHnRAVhxJKX8jg>
    <xmx:2s0jazSDN08q5ENU9jj-4elV0vAN_mmUwhDmU7d-OkErWoBhXLeKRg>
    <xmx:2s0jayN6TA5V_6eq11GpuUcQ5PwspQHQ4HXbvgTZ1h1Eda3pTLCbjkzt>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 06:56:07 -0500 (EST)
Message-ID: <8126cd94-61af-4316-9e7c-2c65df4a0427@pobox.com>
Date: Thu, 17 Dec 2026 03:56:06 -0800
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
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
 linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
 akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
 patches@kernelci.org, lkft-triage@lists.linaro.org, pavel@nabladev.com,
 jonathanh@nvidia.com, f.fainelli@gmail.com, sudipm.mukherjee@gmail.com,
 rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145329.350441726@linuxfoundation.org>
 <74409a87-4fdf-4645-adde-b13eec303c85@pobox.com>
 <2026121702-puzzling-chomp-e48c@gregkh>
 <2026121733-nacho-mandatory-5b87@gregkh>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <2026121733-nacho-mandatory-5b87@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 2:29 AM, Greg Kroah-Hartman wrote:
> On Thu, Dec 17, 2026 at 11:10:13AM +0100, Greg Kroah-Hartman wrote:
>> On Thu, Dec 17, 2026 at 01:34:32AM -0800, Barry K. Nathan wrote:
>>> On 12/16/26 6:37 AM, Greg Kroah-Hartman wrote:
>>>> This is the start of the stable review cycle for the 6.18.69 release.
>>>> There are 986 patches in this series, all will be posted as a response
>>>> to this one.  If anyone has any issues with these being applied, please
>>>> let me know.
>>>>
>>>> Responses should be made by Fri, 18 Dec 2026 14:51:43 +0000.
>>>> Anything received after that time might be too late.
>>>>
>>>> The whole patch series can be found in one patch at:
>>>> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.69-rc1.gz
>>>> or in the git tree and branch at:
>>>> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
>>>> and the diffstat can be found below.
>>>>
>>>> thanks,
>>>>
>>>> greg k-h
>>>
>>> Unfortunately, a change in stable-queue after 6.18.69-rc1 introduced
>>> a build failure (I tested stable-queue as of commit
>>> ac050406152a1e564a64355d3430e2aba612d01f, "6.1-stable patches"):
>>>
>>> drivers/usb/host/xhci-hub.c: In function ‘xhci_get_port_status’:
>>> drivers/usb/host/xhci-hub.c:1193:15: error: ‘portsc’ undeclared (first use in this function); did you mean ‘port’?
>>>   1193 |         if (!(portsc & PORT_RESET)) {
>>>        |               ^~~~~~
>>>        |               port
>>> drivers/usb/host/xhci-hub.c:1193:15: note: each undeclared identifier is reported only once for each function it appears in
>>>
>>> Reverting "xhci: keep port link_inactive and connected flags in sync when
>>> polled" fixes the build error for me.
>>
>> Ick, you are right.  Let me go revisit these xhci patches...
> 
> Ok, should all be fixed up now, thanks for pointing this out.
> 
> greg k-h

Yes, this fixed the build. Thanks!
-- 
-Barry K. Nathan  <barryn@pobox.com>
