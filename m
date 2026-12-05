Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796446331;
	b=CG56r5ljkXo6wC9JAAxFNf7jGP9mI6YBZa6o2LywCr2QC1M8t+ouEFbzgoxArrLt4PHD
	 BNwwCYZaiCV4IlnjsZHahf4t3tQQt0lVFDRJSXkk7pZMsC/W14tJm1xWQwDmP7NsiM17d
	 ry20YYPOLDsiLVubckwUHlLQbye3to7/2CFZcdIm0FzwiNGxSJBVh7XJKEF8/OSs09rfF
	 /s5w2I/v1UJ04sskciRnKIVi2FCJgE6UotSKhomY/kBvnv1mr24n0Sr92C9u5zC/sWht5
	 LMTBcAYvwjQchJS7v+6iGkqpV1gHs2JQOwyjcVvoZYE6uIXU+UvE+mh4k0IeTsz5zmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796446331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=MxPI+nXNqy3nTLBjF2v0LbXfU9GpVI59sEsL/J5J7t8=;
	b=n2D4taYuXSD/RwuyqJxx7o3j88szaYvkoPG1hW5zZY87qHosLD9ywFPN2DQh48yR6Y8J
	 iVgnOCT30BLgnrHbxhYYNyMtyqELlpcRbC3vH03sYBVbRc+6aKm9zvKq1T2zIGo93AjSN
	 68Ik+YcsCrSdXxIAejD6/YGSVo/6xBqckjMVI+GARfpPC7c+z+Fj+i9yXOKgiGOKx4i57
	 WrBjC5DvVm2lW52dyjk2rRPGhEAFoS3r7XLZIDbtXAoXwjRe8Vy32PYiQRjiHpIXDq+mV
	 ZEnxdLM/zvJOkJE1GOCZvs94wKbtnwaGDoXIgCErPXuYbOE92IXIMMsci8jGZlRRCVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3u75BW2;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7CE4606A322
	for <patches@lists.linux.dev>; Sat,  5 Dec 2026 04:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7CE4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3u75BW2
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-15ea896ddc8so2174807c88.0
        for <patches@lists.linux.dev>; Fri, 04 Dec 2026 20:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796446330; x=1797051130; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MxPI+nXNqy3nTLBjF2v0LbXfU9GpVI59sEsL/J5J7t8=;
        b=K3u75BW2672rm+yXCtxm23OpguVFfp+Q56uG46ydEPIDqhe5kG5Yc5b6/QpvBYkeAn
         OqCI6keNxauJL0ci01FSW2YSBGpfW1o1YYi8iyN3QGuFt99PeXgNg5Yq8bLXMay/DHvq
         Ursm8DLt0ZZ7YzB98lnVau4VgJW/PrBh6dyv9EL/dwnT3m3L0IGCLrsk3S9trks8vI1N
         Il1ssay9G2QPZcwvGVgXxJ1ox2N/2cVdMULVKch/od52iA16YlXQK+Mvue7hOW/xfZyY
         RXfHYo+vs3BaGtmAzdVf1Wo+2o5AHy8bn8xVrFkhcT5F6V1kA+iv3+nIU74GgJJ2GWSx
         O6pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796446330; x=1797051130;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MxPI+nXNqy3nTLBjF2v0LbXfU9GpVI59sEsL/J5J7t8=;
        b=14DgrGIYJbrSwfAO3Rc46dsrAmXVK/EWaDnZoVAVkjZER8jYMVFwQhMYomckFBioJ5
         W/+ASwvmN82w4D91W5Emi7o7BVlloCUOJ1poyXUNax745oujL15nfCKF5qSXFt0DHoVL
         qvMJVDBAk5UHbhg6050tFv/Dwg9fOtSraJK88hZ0Up2AMIDVulKZ2BtrBudY3N3I7pXM
         pAtiuwlriTxbYly9p6FAcFx+Ucre3+wvtk4iHuwjurBiaWEaXymhJh7FW4iiEW6VJf+Z
         R+n5djx5dspNwhHLyf34AM/vpOiJhuDx7RB23hdc0ZrNwKkMCFsOSkmz+uDuCTQW7sUu
         pCMQ==
X-Gm-Message-State: APuU4Z9K239wgyrLeAhegalOfzL4EJZpW5A9Ujsur84tycMUfip0lEKr
	BbJXHy1dckAQoNEgptj3npB092hVsPXMs4sEpDsNZunhX7sfLBm/e65JDbCVhA==
X-Gm-Gg: AZFdTZfVcN+3ju9OKK9iujH1PUvXLvx22cjVMXNwN1EM2wGgGlfVwCosapwEfnGxIB+
	VSsOehH+aiuIlMZwcHyWI/7uEIZuhcw8KJWgP1gSNeTJ3PTkLg8RM455ki2xaNlcrv0+PH5uJZf
	hMvsWndXdpaAtL0v8u/GVfZyfsoG+xRUKx31v51wpOzKs0r6KdVE2MT33VOU5+2VSG29Ge7pABz
	UkQhQzZO/A+glDWkGxmycyfOFkghy0mzxdWet1ssd898wU8HrZg0kJ1KLj/fVRoZOk3/xdxDbcK
	Gxo4dWUO3BIiAiHXc7DIaWp/7g0qFhmBj5l5aXxdLjkXBv7MEPfO+geAFciz24PF+aUpm2hWne/
	6tPA7Rx/PTxci+ABBlEMaIBXMc9/38OcIgcoon1StbWM74POcOhxu+K1oT8dqsdvJpJa9kPg339
	8oJehMAr26gFvbdj+868CEIi714cUNDcH66NlbcT09g4nC7YvT4aBhqzZ7/frFUl9fr+/d4Mi1h
	g+tYyBYWHEuUZdScM7xn4+GQGUuWprK3tAINNZ3zlv3PHNtPT9jYBlJSDrhaFBOQeDLJWkc+Jca
	bI4GfwAe+jvlJxYYbQjshv2+GD1PmXARzEyi1wCZa4C6F/od1IxdzYS7I1G0YkB7FfAgZcwsM8a
	igWf9w/9A4cKbbYl3YSG6
X-Received: by 2002:a05:701b:4213:20b0:1b5:888a:a1a4 with SMTP id a92af1059eb24-1b5d70e42b3mr3846233c88.19.1796446329977;
        Fri, 04 Dec 2026 20:52:09 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm21803863eec.18.2026.12.04.20.52.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 20:52:09 -0800 (PST)
Message-ID: <baa6ecee-6574-4a48-9a25-152bd060dae1@gmail.com>
Date: Fri, 4 Dec 2026 20:52:09 -0800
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
From: Florian Fainelli <f.fainelli@gmail.com>
Subject: Re: [PATCH 6.18 000/703] 6.18.67-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261204100627.522266145@linuxfoundation.org>
Content-Language: en-US
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 01:58, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.67 release.
> There are 703 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:59 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.67-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

On ARCH_BRCMSTB using 32-bit and 64-bit ARM kernels, build tested on 
BMIPS_GENERIC:

Tested-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
