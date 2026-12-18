Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564919;
	b=fCAEHrKzN+yzGcT2m5597DxEdoI6rAATZ3UKNIVdb8OTFQOj4lhk2oW9pFI8/rGf/mRg
	 u3+cCELIY8RBX59+sS3A1vLz31gkuxzDLm/2vZXDbyUF9c1OrrRzay9wueVh/r7Rxm645
	 rVTDBxUAsEGbCd94nJ9ZwU9cV2FlEQyUZH+fpM2MdCBHCeTywq/4JmK9cw4mbbSta17/z
	 ZesLX57npcodg58IqTjkmubXVvEip3C/Fl8Au/OiY8DR0JkrY12FY/s0zO17k0YcJm3Pn
	 Rct27AjxTBn/9f3c+ZNGQ2dqH3p8UVREydQS9hXbEd5X2DH3VseRHtjz8F1NmWkN/kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=f4vBkeyqmxXWqzaBwi0Pq2x0zfaAXY3cPb4mL/PuQG8=;
	b=DlgMtdpoYtddNCYSVxurUQStteVvQiYhT7IuBmoYzrKZn4VrAMyp8yYHx3fwCMEYHbPX
	 LSa43SsLyt0XXFKMIph0w8rnSKaaimRDUpxaRHDyCz5z/cp6ri2PFYDE7HRuP6doP5hho
	 gQ33TtGfo7cZ3CdAc7fXnwi0zNL3DfWfPNF33fuZMwi0cwtPiAfLdjhb9MusQ827VI/RA
	 qaANkdw02Y7KZaGH/5VjzjHKyqevXbiSctzP0tXTKL9ZdrSiIQ+Q1Qhq7SiH/gUmdlkrv
	 2n1cOLxYjqOUyQzy1NVTdjDa09BF7AJsgLH0gPff2+sJvDe+sZnVt/+s3spP9IHUy6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=N8Mm8aKM;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 262D5606A32D
	for <patches@lists.linux.dev>; Fri, 18 Dec 2026 03:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 262D5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=N8Mm8aKM
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc36889656so9573645e9.0
        for <patches@lists.linux.dev>; Thu, 17 Dec 2026 19:35:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797564917; x=1798169717; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f4vBkeyqmxXWqzaBwi0Pq2x0zfaAXY3cPb4mL/PuQG8=;
        b=N8Mm8aKML1wWTEzMQsWbWPWDsWGfM8j3tp6MlPUJ8qogaSf4MkQWOYu7KYonEPEBx0
         6y3BFRcqm3XtJkMO4tAnIIgt6WrJVFLX+ZtNEpspm7VYUWAmaLAuxD8L6EOoSHIYUu7O
         12zZQL64Ee5IUiTvuxVbAUr3izp53+bIYnyrArNcgvmsfalOyHZil39gSU/TE8tEjmq5
         1Q+gkwcuUBRNrr9NXxfUr8C289aoqlvwsvpaLFIi59qcldSwjWuPMzuQud9b02EFgpIZ
         GZpqCQUEe5x6rE6KGW6DLsByWoP+92PxWW4DKNvgR2DF4fYVno2EMRS+4xHLsKp1ASxY
         E3dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564917; x=1798169717;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f4vBkeyqmxXWqzaBwi0Pq2x0zfaAXY3cPb4mL/PuQG8=;
        b=KiZ1Fr3K+mViWbSCzHqyANZHRAcjYTLn4o6UD/CHixSqaA4EafXe4KUPW8qL+Nm9Uo
         8AjCRLDKeQEhdKyEBrUxkhgWw8S9W1XjTPqsV3Ao8NxWqXq6LNGm7MK7KJ/quIQp2pzG
         5VrPj3g5/0BTNvKl7EwKrjNbqWaavZs/QaM+cTNDvQjPCTbg1WJ0qARIDTJkmklB9XI4
         LqJG7ZA3Z2Z3FAI6t66CuMnhSdQZmgjfV6NNBzAs4B/VwRNG+oKeM1yU88jaPijCitO8
         5COD1vUHvxCqjpVzY2zw8zBwNjqU8p4u0QS+1TJMOkldmZpPRertQXW3CS/3uxLUyPEo
         Bmsg==
X-Forwarded-Encrypted: i=1; AL+hErHiEQfpF1TXP6iJSET2nT5Eqc/Xz0nc4vD3b+52HMhojH7tyzl1Auq5DQ3fTERkUuTQBhz1GzWn@lists.linux.dev
X-Gm-Message-State: AB4q+uEZO72vBLAZuJbG0UJTT1fH9GdAAVRhtw70SYcd4hsLOOeWolti
	7SI572mkMek8QAbCk5EOPUc2cUUHWz8QdKGO1n1i/1eO2j4HWu6c0LYO2RXxM6cMamQ=
X-Gm-Gg: AZFdTZe6hf4IAHobw0nPcj/tjnkuYFiBek8FNhcB3oNgNAeAeSg/VC3/CY65u0bSEG3
	iAdbcsoekFp+PaPyaw9V5t94+6kzc+wwgrW/xK25Y0TZunNUPLKSrm2Eb3YSAJfeEllk+IeXkqb
	lui4n4aOjrBCqD1aUjaCtxEtxpJzJ4VAH8/KXpXb1SPJgSu13x+e4Rijuy0zqStYslPHyd5ixlo
	/5GeNkXtPDU62RbxnzXb6JsIo5nmvVCnFDj2itwOtqgOdRlYGebCxAdOd9J1m7zAJlTrd/sRzUZ
	iGiTpl8gLC5+cP/GZaFGa1SNjX1OoklcY4wjgMGmuxl+9xushPciTuXRnmRa5Pqpqm1SwdWBTB5
	h0Lr6eOClTXGIH0to+uVUcqOvaeDYB6kAsjuyyHHKByszdBFpcdSHvF0xaMrUVXgVVNFuWcoW/3
	56zMWnIceHIpvSB6NGjlDVILmc5PxHszWzGQeW5ixixGGzIj6sTgO1ZONrCMda+sktEwCUODY3I
	7sM4n+WmLfsH54QIbk+skks+brsPa+kt7MMNEH0CPyVxkfdkuKJy3nYajJyRlE0UdymMige8foe
	bso+TKNP2n31ND3cdVknod2TQOBGRADP8OJ3Q9aS3TujulZIOpudA3fE1vJWAtsYWCVb8RMkvGo
	4VxAqm9IKVugDqwMz/yCHlZSPoUPLPZlSdQaSfTQ=
X-Received: by 2002:a05:600c:5395:b0:4bd:848b:553c with SMTP id 5b1f17b1804b1-4bd9e0b42c7mr68592885e9.8.1797564917509;
        Thu, 17 Dec 2026 19:35:17 -0800 (PST)
Received: from u94a (114-140-112-199.adsl.fetnet.net. [114.140.112.199])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db5590bsm764155a91.4.2026.12.17.19.35.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:35:16 -0800 (PST)
Date: Fri, 18 Dec 2026 11:35:08 +0800
From: Shung-Hsi Yu <shung-hsi.yu@suse.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org, akpm@linux-foundation.org, 
	linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org, 
	lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com, 
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, 
	broonie@kernel.org, achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
Message-ID: <aySpeKMo-nG5EtVA@u94a>
References: <20261216145342.712504757@linuxfoundation.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>

On Wed, Dec 16, 2026 at 03:35:41PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.10 release.
> There are 1124 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:41 +0000.
> Anything received after that time might be too late.

test_progs, test_progs-no_alu32, test_progs-cpuv4, test_maps, test_verifier
in BPF selftests all passes[1] on x86_64.

Tested-by: Shung-Hsi Yu <shung-hsi.yu@suse.com>

1: https://github.com/shunghsiyu/libbpf/actions/runs/50166282616/job/154702246543
