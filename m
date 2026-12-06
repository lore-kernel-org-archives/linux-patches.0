Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592273;
	b=GfNKRhrr3wy0jb2cZJfIMxVL/oCFAFJ37/D2XiTa0GWQ7PRajZHvVawzAHWLDRPt7f9a
	 m6GDL6P1fieLlnXFFZ9FS+3dlidXVEb5b+uVoTdTBAnmethPuHnit1E5uDNF4muGciSDa
	 NK06UzZ1CconTCr0l83IpxHdMotQvizDR9zFkxQA9zb7BO9HNNCGtOg+U/glZstFVB54K
	 8h6crdTmN6tth5CPX3WAvNNZim33377+OtadPIf438g7Q/RDFSRtZ4tMpeXSH81Bvt8Hh
	 nxvVeBJj9/P8GzOHzNrSY/y//hDLP/ZDMdt6p5GOmJ8ze7gvUJYkiH/pyHNRe4mYOhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592273;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6OPYt/DkaGrKz4cDqzZv/BNCfxHYiufKZHua84Sw804=;
	b=wPmZiye2Owk8ANw156tMjaqXPO8ELWtW9FjAePfG2SFxlMDx5l3ywC/dWT+R7kTWi41A
	 bHUuWVvc1HAvj4nw13DVdSXBc/ykx/V0RoKS0QnQD90ukmgQ6QpyF/MpnbtM7PFQT66nS
	 HWqdovKp82t1YUil2WZ7y/9BR+srMuFIIi72GcNT3fpadn+P0k7X0G/BnxB49usQYKx0F
	 3km1BGWcOXdw/wpbVjfNXb7zFXrb0vSPQkr0QBaQUEX+LhokVuzGWPIFlCzqVYbZLVPOr
	 8UCb4juG+AMR3E21cwaL2VrGswhHGFvzof2RR+/GZUDVOrRIT5A7v0SYViBFN77aQHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOArZMop;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 520C9606A322;
	Sun,  6 Dec 2026 21:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOArZMop
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 389521F0092B;
	Sun,  6 Dec 2026 21:24:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592273;
	bh=6OPYt/DkaGrKz4cDqzZv/BNCfxHYiufKZHua84Sw804=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZOArZMoptn+MxjX+BJo/k7+EbVk6xpW7+tpZ9G88arQc5/9n73FdB4+Cs9xTGEBs6
	 0efkV+6EJGnfIbFCaWQ+NUyyXvOU2WLp2F4psZf3oiptrFsCnhHKnomMu7VyEY+tXE
	 EQwYfp7enZsjyzw6OAeZmVdfYIND+ZNjQcXo/Nwb+yPpH5Lbc/UV70dSfmpAlOFvEt
	 eJX93o7dGGSTTV9vb5fthzyoGwp/sUZ/IddSEHbBE4vMG4kYScYbJFtnn8aDmPuhxt
	 Nx6ydr1ulC8wqxSOPED/Q45nYk78hsHyTum4upt7QFYtQuptS3hSW3999LlqHDG0ja
	 C7rsWFKbUBaZA==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	patches@lists.linux.dev,
	=?utf-8?b?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>,
	Mika Kahola <mika.kahola@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	regressions@lists.linux.dev,
	"Barry K. Nathan" <barryn@pobox.com>
Subject: Re: [PATCH 7.3 338/742] drm/i915/cdclk: Ignore SWF18 in SKL CDCLK sanitization
Date: Sun,  6 Dec 2026 16:24:09 -0500
Message-ID: <2026-12-06-1-daily-reply-0018@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <1909629e-0e1e-4642-93b1-1996459f7616@pobox.com>
References: <1909629e-0e1e-4642-93b1-1996459f7616@pobox.com>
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

> git bisect says:
> # first bad commit: [39fdc94eced6f42fd25c21e7344012262dc743c2] drm/i915/cdclk: Ignore SWF18 in SKL CDCLK sanitization
>
> When I revert this patch on 7.3.8, the splat no longer happens.

Ville posted a fix for this, "drm/i915/cdclk: Ignore the DPLL0 override
bit on SKL/derivatives":

https://lore.kernel.org/all/20261204231720.922-1-ville.syrjala@linux.intel.com/

It isn't in mainline yet. Could you try it on top of 7.3.8 and see if
it fixes the splat on S3 resume? I'd rather take that fix for 7.3 once
it lands than revert this one.

-- 
Thanks,
Sasha
