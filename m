Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796438182;
	b=S215oSMGwVFr5A1sqJe5d1f5iLgpYj2Ro7WIdy6g9wRt8L8mt3RG2j1obwfbQtwax6Mo
	 V32DxkQbuGYwKdIqoNLhaDGy++LvnUnZm+AXxrZn/Rd8l30oSH2CBL4KhlVJ5V3wfhZhQ
	 r4KA5wOjDVQmeATyx1hKZDx0bsmMVBcish6MpJVexSush299AnkrwtnbN3NyQe4+q5Yns
	 6pPxvAQe0a076/BKVcR8taUsaMkEkpOLRNcdCbAOI8XBohD4iOE2sLm98q14SqhtgyLB8
	 9iaeP4mlkmuDAJH8t9i0R7vNmsaBs7VafoUUE4a+h4+FUh5lZVsFNP18e2O198tLfWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796438182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=E5Isl5STCEmlAagXGtmeMO4qDy6XDcalm3vr6sZDxeY=;
	b=vnWKyOE4ORvvORVvIPEeMiJRQLmuTYh8WTWK8vaqajaj1xLSiFv86cjObuKTaU2luY6v
	 Tb+U9L7NNrLt5cdqD57ZptZTxw9WuYPoLUbEYcu0SRifAtLfWxeI75LC5zFUJTBgYDphC
	 /mtCgew2fMRxnLF0ZZ0rWxioB3WfjnR5iv3OPvE8W89rH2wrrKik3ZwDvYbh1m9LMhnec
	 a5TcQ6w5urc5cO6yedGxGP9gnKWtSXA0Ci5oxvWvfEI5uDSrAD4cq08WOMDEU/FFmeaQU
	 JPvmn6C1EKNRBQzG7v0MHYiuyGlPYqWW7mFzaJGXjCsLxF85X14ziFibt5PlPQWi5qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cTW556Og;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD449606A322
	for <patches@lists.linux.dev>; Sat,  5 Dec 2026 02:36:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD449606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cTW556Og
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so932874b3a.3
        for <patches@lists.linux.dev>; Fri, 04 Dec 2026 18:36:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796438181; x=1797042981; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E5Isl5STCEmlAagXGtmeMO4qDy6XDcalm3vr6sZDxeY=;
        b=cTW556OguL2sIs4FHjr+FcchTR54uQ5Z1ephzTatmX2/49VRSoKykl4hElvYBjD41Z
         OrzjZNYTS9DbYR8f6lwqV/Jx8gKO7/gislLEV2OdECE61PoJvnihANSXNgYE9f/Gopkq
         VPDuSvl8zktIrcjG8ae6lloIXY6ies0h1DJ+Altvk0racimw8vomYURbVZc+6uWlyYYS
         K7VjU6DJY1/GGGUW5dCT4rpLVWspzdFXC7IhobihCIdCpdjluHU2yludcCXtEdSljjK1
         SLTwZJOjeV3o0pL11gj5bdmpbvIeQ5PvwYDmNXi6TFEQJvyNCIVq9nHasi+4URHiSLaF
         SxXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796438181; x=1797042981;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E5Isl5STCEmlAagXGtmeMO4qDy6XDcalm3vr6sZDxeY=;
        b=iggR6V//ltWcLxPfewnwNVDCEhTQj5D57ahnHm5j56ZbwX1riDwXJeeAUNKVCka/0M
         QK/rGXtXo3L0a1rDYwniqOFB0WsYWMakhuEMmX8gWn/+lFx7QIPW+JXroA+9pv7920wU
         cDG/kvrLdRBwrgJmH4IkCKnDfG+dAQaveABIYfw8yzgMZ9YvDqKBLTXq/gQez4hPzlAm
         EmNzrKKcjio4eKmoeBACGgmyhmLfiO2BFFyjDwtnn7klclZ29Y5VxoxK1jD4dWpX3jGw
         bP/6s+5YvZK0kyFgQDdvY4OiG5D+FJ1yvsfvYBQzT3l5sm6wxLqyrtYZVhF8kazcbQkK
         AhTw==
X-Forwarded-Encrypted: i=1; AL+hErF6J7V9mk41smjvBPv6bYyF+vCelXp0uGWIedyFMO/1iUS5xRl4+MnVVmYSf95omD0fO2IcUiSY@lists.linux.dev
X-Gm-Message-State: APuU4Z9j2Jxbo6A6J1F+8UeHkD414iD2JqtkoAKZAHPwDc7Dviztebnc
	0nffZCxcVvi6cKIHYXDngEkGHoCjc7IRL/PJjLptRgvj6RBp5vwRykGy
X-Gm-Gg: AZFdTZf9Du94kpfCDYsYYz+XPim42ggdPxxyLoHw9jpET2J3lLuXOF3vYo9HfmuftzN
	WMTWNnAHhua/RtpIOwUzEJn8mgNBD1s3IO158njws58pkZVIbKyqIQqu2ClukTT8hisEVN2cyDo
	E2Og6algyvNUqwW/sFt0iWxDCywZTH7tRvLRCgHyJOe0yrAM/HDlEA6cKUvK8wpl3dtm9UFP8Ps
	jbU2TPW0DXrltbERwC5T2IFfleQQlMk6S3ACKGHCsdRFWjjN2PJS1X9H25QhxwlvMRk2l3RlsMu
	nhM1rQYX6dDp1q2Z0wCl20xwXHDW1ffTzqF+BjBeeFXPe9dmPtCdjYGrLA/WBUYXRt03VKPj095
	4SVNfj4zvtmLayCFTIFJyy2g8erzfsDhgy3pXLViWQOevxyYMxu0sGQAZOUwBlvxxV3zG58veF8
	as9mHvBPw2G8oQtbMmDza5SvU3lhu97G8uwbrmvZhg/Uu76ifCKoXDNPRCmXElPqhnfDC2TB0pG
	RX6Gx7lAVeat0KwDGMypBLGtLwNGojL9gXRQZvjoCAlYtbOut5bUo73fUG5y6LQ2/tcDpS6tsHG
	SNMpjGDxdPY7hwxHeqmQXsnbXy6Uo7CXJhj+96kjHxR7GT6c
X-Received: by 2002:a05:6a00:1a8a:b0:8b5:f313:9f40 with SMTP id d2e1a72fcca58-8de2e4d5b36mr3485500b3a.49.1796438180676;
        Fri, 04 Dec 2026 18:36:20 -0800 (PST)
Received: from archie.me ([210.87.74.117])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13788da0sm2661904b3a.51.2026.12.04.18.36.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:36:19 -0800 (PST)
Received: by archie.me (Postfix, from userid 1000)
	id 42113424D93B; Sat, 05 Dec 2026 09:36:16 +0700 (WIB)
Date: Sat, 5 Dec 2026 09:36:15 +0700
From: Bagas Sanjaya <bagasdotme@gmail.com>
To: Randy Dunlap <rdunlap@infradead.org>, patches@lists.linux.dev
Cc: Anshuman Gupta <anshuman.gupta@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Badal Nilawar <badal.nilawar@intel.com>,
	Uma Shankar <uma.shankar@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org
Subject: Re: [PATCH] Docs/ABI: drm/xe/i2c: repair amc_alert_reason list
Message-ID: <axN4moEWIidn_nn9@archie.me>
References: <20261204200709.1834690-1-rdunlap@infradead.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ogXjpBFbPgyn6t9T"
Content-Disposition: inline
In-Reply-To: <20261204200709.1834690-1-rdunlap@infradead.org>

--ogXjpBFbPgyn6t9T
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 04, 2026 at 12:07:08PM -0800, Randy Dunlap wrote:
> Make a proper list of the alert reasons so that they are presented
> correctly instead of being merged into one line (for "Firmware
> Download" thru the end of the list).

Works as intended, thanks!

Tested-by: Bagas Sanjaya <bagasdotme@gmail.com>

--=20
An old man doll... just what I always wanted! - Clara

--ogXjpBFbPgyn6t9T
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSSYQ6Cy7oyFNCHrUH2uYlJVVFOowUCaxN4mgAKCRD2uYlJVVFO
o65TAP9iXWEZO7Q18cuLiDCk4Gin2Q6lfz8dKpVdKHb2mpNOBwD/UzGniEdhasEs
87H9b4hU4Id2YU+lUyDhC+rVps9j1wA=
=MeKW
-----END PGP SIGNATURE-----

--ogXjpBFbPgyn6t9T--
