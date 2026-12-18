Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565161;
	b=3MlxnyMOQCSqzP3X4pRoE19Gf0rC8Nh1eFB4ZzDex8KmtYa82mdQWa1q4c2UIx7LNWgq
	 FH+qT8V9A8K3U/fjIuP/E+w+kaKaj/SucWyumtbfzXXUqJd8Es+XhhYUKlLxIugjClD7G
	 h+5rcc+iq0VIhvTxNxpSNXuOcYzf7kmOUhLUhYmIDxfjz4RL6QQJJHNrngFmxLDjB3xdA
	 xwkMjio8PSVUMt2bT+/SFKLqnqlZVSOjJi/JK/gMtIsi+BbztavAzstBBW9UZOPKplE4T
	 fzPD49mrEZfDUA8tsmk/8bCHMugoE+5ij1/9cbCtJcSlzENgQZ/pConoMexPyJ60yLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jIT3C1R7MM3NBaTdxTxN7YrpBMXryQBgmzdcbrHOuwI=;
	b=EDumLKCe/H0JEa2QADnBoBa3mGoROlok2uV01xheBGm+L1Iko0nSTn+C9ZhDydjgB0oN
	 f4Hvy275p+yPa/FjtIOq/68iMELHKipn0VvDXMebecqXwQqiBbgmCikYz8vQmfjy7voMz
	 ArodkpwZ12U4ePBbmrMQI5Unu3/sesIgl430HdEWvP+Q+wiEXYIZ9IxfPd40QsUOQTAkm
	 fogMdp0yKjNqGoVitNN4taKdYC4z06B5YBpg2tAZXlDE3k6qMT/aWx8JFKgkaQj0qJlOg
	 Jr9w0ZzSLUQ0pHAyQYoLu7qAgyiZdSWnqGWVXR994IZu7ovxKdxqS7ug1xRztAFTxcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MPdP6NVe;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9012606A32D
	for <patches@lists.linux.dev>; Fri, 18 Dec 2026 03:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9012606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=MPdP6NVe
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso1564205e9.0
        for <patches@lists.linux.dev>; Thu, 17 Dec 2026 19:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797565159; x=1798169959; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jIT3C1R7MM3NBaTdxTxN7YrpBMXryQBgmzdcbrHOuwI=;
        b=MPdP6NVeL9buKOoRl22YTmz8czNnImB69MeznguWuuGLwmVoz7IvxT4SCVsz4Ejimp
         jNIzflVBuhIMkAyyFepVvWnPCEHk6S/JTecWGOtDhVRec1gSKD6IO2nny+V/jb+8Eav+
         rqbV+j2yz060EAE4UXkyWVBJJ66+Mbs4xF4m6x85UKF9YUPqG6HL6ODSaY92h0Stg/LD
         HVqL1mA9IHe7tnCYLN8pT4uP3nyPabRphRu+pthSkV6UWU9webjoNDmACFpFuN6FCKaD
         ntcT3mtNWUal8uwHZOYC+Vy+k1ScqoleYv2GsVDNz7u8OhzALxpTIVYt/Sj2xNFfEu0X
         +elg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565159; x=1798169959;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jIT3C1R7MM3NBaTdxTxN7YrpBMXryQBgmzdcbrHOuwI=;
        b=q1YvF2FKvwFvZ1EEWIvAaUmMaK+vkpYpS6ET/B0QA2/coiXLIYc2j8Ywp0YwdITmK4
         KZ8TJGywVJ/P5yNzsmpy9ulfj2M0JsPF8qXSlOClSpr4dc6xf1xAphwwMaKSVZuKF5Bv
         NmhsYKms/XGAkOUuCZx0c36iRsoKTmrZonOcNEwu9X3klcdvltt5ynO1m9DKnnu8TK/n
         LkYnl2UqVKnyBOYpJV4bjkmzJOoRD3asv2YSarPgvLrJjQ12nlQh5VkYikg90miAjwD9
         fsgxahLL7gR15ezleNXs6tjgiZAKzxPczYYyhUwOaJUT9/iqPZk8HxB6kYV1ktXqJk7x
         +bAA==
X-Forwarded-Encrypted: i=1; AL+hErHZVaFP6O03F/qk58E8uzykpU0A0hoUgkB/xefrRy74upitCI0Kg2xYpuhP8REKEAu8Gka4TEsR@lists.linux.dev
X-Gm-Message-State: AB4q+uEeEzIfImIwofeEJcZbEui9ZFiJQw1GyCNZBk+WTtfd1KpedjUg
	FPyKwZQYOF1s2zbTMShpVW9x2HAkMGYF4H9vHyKDYcBacU+f6KuvucWK6UjeurZn7tc=
X-Gm-Gg: AZFdTZd5vsCuUsoZQ47/jQPQYzsJkYaZbO9RZtfH8mYNDlt43WO+9AvEZJwPYUf9bCe
	fO/88EyJLl+hJ49ucB1bcuneJ5xXerKXQZgXt2Z9+A2xnrkaKSA+03TVbcjvSig1LU3mFhOqxHk
	e66tNpTz+Sg7w9yQqmijcbHgZN5ivj9eT/ACOpCF2eS4YGBP8btxTExgthqP45LHMvnmzmihJYp
	HDXoBZ6QyYaV9bvlMcd/f2P5Hf2Ec50Dy/oNYVy/XCp+lpG9odYVZ7yIQk/GUyAmXyH1BaTmtQJ
	bmNrHD47vrBPfYHLuQ6KEeklDZuED3EZXqeBu3txioNNpp2xSdXU8zsEEOn3dcERinwqVhnTw7a
	vL6OmOWVzywMKHBk7XKgDBRwiLvhLjslFZlFwP1d/R1Mc/EoEBnO2Q6IA7yBrClxQEx9XhGV1TG
	ot5knslcIq8rluUkARxJ29OeYDFBasFEqy/az1sdWNgDpxlids4I3OrUQBjH2q3FTI6BzTqhXNx
	ueBNL1DArjBqwh95+ckMA4wt0Zp1cNJIeF2o/hMWFlRLK2HRmUNzseR/jHPAotsGpf1esiHeoXi
	Spi1yejwbsXpW2Y2wSgEONggQtCNA9teqp4I9hNAHuyIMo3iAvqWM8S+BaCTCvxt+NeY90X8Ujh
	O63MA/ZybpEuk66XGMuNdpHKzzKBy4hjWEF+VrHI1qsluNs3LS8h4fOBfpdGS
X-Received: by 2002:a05:600c:4c17:b0:4bd:8d60:42e0 with SMTP id 5b1f17b1804b1-4bd9900e904mr72252625e9.11.1797565159242;
        Thu, 17 Dec 2026 19:39:19 -0800 (PST)
Received: from u94a (114-140-112-199.adsl.fetnet.net. [114.140.112.199])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e34e1asm19417689a91.2.2026.12.17.19.39.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:39:18 -0800 (PST)
Date: Fri, 18 Dec 2026 11:39:10 +0800
From: Shung-Hsi Yu <shung-hsi.yu@suse.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org, akpm@linux-foundation.org, 
	linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org, 
	lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com, 
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, 
	broonie@kernel.org, achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 6.1 000/540] 6.1.196-rc1 review
Message-ID: <aySqbkxkb_VejTLT@u94a>
References: <20261216145245.998752809@linuxfoundation.org>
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
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>

On Wed, Dec 16, 2026 at 03:44:17PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.196 release.
> There are 540 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Fri, 18 Dec 2026 14:51:49 +0000.
> Anything received after that time might be too late.

test_progs, test_progs-no_alu32, test_progs-cpuv4, test_maps, test_verifier
in BPF selftests all passes[1] on both x86_64 and aarch64.

Tested-by: Shung-Hsi Yu <shung-hsi.yu@suse.com>

1: https://github.com/kernel-patches/linux-stable/actions/runs/49864576032/
