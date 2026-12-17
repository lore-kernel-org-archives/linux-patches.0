Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797480778;
	b=jlQ9GEu6qmOi4q0KLZkkzo1Z4j2RxxQpXWKwZxdCvCbVkYT5YZKkOxJAgSOpTybxjMnJ
	 d7bT9oUki26ObQVq8o6tVZfDmmU8b/h0FGvTUAfvJ2OpsvuNZc9nbnunMclDeykLBIf31
	 t6jUNB+NjJQK8m5RhV3MOBq5MNCKLOzt2zeZW7IfmTrmqvYphiao31JAhHtcXksAHQ2Z/
	 9jnPBj60YHEkTfyLekPNkhWuRMW9fozm04VkY1EGkV77HtA/0z3qeKUInMgN73GGEs3DT
	 bbofvGJToGf9FMLq+3Z/HcHFQYeytEwuCLdtQR96tb/hg4fou04EVorgQ5EAi6geJEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1NrJ0Y61dAig9WTtCldIGqPkRm91/EaKDDuQK3eHkqk=;
	b=pcyiWMW8nomuwwbB8s5dGEXCcB7KQyDZ3pC5JYGUqBCOOGAYwrGx4NdgZ+WIkbBDLupr
	 /XwWwDQp35iCa4P/iLd+QINrQXPmCgXi9dW+2UP0ITP88RKW3qA1218AIajNRKpenztKz
	 bLGWhedvHdYJ04aI/zi4aFJX4GJ40I0U1tKpI89qcrC34SFawGSRaNUVnIC3h7a4yfwpY
	 F36X/VDOfaebVuKH54NkT+vhxFRBY6/lniwv8L/MG6gbzikJvjilyV5fcP87eg5v+fyp/
	 6nBv0TzI+Xridy6esnvtm/krv2xJthfRSq2uBhjYHcuNGob6O7skHCuWKB07PXVCXSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=futuring-girl.com;
	spf=pass smtp.mailfrom=futuring-girl.com;
	dkim=pass header.d=futuring-girl.com header.i=@futuring-girl.com header.a=rsa-sha256 header.s=google header.b=kx15lDPM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8DE606A321
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 04:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE8DE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=futuring-girl.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=futuring-girl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=futuring-girl.com header.i=@futuring-girl.com header.a=rsa-sha256 header.s=google header.b=kx15lDPM
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c7627eda34so374184a12.0
        for <patches@lists.linux.dev>; Wed, 16 Dec 2026 20:12:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797480776; cv=none;
        d=google.com; s=arc-20260327;
        b=KkkZIZGsH8vUVrWxUyR5PzkH5ugj5c1EAgalByUDKnNPtGsCmC2Jp6f9+R+aaaCwLT
         1PLIODIbgniJT0/5MwS4eEglRyWlHhqKA7kcbpMwr/q4ao9qhN/9tuW5DMLd4BO09bCC
         9zw2EHV93+7Q3gEBy15KIgmdUg5eAx5VsnTKMoB+gVtbXYQsvS3BgXvWdAsws4ea69Pp
         dGjHbUruCW0MK+6JFExxHZV5wda4F66nIPL9j6rtccfZlzljoW0cZLpJ+X4nR6dZr1kR
         PcjpGJL6Z3q8ntzOz4uv5quE3NhtCxXoO4T5tvksfsm5p982HvTbD5OSRHAhqg2yt2+/
         EKIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1NrJ0Y61dAig9WTtCldIGqPkRm91/EaKDDuQK3eHkqk=;
        fh=EaFPqzWtFABEzmlodfA0c3CoMnuE2JshXwBQTQEPS7Y=;
        b=QBNssSS1C4m/2L4/0mXcXx2U6/rq/tnluhIPjW6ybrdN5sazE1z3MrQL0Po5me+wgO
         +FOPJZgC2cln769KFWOiBkcdxYkyht2lD0wx0y9uIJkeBycutcges7AbC7fE44fCnjmd
         CNjmIYPsmGn9unx/zSLPdkSe22ov4D3G6awxS8cY1vk0LRkwLVY738ZwKqVbU/Y91kmC
         td3fz+Xf2wJBVB4ahLp7foTrgvgMFfAZQ5yHtXcyZ8UCPqgvKkqmEvOEea880bSt67kF
         ImNEeIiGUGR2i17gHmMMYYugMZPiGwvyxxd2ycszCE4vrvFWBPFJNQiEgkmUPR/Om/Jm
         +wzw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=futuring-girl.com; s=google; t=1797480776; x=1798085576; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1NrJ0Y61dAig9WTtCldIGqPkRm91/EaKDDuQK3eHkqk=;
        b=kx15lDPM7bj/U0e42hEbpVq/4Oef5LdqvK+BNRPNaGyUUuhiFOBcx7vho33ckEHaAN
         bmNPN9Ru2W3Rr+YEA2C96KMbYotg9DfiobtCvQcJXYDvcov0+DF8uhc7eOO7tnuq16ct
         /CLpfLHADJJ5bbL1/jIuW4DHKHlrRElvws/SLEBI8XInSk9y8qNYk4nKlPueU+84V38e
         dIgXTsoYqKXlwl0o7d96DfJdCl1l030lQqU2k02fYvm2FPd8EDViNg9ME9+RNcOyabZ3
         oYAFJeYT2eFQ9TWjeHIs6VzLEYNyPctC3zEkMNALffcF62umi30H3FmvTJC09WEg0R//
         wuRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480776; x=1798085576;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1NrJ0Y61dAig9WTtCldIGqPkRm91/EaKDDuQK3eHkqk=;
        b=cVIZdfGpa8+Qt1bLvMuHfPzPbmqwXWHJrUdjSgYKzpCNNcjSsxY6gjLgSHLwJCj64K
         s7cKI0MA/yuLPbRGcShQM8QJJXH7sDlDmo0e9r5Y6tKexC51MdEF15RL/ROdMPHRWtXz
         TIWNsU2C2NdUWRHPRDSeV2mI1WREaR15Z1WrVQdZA/jREVCOUT2M05P2PDw9eSGP1OLU
         eMlu2uzG+SA3xsveoptYWMTT9/LxCck/av/XYc+sN3PdmTVhX1QRb++U+EvZMs+j0zFj
         fPXWR0OMUT/kkkbav1aJun0c9Ni4ZvDVIn8R3JtoLfsL307IE3Yc0QqoBHOG5nFq4iG5
         TOqQ==
X-Forwarded-Encrypted: i=1; AL+hErERK0GOkF+HT/FfDjmECdhZ9OD0Qo1aaiAe9UEUhkaawfBFAW9/A20NTl6cUjOMzHOF8RxLtIUh@lists.linux.dev
X-Gm-Message-State: AB4q+uEzBdrSNBluWHID1sC6cN/CIE04N33YQnpJwe0E/0/fEgo1KGCZ
	itcbwSudYeVMTLUq3GuvbNivJ5y0qYuOZivGvt7IeXUfXLCdBaYUvCxr1N9eg6UI8HE0HUn4T3M
	CsOGYcoLpcfp7XQ4hjOiVRIC1gdGxBGE6nbZAQgKPZrNt+HhcISLcpkM=
X-Gm-Gg: AZFdTZeALnZ7hKtbaTizRuTDBfA2ADNk9k+OOu8eq0m1OKSfryCdEdYcewGOBlcJkzc
	18M+coLlDJdjZYHgh8lFed0rkW4h6RZeXireZkpBGfu0QxcaUazY8SgIosAxGhHTKs2MzGKctZd
	rD9YfMEgj8fauXFA49T0uDntyYauPkmsyEHu3Mqe6I54FLNfg3GP4cBeORC/WS5i9g0w+KRlu12
	3h9bqcDU2El+FWkCNzrwNM7Vms0tJ7djRlF2a0TdIo8KLlhyjlj7R5rQAnI79mKmqqnTA9559jR
	/5aYm4RVPiINo7NToB0k+OMBciVKJ8+vLb3HkJb/UsYOSlsmxBqMsm3fskchG0bcdXQHJAR3ffl
	2G1UC3daf5gVE313RlwvbAI6Wgopf3+lSeDRsPDOZpyoOR5PYcAE+TrAuVwI=
X-Received: by 2002:a05:6402:a0cb:b0:6c9:1b63:eff0 with SMTP id
 4fb4d7f45d1cf-6cb3557d473mr248389a12.39.1797480776095; Wed, 16 Dec 2026
 20:12:56 -0800 (PST)
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216145342.712504757@linuxfoundation.org>
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
From: Takeshi Ogasawara <takeshi.ogasawara@futuring-girl.com>
Date: Thu, 17 Dec 2026 13:12:39 +0900
X-Gm-Features: Aa3M54rTo6KNOKG2BS-X2bNnMprfYCJ5bCseTqc1jgPxODbVPCV8o64KaRDXpzE
Message-ID: <CAKL4bV54HQY3pCb3jN29CCeSpkBo5n4Q7-1UyXaeucQMAKU03Q@mail.gmail.com>
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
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

On Wed, Dec 16, 2026 at 11:54=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> This is the start of the stable review cycle for the 7.3.10 release.
> There are 1124 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Fri, 18 Dec 2026 14:51:41 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
>         https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-=
7.3.10-rc1.gz
> or in the git tree and branch at:
>         git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable=
-rc.git linux-7.3.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h
>

Linux version 7.3.10-rc1 tested.

Build successfully completed.
Boot successfully completed.
No dmesg regressions.
Video output normal.
Sound output normal.

Lenovo ThinkPad X1 Carbon Gen10(Intel i7-1260P(x86_64) arch linux)

[    0.000000] [      T0] Linux version 7.3.10-rc1rv-g8542642e70b9
(takeshi@ThinkPadX1Gen10J0764) (gcc (GCC) 16.2.1 20260810, GNU ld (GNU
Binutils) 2.47) #1 SMP PREEMPT_DYNAMIC Thu Dec 17 12:15:34 JST 2026

Tested-by: Takeshi Ogasawara <takeshi.ogasawara@futuring-girl.com>
