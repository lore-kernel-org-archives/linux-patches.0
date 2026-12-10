Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943942;
	b=LLkFnby6GEpWkWYdCZQq5hTLLMglZ4t/ZLA/6a14da03j9ZkxODZq84lNIaFLrTpzKq9
	 ghYteSNT3mEEJTpmcIjfC78rIHJEA5q0WOQf9xuIj57FwpAg0QwOqKIbgEAS6SD28DjSr
	 3pw1GEs7i/uiSecBjnTgxygVmqw3qJ8kALWhCurQ0ykventm+DOf0VsJUqSWDIIyodBCu
	 GcgnHKpf3Gcbc6wZdH+g5CMh4ln+pwhkq9Qdpj8lVgjDEM4V+lpAH0L2KHxeAoFrR4RQL
	 LCJAjys8hr14Uh0khOv0NlrxM6gg/E2s2/mUhn7+lgVAkel8D0Gx57g1b4Gw7ubEMmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=X4HpJBkR8O+OurZaozSso6fd1i3xM7+NBDH/9fQxbNU=;
	b=WPnkwt6LgCaVHIxoiqvGEdVF+ApzWd4NAHEbgdYrA5mNWR392j+iD1TGdKHrsFGy5O1w
	 AfMBejAr9lGuY69StTqArr0bb61eYj0wMtOjAwOI2Lf0rv5+hGx784N43u8NAl+UTcWJA
	 +7Do4WRPLOGFEJlbk2zUJ9flUOJP61Ktrlc9RULG9VydqxDSUX4N3qNiA94FMc+YTWNJk
	 lZiUw55cUd5QQWXO9EHu9byB/c5EVYCNNyxsljtGm2Z6C1sECERB+cQurtPI3hWNg96Db
	 4Yi9i7tXMnx51U4DQkGCs1AW7Ydh92y8JE8yTPRR0Zp3gRqgruLfXnhIUE9bY29VENw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=XbrYTX3r;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F8E606A325
	for <patches@lists.linux.dev>; Thu, 10 Dec 2026 23:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01F8E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=XbrYTX3r
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86443cedf93so50942a34.0
        for <patches@lists.linux.dev>; Thu, 10 Dec 2026 15:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796943940; x=1797548740; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X4HpJBkR8O+OurZaozSso6fd1i3xM7+NBDH/9fQxbNU=;
        b=XbrYTX3r81E6/gtxxWMIUfUfmRHtPSxpszmyPdUBLha0X0yG1X8fN+DCJQqaibXfxR
         npLcPYL/wXiM/Cs3Ru1zyiPZ8PFzreVHU6+yOQUz8Oz33q5Zfk5SEe5q0N2ibfv5sZ7x
         G2ZVG3dpcKzOn3J7Ekr/AiOzJoJb+A0NgM3qc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943940; x=1797548740;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X4HpJBkR8O+OurZaozSso6fd1i3xM7+NBDH/9fQxbNU=;
        b=e+d04WxshmMKJgPbc9BMSke35scQNvLy9SPDj0D2ucdqfYIP39ptM6/+FD8YGW/OBe
         s5Db7AryumlOXnckbf3oTx1TvBPqC3R+PCJe113KZRa0oWSp/BoI9E+t+M0WdjY+3M5s
         hpzNhuep/n1C9OPOLZ79Uxu69W3DU5xdC1LjkqkdaERsaAiPyz64XX0lCACgEecOCbDl
         blp+uKTEthvS9GoeRIaU4xovS0qQgm7EaEPpGSf2tDavvChB3ahps4BPQy9Hww2ySFjc
         k1tsO/lcfZ7jaL6WM9fF32mLJxCqLy51B+EoSwZ8ORCmeHoHMhXKXYgNFn1TVQ0QN2UF
         ChmQ==
X-Gm-Message-State: APuU4Z85ztYvTEe8DZv3/R8iJHZDcPN2MJIR2x+cCR1N6DqvPlcPKoGJ
	3R+K2nLpkCQHImm1LpJIwzxABtPqL/tYeR2a71M6GqLA/IHrHmCDdQ4UOCZmubAYTgU=
X-Gm-Gg: AZFdTZdazPjWGNpY8sCgHciVEhqMeHXsJG3obvIzDEvfMY0P3juUNHQEh1WtbTjejcc
	XXmdeCbeHoPSzMIOLoZw8SWga9ft4nxxCHwi0XwixgqKYWG1j+WhOpGb6UohWQVj9hb46WhD0aX
	AakOVEdmKRRm2Qx5XWOg7iizUMVuyjlsPnTbHZXwRHcgsdsgp05jGGli6AZha+m4YTa5ihazi5l
	ImckS8RZtfpOaI7hhX4WhaxNVld+DWhV6VgPMGEYijgZIdE1SUKYT+mi5gVqKofQIzEN/JzWnXe
	NN5ecVO3rOTyNlUA7RFVk+ND2H/DggKygvobCnraUbNAyamoUCtqCd0glfT+HhdSdYepxksr3pw
	cLJPWhFppj/wxnLHCKX4Hucb1yliMrMSUS0iY4eIQiDdQZk/cD4VTgHXupRCRkiGAqT1UYYxwJ6
	1SfzJHVoux3sySl//wyi2RW5fUwxMS7ESkB7ANoodiW42rju9LzxhOTQw5UEJW6Uumsd/pd+Ssq
	kYa7/gMwSLqChb4inUb5M/J9LD5TTGKFyPAPM3jVau7k/9scSl/AcDG8w0djHhJcgikGPfbCVWk
	7DMJcTW1SQzdyoBNKaA2y8aHfacKYQxCHdzEQCo=
X-Received: by 2002:a05:6830:4488:b0:864:4c2b:1439 with SMTP id 46e09a7af769-8645bf95b07mr1159983a34.27.1796943939872;
        Thu, 10 Dec 2026 15:05:39 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8645db4b1ffsm320656a34.17.2026.12.10.15.05.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:05:39 -0800 (PST)
Message-ID: <5676e5c0-8550-4b80-bdd0-281f2291a813@linuxfoundation.org>
Date: Thu, 10 Dec 2026 16:05:36 -0700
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
Subject: Re: [PATCH 6.1 000/443] 6.1.195-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 06:33, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.195 release.
> There are 443 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:30 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.195-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.1.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h
> 

Compiled and booted on my test system. No dmesg regressions.

Tested-by: Shuah Khan <skhan@linuxfoundation.org>

thanks,
-- Shuah
