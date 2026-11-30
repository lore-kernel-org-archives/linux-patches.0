Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077129;
	b=ea46eEzLbuR1PJs9PU5eegVry1I/ZJbCdB25XbmOYgvKXlhrEEnr7bM3s7TiOwlXNcz6
	 KYhGc0Fp6V8Y3g6BRNiY0L6wL6iMIGIjWUDBpnqAtSm+d51nxtdPPix2HPfQMplfVe8th
	 pl3TjvrbHRQEtapsLwO+Ku5hOpJ70f0Tz6Myqj397hH3VM+IPBVTSvfBmuc7+Bicw0Esr
	 IdDBLWXYXDBFceuXnXt9FLmPv0g/6XKRvago9I5akBQDq72KELJNuHj1DkRCe2SpHufSO
	 2vfaeKh89sqSPyNLn3b9XjPbi69Znih61T8bWpqPGbkNR7pJymRFYxNH7Fks5z3Mauw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ow4k6sa5D9RT1E6s9H/0NrHc6JRvdIYdYbrr11CsiZs=;
	b=Dx850HczD1s/fP11kCDshSPh5v5bnChdFUHRRvhhgwH8GB/XhxYzDKaFFjtq+y7ymDAK
	 9DYHqWu/CDw/CeJyaI3L9DE4SVacVnQYTqIMqhNbsn3Fixb6fkEtizYUPsp2G0bfZVobL
	 0eOi4xpg4Q5UNNN6M7Qs/yZ5WZxbX81ULrt3BHc+ECv15oNC/Gg9nKHzo98N50b92J6ei
	 OekmSc+WlLn9FdkXcu3HvF0va+wkelFrq91WuoHHk0UyQ+7XKRBCLvsqpJZkp9zNJQ4PN
	 19fat3KeY1yvoYqKkQ/XtGU4kuFOyv35/coN5lQIY9b8lfuDnddXwQu4i7WgNDo5ABQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RrsLoYVC;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF64606A325
	for <patches@lists.linux.dev>; Mon, 30 Nov 2026 22:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF64606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RrsLoYVC
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5adf7eacdso2948060c88.1
        for <patches@lists.linux.dev>; Mon, 30 Nov 2026 14:18:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796077128; x=1796681928; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ow4k6sa5D9RT1E6s9H/0NrHc6JRvdIYdYbrr11CsiZs=;
        b=RrsLoYVCbkm1rH0I7mGVnyPsD3FNAt29pG+gtb115Ldfr8riE5YLvJ5cRuMPBJA9De
         wmTd0cCWH8CDrrQaP310lKjTxpAOxf+yHdydYHHZDL74GjqvxRa4svlWXc63Lis3yUki
         wGePn8dfNba8/UCBaSYZty2id5wqekfpdNaTyo7b7ido5exw47iB93Zb6zyiFke9m8Pm
         Qnd5Go6sH8EN9TMz0J6mrw02yshDE9G50vo9NnYdjIEF2Hjl7YyFwKt4hl/ES56vo4Pq
         rTjHeR0qOnrTGkFn4cjX3qucv85PGbTP+Z07S2LkYPDqnQEX3tQieB+5HktwrRjC7zfV
         0+5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077128; x=1796681928;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ow4k6sa5D9RT1E6s9H/0NrHc6JRvdIYdYbrr11CsiZs=;
        b=t20VS+06yljyheQ8guKgKDcifZBJjsvVMM/ven3kQSbpU2KISx9GTFrsZYUx6mH1l3
         xXQmfsK8KWLrsL5IH64inLO18s/aGGPmYXL8hB+j9mcSRwkpjOqyS53am+xrFXbiycGU
         VCeATg/q3Wg/WzDRI62L7UZyNeRFqJsSjabes/h98xOWAVqKJ53vkTfu2MRsGIxZnnOV
         IT0+WiJSKQy9gWVmgI8ledJEK+wK7y1GF671EFZtXqdvJ3IDqMAy/XVbNfnAaKaI4wR4
         URU9TCiG+WovQsG1EdBxJeZaZsXzTDvRx66ZW0bnjJ4PL3ClMBhrUhZTyrpEXHefUpR3
         b6tw==
X-Gm-Message-State: APuU4Z9LZDNcFZkEQnq2ODDfWRg9VwiG4s6tl4T/4Fd91r6vtcIXh8gA
	AlZUXYLXSiJquanfs3YtnFPUXIX+cRO4ZZAE2rfxKB35QQF1dMl6hU/N
X-Gm-Gg: AZFdTZfl/E2W45A70KUGSpYKsFW8GXKelh3cbz53Ff0Buy6/1d0+KYCewqFlyHxMWCE
	w50QNwKJ96VNHis6O6/drWu4ov9WGT1KAoKz1lIBzEsBZ28+rizUrZETu9YJctIogIhtzhhg0Uf
	b2fBbR3kAEVpFiCB1f+qYu92h2za0SVnFMtGSfJ1YhSWiTyRQMtYe+WpJ0c4ynFUFdEMVDKrLG0
	dRYUD4o0RLjYyqVfelhmT7EV+fidhgVliyLDdhsOKLwzji5IyawyrCq8d2F9LQImmCVhNZq+1/7
	msgBKqq48QtF4y1cJ1gg4zc0fFWa2d5ZKzU93tdslZ2alBc9gESPaM11yd9DG3FOB/wP6YgMWsF
	cFI1rjLiScRjiSDAqtsSGjxL4f2s2MQQqcwEfwlhMP6aLyjdHOKUKAUtd5DdRX0JD/uT9bemL0f
	ndjNIW937tdpHLJGKYjfgOBMrDJLiyNWoN0TqV1UxglmpBSSwNfafqjboWnQ/hIZqRumrNIsQnd
	unJPjVMrlATsLVhB/AdQvCjMd7Bi9nxpzC5lLrve0eHCN2gNRZO2AnLvzQ3V7/C243IIz4YoNm+
	6eZujkqMWhxe9DpQdTwwju9WLxjsiXm/SVlHECYDzpfodTsfukDixP68
X-Received: by 2002:a05:701b:260e:b0:1a9:c52f:655c with SMTP id a92af1059eb24-1b556900476mr38828233c88.36.1796077127132;
        Mon, 30 Nov 2026 14:18:47 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5568592adsm77948737c88.15.2026.11.30.14.18.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:18:46 -0800 (PST)
Message-ID: <c3054aad-7410-4439-8475-a5280a23a693@gmail.com>
Date: Mon, 30 Nov 2026 14:18:45 -0800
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
Subject: Re: [PATCH 5.15 000/318] 5.15.227-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261127052515.841545444@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261127052515.841545444@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 21:25, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 5.15.227 release.
> There are 318 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 29 Nov 2026 05:24:50 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v5.x/stable-review/patch-5.15.227-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-5.15.y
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
