Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960343;
	b=rNxwhpbM01qYdot7gkEMcyrQRijDqMQvLBqfl+r+iWQjdKy7JWYDxnc1vQ/h++IWuAoO
	 VsuCfIm8yxHEmiLseJkayNxhMKtZY5tWjC9E6tSkTtzQR5vYq/tgFAgCDTSy1VT97oKs/
	 joIrEmEISj2e3s+cpTyHK8Oq/9J0bafZk1wogybqFJoPYjAdd7I4qqVlqz9pk+lLVzQkG
	 KiebeS8yDM3isYmAJb1TbPGiAMzDGsMgj+13SZJN7GsyCgmgp0dov1HflHLDBzIAYNCgD
	 W5xo4wkY4Tc0bGNdscEn3PhqkQ1sb/PeMDSV6giFd4wRAxFTMeEs2+nJsXbDxmkVdWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=7ODEoPkxINmYEh2DDWSVTP3Dj8zwj6oGLopQP+mXyXU=;
	b=dSIFRQ2zgegYU16Rj/MkvKDA0j1q20jhbCwVLbI8wzvRBDUUPKboKrPxDT3TKYbGjQ/c
	 1vI4Nu9hnV6tp6r8eauFv9iWimk8WwWgpIB1Gy50BtJyWQ0O2GBBOsPAYpbv8GlbdlMYi
	 dyeQEfFNmpCmsSyxrJi67w2PX7tt2Pj+zqCG2889onvDfNhaWUGhIoK8gJqvm8oqTyZay
	 ExR9FssAp3nbxBK5PI4ERQkBpF6Pzk6Nbp8hspBo8k5PFrmn+DtJp+d+pr+TeI/LN+Tou
	 CHs4adJgUL7NyNqussS1Qraj0myiLwl0vCDkeIjsQ/PhjpDE+e5K4/V8MFgtvbbEZqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=dibhym18;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF26606A31D
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 03:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EF26606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=dibhym18
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a9be758734so100819f8f.1
        for <patches@lists.linux.dev>; Thu, 10 Dec 2026 19:39:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796960342; x=1797565142; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7ODEoPkxINmYEh2DDWSVTP3Dj8zwj6oGLopQP+mXyXU=;
        b=dibhym186PdoOztNVcG3TXf0tq94bVD4pl8Xfha1IinS0Xoig0EkHP3uLWzqvjO3AR
         amqkJu3XqFxSt+kpR0GsmXRDX+LHViN/ce4W3Rfg/1vhqmyZAGVaEQCEQqQvLWZkuBzR
         9dCtgPbBPIi4xE3Q15d/sNg4IMNg3lrmiv5FB6B6gGJ72/cLMZcKxmbe5YzjbJ06Ue3A
         WutXoyuqTDXD4bhk+rD8TOCV5Fh1n5HFOoD71FuZUAfF1j/ayBTgmWSEohJaK0lERbGa
         I3/Pc3vKkHPwR0agtAkTbAuQ6RN7OkZp1uCSXtqo/21kiLaVD9QCCt/arOa4bNNp66Fe
         bbJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960342; x=1797565142;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7ODEoPkxINmYEh2DDWSVTP3Dj8zwj6oGLopQP+mXyXU=;
        b=FWgN/A8OEvpgh1xmhhkD2Md/lpmJm6QuZh9BpR9Vp1XfuR4qzz2CCT17srwLyfj8tq
         TSeqKxdOV2moC68eYylOYfy6Mlt4NIyC2G3Luz/XJd9+mQ7AFEkiO5v+QBdGlXDOxX1e
         pF7W9b9neUKdLhr7+DXJ/aQ6ff9fchYC1DYynI1Dy2JWmMQxVl1eqVrfzvphiz6btCJj
         c5U7sv8zEjkgWkmSdvUWGdS/1loSfC538cEqE7Ir1zn35Z7SG/k18onRaThZtPYTkpp3
         5SOGfFk0fpLcfDolCtdgi7Y+VPT39J3ulb36bpjMG0Ii0y7VqcSZqA+uAfaOGl66+8em
         SVAg==
X-Gm-Message-State: AB4q+uG27N10zWDJycuXXafMpIarhL1tfCk/5xUT+ly8uMym6xJyQ32F
	hIGo7urXw7xV+uYZomzYdI1X5wdghfiCoLJpkjmrJDGdn0yaO5g4aqM=
X-Gm-Gg: AZFdTZeOJ6GeKWXUiyL0uMFeB5j3xrBtiiryTgiCgBROTzjyfkkC9tzQABYvHJrJdZU
	wQYM9FqqhCaUtyIglwBsUszaTvziSnpENtffYmop6gjOyBtZF0mdWRXVhtnA6/Bpvi3dvQJAb0V
	W801cmWXpuMxp25tOaJdRGe+Fi8E/vv9/9V4Vts5ydMWYPNtTleIdJNxnVLKbNXlyeC/UEu79xa
	FATPw7C0PPtY6dzKXgm3jIulqw4zeNoORqAjctAYulfs5EUNjXLZCoNglPddcXC86jiInTUvG1f
	CUumMj7LQg6RQ6CwRoCVcolE8gh4zvQjW35vUC6oF1d0MixxqcTjWrFKDb9xwVHhLaEq7HcwZ7N
	9WBfzjJKefyaPXoeoBaNdseTyQNsOc2b5ahFTkRhte7p1DkPT4Jn4oOlrMctfOn+Ls32Ia+vDM0
	vIu28yic6A0NhI4pza+RqjrfukaxV9n4F7HTnrTfZNCAR8PTmUrzoJzhyo6tUfLnU/jtYpqtBts
	d7+RYiBM/UdWpAVz8otLtBksoDoirljRimhlNEBwHFB959FIfBcOA6V1rSB0/ljiVfe0qoCZ3R6
	PsXzJX0i6MvvV2AyHbk4zGhq5jkZTbdHIrfqhZ4le0ROHjK4FIBg8FcsvGqakkSsQSW5POaNojr
	5A0h7kQ==
X-Received: by 2002:a05:6000:40c8:b0:48f:bba5:732e with SMTP id ffacd0b85a97d-4e33e59fec6mr1628462f8f.57.1796960341751;
        Thu, 10 Dec 2026 19:39:01 -0800 (PST)
Received: from [192.168.1.3] (p5b2b42d7.dip0.t-ipconnect.de. [91.43.66.215])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e79946sm2374558f8f.24.2026.12.10.19.39.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 19:39:01 -0800 (PST)
Message-ID: <c9155bc7-6cc1-4ee3-8074-b4c89ef94896@googlemail.com>
Date: Fri, 11 Dec 2026 04:39:00 +0100
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH 6.6 000/502] 6.6.165-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261210134023.102649807@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 10.12.2026 um 14:32 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.6.165 release.
> There are 502 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and works on my 2-socket Ivy Bridge Xeon E5-2697v2 server. No dmesg oddities or regressions found.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


I don't see the build error in `fs/nfs/nfs4proc.c` that Brett and Miguel reported, but in my .config I have:

CONFIG_NFS_FS=m
CONFIG_NFS_V2=m
CONFIG_NFS_V3=m
CONFIG_NFS_V3_ACL=y
CONFIG_NFS_V4=m
CONFIG_NFS_SWAP=y
CONFIG_NFS_V4_1=y
CONFIG_NFS_V4_2=y

which might explain why I'm not seeing this.


Beste Grüße,
Peter Schneider

-- 
Climb the mountain not to plant your flag, but to embrace the challenge,
enjoy the air and behold the view. Climb it so you can see the world,
not so the world can see you.                    -- David McCullough Jr.

OpenPGP:  0xA3828BD796CCE11A8CADE8866E3A92C92C3FF244
Download: https://www.peters-netzplatz.de/download/pschneider1968_pub.asc
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@googlemail.com
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@gmail.com
