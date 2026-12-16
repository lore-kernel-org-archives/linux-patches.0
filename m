Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435768;
	b=H76cJIQ1+FsUVg9szHhpFhChFc2eFCvzfaJS4JrEAomaqx3hNBJ2N7EU1kqR7y+6TZiL
	 vrRddmmiV2XLjwN7+ox3b429HBNW5baGYc5+fGDC7eF2FnC3woqTLehxfXLlLfvOQQEjX
	 wC1jP2dnbmkMHPZAbhx2383+dXdZ249p6l4wTIFxJ7KO5WNf1l/V944iTOJMJpG8+apFU
	 1DhqpYcY/JS84VbGEYVV+fTKiF8u4b9KZ7BqNFJqnYj0nsWY6zem7JAPw2qOFYAZSta3m
	 2TgrOwNtP3Hua9Pck6QWyr/QlFiz75YzmQeHkZPCxym74dhavmYmQnyHlqizez6yDXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435768;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dVkzPAlKr20BZcGAYrHJHv+NBx2gk59/Lrl1d/uEm3U=;
	b=TnDGT7M+lgF8Tg+Bsmcd8W+Pmf2xr2vuQ+w0VV+dP8ggIkCZ55ASnenyGShx/9fyUdDX
	 lB1aIkh9kQGEH3dHHpGevrYSggxHUZ/4oOZyiw50O0pIjsflN5g75PdkZkxZ7bwXhx420
	 0XgwpKh5tL84Qm6WL1Ck9prs6Gmmkqp4h6KgaDFJSBf333+8b8ki4gI8TblHYRY9HMnzY
	 bEWMOCTDvPR1F2tBeuczSw3cJMpW8fh2INhieaMCx8rKua3g/o6Q7MtuOgnSd7074DpTg
	 x+CNWwCRRhkgIFYSwIn9ukBQgD5J0gSat5bVel2QI30+5thDKWJ2oODSJDc/VhrN07g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N6Far+h3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F9CC606A320;
	Wed, 16 Dec 2026 15:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N6Far+h3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9331D1F01565;
	Wed, 16 Dec 2026 15:42:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435768;
	bh=dVkzPAlKr20BZcGAYrHJHv+NBx2gk59/Lrl1d/uEm3U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N6Far+h34kLIYZtS2DvcWba8v4P4mzMBQL39a44/+YbB3sd8Np6ZwV9G5VDj5f+YT
	 t5kJkNpPi2WGs+JdD3M0c2um24l/OKWhAS7Qta5vp3ditt/E8P5/2ErVpspYisQdDH
	 kWRp6VZsGbeQKTQEXBDKP6yIVHeEJGePGw59tIFs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christian Loehle <christian.loehle@arm.com>,
	Amit Sunil Dhamne <amitsd@google.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>
Subject: [PATCH 7.3 0816/1124] power: supply: max77759: initialize registration, configurations
Date: Wed, 16 Dec 2026 15:49:17 +0100
Message-ID: <20261216145403.268926354@linuxfoundation.org>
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

From: Christian Loehle <christian.loehle@arm.com>

commit f49a9afecd6d55842dab3f9b0ccb702d49db6654 upstream.

Booting a Pixel 6 with CONFIG_INIT_STACK_NONE can oops in
internal_create_group() while probing the MAX77759 charger. The probe
only initializes fwnode and drv_data in its automatic power_supply_config.
The power-supply core copies the uninitialized attr_grp into dev->groups,
allowing sysfs to follow an invalid attribute-group pointer.
The local regulator_config is also only partly initialized. Its unused
init_data, regmap and ena_gpiod fields can be consumed by regulator core.
Parsing the device tree does not initialize all of these fields.

Zero-initialize them both configurations before used fields are
assigned.

Fixes: 70d7dd27f6dc ("power: supply: max77759: add charger driver")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Loehle <christian.loehle@arm.com>
Reviewed-by: Amit Sunil Dhamne <amitsd@google.com>
Link: https://patch.msgid.link/e93f0875-7350-4208-b91a-4aeda1fa7cd7@arm.com
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/power/supply/max77759_charger.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/power/supply/max77759_charger.c b/drivers/power/supply/max77759_charger.c
index 689fc733fa3f..f308db3f70bb 100644
--- a/drivers/power/supply/max77759_charger.c
+++ b/drivers/power/supply/max77759_charger.c
@@ -683,8 +683,8 @@ static void max_tcpci_unregister_psy_notifier(void *nb)
 
 static int max77759_charger_probe(struct platform_device *pdev)
 {
-	struct regulator_config chgin_otg_reg_cfg;
-	struct power_supply_config psy_cfg;
+	struct regulator_config chgin_otg_reg_cfg = {};
+	struct power_supply_config psy_cfg = {};
 	struct device *dev = &pdev->dev;
 	struct max77759_charger *chg;
 	int ret;
-- 
2.56.1



