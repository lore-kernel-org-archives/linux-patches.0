Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433169;
	b=om9Iu0lrbfxktXKXybm9qQDCmHc7w00Ts53ISxY+/3pS4Xt/4bAd03nPVjdZYi0jqKZJ
	 BYvZyoX2uy3HGfJX5+b+VaRXojqegwql4AqQJ+ObG5XVHSidf6adf6G9TL3CTySsEf+qN
	 kJ9j+wdYtPBXhnzsDIWRg2CgRPoELreBV8Np/AC9stnrWjyS5ZuFR3Zrn7m7HUTD6zSwt
	 sTFBx2AqVpwpp+3al59/jnRyrUvCEVayfKZ0ryWv9/7xtrtEg89V18QsnXbErAoi4zWkT
	 4nbU6qTXHIEU+PnqBi7HKbNhGHk9lAVysWnSoOE3ngdHuMyInLNcQhbrSNHpzTvkpMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433169;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LO6eMftX1cMyJoyIZYYgYWOO3G2twEJVQaULYwXQ5Ps=;
	b=PXPIyE8uePJdIj9YUrXbILk5fz4BAE3+h35pMmuUGJJugPiz3Q5EEMRLslMNdvISqqHF
	 t5vvIPMkiXUTYTY3EXsa26yHramr7uTwrnYfDzy0ocumMhhR18aeRwTv6mUlCVE3vFiFA
	 PtpKeAUH5D3WPkYgU3iLPrVlKKD4+TE9CHA3sUr474IjsiY5s7PScc4f7Wba3+zTqk2dP
	 9A21Scu+KYqDixVxBaFQpedpm35jRaHw/+1v82usvOhSwe69agdPmZlPky1/TCPFTMJXB
	 xaOlAcvvXhfDxCccx/adXj9/tcMM63PA2w+75J1qME4GrYYYABwGu/+30pqmPubDZzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Epfuz0Uj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86F4606A31D;
	Wed, 16 Dec 2026 14:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Epfuz0Uj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 374EA1F00936;
	Wed, 16 Dec 2026 14:59:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433169;
	bh=LO6eMftX1cMyJoyIZYYgYWOO3G2twEJVQaULYwXQ5Ps=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Epfuz0UjtW/+FrZkA6AE2pGeRKQvoBtjb/IgBbweHLLyeOytZTklOZK5TALWFh5fp
	 R/n6Y5MqRZ1h7VtvTWJpNrWEf/1p1YhtB3zcjVVt1Q1m42t+PNVKOawtr0y0nJRvBV
	 uCKlO9X4Y0snmdpiebiAu5IRuz+kDcrnZBLBcSQI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Joey Lu <a0987203069@gmail.com>,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>,
	Javier Martinez Canillas <javierm@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0108/1124] drm/verisilicon: fix DC8200 primary plane disable clearing FB_EN
Date: Wed, 16 Dec 2026 15:37:29 +0100
Message-ID: <20261216145345.325568218@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Joey Lu <a0987203069@gmail.com>

[ Upstream commit ffcdbd36612d090ac1f1cddd971129c85f81538f ]

vs_primary_plane_atomic_disable() calls regmap_set_bits() on
VSDC_FB_CONFIG_EX_FB_EN instead of regmap_clear_bits(), so disabling
the primary plane on DC8200-family hardware actually leaves the
framebuffer enable bit instead of clearing it.

Fixes: dbf21777caa8 ("drm: verisilicon: add a driver for Verisilicon display controllers")
Signed-off-by: Joey Lu <a0987203069@gmail.com>
[Icenowy: rebased and reworked the commit message]
Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Acked-by: Javier Martinez Canillas <javierm@redhat.com>
Link: https://patch.msgid.link/20261118153448.375639-3-zhengxingda@iscas.ac.cn
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/verisilicon/vs_primary_plane.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/verisilicon/vs_primary_plane.c b/drivers/gpu/drm/verisilicon/vs_primary_plane.c
index d5a8d61e9a489..13aab21de0ca1 100644
--- a/drivers/gpu/drm/verisilicon/vs_primary_plane.c
+++ b/drivers/gpu/drm/verisilicon/vs_primary_plane.c
@@ -89,8 +89,8 @@ static void vs_primary_plane_atomic_disable(struct drm_plane *plane,
 	unsigned int output = vcrtc->id;
 	struct vs_dc *dc = vcrtc->dc;
 
-	regmap_set_bits(dc->regs, VSDC_FB_CONFIG_EX(output),
-			VSDC_FB_CONFIG_EX_FB_EN);
+	regmap_clear_bits(dc->regs, VSDC_FB_CONFIG_EX(output),
+			  VSDC_FB_CONFIG_EX_FB_EN);
 
 	vs_primary_plane_commit(dc, output);
 }
-- 
2.53.0



