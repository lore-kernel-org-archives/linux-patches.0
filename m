Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796532219;
	b=jzoGhnVKrjZxeLPAe6FBWDXUgVQOmul4MedS7pTurtmYmCoU4T+DaQPAulTZ470kEAjH
	 SDRwHE4FsCqHYUh9h4dusiClHq7PZhMnXfslHAkzhhpqWZ+6boSvtzln++i11sHp254TL
	 zxCRFDqPnac+z6m1cloCVpEAFjtdFoIxra1iPjeEwGwW0zQnIIIUEwQnJSG2lyqcxvXin
	 7C9GHAlgxwnT2A81rZtmh0FLN8fh9G45nPeHXQZFr3g9jxGlKI8T+kIlKldhr1kONZ3EE
	 PWWI5onYfanMMbykYXBWulg+9jTeCOhEdowpidfxh1Upsz/W4KPduJJpZKkl6cbBWuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=j3DvFKXKWZP8p0OdkkfFR48OqlApVo5/ifIvPskCx7E=;
	b=wz6tDuVzHMuABxLD9DPOL+LB39puaAW17i8yQUJufbMgsN3GX/SJ2Ti+MfKDFUbGE6hR
	 qDxZmzuPn28Ma96Sa/k96bs2RRW6OadOjn87DAK/gNqf/Brw5f4qwGSrqGAkSQwzCIdfc
	 6UCyogpswgfwf8y5gd7YgRcFJ70D5bkuQuyadSK2m0gPxQqm9ACKEfYjyghsFTQVxBZX1
	 PLFOURNCO6FMjOyeeLJxU+pcTk2yYEve+SJ6d2SytL2IwMtxN9STIxTerIdZ0hvOixK3l
	 FX4lDzmOiSsp90Um72gVZ8Y22V6mMvBqIkOygDF4gsKKZJGCwyezBGwAyCJSq/rb56A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=futuring-girl.com;
	spf=pass smtp.mailfrom=futuring-girl.com;
	dkim=pass header.d=futuring-girl.com header.i=@futuring-girl.com header.a=rsa-sha256 header.s=google header.b="Zrio+rx/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87EF1606A321
	for <patches@lists.linux.dev>; Sun,  6 Dec 2026 04:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87EF1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=futuring-girl.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=futuring-girl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=futuring-girl.com header.i=@futuring-girl.com header.a=rsa-sha256 header.s=google header.b=Zrio+rx/
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c54840de9ddso128450066b.1
        for <patches@lists.linux.dev>; Sat, 05 Dec 2026 20:43:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796532217; cv=none;
        d=google.com; s=arc-20260327;
        b=ILJyByt8UtK0420vnvyyGKgiEskEncSNKt/FRv+nFehgz0JSaioX4j3w+1SO8jLgUw
         E1XhyN/pjhIapSzt5tkbouDS0HS2VXiToX4mBvd6Z1TgaJuk3IUqa3VoipugxunftnGH
         ksLtO56l47GQDn6L3xzKrEfiSRNL7oxNGXn/BSIHsy4lfxW5pEZmkE/g/eZ7pwGMo0At
         iGp4XDV+exTB2LDdsGQi9C/gjJXRh4Mq8mYnIn2y/9aawWSnX/OOn9EYuf799rBaVYCh
         4eYMB9Vj/Tl6jPMo4LIgJ7ykvax7fucGbph4TmRNVwgCEa0Qhb//Tj9Qu4KxOShxxQ4i
         xDjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=j3DvFKXKWZP8p0OdkkfFR48OqlApVo5/ifIvPskCx7E=;
        fh=f8EwvyOgM3b/BPeiWurbZCdDC1AeouUNeFkBHHn4EbM=;
        b=iuCHsBxhdAbBTE4VEEpi5Ixnd2aMt7KRK0g/A5KBt/keA4p3oMBgMo/0DThpcuIfbq
         quJeh9IzVcRIkvlmBkS9cPptV2+JjA/c6wgL3MIJaU09zFlcUdBcntwfvEe98UTOis//
         R5v5hQeC9732pjg7Yy7xXIWFq5twKQgSu3+/5vDhtP5956CC65W4m4yhQhA04IcsXDyJ
         BIJlMjMFVWwNvuq7HM7OOEqR6Nw28ud0YYr0HMwk4r8C/LihkX4Vk2CZU7+Vp0hi39RX
         fIEUBWajItcb1Y1Io6EvClEuGKnCJd6iYuNMr+o6u7ak2NQF4b0TkRY321KvnllVWuAc
         ii2g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=futuring-girl.com; s=google; t=1796532217; x=1797137017; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j3DvFKXKWZP8p0OdkkfFR48OqlApVo5/ifIvPskCx7E=;
        b=Zrio+rx/z0QHFwCAwL1OaOlLAMqf4zpmx0bsnJ8fwnxufLN553YtWWw5Qq3mAp37Wh
         r+beRLA87BC3X0LI1KkJTx9S+lfM+tu80ZBSA2jdkKsFT4Fo3Lr/hgI/ChFXqt9YKbet
         kdz7HnXFm+N1P67WLfaJTBH2DWikvxhswUDXLIPo7mg1ULnwqrcQSDodxLnWQA3z02Nt
         MS8uzahAX4H5JOby5ahgFNAfnMH+/FIjk4Rb71HSWagMAIVolPzKC8zEXVqAyaVQnnk8
         leERIbAuBbPJxiyMHRn2bJlXpCbw7/emsLiJ4XxgvJ7Pnq+jgDLxtY6xiWH4IlklDFnA
         KVvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796532217; x=1797137017;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j3DvFKXKWZP8p0OdkkfFR48OqlApVo5/ifIvPskCx7E=;
        b=wc7zw5r20THNA6oYVaNeaMNkqFuWdP4RchNvoTBpzgDjh7gj9KDGu3VfCUN0z88Ovb
         9symbL0FS6ZzSGzJw00Bj0F0i31ZHf4LWa700ZEItvox4EwSa1ctQOspKisduzIKXtlC
         WlZArwlYVtRzrrMhxwh73modcLQR87U5M1FHu2HB8ShElPXrY69m1IpEkVmpLwiqVUum
         b4u0dwM5MBSct1ObabKGd52GCZxsBKqMmbT5KnClq81Mu7ngBwRUpQ/MehZ4Ec2+p+S0
         Px14Z5SbRjVxkYbYbU4TG6LvPMBMWhjWwfdVXj3am219KJXDyFXIwOXLq0qUJwG10OYY
         DUGw==
X-Forwarded-Encrypted: i=1; AL+hErGUJA/sHkd3bjgiuuvIX//tMq+2jEXfjkL4TpKpKQ5O+JZpgSFv7zkM4FvrerUBxiVtkXKi0Pzh@lists.linux.dev
X-Gm-Message-State: APuU4Z+56bYZDZNgNTV9mTndWfOWpDweAJNO2C2ZpwAXFzCvcM9EBUes
	nT4CcRYet3tdOyyZ1wG8OvQrsO5hLMpZWyG/PwZTcN/Cvs1qLwHkt7NZq8fKo3Y6RV296dZn2VW
	EZWbYdyHVuzTn/T8rWUOi4wN7urpVTE2ODZ3hTlgrmg==
X-Gm-Gg: AZFdTZehB1aK8geeencwgphIJIjVlK6jeVuEKsWYuQYJxFQB9xMcOGqFU9rik8FsOw8
	U54/55PQEjMvfW5+DaxoVQmLvQKTqjl4mCQcWRB1H3eZb4UOjhfZgF83+NofkCicI97Acf5wSZP
	Hs142GvS+2+fG+49EVU4m0pY81tnI/+/BR+IAg7+l3MqxUZLQGlioQTnsByuiAzNbub8pdxdYnA
	Fh27xckOxQPTiP/PmN5AA+NohD3AAyD4/2fEgStz6Ttj41GGpSdwAwXCP58J8Wwt+YmqR3h946Q
	i9Deszre5p2axPp0EIWoAoxwwF9NNaxTxTzUGmH0+XIY0KjVIj0dqKpmXm1XdYv6jPkslxIzkHk
	WerMaQkqih3YDHQ10KXAErkOqXPRKBNq4W38ls/4doN5M+EzQ25PcKADmUA==
X-Received: by 2002:a17:907:944d:b0:c55:27b1:2dfd with SMTP id
 a640c23a62f3a-c5527b1325amr147934966b.15.1796532216612; Sat, 05 Dec 2026
 20:43:36 -0800 (PST)
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204100635.034361255@linuxfoundation.org>
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
From: Takeshi Ogasawara <takeshi.ogasawara@futuring-girl.com>
Date: Sun, 6 Dec 2026 13:43:20 +0900
X-Gm-Features: Aa3M54rrc1KgRXDGn7glx3M3sulfgqwJx6xaiLbW_itJ-0dGx2MVED1X3wQJqhw
Message-ID: <CAKL4bV60-xF-vDXjyrzu=xOjroncQSJyq51omwg7qO6oOqFOpQ@mail.gmail.com>
Subject: Re: [PATCH 7.3 000/742] 7.3.8-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org, 
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org, 
	patches@kernelci.org, lkft-triage@lists.linaro.org, pavel@nabladev.com, 
	jonathanh@nvidia.com, f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, 
	rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, broonie@kernel.org, 
	achill@achill.org, sr@sladewatkins.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg

On Fri, Dec 4, 2026 at 7:11=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 7.3.8 release.
> There are 742 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sun, 06 Dec 2026 10:05:01 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
>         https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-=
7.3.8-rc1.gz
> or in the git tree and branch at:
>         git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable=
-rc.git linux-7.3.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h
>

Linux version 7.3.8-rc1 tested.

Build successfully completed.
Boot successfully completed.
No dmesg regressions.
Video output normal.
Sound output normal.

Lenovo ThinkPad X1 Carbon Gen10(Intel i7-1260P(x86_64) arch linux)

[    0.000000] Linux version 7.3.8-rc1rv-gc85c34bac7e3
(takeshi@ThinkPadX1Gen10J0764) (gcc (GCC) 16.2.1 20260810, GNU ld (GNU
Binutils) 2.47) #1 SMP PREEMPT_DYNAMIC Sun Dec  6 12:54:43 JST 2026

Tested-by: Takeshi Ogasawara <takeshi.ogasawara@futuring-girl.com>
