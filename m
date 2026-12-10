Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910700;
	b=fP1ys2RMcHh97H5+5B6AUU2Va+rDYflAJkrJjYNhldiSHjRGF2rBwLaMYi3eyxXv6IdH
	 Nx5H/sEIONbbKQ1u9BQABanXqga0EQan+3820Dv6txN5WW1wjLn1Dsntu8D/po3i+1I4E
	 B2ch9KULMH/r4ydm4fwjbRheYIYbgFJXNsOqt5m9F+87Um6fUsy8TDtdTynvs5W5rKlt4
	 nz7UP4C5HvQivlS8ggUuJfpXO1zbZWT3Ujm715PfhpywQdb9dhBZz4SePTHmji09/z2yu
	 fla4vQM7srusYjtNwgy2/jd7u7907zZ1VULq59dWmifbIpBwDb1/S+7FjnmVC2MDyRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910700;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dtUrESCWRQeidk2COy53Tmsv+gMIrjK4MnMOMz8H0k0=;
	b=fjhJZm7FPEpPIWSYXiDCH+HafqKPsRhiBPw9FBxsR/yA8DNaZUEtlPoiqpQpkFDgH53T
	 jzxDIM049pJTBbgyo6u0KQmSo+TrQz8kGKHAT0d9PDPkD5EwzSmTyMQ9tVE/i2bhB66z4
	 orN5znlH88/XDikEJZeBFiqutJoQelcZUMcbjToM1FNJoyvBwtio85Ij/frKnGbCSaOVg
	 wSgOBfuEiSPdcc+Y+8hIXONuQW+RElUCplSCaz+u/cYmCKU8J23clG9/9s0VdfnjiM/1y
	 vb1Q+7vUNFG1ivymsTv2jQRNIOOfWseHEbbP8nCRBI2lrKUgLRlhkUMqs7TlR/IgVQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c6Ed7bid;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE258606A31A;
	Thu, 10 Dec 2026 13:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c6Ed7bid
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ED701F0092B;
	Thu, 10 Dec 2026 13:51:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910700;
	bh=dtUrESCWRQeidk2COy53Tmsv+gMIrjK4MnMOMz8H0k0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c6Ed7bidYtTfbXmESjQwXdSNDNIhydyPUA6hJ12kiFHvf9O5X7W/0619y1SDEmFah
	 +k62Tkwem7SpcyTbjnGYX4vNCfxabgkFl8Kjl0+ag7nmiIAZCZfJE+Q+j3zdU5Ajiv
	 GrENP2QfR1mPTOHY0fDGDDpM9pki9hVCsx49qgNM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 207/509] pinctrl: meson: meson8: fix I2S pin group names
Date: Thu, 10 Dec 2026 14:35:54 +0100
Message-ID: <20261210134028.857253275@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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



