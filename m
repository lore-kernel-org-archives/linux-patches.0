Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658561;
	b=XDQvaXI+1qy33da87t2cGrxjCWPdYrmAOMvUknrpZYRxKLJsjWHBhR+XVc6pK9S8w1lc
	 UzYeeZaxl0I3Cbwss44Ym/b9TLmOgSP47GyuoFrErHC1QAecDXHN+YvCvQMDraEaLQHg0
	 RwAnA+cP3AgiUwss6q52UhIGrsBE/GA5HNIcmU08yKvXymAilJqRRx054ovwcj8BmhyH5
	 XnPmDMthWOGWzJS/7gCJIPqgWVHp/ivcJ+lieMyFBHZ/bquwR14rqaXDIj57eYRdd6CuK
	 Fc4IpwDrWpCqG6w/y36p6EwWZJUlz7g1a6uh5pghwX+KnmbLzW2tJrjOUbmMkQdabBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658561;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=ugmTL/XJrOj3w7m+RI3UdGBqw23sjQuiPUYGPX1yX8c=;
	b=vNubOu+tQxhh6fwD1TXe6vyqqGIw4D19ihzoyCr6SXjN79Jx9l3852VKSiduZytI4Nf1
	 Vf67OdNocNrM4JeJ/ppKjoERgeLVe+XrYbdl6lzj71QGw+8Yp4TCNdyiVX0+CkCBX2zbn
	 890UlArhtyEsXIIPbz9RXOf4fVqaqXDbFdZ2Gm8YuAQqvxPjg+fIJv+uVsZAyQcsKzXXc
	 HXkP6MNSrQnEnVFDLKyzIzrWEQyuOAvcZTkEl35pHlby2ynnNWUHwbvi+VfCVp5xMWZuW
	 v5UK2I4ZaJFEPtUp6LMERetLkwLacNasj+rvGVHBc9nc5gMPbMYoydzRc339KSwuazg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0wFwKXS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 443F7606A324;
	Mon,  7 Dec 2026 15:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0wFwKXS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAC201F00A13;
	Mon,  7 Dec 2026 15:49:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658560;
	bh=ugmTL/XJrOj3w7m+RI3UdGBqw23sjQuiPUYGPX1yX8c=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=j0wFwKXSlBSA9aqmW6789X6bOOeoSXJWOAWXHSR5NXM2alKND6ukVWK5BNxafVZ1K
	 6vpbZgHOtk/uZKlxrsBxgOMYV2qTY9QeZEQ5T/o7ofhCAKisDHu0nhnC+zOZrW8RjU
	 sm0Phl1e6eByc3/LLH+UEaAEz+CANJtF3VGbpzTPVkZI6UXGuRZ8lsTO4dbESzX70I
	 qQBFDW9i0o+YWIbm0StYmIIjhkc2oDlhNL7e/IvcNW4jffPBEWEKGlXFlWnLJ0SXqp
	 kLCFuetwL+Ow/fkd25/lj6aB9oCBeQxyU1tn9X7Ey9MsizMK4cY3SGIWQKeTfPl8pz
	 vGFG52+yzWXSg==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 38324198003A;
	Mon,  7 Dec 2026 10:49:17 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 10:49:17 -0500
X-ME-Sender: <xms:eNUWayN5vikp4PugrdYy6IrSHhf1t9WUfXVXupdHi_PvMcnI2NVi_g>
    <xme:eNUWa6Y7dJpk1wlGf6Ic4iQyLJUI3rvxtWbkiD2zu_h8aMPE4NFVXvpvPumgOWvH3
    _RZcdjNrJ-vX11M2X5skJ6EJheo6gxBehns4X5bG8b_QLWiyOQ6VvTg>
X-ME-Proxy-Cause: dmFkZTE2a6DqUWkz6+OA/JI10iMeSMO+NgwmbEHxz2Qjp0RnV6pCMZFmF3dHCf43KZbS3T
    SKjswWa0qmNtEIfcy1icDphMFoTxXM7LIxTY4jibAKUym2dSuRaxJE33NeRJYQIJj/XaZd
    BurbvTd7V3JbGIkSUslvhyp6wb2Ev9r/Djv80c8ctQooL+lWQO7BaAEBrShEGDNtUtM9LZ
    GzTEBUUa+lmGzb102DZZS0fPw2UQF6XgwBWvjQk6gAgWwoUrBICN5Ni9Ku1XOUYIEfvfNq
    l4huhryNZjbpnxLA7OVJ90h4xsPu0RLqn5j8Wg/2+Mq4TSjmSqQHQzjpG71ZZJA6apq8ny
    yYRGeegGoQZHI4CgFnKjmiqaqbGpTqPfLU1gGwg3GNI3+DIeWWPypAfO0gD7XpZTbEVxo7
    rUK+7HCbEAAdUL8GB9d3XR1ALdTSc4NqPQfpiHMYhh+Ls/uvyAbag7WOiMST6ralGrCLc5
    P/LCAsDoa5LwiVqPWeTG9Nf9J1zM19oOANoSZQimspWASKJ1SQ8wULtUHph3iKQdFBILAP
    bQOHuZU6q4U515FHbaFoCc7xq0hYTzLqckUK/VJgEDzYLWTQFqkHG/TN8IKKGbc/CpqY4M
    Mxvl6l1WO1ZDx0nLbldo6PK+F5EiRSE9jTsS35hcT//u6yLWShnJ4oCUSpHQ
X-ME-Proxy: <xmx:fdUWa5Ffalj59k0MNL6hiyd7yIhCGMLLSownUZ9gVVoMRnbbaraDJg>
    <xmx:fdUWa5KIC97MsfZMKvqB_DnTol34E1oK20gcH0TprAaUzgn5SJEWjg>
    <xmx:fdUWa5YeXDzdX2U__EW8Be1uIjnco5B2wfgsHzRmcdxHIcKN2qC5ag>
    <xmx:fdUWa-qB48a2lVINhb6mhPxu6-uCnL6pZY95XxJtaOiJdRRIdRTiGA>
    <xmx:fdUWa5EN3qi0zniclRwIqMuEmoUX8JYQ6r7M15wIkbJo6YOTYqPa-Q6D>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id E1EAAF80093; Mon,  7 Dec 2026 10:49:12 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 16:48:52 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Jason Gunthorpe" <jgg@nvidia.com>, "Alexandre Ghiti" <alex@ghiti.fr>,
 "Albert Ou" <aou@eecs.berkeley.edu>,
 "Catalin Marinas" <catalin.marinas@arm.com>,
 "Jonathan Corbet" <corbet@lwn.net>,
 "Ilias Apalodimas" <ilias.apalodimas@linaro.org>,
 "Justin Stitt" <justinstitt@google.com>,
 linux-arm-kernel@lists.infradead.org, linux-doc@vger.kernel.org,
 linux-efi@vger.kernel.org, linux-riscv@lists.infradead.org,
 llvm@lists.linux.dev, "Mark Rutland" <mark.rutland@arm.com>,
 "Bill Wendling" <morbo@google.com>, "Nathan Chancellor" <nathan@kernel.org>,
 "Nick Desaulniers" <ndesaulniers@google.com>,
 "Palmer Dabbelt" <palmer@dabbelt.com>, "Paul Walmsley" <pjw@kernel.org>,
 "Randy Dunlap" <rdunlap@infradead.org>,
 "Shuah Khan" <skhan@linuxfoundation.org>, "Will Deacon" <will@kernel.org>,
 "Leif Lindholm" <leif.lindholm@oss.qualcomm.com>
Cc: "Jonathan Cameron" <jonathan.cameron@oss.qualcomm.com>,
 linux-integrity@vger.kernel.org, patches@lists.linux.dev,
 =?UTF-8?Q?Piotr_Kr=C3=B3l?= <piotr.krol@3mdeb.com>,
 "Ross Philipson" <ross.philipson@gmail.com>
Message-Id: <e1175843-d73d-4fc5-9b13-42008cbefa22@app.fastmail.com>
In-Reply-To: <10-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
References: <10-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
Subject: Re: [PATCH v3 10/11] efi/arm64: Add a way to detect if SMCC 1.1 can be used
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Jason,

(cc Leif)

On Fri, 20 Nov 2026, at 18:52, Jason Gunthorpe wrote:
> DRTM is defined over SMCs, but if the stub blindly issues an SMC the
> machine might crash. To do this safely and automatically, the stub has to
> extract the ACPI_FADT_PSCI_COMPLIANT (without HVC) from the ACPI table,
> then check with PSCI if SMCC 1.1 is supported
>
> Implement a really basic ACPI walk down to the FACP and pull it out.  Be
> strict about parsing the ACPI. Put it in the drtm file for now as it is
> the only expected user.
>

This is fine as proof of concept code, but not for production.

We shouldn't have to parse ACPI tables to find out something that the firmware
should be able to tell us directly. If no protocol exists today that can help
here, we should define it and make it mandatory for systems that support DRTM.

