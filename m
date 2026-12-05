Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796432789;
	b=zwn6MnL3+RFzlDFXZG1j5iTWzPL0z4eU0eORG5ZFvefQERiTlQ1AuSnkwULdJY3Ve8XA
	 f9nhIQfIHdGAf5UC24HJrxn4BT75vZH3QtleG7eMkYjgU9h6zAvUj4O5uNedTG5ecBRyS
	 6+hCCE2KD0pQRRgKLHbpH08io/nLl3blm5g7YMOYEFHkpgQFVQ620YEi3JAgFJk/rtywG
	 0dUX1xoyf4VwGc2Ez7SeAqdXdhdBrKM6iG1v9oO/bjFg1dW2SANhh7ycOHDR/1vMkHbwc
	 us6nyyP5PDU5ENyEM4TKTDtO4ZYSP3y3juNS2QlDuclGRuMYJfAfyxonOhaLJ+Kk3wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xwt5BJig0com8/i+3wrbMgwRxRTbzcFtlA7CPiJrIOM=;
	b=T8ZBBlumId+Lg/xemMNnSCYgxD9NRI9FXdvtTXHgtkr0bsVfTIJ71ZU3gz6tOq89BijX
	 hmfK9wWl5YL12JYJN8WI8OemtwsAVoh2PxUXAHXPNxmshcRXXzi0zAsQrP16j3zn3zzD5
	 kopBNZZ5U8ea7wosDpf5yPgtUjstbg/K0TS1H5ku6eVnER3Xe7rKlfGDMqoqko3XnPgqT
	 yCmnNvN6vpf46bkiLRSGmY2pi5N55uJ7icxm9rbTqcwIf7jE3O/0N7skn6x2Llxwsntwx
	 V5eE9br4T+LC5WYQY6Fd7HZGtu79OnbcvPfdTfbwoxhkcn1O0EGB4C2xPJHI3q1Zthw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSr3cJeW;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C5D606A32D
	for <patches@lists.linux.dev>; Sat,  5 Dec 2026 01:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8C5D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSr3cJeW
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55d03bfd477so14485251cf.1
        for <patches@lists.linux.dev>; Fri, 04 Dec 2026 17:06:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796432788; x=1797037588; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xwt5BJig0com8/i+3wrbMgwRxRTbzcFtlA7CPiJrIOM=;
        b=jSr3cJeWGxtx7/fwRAF+QXuGOT2rMTvfjx7F1d3SBarkwuNgJy9ARLbsOzKdesjn3e
         PzcN30WJiLi8jsPj3pWHkMDPe45lRiaY8fgb8WZwQU5ej6emT2WZ2rFWoXjA8u8Y0pv3
         JCmeNw5CiGs6lDYN7wDF/nEUfcRiZszFBzH16/FHM6qQLzhM92ufwV1OdIn1L0DqWyqd
         XvZftF+5isjR33g9n0X7LnRRID8t30TWSsS9qd3ulgIPsymkDQ7iHdcyPiuHqXOKJHJi
         dpHRJqS2zQBAjPz4h6Z0VdyAtHefirhL07m2qarFM8633PBTMUOgxflUmR9951sjvziL
         Ynkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796432788; x=1797037588;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xwt5BJig0com8/i+3wrbMgwRxRTbzcFtlA7CPiJrIOM=;
        b=PJgEdNdYl41GFs2RxsmFgG8NHLIKoTq5x6XsX23Z3lv5Oi5YPnIYMX00NZUS/fA6tZ
         dgGTS9kTLwSJ0oiEIWluPXGJAt0qdodPR84mlOhkzr8VeFqnbgJldfhPm2hkBGO/oX/B
         5rX3dIlfv8j7CohFRyaKntiXzOVkNfnrQbCPLs4UpWCU5zNu/rqslJJ2V5LAByqu+XSR
         9laOmOXIBwYPSgPQA8eibcPnntvEYVaViya6pFqGsYy7E00fq7zxjJsAL1AI+JL++jtZ
         r9/LqNdfNPyR+/X0eYhl+sZmF08p9j8XLPVb64Prjaf0DuWq/Kzi6WKPKFjsjDf/Pq/T
         gvMA==
X-Gm-Message-State: APuU4Z9HJ1QIFeW9KMKwMZURklRH7VEfq3a1/54qLlZgcwsd7McxoI/u
	d32KoMQhC/r3WapodqjBMRANZAWt2u7frgVAMbMZP51rhczfLPguFH03
X-Gm-Gg: AZFdTZf7UT6bOvEAmuYSP6mBBYFrPf5jOeUMHbk398LYbh8c5a6TGRNVP0aMxdpJ6xZ
	zl1Va8IIEGpEyX7DcmmWmFZkhrS5kt+7s70fsRZmOjNLUTVdskUyS/ZmiqdZB03eYhdelXS3JEn
	O2fwEKtMXvqPERRpV/QpswMG2uAE16ngVYpGKxYBBtYjyhimsLshvjvSdoW9uUh78MDeuVZtPGQ
	kjDhxC96vBeaudNJPSNu4rX1biPr5eQ4LlgGJJdAt6pgG5B2AC3kvwzURrqo+rEJyCEebISqjGL
	0jJsvLAydZEGONXmjWTMOleLjHak5t4AYAgIfm1xX8ia+086YROGOjIKqExhoBRfEaH90f0U3G8
	pY3dYYpJSYDsqfu3TxhtvUhBCg0TaJ1o6YQNQ3wlBkOu31eqGC59a+vJ3GXQ7p71PVd7c6FFuHj
	741KMhZu0dDMdemAO/F8d2WiEESk2LalUxd4uBDMzRNyAFOkXcq35p8KlUbFqEd1uFEU35hJ9M1
	6nFHfK8q1TP2bOO45ofd7kNNnpO2HavII2tWZSDt64ruaXWLL2KXJ17LfwOswCgBVBQxNVekSR5
	IUHAcYjSkrYy1+/St7bQiCExhHj90Zzykb4ShvIJGv8EClVFAZUaBm0=
X-Received: by 2002:a05:622a:64b:b0:533:3d48:37ff with SMTP id d75a77b69052e-55e38d63d20mr68560861cf.49.1796432787601;
        Fri, 04 Dec 2026 17:06:27 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3666ee05sm33539071cf.20.2026.12.04.17.06.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 17:06:26 -0800 (PST)
Message-ID: <de4bfcb4-ecab-459b-8846-81c94ced00ef@gmail.com>
Date: Fri, 4 Dec 2026 17:06:23 -0800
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
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261204100603.988357525@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 02:00, Greg Kroah-Hartman wrote:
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

Seeing a regression with suspend to DRAM that is not present on 
6.12.120, I will bisect and report later tonight whether this is a local 
merge resolution gone wrong or a real bug.
-- 
Florian
