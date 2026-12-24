Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149074;
	b=B0Ic6IF5mj0YO+7PJW0bg1vdIydQrt+guCsssuzQXuBylvZ4hMs+mn+PBM/LEVY4CUgA
	 KBBsDyB0rG9lBtvJIdvrNqCAOj4rj5UEaB3eo2c1Q0/cjthvErroxfCWTN+xhl7mu0QrU
	 BXspu4+02dPkwyN79HP+dIoljNbsZdp5BfojW0zY1dAu8tyoIca1Uik6CWEnxTpIgydXg
	 DhHjL1Efmj1KQcb/SoBrdlBvpi15a5h2ISl3jgcqOBAqD36rRNVa0NPALtCV4Y3uf+jZp
	 SSjxCALVnghum3ywJOg3+tEjfMe4Vb/dALVB3Ua+VLKrhXuLeotlFCKzaPEB1KIu6Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149074;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NyRXY3A0vbuLuqIinyD9LAogbEq70e5dlj9SbsJJ5pA=;
	b=LLwNbUjFFaCINGTDHruRL3enuQc2r4ASy9nD7E8ckUSJPusmnfZZt/QscUN7peoJHiwV
	 aQxrH5zDgDf2e2zp9otLTTrd7il1xcniAYvPjQkT9HKGuoLsWfay5CjNTUiFUZCm/K5iz
	 76TA5doc0b3+LaMDFrK83qXr4bFxaDcqX3eyafCeq0XxNJvizHDXdvnLSJ69ukzsWbG9W
	 PSwS6qhZZ2BxD3evyD1VkX7Pl2NI+T1eKcZEeBRtaExGeKVaOQFPW63or2vPW0QHxOvtY
	 NASNbbMqpaJKbQ3HAjleFk3/ldORUtKBHh/LgNIQc7lCQ6qZaT9OraPBvJqTJM9eVPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGiU0E5B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07AB3606A320;
	Thu, 24 Dec 2026 21:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGiU0E5B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 949B91F000D9;
	Thu, 24 Dec 2026 21:51:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798149073;
	bh=NyRXY3A0vbuLuqIinyD9LAogbEq70e5dlj9SbsJJ5pA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lGiU0E5Bfr3eIQFOXhWyOyODlUuEzELibY4s3lPUj4kIZMPBpeaY3Nx2R4PrWzQZm
	 KNpK6Q6O2YPruCherDBqeeoFmyZnAHSVdZfn83HNaPhbHtPAdWY6MOx+dHRyqDOmoE
	 REcT/BKHoZCE9hANOCdcQEETt+XI+CvDNGeTCZ6NLzL9YxXg01javrg9vZXLzZs1cj
	 vFZu7ieF5xyR1g/yd/Z68TwTWTqfBvEyNc5B5oJwBXlFUTgidQ/j2Gp39P780brQVu
	 yst+lDH0EUFSzUYEKJ7qWrXWMHtlwg6r9xpO7u8QGOV1ZgjEIZuTd/CNyKkPehsQlB
	 WOXHHKb/eCAuQ==
From: Sasha Levin <sashal@kernel.org>
To: =?UTF-8?q?=D0=90=D0=BB=D0=B5=D0=BA=D1=81=D0=B5=D0=B9=20=D0=92=D0=BE=D1=80=D0=BE=D0=BD=D0=BE=D0=B2?= <alex0plays007@gmail.com>
Cc: Sasha Levin <sashal@kernel.org>,
	patches@lists.linux.dev,
	stable@vger.kernel.org,
	Zhang Heng <zhangheng@kylinos.cn>,
	Takashi Iwai <tiwai@suse.de>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] ALSA: hda/realtek: Fix quiet speakers on HP 250 G6
Date: Thu, 24 Dec 2026 16:51:03 -0500
Message-ID: <2026-12-24-1-daily-reply-0007@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CADv=UDdSxi0YCUSkA0dnF_xQeE3K21GQ_HKPM39t+HygqS6SEg@mail.gmail.com>
References: <CADv=UDdSxi0YCUSkA0dnF_xQeE3K21GQ_HKPM39t+HygqS6SEg@mail.gmail.com>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 23, 2026 at 10:15:20PM +0200, Алексей Воронов wrote:
> 2) With .chained = true, .chain_id = ALC269_FIXUP_HP_MUTE_LED_MIC1:
>    - speakers: fixed, same coefficients;
>    - mute LED: works again, follows Master mute and zero volume.
>
> So please take the chained version for stable:

Thanks for testing this.

We can't carry something in stable that isn't upstream, so I'll drop
this one for now. Please send the chained fix to Takashi with a Fixes:
tag and Cc: stable, and we'll pick up both once it lands.

-- 
Thanks,
Sasha
