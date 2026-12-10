Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943559;
	b=Xo63zsz7zYGH3nWbqiiBInyUhp0P5oYwbKbwH6mtsYw6WulSErivoqoyGYu4iZqNKbgT
	 9WrBhjYfJsbM5kTyy4noDW3wQAyCuzxQoYPg4TEXGJV+cKGrv7eD0xNiZI8EFwz6JXZ9r
	 3yTpKSQSr/cte33ZwQJ00gpTfIlfhUl1dFmK9aGdANqOB6gAWYPkimy4ZnuBL52xIhSEm
	 p4gEghVwQN2GuSLM22H8+0C2US1uDl9aboSsSzaXSt6A9jZQk5Fqy/Rh/dBo1N/xDQCAz
	 C42RSms55GXtDsRGi5Euri4MWp0h8GL+Nh/Yr/WVYvhoRXwkBwsgWcgj1oxfw7xXo8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xTlAsfqglZS03c3XCI6pasg4F5ZeCCRXc6oXCf+XXzo=;
	b=NI03SFxT0U6r/yEvRFOPpal3yNcPvfjZBUcnixvAxtkuwL/eahJx5veTvxj6mX5P7hqp
	 El5tlhaVH/uUm/pb4BM+onLSUFDXrUyTS1uY69TpIo03eCl2UplidxOhHb4vBV6rVTya+
	 xodLyfoHq6XZ6QAeMk9lrD2tcHDsFqaTS9NLw+zVuqHo838rP/yF/IBtOTtusElUUft90
	 AtXXka94cU5WCsanOz13eOXvdhUKuOqnjOR7cmdJhdRX0NNRfGATaBK8UiQ6HMyXLLax9
	 he3erLFOt6kCVqDB6MHZ6qAd1TxQscq27C2m15y6DGk1q8BwE0qO3p8eloYiXADziAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=f8N4HJaw;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EFD6606A31D
	for <patches@lists.linux.dev>; Thu, 10 Dec 2026 22:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EFD6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=f8N4HJaw
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8629ef8613aso189412a34.3
        for <patches@lists.linux.dev>; Thu, 10 Dec 2026 14:59:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796943557; x=1797548357; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xTlAsfqglZS03c3XCI6pasg4F5ZeCCRXc6oXCf+XXzo=;
        b=f8N4HJawJ9yt8fMdNJMJmMNPgr7rD3+W6PLvryRWAYJfZy8LrZ35ilNndOfL1m6W0L
         cJdnAqT2XvBAEap2wY8IOSCMCAJ/rcRws6n+bMdINvlIYdQatk9EXJSDfIecn6E4JTdi
         HgcCBVCNKhCzH0J4ucbug9okXa9F4IO6h1em4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943557; x=1797548357;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xTlAsfqglZS03c3XCI6pasg4F5ZeCCRXc6oXCf+XXzo=;
        b=ZDvCON9ICYg7ruF6Oy+uL13fU1q9PcoiqXCImynCziR+BqvI4HWmZG4xryrrzpBVdj
         q6qGXR3Lnvaxx2iVxD9Oz/VPRdkaf7uuDExiAMJ4DuEKj2lM6YeY80oO8q8ZSoOVIwxs
         nT0psUn1ferDjKsCWE+nGxr2p4ZrDAfpoFzZ0BL5VCktNcQ7gLDllRnyaExpACAxK0In
         Cw7Fs6s7GN4XSR7YQzQn85HJK9flj/HqgkVIDgqS1MUQKEND/HaNGco2sLBU8C/MXJWY
         bVVVxX1YRpbeFx1ppRIK6AP/oyqITej5l0bOziTdVQKITBvoLSMvTsLMyPazuB6dMf/p
         AmnQ==
X-Gm-Message-State: APuU4Z9Z1bAnUoikDf1wxPrKw0XxN2WpdskFCGi5/nxPQ0bYbFwdbkC+
	eW8cYz8x9rTt19nm194zdfI//LAhMxUt5aaG05Y4V5+vG4VgHc9JGC6Eaiw1qFsDOIs=
X-Gm-Gg: AZFdTZcnAuE/6zmLV9wkNbTlaZkLZZhB6TBhIxCL8FlZOVvuvGLDh0cbCml8jQVzpTl
	FUtqHyxeYMvmEjoSF10aGzTLr/98WvcBFe/TLZrjLN33ZFAwhVjT6QsiXJt/CbQCtiFaZkrHyGd
	qMh9R6PNPCNJHzWIw4vR1TBztPxuXB6Z8Mf9QdGRbPHJmAcSDr0WWR7+cM7B/csPxY13xxxowka
	j/jVHPyeksD88XMc8mmbtlUhT54+eN8ygr5FfE5HicbyJrTrsr781vxYZLelad3eoiPRoW35awW
	rn/PLERysiUZcaOzPQrNntR1TkUTTbCj/SZuiPRSQ/r0Ov82TvgzmLT8KdOkMZ1cZ+A6OQ/cIxy
	nxwKQHzM9P1ZTGPQKhY1uU9olj6nbpTnd04Am/B96owE59tsRBFc3tk0Dl4msgNzq61v8iP50Uh
	jPoZTvOBZFYt57+tBn6AW9bDaypyzxDb93v/sxAYCRzrLcWqzl1uiIPUTJGDv0oJ9jDH/zPmz7V
	YlxRBXsN9q8IT/9RO/FRMM7IiRnUwP5RxHe+OO/nSC6cLxo8R2wS4tyk1bstwBqCSRL3SVfZQ2c
	UiEyvQr/LVmXqLEgcxfadMUmzFEp/mDs45sOL5Xf8CbzuB/8hG6DDFJMgAQN
X-Received: by 2002:a05:6830:2548:b0:864:4d41:1abe with SMTP id 46e09a7af769-8645baba606mr1493495a34.0.1796943557229;
        Thu, 10 Dec 2026 14:59:17 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8645db2932dsm261019a34.12.2026.12.10.14.59.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:59:16 -0800 (PST)
Message-ID: <487fb5a9-533c-42dc-937e-a2c3cf4309a6@linuxfoundation.org>
Date: Thu, 10 Dec 2026 15:59:14 -0700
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
Subject: Re: [PATCH 6.6 000/502] 6.6.165-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 06:32, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.165 release.
> There are 502 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sat, 12 Dec 2026 13:39:27 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.165-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.6.y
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
