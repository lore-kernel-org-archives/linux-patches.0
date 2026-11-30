Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075393;
	b=z5nwCxAbgG2/eZENUkNrmqCzymE4PVtytcXOvZyU757JVufJ5SoKjVn8y7jqNFtfzvoz
	 Kog4AKn7pKKWEQ8A8GAnigE+LPuEat+BnaY2CqzqHAoXi8YjmJFN04OVg9imBf+3Eu8u4
	 BSaKKqK0hA7uBtU3OUnL4Y9kdoQI+GD4w8+SXAdj9vCEUkhKPvw3XmFSTTzJD6ieLl1D/
	 kV/vq6UcEEN3Hv4H+k9seWWJEwaRAimLkQOQl+kng7wFZn/Og+gjZAb5CMqR+UvbuyqrM
	 5GOnsMZ5TJF1nXqty6AVkb6gK2vk0dQ6mHHpq/485+71vo0nsjATN7XWKFgzuxNt/3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=pg1osQ1RPVWXTIYL5ndaDRegII/Qi3uok3GKh2+zXgo=;
	b=qfqgyzKJ3jq6NhJxuShQCv85kYqqIHATvIYAIYxl5ZLHr4lwsmTORwytBsMMt0T6P5Kd
	 oolB1N605NXzwiH+OkTKg/WyVEtrEgkZkYXixFrwUSYX3l2wMqWug/BLuWIYXDZ7lINH3
	 xNMnNlx2faGD9daa+70xNgARSKnIT8j0Vrtlf24uhZlCZvbcDjsE4D81pLGWiIEQmpDQX
	 QhBjqTuw3E+NRZcKTlyLlUVEpiPdx442YE+thlptcXKBf+w6UHWLI3ynhMJ3qxXIidATu
	 bUkD+iL1fItnnVJ9F9fNHm0VzUGolxQdvuVUiCBOFgncyRsm1+v+7Kmifnc4SNFJqrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TB4QdyOF;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860E3606A325
	for <patches@lists.linux.dev>; Mon, 30 Nov 2026 21:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 860E3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TB4QdyOF
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-930c0f9c1b1so1163666285a.1
        for <patches@lists.linux.dev>; Mon, 30 Nov 2026 13:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796075392; x=1796680192; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pg1osQ1RPVWXTIYL5ndaDRegII/Qi3uok3GKh2+zXgo=;
        b=TB4QdyOFT6x3sx54D7dLe4B/9jnhKXaustayMTHvaNGPln6xAOtxVQa8iyVGzHWDqE
         QV5+pWWWcK5hKR+4KQiUkyUW6ne65xm1zhJQMxXDw4l0YkaV/57PFo/xCGbQxZqrOCEW
         KcMphBHPwGclNuDBRDjgzJLND/yaV8K2np2H3asXCaUZYzm1sg0jPnwCsRXhJw7LUQ32
         SdRn8EwnbWeCjT4GJiprJRlty6Qw7EfHVnbfeHN7og6rPhpUNrnLEf32x/5LoD7WG0Tj
         nXwEZ86nHqDWYmPLXLPjqwqC31DLh86W92ZEuW5ZqA82zjvwpyoFnMDBLuvcRZ1qoZXW
         dh8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075392; x=1796680192;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pg1osQ1RPVWXTIYL5ndaDRegII/Qi3uok3GKh2+zXgo=;
        b=lA0B2G3gsTeh6tQFBwINZxcAM7BZFKcUBkRmGt9Q0Y5pEyPeeM5P68fNZR0M+PnP2g
         ntZwy8My9YDqoKoWzjhrzbM99OLLeKGnsCv61pHAb16mAYpe9ADMIi+o92+EOou09s3m
         DsisxmOBdrGJfVmdLfBiVAHLtO6wQWEOgesKbXOgc16WDFPtaAmPVxx4f7CJJUExyDAo
         6D/uX/UcxH3ffR21HhNr+Ih+oEOjANkzFml75JxiHh4OX1yX4YyAAB6NO6jdUUv4X7CI
         REYdeaMV+jYunu3t4nye0goWfhF1BfD6lxXvgLhuVC8/Mk1rAnEUkOzySEd8Cqi/fExK
         ejDw==
X-Gm-Message-State: APuU4Z9+fpR+C7zXtU+L1nTfN0Ojrk8V7WJ4G/DA3H7SX2aXcWhqY52Y
	9b6+Mtfo3Gt5hIIor6TFOWPjRWiv0vYyCNzsMyfS4ICRqBFEwG4MkF8a
X-Gm-Gg: AZFdTZdAqLEy92xrr6eodKYUrcvmkiz7eKE+KeR8jINT9+L8GJS+/NYyc64w5PESj8E
	1nJih0ir7wIG73jqMU933djV1icIDqaQjAfW4wGnXPD0X6VH/eCqyqrZZ6g0XuKZYvFvNPzlHFm
	hr46yCJkwrVhH7oI/AHR2Y8ktj7vUMeXG26A4itVWWQmHh1ybfneOTNrHcmaRZb07g2brQIGm51
	ZwCfuxil9AGBGKO9gB3NEE0lFNd/MiDNCk1cRZwPqE2STvk+t4exTtreX6LEw4OnVL04QtXjnif
	Tl1KFk9u4KwBlcv7PxYtRp+HaeCWcjIBbgRDL5JhvNBk9zcTYKil8/WcGXR3KJQw33v4Jawmkvw
	OgS4zLxb9yV6kIY2H8CqvMUr3YwX4H59alUwkyttSVpAkFJXd+diDS14MT5eYioEefdm6dI/tz+
	FqKBZ1Xy6Cv6lQdERL2mLfh1Gjl1+hYgtKN3k5Ww2ZLttVX4BT+q4Pz927Lkc8DgzqJZkvLyKYS
	fFqm6qPjFy29S8a3WEejs7roMJZTIgyHI8HLtbCqIdTfljXQY7wbnjTbEtbJXsLnVxyTHs03tIk
	HKZtIT5iZkXtPnUyVpNW3WBpQK+tywjqZqqVvlYdfz7JjhwjjNOdzKCC
X-Received: by 2002:a05:620a:4625:b0:93e:c12c:43fa with SMTP id af79cd13be357-949bab78b0bmr6277510085a.71.1796075391168;
        Mon, 30 Nov 2026 13:49:51 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb40efc4sm2650032185a.36.2026.11.30.13.49.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 13:49:50 -0800 (PST)
Message-ID: <cfce362a-174d-4b5f-81e8-2106dd4fa97a@gmail.com>
Date: Mon, 30 Nov 2026 13:49:47 -0800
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
Subject: Re: [PATCH 5.10 000/264] 5.10.276-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261127052100.671985356@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261127052100.671985356@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 21:25, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 5.10.276 release.
> There are 264 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 29 Nov 2026 05:20:35 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v5.x/stable-review/patch-5.10.276-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-5.10.y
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
