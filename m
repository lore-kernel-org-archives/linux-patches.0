Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914290;
	b=ibLfCipWcdRzJQUZZiAAr7dmm0x7wNElldcThcUpjxqVhGt4r0c5GB9k1zni2A9TYLyo
	 zgPjfAvmpu91a2VJhB9zUY7ihl9dZy6VNgmxupssy6Y8LluWHXVmADHtUi9lWmxfRNgzn
	 XqZMmMXMuA7SEa1Gu9TBV+6z/tdwy9EvIlVBY137p6pe9qIwn9sEicgJZhQiSD8B6rxDi
	 ICsYeBtdCRRFTrTqz3Jo/E7hj56CjXzs92gyz4ayWgagDTib7WBs6pEY5+Q26AhiVXS52
	 wLOQwphpnjN+ZuxPf76iqkXjYCsJ5ovsm+sLRXo2THmJrFKZCsm6SlB9aPVwYqfxFMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914290;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jvgzfVc9tgFICxDs9soj+gN6MZj01cL1sCIBB8IoQNI=;
	b=jK0FvQXYYcjbC+IO3Q3mPAr+qffnGFmwuqgA0ni2JyHEe3c30UjZssIij4+rfjMhj7w2
	 A/SuSRk/BR/ASJFyvgj5QOi+5lP4IULiL2jQO3t0mhz6WaOPUteLBK+v1Err7Is7RTk/Z
	 TSefOZZEPjHmbHtckFY5JxxnkFStrJnhDEzNNDU3H94ionYtyiesLgVAfO9m3vUKTbdwN
	 QE7B/IHfN1sqCHsQ8TBMikIR+8Xng2eHlv7Q7jvAX/5n7/NDxB3GiuU6Br4TA7RQ5DmjX
	 no0v1oniejHSLPsQpytRiNgZOX7QfA2P+FuJZSPlH6aNHB3B2+JWK5O6BS9sYb+WO7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q8z6fhKH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9C6606A31D;
	Thu, 10 Dec 2026 14:51:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q8z6fhKH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF7AD1F00936;
	Thu, 10 Dec 2026 14:51:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914290;
	bh=jvgzfVc9tgFICxDs9soj+gN6MZj01cL1sCIBB8IoQNI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=q8z6fhKHUsD7fAArMk2FkNieJfnURzyIp8fNmMqMcch6nVKNALWoKAboBp9x2iAJ6
	 jS5Xa/BR9o0WqIbxARMqGDS9RaRCvNICK23/5vCAUi1OQYzBeD2kbFGcIFJx0hxfEl
	 qbKrBqln0uqBl0CnvWYbVgbRuRXmI7FG72l9crLM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 214/592] pinctrl: meson: meson8: fix I2S pin group names
Date: Thu, 10 Dec 2026 14:34:45 +0100
Message-ID: <20261210134037.900090948@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>

[ Upstream commit 0f85a905e756d149e65a7f0de821334145321ad5 ]

The I2S pin groups are registered without the _pins suffix, but the
i2s_groups array still references them with the _pins suffix.
Update the group names so that the I2S pin groups can be referenced.

Fixes: 64f6d07ba74c ("pinctrl: meson: meson8: add support for the I2S and SPDIF pins")
Signed-off-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/meson/pinctrl-meson8.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/meson/pinctrl-meson8.c b/drivers/pinctrl/meson/pinctrl-meson8.c
index 3da7f3799c3f6..1f58752637a33 100644
--- a/drivers/pinctrl/meson/pinctrl-meson8.c
+++ b/drivers/pinctrl/meson/pinctrl-meson8.c
@@ -923,9 +923,9 @@ static const char * const i2c_b_groups[] = {
 };
 
 static const char * const i2s_groups[] = {
-	"i2s_out_ch45", "i2s_out_ch23_pins", "i2s_out_ch01_pins",
-	"i2s_in_ch01_pins", "i2s_lr_clk_in_pins", "i2s_ao_clk_in_pins",
-	"i2s_am_clk_pins", "i2s_out_ch78_pins"
+	"i2s_out_ch45", "i2s_out_ch23", "i2s_out_ch01",
+	"i2s_in_ch01", "i2s_lr_clk_in", "i2s_ao_clk_in",
+	"i2s_am_clk", "i2s_out_ch78"
 };
 
 static const char * const sd_c_groups[] = {
-- 
2.53.0



