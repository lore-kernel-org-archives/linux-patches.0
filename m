Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436997;
	b=Y9W2dda2zDElAYEzAzOf4kUELUPzgvQgS/IYPAtz0mpik9QWspLRdmo8mNaNPfFG7rrY
	 /YlDhE02BB/lD6uWIzaZ818wF+v0SSv8WjBr5ulwfjbPkXirKRkcUsMWvBk9fPpTM4XU/
	 G33Fi4KLII8AUag8lObQfaelC30ghqWqHWLv77aR+0jb+fHbyCwJ1pbtuyc7nPXHKsAle
	 5ubmz5VR/6QG9MAcyEOzQBzLnWQmWoJYDjbCLLpDXQt59FSAqJ7mbpC7N15uiLpM7FJDH
	 RkmDCjA2p8b6IwWK9yf6p7g7r1zpAwLdnBRVlAR5miB7BuJBgMgHzJzsyaFI22y1+ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436997;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F+mKWz+lLIULePPIJkmsABLya7RXbFN4dMV+HZeT8PA=;
	b=YSYrrEV5ZXjXppo8nGRLJk9SU8kOzcgPzeIfi6htK+q2O3H7uVWjmyoss5A4LejL/8E9
	 EzdUd9BhlVKF3jjhtcyWrxJEvltlLreosHsu2K8VQqnzJHdq5RKcJQel34Ik9RqvSmyql
	 sY6B7V7uNd8nFUxa7bQV1aLajkdVvzPn7k4FD34WnVey6yfAPm2Rn8MC0qLmmMA/aCTLP
	 eypqD6oSrrqKkcMgt4oPxLRpHh0wSOIXSNRmcNAPCgB43D+zco5uZwxc7sTTW2UTMU5vB
	 31Z4ylMz2IyMl/Hj9VhDDaELQLq3lmtS9tR4+TN6/PmUAYm+CpdDL2YVX2DtbcrDN+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Sp+/q0f2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E58606A320;
	Wed, 16 Dec 2026 16:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Sp+/q0f2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7DD21F01565;
	Wed, 16 Dec 2026 16:03:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436997;
	bh=F+mKWz+lLIULePPIJkmsABLya7RXbFN4dMV+HZeT8PA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Sp+/q0f2qsib7tg59uE3yz4XTqm9VBVcJyoKpqLtBpUrN3lQ1+yt5mJu5WdtO5KXH
	 5Z3Gs6yuVRUiPw8Cp5DTkDzRBW4lW1jYCsnHj/EOym6kQZf+bvbpSi23o04rheqitl
	 dY4OomPRGOWWHonTOFowZ59Yz+WUtmVajIQm06Vc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 132/986] net: pse-pd: tps23881: Fix FOLDBACK register access width
Date: Wed, 16 Dec 2026 15:39:51 +0100
Message-ID: <20261216145332.757714485@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>

[ Upstream commit 6112b393442dd7ed81e32050d4d7c7a4d0a0012d ]

The register map is configured for 16-bit accesses, but the FOLDBACK
register was read and written with 8-bit accesses. All other registers
use 16-bit accesses, except for the accesses done during firmware
loading and boot configuration.

Fix the FOLDBACK register access to use 16-bit reads and writes as
well.

Without this fix, setting power limit on ports 4 to 7 may not work
properly.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
Fixes: 7f076ce3f1733 ("net: pse-pd: tps23881: Add support for power limit and measurement features")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-200958a2-c64a-48bf-b1f6-1584a6f2b35d
Link: https://patch.msgid.link/20261203144455.473477-1-kory.maincent@bootlin.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/pse-pd/tps23881.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
index 06b7c452bd485..b2896a24f9d39 100644
--- a/drivers/net/pse-pd/tps23881.c
+++ b/drivers/net/pse-pd/tps23881.c
@@ -169,7 +169,7 @@ static int tps23881_pi_enable_manual_pol(struct tps23881_priv *priv, int id)
 	u8 chan;
 	u16 val;
 
-	ret = i2c_smbus_read_byte_data(client, TPS23881_REG_FOLDBACK);
+	ret = i2c_smbus_read_word_data(client, TPS23881_REG_FOLDBACK);
 	if (ret < 0)
 		return ret;
 
@@ -179,7 +179,7 @@ static int tps23881_pi_enable_manual_pol(struct tps23881_priv *priv, int id)
 	 */
 	chan = priv->port[id].chan[0];
 	val = tps23881_set_val(ret, chan, 0, BIT(chan % 4), BIT(chan % 4));
-	return i2c_smbus_write_byte_data(client, TPS23881_REG_FOLDBACK, val);
+	return i2c_smbus_write_word_data(client, TPS23881_REG_FOLDBACK, val);
 }
 
 static int tps23881_pi_enable(struct pse_controller_dev *pcdev, int id)
-- 
2.53.0



