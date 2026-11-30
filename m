Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063617;
	b=AwmacFiIc/xm6MZFnOvHI45IqoGrxyrN7R/aq4vvVdbQ8kjxi+RYygKl9HaD+8Gs+fLn
	 kx6RNsCLu3YcdvnJCSwnNFTfNo5uO/GPqT9KXl+NLttKuHfqaCNvmdtrjlpwqMBNkEo9q
	 01P4jB++IXwKNnLc0l+tpWSbOwHsxF4syNR0N1qPHY/7mfY+BCi82V8dybu57g8TcV23g
	 wA0nZvrmzWu/oueOCkEQFL86cVJI/k2bpcQJr9YFGUqZRevQVrKWgBUlhTJEabVSr69ZO
	 +DD+XZ6OKtr6krh3xvDkkuX+yczgrMb1hEadz4AJ6kl9COxTig91tBVb/YqSx+a823Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=cGUTJogktp0hHtJ0nIGm0Jl5/mEJLI6xYE9ee548S0s=;
	b=VFi1Jx7FMKg2Yry/4WtqUBldSh0Q9O5KVYIF9kYqdpxqazmmh3hUD28N51sscTetiwW9
	 nsZ4wd/i7QM/j1rftLB1KX38mjKVT6r7Qt5wT4/qer/K99VkFv1IO4YaK10433CSmUwMv
	 Y/yEBMrquupgJZynm+rFmg1a8G3pDNv+o5GWk2xyvt/Np8TQo+wis6laPpCEkj06D1YzR
	 zAXRKnsR4yB86CJSEBSEjOE9Hv9uDngfAtGdFJOXAPea52aM918c4pppmmmqMbLqVDIUr
	 /Ew0OXdtXm2ArEIrA6Yktc4DEnpScqT27b0Bj361m1x4pRTQHXD2FWCySAAka9fhR0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sLvmbySO;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7C2606A31C
	for <patches@lists.linux.dev>; Mon, 30 Nov 2026 18:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B7C2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sLvmbySO
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso1862831a91.2
        for <patches@lists.linux.dev>; Mon, 30 Nov 2026 10:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796063616; x=1796668416; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cGUTJogktp0hHtJ0nIGm0Jl5/mEJLI6xYE9ee548S0s=;
        b=sLvmbySOlvWYoa6mh7w7KbQR8175GB2GnlsKX5YjX0TbWDqDPVj/wR9omP3yrRjTfp
         SpxZ3MJoQlySxufMoWKy++OlsXSOTgXg/h90PRQprzagtouhEOj2bUlNEQ4M2fUokt+/
         sumlN+62nbdoDwxPkPndqbbtmCf0IXlRkYc/cuZpXyCq5CFAGtxWohfTlZy4wqalgV+I
         VcdlR4apsztWhC4yv52hUsPNnuJHd4FfA608yhK3JjPJRB62lNDQ+Up+NXeH/qnnbU9g
         jcjkuLXdiiqi29KGheXlS1Hwvc561+IutYLQwT07xSWPnebq8b8k5bby2oXj05mz2XSt
         n3Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063616; x=1796668416;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cGUTJogktp0hHtJ0nIGm0Jl5/mEJLI6xYE9ee548S0s=;
        b=tdCtklYFzlbfUwLkX+WTKSn7FePlVFRNxG8zZxFN4Vb3vdKlKQwg3VED0z7Iwt6eak
         2suAcxG5tZGHQSzrypMrS77tG2OEZaWsM1GkW23ON45TOiLrapybVrYupTWG/yuZYkNW
         daPsIUqavPhFYhPZ4L8SHISWkX3hiX1sPQieuqNni5FGBEhxSnuz8rblCKGjVRURXc/P
         jEXeIiL0bGjGbORp7yrXMSQ51mjhDl9PSUM4faWQCEalfugYCWg1M+0Zzia+y0KP/iQv
         5aw/m6RLUUNzZipOeXganE9XhfT88uOBpbO6BfkDlkUPFBrC3Zb4CIGsyDI9Oq3RRvCe
         BcWw==
X-Gm-Message-State: APuU4Z9gcktJXjZ3y0dP8UhJX2ZRqeMhuRO+5chYjzWj2bQE5YERirjM
	YqHy6FaOgeWBHNrMKdmK48FaHEI20s8CFvxQwF0uVX+gS7R/NK8KzmA1
X-Gm-Gg: AZFdTZdGYJpTFdFkZ/IJjDt9A4G+QO3vcLWQXP0EwDh0n8WIwif2BVHJ6LGV6+P6Hn9
	o1XxwAuBdN2AfcB04qQJHySSRK1gwgXH1/9YavKJ/w3GJG0aiI/hXAk0geUQZXxwsqRzaBqREUa
	miwKpAi3NSNh1ruZJr4IbSk58a+3gxYdjYrhbJmX8Yl4KWp4GS1HJ2JGYuFqtnukIu62+gRt32i
	y7yyGriarvj/zcEYrf55j3VaymF0P+KtEjth/zJeTuM6BLK4kBVCY5twJKCNL6dms45n+ruybKK
	VQuKbu48dUAg2zUgEroaKPTPdhsoOK0SArnYmAa3JzjLpIoyCmx/ohiYlZ3ZSinpl1mXXqLMdrt
	JMFgxrd98mSbKzGGFXFg6HovSoBtVzrsAn23U5aOujtjlj7BqA8hRGSTj3cSqzCOFIPkP0s83iP
	udrfwFH4wwgg8x7cP0PusXY8Rt7c5SYv3TEqj5mv3Cbc6Km2E7eStRXkQLZjPQEW7D2iA6vG4j0
	mBPWD8wrd3tgJwgOc4TNN3+HUPL3QLIBf8+BEnsI31pzQxXL6EqOSFkOp/HdgcVbVIg6F8VrHXl
	16iemDYO6S9qZeoPAkITlLZPaGYqhCm+Ev8PupQL/NBBQge0m8Uk0GmW
X-Received: by 2002:a17:90b:4a47:b0:3b3:fc1f:a5c4 with SMTP id 98e67ed59e1d1-3b41c8dc821mr34605951a91.20.1796063616473;
        Mon, 30 Nov 2026 10:33:36 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b56bb13205sm10101425a91.14.2026.11.30.10.33.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 10:33:35 -0800 (PST)
Message-ID: <bbb77db3-37b5-450a-834b-13fd0d10788c@gmail.com>
Date: Mon, 30 Nov 2026 10:33:33 -0800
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
Subject: Re: [PATCH 6.18 000/990] 6.18.66-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261126105725.767748294@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261126105725.767748294@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 02:58, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.66 release.
> There are 990 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 28 Nov 2026 10:55:59 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.66-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

On ARCH_BRCMSTB using 32-bit and 64-bit ARM kernels build tested on 
BMIPS_GENERIC:

Tested-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
