Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912178;
	b=hU9oHfaKrB3WhdDEX6ZjbJWDjwM8gybRbv7ZHJIlHJQaR4QicT945cobIEDHplVf20UN
	 BdIsZH/fPAlSeehuJaHdngw7hMfvqo9a+0MgRaHZhuG8imr/xF0qzPLBUvQJr7HqfxdfZ
	 DnqqlUsv53F0XBvrLMQjXXqZFnRYkvrMLzVY4RLk1ouGitQXOUo7Vbar9MhEcGcFvnXKG
	 H+23dj1ovS4BowywbNyRWagnSxmiRvEtjPyEPnw7fcpwhabc8e7boJt6kOYVmVBlm1PI4
	 PzNACMA0phVDzlR0OWANZYlFcOiRUywSLzKgSrQ/1tV4PgOPQMrPvGgZ9oJmEby8iDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912178;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zBUFe/xe7IMiGgbvBGUQzxVLrvfjyFYAPPD59AhwgEM=;
	b=NdXKWp0i1lL28gIckiK4S1af43hi6hLADd4WdbX9+OmNijoROS/yd+Hvwyj58ZXBN8oi
	 +OksSHhQN1V/9iwzvzOSj+5p1as019PVhSgYy2EJOe3PmH3C619Xmw/mmkMncPVpHzTtg
	 mZobmiNn+NP7pzjW0Sx0CTmN0OHQ+60V7DHYGwwZVACYu/Due2/DZtvKsvZmo1D1pGjYA
	 Gt/O2ouImPXcK4jjk9JJxYwOH2qNx+sbVTueD4c/QYhdky4mVjkb/1YfKKOkBu/MFz7OZ
	 vTEGoiLoOkDMZI0lNvOzKxBehEhGND4y/ckNywCBP56K0q7Iw1YlEFLTC8uHs3Ib1dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tQSucFrS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FCE606A31A;
	Thu, 10 Dec 2026 14:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tQSucFrS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9B461F00A04;
	Thu, 10 Dec 2026 14:16:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912178;
	bh=zBUFe/xe7IMiGgbvBGUQzxVLrvfjyFYAPPD59AhwgEM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tQSucFrSURKJ4zyjYoh74ryT+uXiF+OVnDcG5p1z3zxLHHGoYL1k73cRDyvFcr+Dt
	 bqVaZC3Xd7qNEUzyZMSVqKRt6O0L1Ap/cMcb87DOHjHZgnq/UxL1bh+VwWsMTfUB9r
	 Re7y9hFlQbmaxTK9iIs8zBqVzeVPUkRag3QUo8Xg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kory Maincent <kory.maincent@bootlin.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 221/588] net: pse-pd: tps23881: Fix reported power class
Date: Thu, 10 Dec 2026 14:34:53 +0100
Message-ID: <20261210134037.783604488@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index b724b222ab44c..06b7c452bd485 100644
--- a/drivers/net/pse-pd/tps23881.c
+++ b/drivers/net/pse-pd/tps23881.c
@@ -404,6 +404,25 @@ tps23881_pi_get_chan_current(struct tps23881_priv *priv, u8 chan)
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
@@ -418,7 +437,8 @@ static int tps23881_pi_get_pw_class(struct pse_controller_dev *pcdev,
 	if (ret < 0)
 		return ret;
 
-	return tps23881_calc_val(ret, chan, 4, 0x0f);
+	ret = tps23881_calc_val(ret, chan, 4, 0x0f);
+	return tps23881_class_table[ret];
 }
 
 static int
-- 
2.53.0



