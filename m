Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432877;
	b=aVpi/4Y3AYSzQou1/u2LKfYAEhdv5PT7rv8KgLF9s9/PGpGGNHEMmQB932PBL1Z3qzBj
	 X144S9mm727bPHXtFjS2qM0UIllvGgLVTWRotMUX7Ive1r/Y49Naw6a332RXjwf0TdOQN
	 4hAhTa5NsThAb6iw5P/ocoA4AMQmMLBhFf/HKoxxN46tAUbGOlslKWlOOC/PJPSDFT0Nr
	 cGpJQgBZZEHztDKci90w9hU42Y2Trsep437Co4JbecdgUjSIxhmy1SY2fa3vCfO09z688
	 k0p0OS0fbvKAa4cBG0MIoDwyKUKTLF52+rupTu+akLXcPTJrvfp/WanEstXln+JCe5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432877;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FpFgXY3K89NPMpiG/PXL0VvvbYNvd0Q/bC0kNJQnhM8=;
	b=dJqK6Qvz3ZzvKTF+lX5GyAUP+VeX5KUBiT4kI7kBhFVD4+l+OPYuKd28G7EInWky8dPZ
	 MTPjR1bTq62N9/adbZ8IrjdN/7fZOGcuwn2hDx09+qW3oszJIksNoa6umwmzbszw0Bx3d
	 gQU62W0hrPTiS4MRC3ZWtR+dIuQYahzGOJkBz7cEg50VEnhGUZqN7Hf7EfQJMHZ21KwGn
	 AZaR9tUEMww8Hh3mPQJZ69R8Aw7tsoaEocl5RUb9tYzJNMmfY+Fdzo55QI+SrqCUEreeK
	 nOWev+TaEhgtwr1NSDRuWk+Rpvod0a6kL8cT/bo5bysGv3DLUHKSAMPsRY/DC0UVZGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p4uU5hnV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B796C606A31D;
	Wed, 16 Dec 2026 14:54:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p4uU5hnV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7E6E1F01566;
	Wed, 16 Dec 2026 14:54:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432877;
	bh=FpFgXY3K89NPMpiG/PXL0VvvbYNvd0Q/bC0kNJQnhM8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p4uU5hnVmrnQTLJvl4cV2bm0Z11YWtd3fTKHsmdbwUzt1se/igF+Uzn01ZA6Rldxr
	 TQeSDeeo/bQ/Dy+XTQhNV+Bq9Xvxwo3IsvhiXMHSYEEJpvKIEJqIiF/KifFlJyp7PZ
	 uGkVPp5BMX6Dbs6tf40GsS3qDRSMbMyH1CrZNkzs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hao Tan <guwolf@guwolf.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0002/1124] wifi: rtw89: coex: Disable pre-AGC for out-of-band links
Date: Wed, 16 Dec 2026 15:35:43 +0100
Message-ID: <20261216145342.780715403@linuxfoundation.org>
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

From: Hao Tan <guwolf@guwolf.com>

commit 685dc94d51ca427c0ae5983491916b1279617047 upstream.

When Wi-Fi and Bluetooth are on different RF bands, neither the TDD nor
the FDD binding has a band. _update_coex_bind() records that as
dm->out_of_band.

_set_wl_preagc_ctrl() disables pre-AGC when the TDD binding is 5 GHz, or
when the role is still NOLINK. After commit a76501e1d148 ("wifi: rtw89:
coex: Separate _ntfy_role_info into two function"), a 5 GHz-only STA is
no longer NOLINK. With Wi-Fi on 5 GHz and Bluetooth on 2.4 GHz, tdd_bind
is empty, so pre-AGC stays enabled. On RTL8851B this programs the
pre-AGC table, and a VHT80 link drops shortly after association.

Also disable pre-AGC when dm->out_of_band is set. Overlapping TDD and
FDD bindings are unchanged.

Tested on RTL8851BE (RFE 5, rtw8851b_fw-1.bin 0.29.41.5) with 5 GHz
Wi-Fi and 2.4 GHz Bluetooth.

Fixes: a76501e1d148 ("wifi: rtw89: coex: Separate _ntfy_role_info into two function")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/linux-wireless/340ed206ff6a4680a46806e3bea5dbc5@realtek.com/
Signed-off-by: Hao Tan <guwolf@guwolf.com>
Acked-by: Ping-Ke Shih <pkshih@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/E6568F470624C07E+179429427543.116514.14355630958613033614@guwolf.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/realtek/rtw89/coex.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/realtek/rtw89/coex.c b/drivers/net/wireless/realtek/rtw89/coex.c
index 12bd5539e8c6d..eb009f8108561 100644
--- a/drivers/net/wireless/realtek/rtw89/coex.c
+++ b/drivers/net/wireless/realtek/rtw89/coex.c
@@ -6271,7 +6271,8 @@ static void _set_wl_preagc_ctrl(struct rtw89_dev *rtwdev)
 
 	if (!(bt->run_patch_code && bt->enable.now)) {
 		is_preagc = BTC_PREAGC_DISABLE;
-	} else if (dm->tdd_bind.rf_band == BIT(RTW89_BAND_5G)) {
+	} else if (dm->out_of_band ||
+		   dm->tdd_bind.rf_band == BIT(RTW89_BAND_5G)) {
 		is_preagc = BTC_PREAGC_DISABLE;
 	} else if (rinfo->link_mode == BTC_WLINK_NOLINK ||
 		 btc->cx.bt0.link_info.link_cnt.now == 0) {
-- 
2.53.0



