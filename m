Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534602;
	b=jUStlEgAeIQttJsV9UVdPIkzjNlZ3zCys92T414CPH3jjSMS9Tw2PrgOEGVaNkDIrY2/
	 vRFJUxBxA2EcDWK5gEruTV7l7p2zzhLD0H47Uu6iMGXieBSboP/hkP+t4QSDqrFpgUenZ
	 Ne2TbXOH/KFqxYKZGmLVqz6abl9bGYeq75UZ6+ShuV278TZLE1c5CpFv535qaCJXYXl1Q
	 1Qe2mnScpik0fG2VAv8fpAu+br0PCH0lZEG4RSIOf/9opzi+vuaUWoRHdK2T4f2mX8rFj
	 YOG1GQbHkfOz0uyr2Yliq4SJ/BXbiMN/Z3yBK4eflUk+u1c43GZrYPudb1Maf1X8TTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534602;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:To:From:
	 Subject:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=NaQzlcs0iUxWZB4PMhLelXa8ssdLz+5ifZI+dF8oyGc=;
	b=DX/ay6irjK8n8Bsc55lplod0FX68sZFMYaFJWTcB8n7ASg78g5FZ4YC8eR/Ngfe/08zf
	 Aa/YqpptMd9BAVCZ63KhNacDVeeBm/cVR+krOaEpcHtLx59NroLpzbqiqZSQrvFqmFhjc
	 PAVHl5POAPhXLOlfzFE3gCJuMmDOB2HfrsZEuA4wm6kgeynrR1aAFhZi26b7bKTOyah4w
	 UOe7mve7YXX+0EIRLF3IVPk7WYtBClOhDqbIAQPKs7B+4rHRoHNbOf1Iv4vSf/qc1FwWp
	 wliZDI7FJLDs4CIZB1XDEQ3QOe0VZCJQFucNs5QcLVN+c+TWjOPMWQwJ6gOoC5DTEWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DLw7sIod;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B79606A330
	for <patches@lists.linux.dev>; Tue, 29 Dec 2026 08:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B79606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DLw7sIod
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 1B0F71A1C90;
	Tue, 29 Dec 2026 08:56:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D960160772;
	Tue, 29 Dec 2026 08:56:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2C61B11550051;
	Tue, 29 Dec 2026 09:56:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798534598; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=NaQzlcs0iUxWZB4PMhLelXa8ssdLz+5ifZI+dF8oyGc=;
	b=DLw7sIodCbDZ1eJR4IYI0oO0s3Y83R0mFiRbIbof9aiQG05J/+lDIabscKnQxTeZNFHs9j
	xBva3b2P9NBO8tuoAJRD13oNLqZqOyAmJrFmQ75Mxd5VX3xUjyEo79BZHHtDIkTwIpNXOC
	uhnpqY0lQdM2eyUPBbUex12FHSH8OnfuAvkmIrUJlwymUNvDZiMza+0+CylXgQqkqkzqd4
	XwfnJbVBMPlrk68RWCV+0NpiXGrivF1X6piLxxYxi5UP4SdOl+RKoJApTXl4ACFLy8GeXu
	YgVRVXKpOMd6Zm0a35djM+r4Z3jp/sZWghkuZrVR0asjUd0xDI+VFv2bs2yaOg==
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 09:56:31 +0100
Message-Id: <DNX3AWV351I0.ROIT4KYHE995@bootlin.com>
Cc: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Luca Ceresoli" <luca.ceresoli@bootlin.com>,
 <hjc@rock-chips.com>, <heiko@sntech.de>, <airlied@gmail.com>,
 <daniel@ffwll.ch>, <dri-devel@lists.freedesktop.org>,
 <linux-arm-kernel@lists.infradead.org>,
 <linux-rockchip@lists.infradead.org>, <linux-kernel@vger.kernel.org>
To: "Sasha Levin" <sashal@kernel.org>, <patches@lists.linux.dev>,
 <stable@vger.kernel.org>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH AUTOSEL 7.3-6.18] drm/rockchip: rk3066_hdmi: Convert to
 devm_drm_bridge_alloc() API
X-Mailer: aerc 0.22.0
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-439-sashal@kernel.org>
In-Reply-To: <20261221171316.1184659-439-sashal@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

On Mon Dec 21, 2026 at 5:55 PM CET, Sasha Levin wrote:
> From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
>
> [ Upstream commit 5c0cdbee4fa4a621f871d6dc825e759db08a1a4a ]
>
> Bridge drivers are expected to use devm_drm_bridge_alloc() instead of
> devm_kzalloc() for allocating and partially initializing a private
> driver struct embedding a struct drm_bridge.
>
> Perform the API conversion and drop the now redundant manual
> initialization of the drm_bridge funcs pointer, following the pattern
> established by commit 9c399719cfb9 ("drm: convert many bridge drivers
> from devm_kzalloc() to devm_drm_bridge_alloc() API").
>
> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
> Acked-by: Maxime Ripard <mripard@kernel.org>
> Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> Link: https://patch.msgid.link/20261001-bridge-alloc-conv-v1-1-f0a1fe040a=
86@collabora.com
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>
> LLM Generated explanations, may be completely bogus:
>
> I've finished the investigation and am writing up the verdict. In v7.3.6
> this "conversion" is really the fix for a crash when the RK3066 HDMI
> driver binds.

Uh? I'm not aware of any bugs fixed by this patch and I don't see why it
should be in a stable branch. It's converting from an old to a new API, so
it's a good patch but not a fix AFAIK.

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
