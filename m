Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029557;
	b=Srqor1BYZ0oXWovklqWUH60iTcbp4ycxmu8xLZkyNDw4MmoM/ba5KvuU5WCZ5S7nj68b
	 EW6fpP3jIWFmNRypKuYAHcms5pC6ELGQrIhixdcDQPDAv2+XKSnN31kJ7tZzuDT786TpQ
	 h7VHjrOTePnsbTjPEjla14LbjxOgYbcwk+81t/uyBFxNZiroX/AonXgrJiV+mzMyvW3ax
	 DPJQENDtcNNlSsp41Fq6ccj8tGtXDFhlZBKOod25Zfchoa0FKUHtmV6hSvpfc9Cvbq1de
	 0YAvVGWWK2qj/s7G9HW1qYpQ8bVgyAv2p+KNeTT3U8u3JfMXgIBym2e74g/A7m8hqyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029557;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=69GaY2/PEU+ihE1ZPsdla8FcsEiNmvLreLxPZCYxyx0=;
	b=wzJZxgMxylMonKm+fSepWouVnaC5rOl93+9klbSQ6e4xplF9OOLuUlauYobfTJfJ2zuc
	 npVbbIFFRF9GKAJCibpX/EXYRhVvWKef49BQ87vNrB+MAXp75nN0IdH/8viuDaplMMwe2
	 ZB8HNkXCdtUaONOS9QNIvW0KJjqE0ZMIYFxAHBdkE7mvTs8DOwe5LofPBI09rBNz7vZLj
	 +KNe8Uo/zTEau7X3DKPLdhp5tp+UvDdTLNUwQl7hUcOkFfegtebfsOI0u+0M4Wx/E95gJ
	 sFsllyMfSI+ClfoM705OZCe4VkxKcwF9bt4PY4JroG9SxsIYqivH9wzF7FGkv9txJdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amsUuT1h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7CB60A2612;
	Wed, 23 Dec 2026 12:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amsUuT1h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19EBD1F008B4;
	Wed, 23 Dec 2026 12:39:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029557;
	bh=69GaY2/PEU+ihE1ZPsdla8FcsEiNmvLreLxPZCYxyx0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=amsUuT1hayBvAIQtcU84oeUFuzPyTxTeAckzqlU0WFA/T8+JxmdA84P5ebf1eFg0U
	 89h3zWo14fNPi/qXFuBUUZoRuCntjeoVD+npcUsyrMf5TTbtFWbS2D1ci+ToOoklED
	 0sH5LCispJ+XCTNttqDcF9Twspou0q012CPmG9+rL4aXOFHoppgjPCQKJxzlWJMmek
	 gqdk5FDa4OlKRwCvprgP+bSo4ECvHgBXY/wYCEkqSSJk/wbNxUzi/9gekQhXoB3WDD
	 iGMT2/Ml5eeK3QKaxLZW35bvkEA+d86vRM86QOVcLEEhfozzZjvKi1ig93AioXsKh8
	 ZpCXHTt9yxMkw==
From: Sasha Levin <sashal@kernel.org>
To: Weijie Yuan <wy@wyuan.org>
Cc: patches@lists.linux.dev,
	stable@vger.kernel.org,
	Chen-Yu Yeh <chenyou910331@gmail.com>,
	Alex Shi <alexs@kernel.org>,
	src.res@email.cn,
	corbet@lwn.net,
	linux-doc-tw-discuss@lists.sourceforge.net,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.12] docs/zh_TW: process: localize terminology in code-of-conduct-interpretation.rst
Date: Wed, 23 Dec 2026 07:39:15 -0500
Message-ID: <20261223123915.1591800-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayoK56kBr1u2Fcaz@wyuan.org>
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-152-sashal@kernel.org> <ayoK56kBr1u2Fcaz@wyuan.org>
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

On Tue, Dec 22, 2026 at 01:30:15PM +0800, Weijie Yuan wrote:
>I'm not sure about whether it is useful to backport, as zh_TW docs
>was not maintained from 6.12 - 6.18. So many docs were not synced
>with English docs at that time.

Dropped, along with the other zh_TW ones. Thanks.

-- 
Thanks,
Sasha
