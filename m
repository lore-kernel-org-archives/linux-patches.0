Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910910;
	b=Qlq2CgaMHvKMXPZ1mvhCwDp9HCVkZPPK5GZpKM1Qg89JcqISCWG9tnwkK9ZGDQUAuj+c
	 i0oe2bD9U/yhK0TPJVWMj36k0qfKbE1GWGx8frKw0IwpmvmIQ2J14LpvXnkCKurHDi5Nt
	 4JHL8wOxI2Grl6sUwZVGA3++4Ruw9IOXg7ZJcOxAMVT+4+WTtJVLRoED7ycxKuhuXI4SA
	 BL2J0IfnCDTHltsI93OrnNtEU1ruykGn2c0DioP+tvZHQraCBSEw6HQcY9Q1DA89fyQ+5
	 smtbb8MC5P39ISeirYKYKVkovmyTpt4py1ne+MbNDfMh4yqwF0SgwBsh2p2CQ8qblGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910910;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CixAgJbMN03kxu2yXyBpUED1ZPpzd1g1Gcmt+cLHM5s=;
	b=Wcd3g4Pb3wOm0kUiQvFtFFKKcs+aKsgRmYnTPlT0LGNMCJsDy2z2RAFHEByRy7y0amxy
	 3ODt7zcmw15/+a4/OhFrV4LqIBtn9m53W6fWEBnPM2AnpkvXw2MdKgTXaScmqC8kEpr04
	 Ynq3KO0R62dyv8BJHv+aQsWk3Ezcx5giFRhLFalENGQLweyadHHU/A4oN5dkoJte+67Cj
	 VcLx8hqLddo+QQzrjgwREDjeL3Iq5T2KW/lJ28jSE2tZW5PlpUn2+45H0OdEOWtpSM5Mw
	 IfXmYRpk7xod6cknATqPZZR0lolkLCqC92ugmQkv2MlM5JkKDAmA7O/cdmtJQXgfCfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0GkXgxgU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDCF606A31A;
	Thu, 10 Dec 2026 13:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0GkXgxgU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 779A81F0092B;
	Thu, 10 Dec 2026 13:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910909;
	bh=CixAgJbMN03kxu2yXyBpUED1ZPpzd1g1Gcmt+cLHM5s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0GkXgxgUvfxNPaxptAG5Xh6jusvx6Zsmdd5lUD1HlWNMo7uJlR5WU23Vrf+j15Uia
	 s0CkLZGARhGGmJccXihSJAPFjNOhAo2OEmJiXg4nIcmJTTu2d5Z0kanM4xiHCHOVuJ
	 CueUw/0+MZRVWeGlNLn32KJ/gvVqtiLug/y7kf7Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kory Maincent <kory.maincent@bootlin.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 243/509] net: pse-pd: tps23881: Fix reported power class
Date: Thu, 10 Dec 2026 14:36:30 +0100
Message-ID: <20261210134029.811245634@linuxfoundation.org>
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

From: Kory Maincent <kory.maincent@bootlin.com>

[ Upstream commit 239610a7f309e47667a86d2870367ab7395b3a7e ]

The driver reports an incorrect class for values above 4.

The power class read from the classification register is not 1:1
aligned with the IEEE 802.3 class value. Add a lookup table to report
the correct class.

Fixes: 7f076ce3f1733 ("net: pse-pd: tps23881: Add support for power limit and measurement features")
Signed-off-by: Kory Maincent <kory.maincent@bootlin.com>
Link: https://patch.msgid.link/20261123133420.708557-1-kory.maincent@bootlin.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/pse-pd/tps23881.c | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/drivers/net/pse-pd/tps23881.c b/drivers/net/pse-pd/tps23881.c
index 8a3bbd623412b..ac9a7687fa2cd 100644
--- a/drivers/net/pse-pd/tps23881.c
+++ b/drivers/net/pse-pd/tps23881.c
@@ -402,6 +402,25 @@ tps23881_pi_get_chan_current(struct tps23881_priv *priv, u8 chan)
 	return (int)tmp_64;
 }
 
+static int tps23881_class_table[] = {
+	0,
+	1,
+	2,
+	3,
+	4,
+	0,
+	0,
+	0,
+	5,
+	6,
+	7,
+	8,
+	4,
+	5,
+	0,
+	0,
+};
+
 static int tps23881_pi_get_pw_class(struct pse_controller_dev *pcdev,
 				    int id)
 {
@@ -416,7 +435,8 @@ static int tps23881_pi_get_pw_class(struct pse_controller_dev *pcdev,
 	if (ret < 0)
 		return ret;
 
-	return tps23881_calc_val(ret, chan, 4, 0x0f);
+	ret = tps23881_calc_val(ret, chan, 4, 0x0f);
+	return tps23881_class_table[ret];
 }
 
 static int
-- 
2.53.0



