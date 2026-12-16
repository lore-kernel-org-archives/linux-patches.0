Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463270;
	b=Bdvf3/vrT2XsxfeEtoTQOMF4B9roLzkdxeL1vBTCe1WFXEhY0pAAgCbojwhmPQ9ob4TA
	 RBH8lXsv9ea0A94SpqXFVugkLyr3oVNF1XIq3sEzuIBNIsvAFqVjOzzz3CMI3QbbmVoix
	 z/exgSQhJWreLCHqulcGQz+Mw5kxsiVMH+mAOK+4K0n5TkjKGJGgOrK47gr2+wOk7l+/Q
	 G8O1cf6BL2bSiCO5hbKsUAPRtSkNGHtPwj3dqXUkLggEZL9JmP1ZkVEU2HsI/2RWnW+tc
	 j8/i75tjUzq55Cbd9rBIJFCsMz4LH/y2caCrSHNEGMu/m1R0NxivpFzwup35AsnP36w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bnCk0FUglfkPKT/H/DSiqHtJFO9OT1AptUITJPAiQpM=;
	b=kRckEIW+gzG6r78Yiqe5CGucw2vmgIGE6HBVD0byIk1FGrbMTshXDNTNp1fFyosQnGjr
	 YYGhUhUkk2RCRqY+jz6IseKN5leoZJXqOHN4oAq7kHBILqYDfWuBrkHof9PoJfmklpTSw
	 58Vpf9lsAF9m0o6GpDoiD0Vha9Eb6qEgl/J4UBL50kUjtRjyHlfCvtl46JbaGm+92kYQl
	 f+NlQbawXESuG5GGJeJyEsAyZlm4Lk6rEKgt1dcr5zqU4FxpwwxtNxPpd6ch8T7/Kdni8
	 EIHJ7278Zgll61S54aXynfbN00rbWPDUS22BL8Va1DCuj6rjxC60gQAazukEmjSjsxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B0Ha5MDU;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626C2606A320
	for <patches@lists.linux.dev>; Wed, 16 Dec 2026 23:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 626C2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B0Ha5MDU
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-15ea896ddc8so142223c88.0
        for <patches@lists.linux.dev>; Wed, 16 Dec 2026 15:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797463269; x=1798068069; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bnCk0FUglfkPKT/H/DSiqHtJFO9OT1AptUITJPAiQpM=;
        b=B0Ha5MDUVkWbDUsnBLU9jnDU7DiBZl83JS8EGt/OlOku8Lq2QdwU/P2TCRrjw9zTkI
         oa7ft/L/ltV9LShLgKM9l1r16X+MHB2g4YvNJmIwOiYrhXDijU8h7xGOQvLa8wtfx5hT
         rItO+UMqnCyNzakGFlAThUzTMqMv8xNASjXZt6XHF498q9Km91vlQqAOFP+B9cjGVW1y
         VUn6vh4pmz47xjsJk+aeIip3gW+n5pCfhyeXH9+35u+MvcrU77U9yudv8WlfroK3JTqr
         2kZNaHA6qgjqn8zpNn8NscY0trGIaL7bTVfSNlEl1JyEs0LFTqz9jSkI+yBHxyYy5CA5
         i6NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463269; x=1798068069;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bnCk0FUglfkPKT/H/DSiqHtJFO9OT1AptUITJPAiQpM=;
        b=b+nDYhQUCsycP3TI9giZEMesCU5Uz5t58/CO762vIAghxC6edTX+mCnv+xElOU7Pk0
         +ZVFnTZjAurlmNTdVwKP3ou+C5Q5BIAwPMLtk2Z0979OWdsQ8dQXDbjUbutXJaePtaGS
         Ab7yTH/C3WXsaVa/cKjAtr8aKmXaqpVvnAc5vmI31Wan70n52p76RXEAH2k2tApmhhuC
         i7WikZaouO9PU9ZysPMf0tbpGq8NOiDzrYZkFesHTZllj4Hq9qOK11Cz8kXN25wvLgPj
         +bcLyx98dw3tQ3OdAPaYWWIFuzzW+/VElLl6Kd9HhUKmEhZgHeyQK7WXzcJdFTOsk1+B
         70cg==
X-Gm-Message-State: AB4q+uH1TaWZqa6TC5yJ4nRoLh0YwN7Qsx3zNF1BRS62I5LY85kUdT22
	Ao0T++Rw1MHaml+33LqirHwrY3WreVgxcruvq1pdDPUHPeY5ssQZTSx/
X-Gm-Gg: AZFdTZf+vROjpR5tGcxU1act7iHtZtXh1Lqn5HPUnMa3AouTPFe1sbpMqHOKjF+W2Q7
	bfk5dn/GsL0gVQfFEO4aYojLkPTkVsN4YejrZ2GfKgcc7Q9P0fjQhN+lbyiebIZMaO14G/rg6d1
	M+ytQCarQusweB+XW1Z6zNcXqXMfHVKRpy5yJn0/kfUujn+s/152p05a8bWHriRCyG9yLfkkB1k
	DjOVhZ3t8s8+JTi+1H8SnMIMJDQUldgBTU1Bcj/FsmnOy1eXuy8ssrQ9S4ntthS4Tw83N8HFvbC
	9tQn80n8pxaMrqCNtPIcC00vkbgEyzVQOKWBRtNPHPNY0hxLDiEwbSNAamAl1//ESdgphr8+8xR
	1cjyy/6fWIeCMHad15+cikWHyV7HHNqjkG2RNVtUMqZPeCi/OcqFG1XAU05NBfmkLdN+V8Qj3pK
	r6rPrcZbRKvdID4fY0I0Ltlkwgl+vX0BDGzB5IUNJ4QvTXMak9+qKKgYqfwUfin/8O6NLLkPIyp
	YvhdE/483lp7fmVcehSb+FEAm6xwrboJS5bsBLWvE4jcf9rKAv9Zsb5sNR6G3EQlm3oX/FyEpYz
	StCAozfcVzCuXTVRv4xYXh7gveO4GBVz0I6gC+3cmFpjHv2eDFfzTBxDBuaCG0jRL1xas13TePA
	V8Q==
X-Received: by 2002:a05:701b:2095:20b0:1b1:251f:d732 with SMTP id a92af1059eb24-1b8ee7aa91bmr3615913c88.31.1797463269081;
        Wed, 16 Dec 2026 15:21:09 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841f8cb3sm13546702c88.15.2026.12.16.15.21.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 15:21:08 -0800 (PST)
Message-ID: <d35ba3cf-2f1d-478a-b367-9af30209f4e3@gmail.com>
Date: Wed, 16 Dec 2026 15:21:07 -0800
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
Subject: Re: [PATCH 6.6 000/631] 6.6.166-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261216145253.832805489@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 06:42, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.166 release.
> There are 631 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:47 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.166-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.6.y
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
