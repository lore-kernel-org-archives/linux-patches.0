Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978807;
	b=bZZzGbs8viaHx/IWz7cb4L16E2YVeLlGST90YF0vBdTqe1565C1n2Ql4jmf00jSh+HB1
	 jQvMsfeEhRNR8D41EyKKa2PjDQxh0SAcyw9ddMl5krDVqAMJYT/YJ7nS14lb08ms4xWOt
	 M6fZ6xm/l+KJG6ZVO9a2p8T4vKKnmkbjejK5O/zOUuiaNDC9O7FujfWXniu6v/szpLuHM
	 zOhT3gtLB1dF3M77LGk+NtybHgI8IqgdFszEcXwlqdL+r/ogICONhvQ0zqSHeycxFKlux
	 8PyCWsIJS/fVjhpCFkyAhBifbexCL54aTyNh9bUIpuNl3Ldwt6EGA8EDb9JvkL8SLcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978807;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sYfqRlACgynqznlgQeFlmR1+mJdKeqCL/q0RbQOZWWc=;
	b=SbLbhg+LXMi39JOBcadiPBg636FY3SF0iitANKZPd0oiCXnB9PlHMGLB5aqznYWarwJI
	 u17ftkqumeG1P05ibsfGVNNAWtOlhz1172XN4UFJgkTcgGWumwf7n/hmJGfQIPEFIfU3k
	 sGME3uRBYMs4MVSk5EMp9ZLhQhlhhsSeQb1tFA3f9vpL0GL80uLLEFoOMmri3gFoINmgw
	 x9WUCYII2xCGaSN2KN5bTvd/BdUsNQp+ffIZzPKb8SbwFjdKRujOxrK4oXtgw2aI6U26a
	 WD3Lya0APVhO4RvqWHrKFYYB9ImH4X8Pu/1jS8gz/NYd8w8MXTTMU6wAhypVBgK49Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUHTKM6D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5455606A323;
	Sun, 29 Nov 2026 19:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUHTKM6D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D9461F00898;
	Sun, 29 Nov 2026 19:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978807;
	bh=sYfqRlACgynqznlgQeFlmR1+mJdKeqCL/q0RbQOZWWc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CUHTKM6Dq34OL6ZYapXMm7NL3lvujZS59VnV6/fDSe417i4bTwptbCKnJb8q8MDf3
	 1mYtM/4YiEkIUJ4Id8NceNFkGQEXtpnU0F+hGb/6hQfEX86HQ0yNnI3qHvrAtAq0NG
	 x3PqkMrMZ7cWIV8xIiimJde2LywxFVWi3Q9TV960TrJf+LeT9sRyJACu1YPUGSQWMw
	 5KxFqw7annjTsKzzkRtauuF87xHqtu6tsZUMBJ0AZT817rprVY7+OwcHYDfBmYgNDP
	 aIVnN7Vg0S49X4IRrAQbjwdQas1J6Z3V3/HO0wXCYe9kd8WpaJkSyMD803MmrZQl6f
	 KQfSSNbmaYoYQ==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	patches@lists.linux.dev,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Subject: Re: [PATCH 6.12 453/816] scsi: scsi_debug: Advance the write pointer over the data written
Date: Sun, 29 Nov 2026 13:59:31 -0500
Message-ID: <2026-11-28-1-daily-reply-0004@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <05a8152c-eaeb-4d7f-b0c2-0568a3ba494e@oracle.com>
References: <05a8152c-eaeb-4d7f-b0c2-0568a3ba494e@oracle.com>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> I think this commit is needed:  b8fad9f02485 ("scsi: scsi_debug: Do not
> write a partial physical block to a zoned device") before this backport.
>
> Let us drop this ?

I've queued the prerequisite on 7.3, 6.18, 6.12, 6.6 and 6.1 instead,
thanks.

-- 
Thanks,
Sasha
