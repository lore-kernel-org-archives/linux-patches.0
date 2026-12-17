Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489405;
	b=jvDM6N/W8pBbTwUXURKLLYXsuJtZsqD5HVM/AxSiQH7TNwHIVnYmlYyfWS6gi0Uss7Rg
	 8RaxmpsWKZJB+SmbBYoAK6sO2IATnYjw/8jE5NEnZGlCrTHYdYMo5q6i/nz4vIIU130Ar
	 dXCEXc4oWdXWTe33AHKCzrE16s3DanCKGWNGFMAo61qgStIv/ro96LmHYwbpY+Fd6PcoN
	 G0F0UtdBHBVznwWaEKXVlnOpuaxHiZksJcxVXRVKFo23AbMnTgqGbtkKsjGZVr8VMgr6Z
	 6ZpPbAJC5kzS+aVf07J8YejKQ7hmLCCnKC2oqDMrpRs1ZKerXNbvVkAzXK7ZD7JlJBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Yz37wpUGd3SA2JPpccp+5RGOCNjE2Dnul+bSGFWC/60=;
	b=CrzOnRHQaZavHMYdR9/KH7ftBncOrg9QdHXy9693TtHVFysOm35xtFL0kwS7dGftzI7s
	 CHHmmSg3eEOljCvdXtzkMHxNpYkMSvMvKSVMdcnyjTuYCrrfcY1WoELwEihCPh1HNTLOT
	 j3WElWnR6cSg1ieYEYjlCRPHQQ1hEsKgLV2WASz2DtQzVgCRKxlTiDfT82l8FwCXYP0I6
	 3akJpLNX2p+MXTeO1/11+332VbtjeVTeA6LELCShAWYJfsq/DC70J7jv1V3JFvhHdZIgM
	 n9uI+FrH51xwuGVcjlhky5zIAxGqwpvH6x1DNvLPFNJR7omTQxmdHlwcFRjYoPyvvKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=DtUqPv0t;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1775606A32E
	for <patches@lists.linux.dev>; Thu, 17 Dec 2026 06:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1775606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=DtUqPv0t
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so4193135e9.1
        for <patches@lists.linux.dev>; Wed, 16 Dec 2026 22:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797489403; x=1798094203; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yz37wpUGd3SA2JPpccp+5RGOCNjE2Dnul+bSGFWC/60=;
        b=DtUqPv0tZrUfUnsmeYle5U7dPKIJqnosHdDKO2J9e+Gz5FAyprdu/WcMq/hukrQ6hZ
         /n49TVx4PvQRZrZbPUOlsc/zcF9lNlO3AR0C7NhKxpgnr5hxjEAit+9lC+FtrWuGsBOM
         sHz2A96RFaeQajoAlxYMjc5HR+DJPCLJRaAACfD4wCxQKejD8rWa4+f4WJamjXGvZPDy
         TcFuPgGzAgyidToo1TjwU5dwwNS+3KpfhgwqRbdSkdncxQlakYzd1brqcku0vksrzrOr
         CyzXNbbi8EDMtmKZul611tI1SfE50P7UEf2aNzdOXUkFcZ8sSWIyUJFRiqAj8wli1WAP
         jFwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489403; x=1798094203;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yz37wpUGd3SA2JPpccp+5RGOCNjE2Dnul+bSGFWC/60=;
        b=ljUCu3sUg1T4BhwZF2OJIV6PZoBZf0doEd4GMSKvjsJXLRYIjvMyyQtI141C9VpnKQ
         EEonueKIHzc9kQvcPukQUZzgYgMO2UpALkEP9FPqoWra9IxHeNUAZ2LQlNyEfuK0Wk3p
         J7ut2QKQkZUX1zNvf8clX9DG7HhuduwGnmQoMSt1Tyel+MfnUjCJKJBHLduR/xGdukeO
         owQmDZ5a5eQQKenVOiSuixSsTIYgweWMckbLRtGhXaG+Yxa5MXNQd60+BaaB8iP08CfO
         stzY4x6qzplv4IWoPnDVHlz9xm3dFG02xRSQECIVBZ39uAO511dQuvv5beDBLTmWII3l
         v9wQ==
X-Gm-Message-State: AB4q+uEcYVQpbBNnsgvwE8/HYfmfxEUMCzHXC5cVZQsh0BGioSG+Fjeg
	JZ2JXXy6emJ2SHSHfBQRJdxTHZXWTLOflD7bibBjXtD7ub+WB7XFzyk=
X-Gm-Gg: AZFdTZd2QEic1+R4b/n3eqHJe/Untcz2KvcMbiicaRf6+9kjg6Mq04Jj1dy2ypHxiIA
	Dp4Qtw5j/fF/goihoPt1eIyaODtDRlawahBNiCv6Klo5vFE8M5vj3DrbWdeH68yiYmDp/BxvnHO
	sjLLMrrOOYnGw9TAliVUq102lsqfbt5khYmHB4eLWaY3T4HNUHGeDmRrFYeObcKe+CzUweqnpqs
	o2DZV7zoobAnwRF5Qk9gXXMVRRA0CMXkNlpWVCe01Jh3vu7EIYeriY6zxz9iRoe9giaWV8z8CYX
	StKb9sGVyMKaU6MWCGKRD2Q6dgcV2TEJZxKS9YElYx7n17kv5cmjmAc9KtP7MJWSJvJDdPqDVH/
	Lfxc9YOWlY8bsvlo8S3ZKGEGLtp9Hvu+BUy7cEUJ8g7Wfx/K5wTPXLNxS8RplQZCmHHK++ui52Y
	hX+uT8F+JfPWlN7xxOdTpDCwnq4NdM2ogi49eaHs0WUwq0l1t7U7JR3Lay99hSiS4ooj+JdIBvJ
	J4SGYKbZbhecAVLi0shbA30IMGHTvOfH5Reg1BygZPbpBqzXd8/9txzQVCvp6DoGKgssbvu4EFo
	VGZSLyfEDf5ozPX2K13plsJXK1ucZXrD6qxlutMrlanPBJb/cesbYmnMRYVIr66FVwwOpDxHtiv
	/83psSZsnGuTdWI85LnBi0US7
X-Received: by 2002:a05:600c:1d02:b0:4bc:2e89:8cfb with SMTP id 5b1f17b1804b1-4bd9df4516emr13859875e9.2.1797489402723;
        Wed, 16 Dec 2026 22:36:42 -0800 (PST)
Received: from [192.168.1.3] (p5b2b4153.dip0.t-ipconnect.de. [91.43.65.83])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm12585954f8f.44.2026.12.16.22.36.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 22:36:42 -0800 (PST)
Message-ID: <c9a994eb-4858-42b7-b09f-c6604bc76271@googlemail.com>
Date: Thu, 17 Dec 2026 07:36:41 +0100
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
Subject: Re: [PATCH 6.12 000/747] 6.12.123-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145305.510565757@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 16.12.2026 um 15:41 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.12.123 release.
> There are 747 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and works on my 2-socket Ivy Bridge Xeon E5-2697v2 server. No dmesg oddities or regressions found.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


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
