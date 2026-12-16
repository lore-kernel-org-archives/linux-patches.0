Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443502;
	b=FV7nIuGn7GVmToc7wGonpVtelVBV9c/MqiBJVLIs5PtaRQI2JwXWmFXZn0QS6moKM0at
	 CfNPwVq+/FnRUKiTMYRYA5YTvhqWG8wJ8ANedfa9afofePk5YTGzTQlFLgwAsRQjp7Jt0
	 D7Km6wnmp/6Q/3vVfpcaK2AowlrkzudNrhEAr1h7ZwK7F1RicKl5sAAmHyXJRA9cYj0bV
	 qtjA2zrYx7Zbi/FH9smLYBcCGmgx6zYIglYJAOzmQZm6OcQacX1yKPwt5WzpWaNjyDzOv
	 oSFVkHmYghwpG0sLxR+33ITZSXkwLsb2jt21+e0gZoRYoZdyNUBAuV79XqEZfzX6D6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443502;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7ImhuP+mC9F6vDvfev7MI2YI9gWt7pM6buwYnyFj7Sg=;
	b=IKAaUtgo9cdONb6FJBmsre//PQ5vF89HdoFzsMDao+lW5IZt5kX0VWsYBZhbxGG/KRD7
	 knPL4n8LFBMwHPOU4DvZbrdPj4IlM/8J8hNQzVqgjuIRcm0smFRLy8LIIsOXvvEq5FCz0
	 Uo39k+zBircGxnUhhZDIckyefsdP21q45RVKQTllBoe+HeJK+kqY1XkoKrUT0w/XJHcsB
	 ESl8/Bwzc1ymlca/v9GPLwIy92qKRXge6mantemAHU6LqFEgc/+Xbqu4HMqsatkbay+z+
	 x7bDyrQb23IhbKwXB86Fzxuw3vrnketj0YO/fu4IPO2qgZoS3iQaR7QQ9xHgbUzLloQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q3JvkLK3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6174606A31D;
	Wed, 16 Dec 2026 17:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q3JvkLK3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FA0C1F00936;
	Wed, 16 Dec 2026 17:51:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443501;
	bh=7ImhuP+mC9F6vDvfev7MI2YI9gWt7pM6buwYnyFj7Sg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q3JvkLK3haEZshiNJiwmtNyalXF6Qze3mxedYn9AKGk78q1WHHncg+ERoO0tNFAPD
	 Z2JDfkfQi2KI0pwVPeeFnjU8OJcN0vMC1NlxbvzJ2rNtrmqDyF1xVNKFn7nxEzcBR3
	 fKLrYOQDhfVqD2gg9JV4xt+XVdiMgj0NqEpq4QZY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Emerson Pinter <e@pinter.dev>,
	Niklas Cassel <cassel@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 370/631] ata: libata-core: Disable LPM on ST2000DM008-2FR102
Date: Wed, 16 Dec 2026 15:49:06 +0100
Message-ID: <20261216145303.896453041@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Niklas Cassel <cassel@kernel.org>

[ Upstream commit ba624ba88d9f5c3e2ace9bb6697dbeb05b2dbc44 ]

According to a user report, the ST2000DM008-2FR102 has problems with LPM.

Reported-by: Emerson Pinter <e@pinter.dev>
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=220693
Signed-off-by: Niklas Cassel <cassel@kernel.org>
Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
Stable-dep-of: eca06bf59235 ("ata: libata-core: Disable LPM on ADATA SU650 with firmware XD0R3C0F")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/ata/libata-core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/ata/libata-core.c b/drivers/ata/libata-core.c
index 4ad02f779b3be..2a3fad3d8cdd9 100644
--- a/drivers/ata/libata-core.c
+++ b/drivers/ata/libata-core.c
@@ -4169,6 +4169,9 @@ static const struct ata_dev_quirks_entry __ata_dev_quirks[] = {
 	{ "ST3320[68]13AS",	"SD1[5-9]",	ATA_QUIRK_NONCQ |
 						ATA_QUIRK_FIRMWARE_WARN },
 
+	/* Seagate disks with LPM issues */
+	{ "ST2000DM008-2FR102",	NULL,		ATA_QUIRK_NOLPM },
+
 	/* drives which fail FPDMA_AA activation (some may freeze afterwards)
 	   the ST disks also have LPM issues */
 	{ "ST1000LM024 HN-M101MBB", NULL,	ATA_QUIRK_BROKEN_FPDMA_AA |
-- 
2.53.0



