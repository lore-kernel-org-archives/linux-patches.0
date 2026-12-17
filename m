Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546894;
	b=1O04nTv9ltDelwOcVWRLzOf6ppSPuTi57TK0wLPqUlbEZ8bZBM9+UpBvH6FtOPlqLvfU
	 i1ZJgSkjuSyhdjunJC0ffU1DH02r+8esTOdP7eiErg7USM3z+hw3DDlvPeKZIJNpFwgVd
	 bjcleStRIcIuLDz541se4nCz6iWqtU50o2i5HvM1voMJgFSLO45uufKMWq+ekEWwc86J9
	 4VXbk5WJoFit1dhlGNxpb1kroGoyg/GVz6xkRcwUiE3apFfOP2HGtc1qZtFiFUqwnjq6+
	 DMHoU6TxxMvhNlq0Zu5otrrAPgfiSHgk7aXxcKoVeiJngY65yx6Ejw4VhGxRZMcvIuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ZkmTAKaQUJ65N7M30B49sooWijhWSOLQJzcgqyIUuuk=;
	b=T115YzZjnsgT5A/RZIqhtVpFE04B7J7stjiEhu8B7QHzsar8+t4Rk8SlGJuqALr8TTud
	 vUxG5OQVTAFVvQIS10dEb7ZVJ8Kvt23Eh5KVQvc+1+i5hdyWY2He2KysDSg/aQIBP4R+V
	 g4SS8Uz7pwMYUeqcmkQKTXbWOPPWQMBjXnzSiP7kVoBdT21KHipGbHsbl9saT6vW2sEtA
	 i8nj5KDs900zT/6qBk07h0FVmaH/icDGGxeG0dJVQxSUBRK5Vq70NnVyge5I1O1GbBkmj
	 3v0z4UIFdvsYS/JNg+WVZRqkRTVwE9/81tJ5CBjeBmP1UDsZgcn0bH5e1aHKZ6ciJ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKrUHrkI;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D7D606A329
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 22:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D7D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mKrUHrkI
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94960131b30so121193985a.0
        for <patches@lists.linux.dev>; Thu, 17 Dec 2026 14:34:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797546893; x=1798151693; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZkmTAKaQUJ65N7M30B49sooWijhWSOLQJzcgqyIUuuk=;
        b=mKrUHrkIiyhxEQqERolK2yGEC9/FsmjQ3CZEpMBWDwbhH5GYjOGDsw4rQziHf/EM54
         Rb4kjm+4v1Z/EELDQO+ZDoNBGk9mSgcXXTS5eaUavF5AYjDZ0KaSmv4eIeBOK9spZZ/h
         hI+QMw+VOlP4hB+YAKEySnwcejUu5aAuodvdtRjFXpy/gKeDGLtfzJBj7y90i/nxWnIh
         SfRIplLcSxt5E5X3dLtqRfp9ng5l/yqER9cZ5kqhZs7Wz0XGgxMCISo2pXMCT+akJojh
         0YSjhjk8FEnGpDRtfoEuyprxjb0eRsIK5++bhF5ePscP/1iMHMtNGRGpSRwueitu3Nvx
         CBUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546893; x=1798151693;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZkmTAKaQUJ65N7M30B49sooWijhWSOLQJzcgqyIUuuk=;
        b=FT4lBon00dADslwCfzmeK9x7F402nW2opP0ub9JOLfcsX++Am+8mox3j7KeM37xdUi
         msilpkDsRe2znsnqfyhZHN6+VwBRKo1wTfNXWBDYxcyZeQLDq5JT9/BFsi7cVCaHOAOs
         idYM7lZzc82a8zy/A7lS2GxHlYl1xodQnugpjAngmc/5nl0IsSL85g/ULN6v9whWf+4U
         YUQ04pjkLLoIOHHTrf9D6PSfHr+MrI3zorcGmGXcMpYWrdld9E+qpPpefyweIBoz3Efw
         /KxsDve0QmBvtVhN3WJlqV+73QEiur2ljVaA388179b4tvppJv+AbW4oPGuk/Q0WaYi5
         ZSkw==
X-Gm-Message-State: AB4q+uGixTJph8dymRwlS1JeheJUPe0D80BxzCDdQyMSJ9x0mutvYpI+
	CFG0JLfAJX6lqSITdfYE1gAsSi2QcM/cxziJzfHT0eC6XkyIjq4yMnP9
X-Gm-Gg: AZFdTZdFDSd5AQD1ibXtHSEvPmH9+mTjX1xxcczjG/yQ0gb9KKkc9kAYROckACpqOnV
	WPyNNjuUz90JfOmFVcn3e3oNkPDtf6Q5TWYF/RXsR/DZSqW03F9L+U0DD10F0Dx/5pUycfcinYK
	HmmdBf0hHgqKX1rNwBTGyGDf+fht5BTyYJP5hm8v86qL1iiFoHp/5gdz2IvWQy7MTH4acZ/H33Z
	pZ3Z/xu0potURhSFXVoI2TCJ8/u9l4rfwc8k+gQRQp1gByMDCY3JK5IGxjJOtaqYoQzX31/Vgwo
	EH+LylevkrtnKfJZ7KI6jQja+tJtuVGq+iAyUIZEqw8FMGBZQolFKUpxVseaP/9tj/jpu5RA28D
	jYOvNz+Qc3U3IqjZaGRoUbdo34zfSc5m7qIODIDJDvJdNPA3GFRbIab7yBtw41/8kqM+z72MBWE
	W7Q1nNPq6hEjUIB1UA2ovKIaHS2QHweRv9u44w73aDxjQU8iyjXIIjbMUNx24Kb+tN8cmlOEMab
	zLdeF7jyW1z6cKZeX94NaFYd+Wb46VxmIQLn7dUbVl7SpiIMPJKPpRWRKMMoz7LzY5W+9P2DKp1
	CEgPqoi5uYbNiFB9DfE6FrkxYdYHbw0Oq7QjcHlv5x23nqEQD5Byc6YCQT1TU/3YFu8OwhOGkTf
	RqA==
X-Received: by 2002:a05:620a:a901:b0:947:1d0a:c8b2 with SMTP id af79cd13be357-94f11c101eemr480700185a.45.1797546893134;
        Thu, 17 Dec 2026 14:34:53 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e650327sm512769685a.24.2026.12.17.14.34.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:34:52 -0800 (PST)
Message-ID: <4411b398-cb7e-4c46-9093-a3e407a8dc18@gmail.com>
Date: Thu, 17 Dec 2026 14:34:49 -0800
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
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261216145342.712504757@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 06:35, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.10 release.
> There are 1124 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:41 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.10-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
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
