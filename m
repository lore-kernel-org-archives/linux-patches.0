Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564997;
	b=HxX91Y3fgY/y638iC+gllbBPmFqnEdIHQ/1ms/1BleezuVJBTODCbrjzmbsU3nLwgKuK
	 zc42GJaKt+1ppWrZ2lrvBgXF2zSohpc4dN4n8PGZZs8GaJnime8BNCSYD2CRAlEotISIV
	 ZgE/CH4qjcocQ/LP+TDDzG2nwGS5t8+bUYcK4glnC0tHNhqyC9LtQqcn/KOONirhubKMV
	 J2+nKO+pgXPzVV0PCrDgl6lx6n/LbvIepMGh6TVSh3EPshPQ51j6kcIq8jC1xe8VRLoj1
	 SlSY3GtmRFFV4+1PtbemQoTCixghgdnpifNBHYpoS7vx9YSJxeP9D8hKl3UM2OgMKuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=IfgWNVUJUiW2kN628MGhuG6d66TIh6+gGmq5oVBsnrQ=;
	b=ecuABRk/ftnNqwr/bsjCBrQv75syf76ilQBfERqGPhDqVp2j+ipczmiUjaovxOmzwPSz
	 2X6mvw3z4y0j9uqUVzuX03l9H0rKKy+TlLOVDv8EVD6N41f+TlU1J7IWgg9yEfT4gTnpi
	 pZ9Gd7zRH7TXFdr0Y1cKBAyB/8BEg1K6it4NGnsfPu5wGezK7vUeslJH0j0wEMGjwRQDl
	 zTQ+maWTt1d5r4iE+CW+O5pkfOYh8RBMbtLiiJpZJs3FiJ5ZRoM37+5E14mspEeza2z3y
	 IU2uQAzmisYYdKqrhgvysHd1CJ8eJu9KwGQ+YBhlThNpNLA7nT8Va4sNniUyu9J0mfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=TRJGYWgA;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A86606A6A2
	for <patches@lists.linux.dev>; Fri, 18 Dec 2026 03:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A86606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=TRJGYWgA
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so14500845e9.1
        for <patches@lists.linux.dev>; Thu, 17 Dec 2026 19:36:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797564995; x=1798169795; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IfgWNVUJUiW2kN628MGhuG6d66TIh6+gGmq5oVBsnrQ=;
        b=TRJGYWgAJ5SqchJKXwQKxzMV4drCJYmOpedUduwjU7SdhGuuOKJ/EWRPvarErUgkZZ
         tpQyC/drqNNqTl7jNWu+WOLrUPvbbvAGSvmtClrJv9svvXQuA6ftsD0KGRUWd7dcUe1F
         ofPl3Er6nJQO1+/cFTr3GVoG3woe8wMjjDxbuADiZv/zal33Rr2oa0E0YKqHQrbc296g
         RkWzsVY5IP/+Ny0JVdFXzuLxuVtAsUCURJq+C1EPokQ2peeihtg77g5yKljXtpA1tp0r
         NDJc8iQDPXI11yDEgT/NlFnureFPh0yZ+Tvjbfj0aUZjWJpMY8fSTGRAYVnx/TulSBP3
         neNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564995; x=1798169795;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IfgWNVUJUiW2kN628MGhuG6d66TIh6+gGmq5oVBsnrQ=;
        b=apVqOQ0xs1Grqi1S2koxT7wdhUE+ZoLgkfUmqs134rXJ8paUuLatsNPUwQLy7Lhv0w
         28t24L09Pf2mEVUw3H9oHR8KKdrQnVoclyfgPn8ft/CRJrHtustiNPSTyCl/kGbcvWNM
         KwGv5ilKRQcy2wPm+qVdYHhqwcX7y2qoXfkoPGpKmiARD3VZX43zqgPq7zs1gyq+6ymD
         2gCABd3cQk9XVjmUPx14ZBg4IMhaVJ3HxXo8IPztpkfgLBsWeTxGcenmjSuK6i9STSyB
         zLmEefI8+7bUuEvmYXaC+UuZb6zLSWfazdV9dR8gI0A56a3FxcvPAARXxC+kYo7Bqk7Q
         9rUw==
X-Forwarded-Encrypted: i=1; AL+hErG+PVFiIIxFu4fKccQjPFB4qAygRAZ2evdmfevvrEMRIxaI9B/tr7C7QhvKGi0/eVli5GOA0Jbv@lists.linux.dev
X-Gm-Message-State: AB4q+uHJQXEeCTUaBLDurCK9vry/y2zmW4HWDZ4Ouz5SvJUeSZsc/fYG
	tGftV8pRoO2SiltgZ62CiwZlFiJuE/eJ6frGKgeG6y809mZfjpSN9DXa18wsGkQvCk8=
X-Gm-Gg: AZFdTZeoPWsyzCYYCt8Wnvho6Y4qaTrcmwzxZ3ZWjjrk3I7r5zeE53tPMI9nvjVTSiI
	kyAYpDVBqDB0j+ArUmtZ9e/ID1iBSUZjlb+a/UV50oXrjTOIZE+hlb6AshN97jrvQmEEo3CZ4XU
	Avo3Giu4y8zsWWcGBrwigiuHjYD8Q7+tcnztnO3KL7ZHmsYhTvKUR1ioPY6UJ+OCDlqedfPkmRr
	4v1VtMYrmLAcc2fWrI1kVldgabriD4hYokKYpqzG8J5PyTginrd6jYMiTxVJOCye6yF/zNN9EP9
	Qz52UNwUqE3EXa/rFZ3DECUOpAsh+LilBFb6KnYU0X45SIlfLsbmXRu7Ajbjt/RJqbMS2LTdbpT
	+LXodqDsqdCG+S8/odDyR17/YOc+iIFDMl5tRDDEiIzcQGC6arELHBqIyScpPiF/p+PNGHAK50s
	nc4RcwqQN5LhakDABsxJRcciknCEmNOlUl1rzNsWPlMXsRfh2ENlD9QnXPXw50Kygmz3pdyui/p
	8QnPBCbp1jBf8big6hUO006tMbNnhuknydxRY46314IAL5ICsnmHghMWEDi1+IquI2HdjtBFVdJ
	KT1oHhX0J87u+cTv8yYktweiy2NjfOM+jAP2BUpmk6fcA1wAGfCglD2zZ5iYZbmUMt+YT33zyzE
	fvaOaVduqNICSVMbMn1QNFgiik+KMBd/+W32aesAm9uHfpf5Pm3XhxyB2Hk3V
X-Received: by 2002:a05:600d:1c:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bd9e0bf255mr50691365e9.17.1797564995317;
        Thu, 17 Dec 2026 19:36:35 -0800 (PST)
Received: from u94a (114-140-112-199.adsl.fetnet.net. [114.140.112.199])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6ac6sm84652185ad.62.2026.12.17.19.36.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:36:34 -0800 (PST)
Date: Fri, 18 Dec 2026 11:36:26 +0800
From: Shung-Hsi Yu <shung-hsi.yu@suse.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org, akpm@linux-foundation.org, 
	linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org, 
	lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com, 
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, 
	broonie@kernel.org, achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 6.12 000/747] 6.12.123-rc1 review
Message-ID: <aySp-I25FtQi1Izj@u94a>
References: <20261216145305.510565757@linuxfoundation.org>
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
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>

On Wed, Dec 16, 2026 at 03:41:10PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.123 release.
> There are 747 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:45 +0000.
> Anything received after that time might be too late.

test_progs, test_progs-no_alu32, test_progs-cpuv4, test_maps, test_verifier
in BPF selftests all passes[1] on x86_64.

Tested-by: Shung-Hsi Yu <shung-hsi.yu@suse.com>

1: https://github.com/shunghsiyu/libbpf/actions/runs/50166282616/job/154702246510
