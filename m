Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683530;
	b=SfudHfVpi3z/q+h4YGZeZmYHWi5INymKQLA+XoHvY9GTp/tsLp/Gw5tFjnwYfxblap4c
	 U0Bb2lvcOvUinyKUcT9Utphm4NgNfSD+B7C3es6IB/6gElQUY5CiIC9L0sEK3u2BmNZUS
	 Wo43HRJQfTxPk4rvBSCkinOVnL4+Gpj2XpkhaJCBctaHAhYETHvC1+SVnjDrHylOUPK/O
	 yCeBJzHAdyFKp54HqIVyQcdKm3s2tHedzC1c/1OqpML8GWooSVC/g8tfpfYQlh7eOCa/2
	 iIVd2pqPK8A+t0nqTPGMZ5k5K808570xBg/XibFNiWYcHWvimKMEmlBg1zFjCCetL3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683530;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=w5p2cbG2pfmVuU8dZmjZsZZfGUsJlA3vEE63Mjq7xcg=;
	b=3T1wiMaCw7+iG6J41YfZHtYE1GY2D8l+DyNkTps1EHrY4gp4k8E/jC8Gglja4nRCBRqI
	 IRE2RtCKEHEEiI+d02XmN2OGwGzxYKDG4Ndf4YAqC1a7Z2y+1erWw8Id/LsTyXIHFN6/5
	 HiHqphEg70sqJMHLZ7iUpP+6GVuU/TrDVoh2Hu08L+NVaEOqe9XHzwE9nzxe19Jr45AEK
	 CgC49/0frwvs7YozI89QTgntI/E44mIpJ2tuYfmd1ECgVLYQUK8kmBL0NfwnHSJR2JcSy
	 SBe0pGLWR+t0UuR9ov4LG+3Eq2lZyqdZEwlXDJzszxxKaeJUcXtPIQTF/XWczDdBqqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAw9JNmc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4239F606A31F;
	Thu, 31 Dec 2026 02:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAw9JNmc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C9851F000DA;
	Thu, 31 Dec 2026 02:18:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798683529;
	bh=w5p2cbG2pfmVuU8dZmjZsZZfGUsJlA3vEE63Mjq7xcg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RAw9JNmcZbdd0eeKzzGP29LkttVRUwgX2Lwu3XGC9WjFmpvfkWulMqZ0/kUVzrDgs
	 qQE+tDO/qTVWXTe9zTvGn12iWlCBB1kdFvGfxq5dMLyTc2SrDIlp0cOnPoTZNnCwYy
	 qs2RKBo9QOhynZP2rBaC688g83iKR06md3ui8svnytXan1A6wgjCWe/V/aNWMBq6jf
	 sGvre4iJ26IHLrOVW+dYCmseSORTDzd671AmCtOW/eRa0/le1oZa7pa3uvBv/gkxSX
	 f1E+Ks8ti/zEnFRECsV6rmqBQ3ADWLU6AeXlndWSD2QdSy8UGrmhSSFddkblDvNjaE
	 +qzGmQyaUe4Eg==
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
Date: Wed, 30 Dec 2026 21:18:47 -0500
Message-ID: <20261231021847.345967-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231021417.335342-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-439-sashal@kernel.org> <DNX3AWV351I0.ROIT4KYHE995@bootlin.com> <20261231021417.335342-1-sashal@kernel.org>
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

On Wed, Dec 30, 2026 at 09:14:17PM -0500, Sasha Levin wrote:
>Dropped, thanks.

Sorry, that was too quick. I've dropped it from 6.18, but I'd like to keep
it for 7.3.

Since 17805a15d175 ("drm/bridge: add list of removed refcounted bridges"),
drm_bridge_add() calls list_del_init() on bridge->list unless it is an
empty list head. rk3066_hdmi gets its bridge from devm_kzalloc(), so the
list pointers are NULL and list_del_init() dereferences them when the
driver binds. This is the case from [1], where the conclusion was to
convert the driver.

7.3 has 17805a15d175, 6.18 doesn't.

[1] https://lore.kernel.org/all/DLKSY3W6CGW1.3C0J6DHKV8P2Z@bootlin.com/

--
Thanks,
Sasha
