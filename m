Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962779;
	b=FMwbDFML/jFndb591osrKc1ekqiUWtWlriowaULRou93IJhiNZiCnRZHox4ixeDCyEFi
	 fVp3OOGyOv22ZCcSdKnfyQ3cHdtX/7q1LU0TKdVWrMN+Sk6SqGMpYT/vtFIpf8Sht++SB
	 yAyH3JGFbS/xnmCe8b3axQjClyxJajc+klwj7jPq8EsG4SA+v2sZEKxj8R4b3BkPlrOrf
	 /RTTUS16DJGABcrI/12Un3IJqc+XbPANA0QlZA9fFZBWxR8mj5Qvg3N3vDtIwazSF6I46
	 zpR+1NVQBmwg+TFtrWipLeduB5v70OdzAUEVmQeLXeEauqwCcQYBnBgMFLzGdKUvg5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=jxtd5hykVYrl0m3umCD24NaOe3uaYP6np66QnNkNHdE=;
	b=MeW2yW18btbyFt3S2Hs8xOz4Y1OVMMghAl5glWGHXVVwcDM1QQdJQ7WB/4R0EA2gHoyC
	 138E63D6Dgb1aWxu1U99Hf4jIbr4y5z2pSDCZxUNBjkCcs0HK+f5ZCTDAA0hwRL6oB02K
	 dN1dP+ZL5DysYK/SRMRmN92/NYWwnl57fDfomSZGKAV/6nH/43jAqO9/BVQy4v3rhOXaR
	 t91NQZBcBcmeSC4eGghvwaQHhXa0ZErkRo2kaWKy1od/L/LLTj5Dg5jcPBbP7Wcv98lWL
	 yJiEWzgB0Rvh8Xtx1MSsmjqT8i5QiZuYHJByq0Gt3NHuHLJTV6ZXAF8Dc0mkbQ6Zc4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=YyhL1TWR;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2AD3606A31D
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 04:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2AD3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=YyhL1TWR
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso241878f8f.1
        for <patches@lists.linux.dev>; Thu, 10 Dec 2026 20:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796962777; x=1797567577; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jxtd5hykVYrl0m3umCD24NaOe3uaYP6np66QnNkNHdE=;
        b=YyhL1TWRgY/bK8rdPCwfZm46FaNQh4Ist0rHLw87/sXs9DgWEotQfO1MFu3PNyeORx
         /isI+qb/sykcuZsEiI3mtt8bWuZYsm+IIeEms+75j3YCbDMxSyyoHt964gTLEebNNW0m
         3K9qGOacVj8qcf5p4dUQZCwN+AYCgM04Mn5LQupKV+ZdpetSe9O4K5a9H8CLsbljjjfA
         WBBXBBqEaNNHkzoCYzcgsP9Vh/HiFpWyWg24T0uzvCXciKkItA+e6m0ffI0Y9zIylaZ4
         mqSDVybEHkdIJ86J3CaSxrjrgYHKZImXBLdL0A4uDwydroNvIpHap5A3RsgekqSNPGUp
         jEVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796962777; x=1797567577;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jxtd5hykVYrl0m3umCD24NaOe3uaYP6np66QnNkNHdE=;
        b=rlmu2aG7BASZRAZFaAguG2RqkpzXQjc8t0Ow8MGiSVxspqlLbEwXwy9lFgzeErtTO2
         f7e2/M+LXIU60JPQnE3YdwODPhtDJbRcNiF9ZtW7Yn+dgGJZn8qZn4vqImDYnsY//bV1
         sjFks0AsOgms9BVoryznLskdGt08egZo8zbkJC4oLf0HiW5Q/TjbGJqnIMMgJyV6ksge
         5eGO9nRcVXSP/4zY3m94lSOvcoIMGwHTCzk28cZQvtRIY6wK6LCd+H/sT09HCTyRZaRz
         YOVpFiCsRGSgvvodH3Ar7w7NWGx9IEIg2D3qZ81R2RWMNtyNZJNvd7gVNEMFs+VSnYYp
         jDtg==
X-Gm-Message-State: AB4q+uHCWdIKrxzUugV925TdjWrsj5/AVHJzrKHdUlRsAbXcjwsInWnj
	uUfkJXKaMFye/4V7QQcP8LAAhBCJezapJCuP1OKtyy3TK+AEmrq9lsw=
X-Gm-Gg: AZFdTZe9B2W1Ipx3x+vqu1mo1TEnfJK+D/rMRTLYOmf2qYrRXjX+kwc4fiJVo7H0eTA
	AU7Nj5iy7eIcLcDGhe07xvTYOH52WmtsURh3fJO3Y+R2JjC4DpwDEtR41+lXDfeBsmdz45iWEXz
	GdG2yW3YpUgqVJ0na4XDNNn4EjRgqIyvDfvN2g7oY/nlZ2kaKFqVmcDibnme742OEdn1RkZY4FO
	tkA3UawPnzHe3lCQAIpZTAUaexYITpCX9GTLgUCbDppz6YrSYNkJFHDaNVm/YCr/WLXb+g+MxpD
	LsE1sh3yTxJPRxFi+Wk9Cvz9yifQVHZ63oP/A0DcbH6WnPQOcf5Df1ixkLZg21Lz++pjhtPYEf/
	YYSx3Oq5OmFdCh4mwhsXzs+NO4sFV1dvfmC1xCck/o+mBoVpfCNUQnKSQApA2cMcvxu858pdsZm
	jzfcreGarhF6lMMMG06zsWVCVmHDtTUdFACbcuq7P6jxa/ESC/xxO45wkJBrFAYz4+xai1tft8H
	3RBGeWiUV29pBvuzM+4PFV6rt+K14RsqlHu2IQqymWIBE56pvdcCx1PJXLrSDrEz6dutCdmPAWi
	nCB4XMNERD3CtdpFOlzbvuFEMB3i8V6eTTZFou42YAce8RwVrVq25f8aEY9tQN2IkyHMbJthwsN
	pQpZF1wa3jKvrFTql697XaaUhMQ==
X-Received: by 2002:a05:6000:4810:b0:48e:d36:77 with SMTP id ffacd0b85a97d-4e33a13d47emr2001968f8f.4.1796962776967;
        Thu, 10 Dec 2026 20:19:36 -0800 (PST)
Received: from [192.168.1.3] (p5b2b42d7.dip0.t-ipconnect.de. [91.43.66.215])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b8aa4sm2813512f8f.55.2026.12.10.20.19.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 20:19:36 -0800 (PST)
Message-ID: <3303abaa-34f0-4045-a835-1f5cb99e7c2d@googlemail.com>
Date: Fri, 11 Dec 2026 05:19:36 +0100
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
Subject: Re: [PATCH 6.12 000/592] 6.12.122-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261210134032.263532301@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 10.12.2026 um 14:31 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.12.122 release.
> There are 592 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and works on my 2-socket Ivy Bridge Xeon E5-2697v2 server. No dmesg oddities or regressions found.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


The same as in 6.6.165-rc1 applies for 6.12.122-rc1, too: 
I don't see the build error in `fs/nfs/nfs4proc.c` that Brett and Miguel reported, but in my .config I have:

CONFIG_NFS_FS=m
CONFIG_NFS_V2=m
CONFIG_NFS_V3=m
CONFIG_NFS_V3_ACL=y
CONFIG_NFS_V4=m
CONFIG_NFS_SWAP=y
CONFIG_NFS_V4_1=y
CONFIG_NFS_V4_2=y

which might explain why I'm not seeing this.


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
