Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869670;
	b=Q4TEcFuqzeEqF4ZjTiF4yY4LFmpqHpKA+WskbFiWWgBpo9+8Uzu0seRqAV8IBP2/4wj5
	 ozWFBG0k6wIlXCUv81KyD84qLHa+PTw79CLwFZZm41NBh1mYffYIou5FHrj4aYb6vNqi5
	 oVQFT7qDGawhJg/Oo0X2SilsN2SGc1I1jrFsIdgpT4JsOrIvD0Djj4wTE00ngf+wu0a0a
	 C8fPevd7d0Ddj/1WzospGRrEbnQo4H58CJN7MQNWEJVOeMqPlUGZWDpXPnVGcxhUouJB2
	 jarTLoMzaTdzcbIojxFJ6UF0IJ16mlKWFOFOyfmrK9ufwghT/X5KAWS4xBXF50L48LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869670;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=irxbwEWIlC1kxkGHhmR2PCXjCX/4N8LBHQf7gZY1JOI=;
	b=zk/sLBB52q3JiJDHY9btPiqKv/8a6xitnQSpvdNgibVSaMF1DZpr7YCZN10VJI0fLzMU
	 wN7Hh0FgGrPzJQCoWnQtc8VI1G4nDcrCAO9bsqOSJR7m/fU51GCoGK7IINfoVTmZF8myE
	 RDYb9Br2SvonWhAaFQbk5MVNVkMOCbfHLK0j56/aU9+LuPDGwZSZ2x2NnmI1K22cqA3U6
	 X93oM6GFL6XQrNucGzwkl4E0uwqUYefsEs020JSfM6E32Oft80XrxPvB1JcZOz0dkpaHx
	 FnSh7qkvO3QOS/J5M8vH7pDU/IXZvqsObVfjT3CHy4dm6dyM51wtdUAGSSFmghz4v4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="vj3LoK/0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BCA606A31A;
	Mon, 21 Dec 2026 16:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vj3LoK/0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C38111F000D9;
	Mon, 21 Dec 2026 16:14:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869670;
	bh=irxbwEWIlC1kxkGHhmR2PCXjCX/4N8LBHQf7gZY1JOI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vj3LoK/0YvYIbg2SDO7mBEi8urs/jkAkQugldjb1xPdoY6jyvQDDwYuR/sDWZhymQ
	 Cu2eSq2FzIjEsV8cJ4pg7evkMF3VSdkca0SAPhASxM4HQ3g+DpHdJIlJQ9M5Q2n49b
	 i0tarEtecMwsAUYxGc0hsU08a8EhZVgSbpzp1OI0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	eraleexxx@gmail.com,
	Syed Saba Kareem <Syed.SabaKareem@amd.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 084/336] ASoC: amd: yc: Add DMI entry for HP 255R G10 laptop
Date: Mon, 21 Dec 2026 16:50:25 +0100
Message-ID: <20261221155105.283783240@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Syed Saba Kareem <Syed.SabaKareem@amd.com>

[ Upstream commit 00aef6b609bf231b4213704b602250ca53f95897 ]

The HP 255R G10 laptop has an internal DMIC connected
to the AMD ACP6x audio coprocessor.
Add a DMI quirk entry so the internal microphone is
properly detected on this model.

Reported-by: eraleexxx@gmail.com
Signed-off-by: Syed Saba Kareem <Syed.SabaKareem@amd.com>
Link: https://patch.msgid.link/20260901102338.26403-1-syed.sabakareem@amd.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/amd/yc/acp6x-mach.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
index 686c03cbd3fd7..9012ebb4c8bd1 100644
--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -829,6 +829,13 @@ static const struct dmi_system_id yc_acp_quirk_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "Thin A15 B7VE"),
 		}
 	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "Hewlett-Packard"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "HP 255R 15.6 inch G10 Notebook PC"),
+		}
+	},
 	{}
 };
 
-- 
2.53.0



