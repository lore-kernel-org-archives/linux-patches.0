Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683260;
	b=e1iUAZNI97sycmjLRzT/uHofSOj8lpTcMb3VqR8WILJXaXEXtcLP1omPPePzqJo8WiGP
	 4jlnQSYmW7LAWPWeWWsK/NvO7L2COKYsyGT5GTzxtXNrIhqg6XV+wYW7nc+x5Kb6MbvZk
	 9TmZy7oXaAa2/XsSK7SPfv+t5TmcrDAtenddRn5vTQu4oInwqqJB3B5zy4O22pELuGiM9
	 XchgwRbYFQSB0sZF5I6FIIAINToPKjzAPhrkKO/9kxuYHCZXQdnWxS4FSCJRC77hDSvg3
	 CDn02ldx6aovy7BNNtFOSFpnEZnK0uwpDzgWveWc60SaMKa+9Ti5/67lw3AudSlgcDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683260;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hX9bRaAyIbgonP1QbetknnsPikvX4bOlYXg2xKRnsOY=;
	b=OA1J1+kbCuetU/INqH1BN+qTz+Chq52ErnxoEAN+ec6WTtkVb3RQ4BLn7xoH8iSCARzi
	 z+mvcob/TzmUAUbAis/KEGOvmE7W40JHywTkErjx1B2BMGLqFtWh515hQjssSKpXzYek2
	 vKFP0oMhpYm788mOmm86hruj2Tb61Z/M6D08agJTbcYhzARBIBtFj6V3GJEbfbswdqVkh
	 AqQ/xBZF/ZmWUcrNDVAoTLkYV3GfMR3RInfKVtqUL4nd36bOBf1gObtxCJTZnjFohFQuB
	 +OHwMP8CvFaWTP7issWPzGYxlLu9xYSKviDc5t5KQ5qs0ciHRNWWf/tioH4PRhmdLhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XvHcxqGb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EEDA606A698;
	Thu, 31 Dec 2026 02:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XvHcxqGb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DDFD1F000DA;
	Thu, 31 Dec 2026 02:14:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798683259;
	bh=hX9bRaAyIbgonP1QbetknnsPikvX4bOlYXg2xKRnsOY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XvHcxqGbyS8WHmGiLTd+6tOMNA1r/blqgrDws0JYWB8WCOLSLhAGbKyBqKt6T88uU
	 LC7eYzGASMMasptBAYDivgIhFnbjNg7dPoERxXCkRswcOU65k341ECXdpKd0hKRwv0
	 tswrb7xpzvrmTiWgGBGACF7yo+TnT/o4XAiKScJfUEX/BlhDZKR7nCMkVwDQrgCPMr
	 +6Ymzx0lbeI2CXDUoB7QQGLm/9IKN36krOA3zLU9iop+25aVSb7equcJtuU1UJswPV
	 zJGXybgMGI3j+BP+0osPR8UMqTWWBYErT+ZINIeRCRIx3aA8vJ7Nre0SPXWoZfxr8k
	 84QJ3CRbQ4IuQ==
From: Sasha Levin <sashal@kernel.org>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: patches@lists.linux.dev,
	stable@vger.kernel.org,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Maxime Ripard <mripard@kernel.org>,
	hjc@rock-chips.com,
	heiko@sntech.de,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH AUTOSEL 7.3-6.18] drm/rockchip: rk3066_hdmi: Convert to devm_drm_bridge_alloc() API
Date: Wed, 30 Dec 2026 21:14:17 -0500
Message-ID: <20261231021417.335342-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DNX3AWV351I0.ROIT4KYHE995@bootlin.com>
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-439-sashal@kernel.org> <DNX3AWV351I0.ROIT4KYHE995@bootlin.com>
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

On Tue, Dec 29, 2026 at 09:56:31AM +0100, Luca Ceresoli wrote:
>Uh? I'm not aware of any bugs fixed by this patch and I don't see why it
>should be in a stable branch. It's converting from an old to a new API, so
>it's a good patch but not a fix AFAIK.

Dropped, thanks.

--
Thanks,
Sasha
