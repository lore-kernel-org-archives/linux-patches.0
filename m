Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944574;
	b=a38fgJi/WYFBnZDIpjODkA55gpuKF82OQEuLifpdIFDt/MdK1WKE9jX7o/cWPTKHNYX3
	 azO/dm0c/9RAN7AvlwhK1OC4ndTM3V2P3l4aZN8AsWlbFVvf1XkN9rWXdnXhvJdVzxDEz
	 P+XNK0tjKnPc3U/6vmxJ26jSbcZ5KFCYaEhtcrkjXNlTa7KSks1fi0lKzGTzcxSJyKsaN
	 ItJYrDMnUgSbc1WaMEUUUSvw3oV/Ol9PJO6NI82E2lg/+8HWRO8NtErBdcZtT3JT6d2Vb
	 Jc3+jaedSCwjegh59a3wrEZ7STvoDf41eIzgx+Toa5w4tGiQ2drSX0A929nxk4FDscg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=R6bZp4ORmPMqYqrlQ0WINQ9ahmjsDPOOcGAfhB/uJd4=;
	b=XCA3EdoTUgBwqpgBBjaQf7dK/hAo7VT8rjm4xGvgzhBdM0Tk7MSGlQu3WfHqj6x1i6o3
	 d3LczX8MW7xwsjRtujjIzEYEXFmM4LlG8iLTxyX2QZWfzJHcZy/kS5yWW7waCkfDevfx2
	 pccGmLcdVlNu+lbctjyKtVylo10bKRR3xUnURAsV2QjhRG/g/wRhH2OX4A6qu+XufpX9P
	 wu35tYBaGxfDH4tZ22XiCpyw74VMv2huf84V9/Y8PIFuzEV6p9MDC0V4i/rbLervjNWjG
	 GB+cMqImPygqoYQHGrwMKuHyp1k64lWjgVQPzP1LxoM0JpbgGXF7V6HMz4o6s4bYNwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=futuring-girl.com;
	spf=pass smtp.mailfrom=futuring-girl.com;
	dkim=pass header.d=futuring-girl.com header.i=@futuring-girl.com header.a=rsa-sha256 header.s=google header.b="kBZODw/K";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 337BD606A333
	for <patches@lists.linux.dev>; Tue, 22 Dec 2026 13:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 337BD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=futuring-girl.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=futuring-girl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=futuring-girl.com header.i=@futuring-girl.com header.a=rsa-sha256 header.s=google header.b=kBZODw/K
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b7d6fd7eb6so7152997b3.0
        for <patches@lists.linux.dev>; Tue, 22 Dec 2026 05:02:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797944572; cv=none;
        d=google.com; s=arc-20260327;
        b=ANN4Q3xB4PALgPP/N/lzFXbIWuqf1t4Hj67i791EoGt4ThM8hwO57sQktwH11wJq+V
         FiLMuYADL3HqQA2IREy0Z6CvVjiPwHOBMGkrvzzLWlNJNqg+BL1jHzj24fDYz7H4zsh8
         Wdp68+2hIOMOLO2zHDkgSZgsB4Fs+n3fzNSkv21O0Hp1sU4nAE/6pkNWlyjSBk72xj0D
         JBMk7tmNnDPTXvtsNeZiCf6tayXPvZr3Qqqb7s7x8dwLJWUXDVL704Tdoni2Lig79usM
         rFyqpnZhfrOxf8rffXj9SwMIDW6kIKaRfsoCdqW2/m42LFi7yxd2HFe0OixvuObF1hQj
         kdaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=R6bZp4ORmPMqYqrlQ0WINQ9ahmjsDPOOcGAfhB/uJd4=;
        fh=izYYHxGEgb5KU2KdaZdjZSgWlxHB4aPvobZdT4FEFMU=;
        b=HCaE0RqgGvW3SX8xmp001hl6cf1P5o7+cWYYEZ8DBecASmSwM+n+homHNFTWA0UEZC
         m4tml8l8TiOSBH/RSSGrcY/dKDtaGVA4qyBlYTyuvOn3SE7lc6Yj4Rfuh353F9WRYRdG
         1+ySk9iLg1guR1J+WwZIoCtJajflEB2cnkb2FRjS6cMtDc8MyafjsYxTH4Z7mFovo8QV
         ikNSV6x/ITIx0tjJypsb6e4mpQ1DAQfmm031R5BEQm+Hh+X3UJsqlqU18s+kaiV88qVZ
         G/LVI3jhtUipddVN+JBoEXGbJ2Vi8M4rzVFs0G5qwmQuNI8SIaCMsmX1KBGLboM6FgqH
         vlGQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=futuring-girl.com; s=google; t=1797944572; x=1798549372; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R6bZp4ORmPMqYqrlQ0WINQ9ahmjsDPOOcGAfhB/uJd4=;
        b=kBZODw/KJBgDcTtZi4KVGgS6I5yrBfopvX/nbhb7tG9cLpFajg0pu0RUfFkrZN6iHU
         iYwjueLIS38dp5LHxjb1ZjpCXKqLXgycHrBcrYaKfkDxSdJ8JxJNyZOe4kUQt8j0HUoK
         0xGAUkCKU7RamaKMLKdV93nZLKnXsiHThQK/ym8gCnOnB6tj7uEFXdW26XYfC38+L9hl
         EFIEsk+hYHznmmN+TYlITADGsjxtUtIl6RVZO5yEVXrwWf7kAAIPa5VP/IxSr8rWwLlQ
         DtC5jSZ2McmNT5WlMMbRhKVqrlDx4wstTl9wpMWnas6RAP3MiNbwJuJKX0y2s8PEnlUg
         EZVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797944572; x=1798549372;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R6bZp4ORmPMqYqrlQ0WINQ9ahmjsDPOOcGAfhB/uJd4=;
        b=MnSp4jCLwx+QWriN8q6vy7kCWg7mj+mEhO/2w/N+SVIvwEzgnOXSxtEebMYUPs+rda
         IUi5Ubr0DH/ezsNSugUUHBrm/xK8EJtbL0S6oTMYLYWcQuhuO4yq8OVHI0gu3qWkxa5B
         2N8XhhkDYZOgcggqsUxNcTlkAsS2vBMsMyhPqnv1QmQrtkUj3mLfirWDsdFnMF/qQAlt
         UW0p5wlj6MUlHXVKgurDF20q2XKu4Xpp2GO3kknqgROUpkuP9F+xO2SNXczXSUUVbQbC
         wkfa1bML0oqWTFtppPHHusrp+keNz0UgknbC+EKVr9m1GA3f2gRNzhJDWiXGV0lV//He
         GDMw==
X-Forwarded-Encrypted: i=1; AL+hErGL5kYdo+a8MbLvI/ReliVgxQ6nExfKhwG2IQS/MzjmYBHdhkzMgNxtNaUli4xHhPctgxuUEEqY@lists.linux.dev
X-Gm-Message-State: AB4q+uHs20fMn0vteHogJ3rrEA6JtoNEf2QubhtQcZ6sf15YasZpbePO
	JUm6Aw/6J9e9wCWoe+cVihpxikoyHu9zgV8thSCKRk8U67yyx2if3Yx7fFN+6tTCq6/2CDDb18c
	HVpFvhump8WDjBa/x4rM/F45oxghL78HGF49LOMQf0Q==
X-Gm-Gg: AZFdTZdRdYw/i4d2A2hc+JKMOgmlMGtTElzlx5yQ/Rc9t7EmKlkybSEgvHHTQmT2nf+
	le4g1m5DxNQw1meFE2O8pBVgTwtspdnSpd7VFuj8PDtryZCxnz6XdIGKi0gwwX5eydlCq15X7CK
	n94zpKuLd9Mj+rKwRvdSVYRLkDtT/+c2LHSeOVrqKneiF3VPpiQ+Kot7mbpODV/k4VQ/ks8p7xw
	xu/5GYEAJpvijqlA0DWOWD02dcD9iK4A8VHzQZYjZ+IZjEl3wbaduPUBpzcDXcT4Vv+hN0gRZKX
	jrgaznvILWfpeXXIZsUK1Z7v0NH4Yz8UA3awbSdkVSGchuGTPx8T5b2t1bc4IP0KFWSqoQdCSyH
	iUn+XFXXnUU/HPRxTzXhZBskJDZv27bk+NbEp57nPuU0=
X-Received: by 2002:a05:690e:138e:b0:679:a65c:5a98 with SMTP id
 956f58d0204a3-6820eb902c9mr591734d50.59.1797944571998; Tue, 22 Dec 2026
 05:02:51 -0800 (PST)
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221155105.993400613@linuxfoundation.org>
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
From: Takeshi Ogasawara <takeshi.ogasawara@futuring-girl.com>
Date: Tue, 22 Dec 2026 22:02:33 +0900
X-Gm-Features: Aa3M54rkUFav7uL6k-5Rr4QhyTBGWsCZQQ0KjCyRKGopmNIUIBQIhDKTm91JXVA
Message-ID: <CAKL4bV48oi2pFHP8vD6G=0_UDofxca6Y+3BzKjmwgOPS-zhrQA@mail.gmail.com>
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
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

On Tue, Dec 22, 2026 at 12:55=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 7.3.11 release.
> There are 359 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Wed, 23 Dec 2026 15:50:31 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
>         https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-=
7.3.11-rc1.gz
> or in the git tree and branch at:
>         git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable=
-rc.git linux-7.3.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h
>

Linux version 7.3.11-rc1 tested.

Build successfully completed.
Boot successfully completed.
No dmesg regressions.
Video output normal.
Sound output normal.

Lenovo ThinkPad X1 Carbon Gen10(Intel i7-1260P(x86_64) arch linux)

[    0.000000] [      T0] Linux version 7.3.11-rc1rv-gf81e55b84457
(takeshi@ThinkPadX1Gen10J0764) (gcc (GCC) 16.2.1 20260810, GNU ld (GNU
Binutils) 2.47) #1 SMP PREEMPT_DYNAMIC Tue Dec 22 21:37:49 JST 2026

Tested-by: Takeshi Ogasawara <takeshi.ogasawara@futuring-girl.com>
