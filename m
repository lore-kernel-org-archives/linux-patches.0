Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796081767;
	b=RZpS/WuHLAnmkdVha8jrY899pBOT3Uq6uzTY5pVrHVRZ75zfCqr0SHuRLZdvBTLS2GhK
	 KIqRmUacHuq2araIoAKEcV4D7fYoN1GgKgojwCbgRFIJQab+U0pVzaH5ApNijNlXx6InV
	 rjIpaGVFDi4G7BtrIxMlazAR1HVjWVWas41TsVv12n40xwNMFxS336dSzrSUb3QAN0FW7
	 0XaDSry8G5Q+nBPOMzihlL2Hns3DynJNokWIWosruSYrGefYruzrQ8QBl00yqb665Nhq0
	 myh7X+PqcmFEG8VaZHK+tNr8AfDN+l5GjSGqyy7ZIqk8z+0bBSegAqNzBzdjPH+fg+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796081767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=0jgTPHsBMG80Ot90lisaFeCuXpOIQ09GOkrvE6vGvD0=;
	b=QJk4mSWmU8FjJjhZjF6crRFOA9t5NjosEj5GLNpDc34nvDWawmVlMzJCO/7bEXy/MQDA
	 8m2Q8agmj2ltGx2lPvIWZS9oLIVDQlQ7sd0pyxugh1igWqIYBy8ybThLM3r/K/hg28Vl3
	 OKfyQZSRa+3vsrBoQC12m/tZJM+5iWAX2uEcMSr/wD4iyA9U2QpugipbldYQfpsBE3ZRa
	 9WCdWagONarf+Sp2zYElrPdz2CzAvUhN7lD16VMLQNNbCSAF4ZKg73D/TFFn1GK0A1zRG
	 +FLaRG+lgJMrFrCzcYKsilODfRIxwy2xaS8fJkmMww+RQgDaxY4dIZH2wdmRoYYPjYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SeGtyCx7;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DB2606A31A
	for <patches@lists.linux.dev>; Mon, 30 Nov 2026 23:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80DB2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SeGtyCx7
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-91e8a05ec5aso145042646d6.1
        for <patches@lists.linux.dev>; Mon, 30 Nov 2026 15:36:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796081765; x=1796686565; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0jgTPHsBMG80Ot90lisaFeCuXpOIQ09GOkrvE6vGvD0=;
        b=SeGtyCx7Zld7q7jkUmPCilQzZlmWuMt7oLg9nBUMyvgQ5Yl6PbDAbCpwN+L4++6o8T
         vO2yQJ4nZ9aLez6R+l2DgJM0slPEnXrfT1mxSNfYUoGajUSTtZHsgi6OfYM9tXTSZyFJ
         8RqHeDiU7GgCH2B44Bupeh2m3JLAOoQTNioSlKg/fGmcSIsFjHqSBJTmAggNHPN66Avh
         46yWiRK2pVeK/tiMsJf10GhoKjy06SQh2aSxtYvwplP6Vt4rcifPnH7/+mOc85qbncNI
         IE0QUDbPPqDrl0tctNsO85UVxnQpJA5ePljhAY4Lq4C9BxIqteiXegJ8Gs5dmWlSxq8Y
         0E/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796081765; x=1796686565;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0jgTPHsBMG80Ot90lisaFeCuXpOIQ09GOkrvE6vGvD0=;
        b=2uk2Iv+mkGT9zhqRDztx3hZzqD1i7jzqEM0v9N4ebtGoEiENv/+pZxwusOVQyIi0T5
         t/9P6ViO2Mg66R897k444pJyb8NaMilW1EsqWfeIyuxDsQQIKLBa0ojOrTbKyrmJilGa
         MrnRsWIFHc3O14/T+5uYnFsWETRXDQrOTjsbyjcja21YaFLF2cJnAs0DxjY3jBYMMjel
         jFV2xylXPcrqKGpz5M4tY8V7uyWHqDRsDA6/Scyy5xxb7vAEY2vFMDlF5vTSRGJBpcKq
         Ctr1hFspHwzBajxS4v3FvCPe8/2yxM1Xcrr7m718Az4B09rt2B/G/8AEF0GZiFS9PZVT
         1D0A==
X-Gm-Message-State: APuU4Z8wz66eg4wEcjF0+eAfvJpG9J5eMnH6oKTHh0Q4AaxsQlqMliFT
	CGKD3jsALsMpabbFHl4vl6BZ3XiDO+7DI/b91C5qXCmYoqx1CpHiZuyV
X-Gm-Gg: AZFdTZcfQfR7LOhXx0/GydNc3J2LI7YdmHNMaT+UJ5wpbEazUXjyMR9VRPxaqo5Gj+N
	QDMa9fYJFTemxCrS4XWbUq9WcU/sIHMCKM+fqZvC+EuHsKLake44NJNjuX64UM+dVpCkBHNYk8H
	5vJE25UKDEvkVI04MrFPXs4eikysze6XFCvjdDHtTpBPle9pSvTenXIJgX4kvRoRX2Yqo9k2wzH
	iHYFS9mj0heGNiwqs7eIeS6cMSa6mfQvrME9dZGrwsNAiMzyHu2HdHGnUJu/jKMv7rpgqGlaEDy
	UNE63iyZIbB86CLttxRdEX5yWu+rvfwTyj6krttfQY/hc7qk4PMwYdoa6Idz5qy+7EF0Irlh6+3
	4skUrl5LJFqTbl3H278Ieddyt6jjvx4aQEcFQXhPFA9OfZK/EOyxSSrsb1DXMwPFOBenvFCex6g
	KpKKSLH77TBES0G8rpfwRQ8F/USDq7eBz6GHqk4rRgS5yh7NcbkSBSzzCiY0EUTIMoMOs8Iy29Q
	ET0Thk6MbgLIILvAKv/BBgjay3unQxBaBGNl8Vtx983ySWnyQAgTEI/U+hGqNdy/dukU+AqX1hT
	OKrlm3VBpUfi5yLCnLZB8Atg+ASdGJLBMJbop1FpAmu9kTKGbV1KAbC0
X-Received: by 2002:a05:6214:29c8:b0:91e:a629:ff92 with SMTP id 6a1803df08f44-92134b6cf95mr652309006d6.42.1796081765378;
        Mon, 30 Nov 2026 15:36:05 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349d2322sm312852496d6.19.2026.11.30.15.36.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 15:36:04 -0800 (PST)
Message-ID: <eece20e4-18a2-4baf-8baf-97d63d27f24d@gmail.com>
Date: Mon, 30 Nov 2026 15:36:01 -0800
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
Subject: Re: [PATCH 6.12 000/815] 6.12.120-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261126105709.009001842@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261126105709.009001842@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 02:58, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.120 release.
> There are 815 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 28 Nov 2026 10:55:59 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.120-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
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
