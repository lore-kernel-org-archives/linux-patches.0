Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384866;
	b=RtQHY+LqZO6iUkOK54oZe0hR9m1gG51ozv2Eb7dOvJ6fJKsoY9v6TsOcYiVzXjt+qUBD
	 +hHrGYBrMeeHQZgx0faXeiZeq0KkPvvTRr3Jq93N6T7OVuOI/BWBGiQ/HN6NAq4++59Lt
	 U6oJQeIKeyjVgtEaf//qbFZbosZ4Kwaf4JbtN6B65IuyaVgW2+CzuGiWlvjezQnq100w0
	 crhywW/dygMVGyS1VZSZv6SSOYkJfwuXPxqPeFz/CPY86fNE0kAuUu/fMiZEgPEW2e25u
	 irXQzYwkWdtupmmW4eP1AbkNeHtKJcud0vNP7XNXQ/srvsJ6IVe08sSXk0SKm3pKLGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384866;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wznZ+koIz0S+kkyU/Ie4A/2IIMvhNWnsF+TOEKRqVjo=;
	b=XudY0R398WOK6QjX7NvWRw2B/0Z2j4dKx1/sxKevPWkoFbWKdrD9B5+WUepA32NRw8xT
	 u2YRxOtlf3zBUsYJPcKnRNv2B35xJOBscn6P9ituPPgdK3dVg+7UglYg6LTVAsYF9AZHq
	 7JdG6ZogEjLUEW+QieN3bmKmfH/6R+m5di7APxPwfxNbY7f7eAReMuR1aHPtUqGxM2aML
	 pthWg6yFs9gTr855OQLK8zwulvQgzev0QWFSpaJUB/S8GE0zOHfQA69tWf1J+A7e/wzhf
	 Y5SkzedxIzCvhtJGfOt96vDfjcuV0nD8Sc81LwSL2L+Qyj2hP4E6ED0ztkZXVI8ZrLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IwDaKtRY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3391606A322;
	Fri,  4 Dec 2026 11:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IwDaKtRY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4F8A1F00931;
	Fri,  4 Dec 2026 11:47:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384866;
	bh=wznZ+koIz0S+kkyU/Ie4A/2IIMvhNWnsF+TOEKRqVjo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IwDaKtRYQ1oOE3H7QelHk3t3RjqODGBf1ibQG7p1kPw7Ljeo1SyOITgljzni2tRMa
	 tnNsXc0rRp7J2AbJRSI4Toij/5C7MrXjrU1dizhoSdr9+XmMy2ioNCJLb0JFm7llFC
	 3nOpQKxvYoj5FDXM5ZkUQsQZq8MVkUKQYxs582eU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fabricio Akio <fabricioakio@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0286/1167] power: supply: qcom_smbx: set the charge enable after software control
Date: Fri,  4 Dec 2026 18:55:13 +0900
Message-ID: <20261204100709.492661221@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Fabricio Akio <fabricioakio@gmail.com>

[ Upstream commit 1fba787142011145e1071cee9448b3677fb2323d ]

The init sequence sets CHARGING_ENABLE_CMD before CHGR_CFG2 selects
software control of the charge enable.

The Motorola Moto X4's bootloader leaves the charger watchdog armed to
disable charging when it bites, which it does after a few minutes in
fastboot. Charging then stays disabled in the next boot until the cable
is replugged. Setting the command after CHGR_CFG2 re-enables it.

Fixes: 8648aeb5d7b7 ("power: supply: add Qualcomm PMI8998 SMB2 Charger driver")
Cc: stable@vger.kernel.org
Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
Link: https://patch.msgid.link/20261002-qcom-smbx-enable-order-v1-1-7df92bd809db@gmail.com
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/power/supply/qcom_pmi8998_charger.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/power/supply/qcom_pmi8998_charger.c b/drivers/power/supply/qcom_pmi8998_charger.c
index 2927eced240a4..e405709f2395b 100644
--- a/drivers/power/supply/qcom_pmi8998_charger.c
+++ b/drivers/power/supply/qcom_pmi8998_charger.c
@@ -817,11 +817,7 @@ static const struct smb2_register smb2_init_seq[] = {
 	  .mask = SOC_LT_CHG_RECHARGE_THRESH_SEL_BIT |
 		  VBT_LT_CHG_RECHARGE_THRESH_SEL_BIT,
 	  .val = VBT_LT_CHG_RECHARGE_THRESH_SEL_BIT },
-	/* Enable charging */
 	{ .addr = USBIN_OPTIONS_1_CFG, .mask = HVDCP_EN_BIT, .val = 0 },
-	{ .addr = CHARGING_ENABLE_CMD,
-	  .mask = CHARGING_ENABLE_CMD_BIT,
-	  .val = CHARGING_ENABLE_CMD_BIT },
 	/*
 	 * Match downstream defaults
 	 * CHG_EN_SRC_BIT - charger enable is controlled by software
@@ -842,6 +838,13 @@ static const struct smb2_register smb2_init_seq[] = {
 		  AUTO_RECHG_BIT | EN_ANALOG_DROP_IN_VBATT_BIT |
 		  CHARGER_INHIBIT_BIT,
 	  .val = CHARGER_INHIBIT_BIT },
+	/*
+	 * Set the enable command only once CHGR_CFG2 has selected software
+	 * control, or a charger its watchdog has disabled stays disabled.
+	 */
+	{ .addr = CHARGING_ENABLE_CMD,
+	  .mask = CHARGING_ENABLE_CMD_BIT,
+	  .val = CHARGING_ENABLE_CMD_BIT },
 	/* STAT pin software override, match downstream. Parallel charging? */
 	{ .addr = STAT_CFG,
 	  .mask = STAT_SW_OVERRIDE_CFG_BIT,
-- 
2.53.0



