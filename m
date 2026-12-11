Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958985;
	b=Dz6aWtvVK0+9GouKfAkGDCRtJ8xR52W20K1XloZg9pGGIDdsJNVrBjkMyEVfcwKVJ0pz
	 942nDfiMp34SGLC9eoVXsEnghZt2W7lSOi9rg0TVsojqUZxj8s47jCpKWwiq61M37tuig
	 lF53o0LTnmU7EaWHiW6BSD8VL5BxBI6F1YZ3TLyN4oRMcmSs1R54zlnyVesOEpsWNRNWd
	 vhY1d6Squ83RYHWeYr3l2zQNFJNXomXfAsHgMaamibSAGyR4pVikRkGTYyrJ4XecZhRYQ
	 qgxY14p/XXvRvFGsZ7mD5Gn3vKCgfd1Z6Q8KU8xJ0HxMKOMWiU7ULT0pJfGEY3e8vOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KeqwbXtroDf36nJzTIYwBP0jKhqp77la5UWM4oR9XVE=;
	b=qbX8DnRlcTq3zyAtskDgqJ5nWeF95Ew8T1Yft3UnUgrIq4/7VPbCcI4NP6r7XFCeFZBN
	 2oQIn2gETgCQ+42SlqlYudw2Kz75aBsHrdNnIskhj8P4Q6R/Dwpj6zQ+u524lK5CVQzj5
	 IrN7qx4KSiyED153Iq+5uDWOqorKjKOoO0U6WmlWgHa1JD7kePeco6xAFVzHL5GXfH5zP
	 scIXygYrEZTMhT/UB1BRaBdI57T6b2AfA/b9pWtF/vUEc1+H3j1CRjOBrvtaFHnk0SxN3
	 NUb7LX+lNhcEUw+86MWMgupTvc3tK0xxzCzYdgZfiFA6//Jc5+ukeJSWa8BHitqYOrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rRV3K2xR;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E653F606A32D
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 03:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E653F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rRV3K2xR
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so206374b3a.1
        for <patches@lists.linux.dev>; Thu, 10 Dec 2026 19:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958984; x=1797563784; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KeqwbXtroDf36nJzTIYwBP0jKhqp77la5UWM4oR9XVE=;
        b=rRV3K2xRWZ5WwdnmDoQFEQGcHHhBPGwz/puMHNrmZ2vxfXgM8FT4ebMOzMWQ7SSP7h
         G756L325UeIeJPryWOIGLSGgGM8jnV9P1bm/3iUqJcMEKlWbk0K5T7B0XRRcvulWAgiy
         pFiAp+yuy42eIqmXSyO+gpSUEo2sDVSV8nGykGTno+v1eOHv4QhOBtgP32Yqc5aB0Gxg
         jFNitNqKDY89nWFTjAJN6pjIx2RpMFIBrqT/qCVpWi3ggmsLTyWcvvMgBxEq0cB/NQGL
         uNvChWqdjrUAocjz76Ak35PKS2YlEJ7BoofCdNUaradKcimnz4ghUyZhs1TgnUAvErVz
         ASGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958984; x=1797563784;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KeqwbXtroDf36nJzTIYwBP0jKhqp77la5UWM4oR9XVE=;
        b=FL8CpwwbQMKchyJPFOfOpN6Nkxnb+TKJwOG7jgEX54nQmdWjqGxzZWaXsXmIuOj5wh
         aijMg3tJYlwjZfV/16dreKyL1Egj5owQx4b9erX1mcIE6QonodtfTEO9SEe/pworXDCI
         zbNiZHpdb0Jm0/FQlG6eDjn3ATz5nzxFDVhxIVLTKgm982yNxZdxczeuo95yPkE2Z7Iu
         A0HbTk84ACTQl78BPy6c8rJryjFnbFTYbaqsygiozFIZyQRY/ZpqkqY2S38Bo/W/E7ey
         ebSxxv6KWE8K9ITp/t1FoU7hl33/OTRkx10MSkMljwzEBjKpy/hllgrrgzUJIV+eGxzD
         PUlg==
X-Gm-Message-State: AB4q+uFPF/nvAxIT1ZCb5hgv7QZq5BfBNsp3hfRtUti2CcfESUcQfTFV
	HgX3rhzjzniFOw2w/41wq/SHyE4blAV/5YuQyaFGwtRY/WG8jeovsI3x
X-Gm-Gg: AZFdTZe4X0pK3AR6rIx+0XycwGw6qFNIBIfNbMCRYAArOGG/IIgLZTeV4yM7yOxVUVq
	EX5GO/KtJj9p7agE0xQ0VkWTfdjxDLH8t0bNkJO1AVbCCAXToUWw6XbPUrBf6KeMMx4OqXv2Eu+
	9aNcfsnOR8NB10k2+NOebSFMjvCrufFVfmPLQuJkKQOZ0aU7KHukFfo5q5nPe/1MNzdLzNL7D9c
	cQ7HefptxuX/AyB7U7oQPxzEco8w7l2V8tXFeCEblbBJi+I96ZFcC2hqc73YqOt/caLSCOn9/Sn
	jWmVKED5LlumMzcBYMuBjnjOX/2Ma/OuRCezd8zfB8FaNUz5MpTT66lljG0U9JRlRnxuLZSeXCa
	Zsq2IL3WqNDRSRjo7sAx1bWdZpFdOu51btOp05Zr1QViarZS/uRY4AYxm3gXK1S32hKetdHrPzy
	bYnCPX83vxLsgTmCCwjt+c74GP/rzGWEcLr/09Fl16VwrtPM0Lxe4eL++3AiU9wIM04hx34W3YB
	SRHQV4X2IG/GjeRKSy15lEEhXtbmUgdkgbURYbXRVCpD1rVTHKiLQ2mUgxwBkA/wYEca6B37Itb
	u8Glu35mggfInkVJ+feUFOnvhov5esr9dCx3XV/W0fHJqUKEFJg=
X-Received: by 2002:a05:6a00:2194:b0:8e3:c869:71a4 with SMTP id d2e1a72fcca58-8e7c876d66cmr1412064b3a.50.1796958984082;
        Thu, 10 Dec 2026 19:16:24 -0800 (PST)
Received: from [10.222.0.150] ([59.20.222.201])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2a35b3esm563310b3a.55.2026.12.10.19.16.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 19:16:23 -0800 (PST)
Message-ID: <4f84a0a4-0ac3-49d5-92fd-dd07c6c49c83@gmail.com>
Date: Fri, 11 Dec 2026 12:16:17 +0900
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
Subject: Re: [PATCH 6.18 000/588] 6.18.68-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261210134031.977578958@linuxfoundation.org>
Content-Language: en-US
From: Joungmin Lee <leejm516@gmail.com>
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 22:31, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.68 release.
> There are 588 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:23 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.68-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

Same build failure with LLVM as others reported.

  CC      fs/nfs/nfs4proc.o
  CC      drivers/pnp/manager.o
  CC      fs/nfs/nfs4xdr.o
  AR      net/ethtool/built-in.a
  CC      fs/nfs/nfs4state.o
  CC      fs/nfs/nfs4renewd.o
  CC      net/ipv4/tcp_output.o
  CC      net/ipv6/mcast.o
  CC      net/ipv6/reassembly.o
  CC      drivers/pnp/support.o
  CC      net/netfilter/nf_conntrack_proto_icmpv6.o
  CC      net/sunrpc/svcauth.o
fs/nfs/nfs4proc.c:7333:30: error: variable has incomplete type 'struct cb_notify_lock_args'
 7333 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                                            ^
fs/nfs/nfs4proc.c:7333:10: note: forward declaration of 'struct cb_notify_lock_args'
 7333 |                 struct cb_notify_lock_args cbnl = { .cbnl_valid = false };
      |                        ^
fs/nfs/nfs4proc.c:7337:19: error: no member named 'cl_lock_waitq' in 'struct nfs_client'
 7337 |                 __wake_up(&clp->cl_lock_waitq, TASK_NORMAL, 0, &cbnl);
      |                            ~~~  ^
2 errors generated.
make[4]: *** [scripts/Makefile.build:287: fs/nfs/nfs4proc.o] Error 1
make[1]: *** [/home/user1/kernel/linux-6.18.y-rc/Makefile:2051: .] Error 2
make: *** [Makefile:248: __sub-make] Error 2


Best,
Joungmin
