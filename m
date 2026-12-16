Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440006;
	b=ILEZ6K7sR4qWSv/jDfHOKxwh9qa4GgQ+0riHT+49fcrPV44Y4PRW2GN1cdOFXD+RpxUg
	 mg84ei/vwNAwtrTa1V2nPVBfXwy1qUs6GzKvHctYRJD8JAmIT4qRew0TY2Od65TY8pI7l
	 08RxlwyAz8e7RXmBcfPl4AMQEq2BXoR+tdkC8KpBhhODSJgSApJcG0CD2WUloNIgEr6va
	 RwtNVU1g3LbtTpeerdUu8Oj5QYUdDBRD+LJNk7y4pCF1rymgVTSZV6U0t81wgsQLEQKdK
	 DLLP6n3Xs5/L/Nw5iP1k3rpzLiWYqCPOE8lJCRnolFKGn2JOAOKieEk1dvz3k0jicLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440006;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B6HhpVZmBv4K+o6LmddzqqKENdx597FdH7ovgjA91Yo=;
	b=pEQm9lMM7qSDdUm782Bjudv6tCyYfbTFLiOJDMopErTu/6AcZTK18r/cmawKxRaeiisK
	 D7zOgQZVFG3xDCVAhAaNrSHLEikqbJ3QsidnSPMB2c88WnXU4v3Omc3z3jCxWqHj45BF0
	 iwOw6VB2JeVjTHK0P63R13kMhaPYY6V8BXm07tD88n6d/KKHCb9SMY3mbpiDSmGQHXixB
	 nzTyxk+y6Du/Np2+pLn9wwtq+SZCmVX2z4nNVfrsy33APDfKxwhzfgN0d7ZXugUeINjGa
	 novqqbEZynBC+H8SYGApXVM7c/zT/+gZ/4jgpVfUMXUcU9tIbWX8iGIql1RW/+cAeaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fzlZnTjU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE70606A31D;
	Wed, 16 Dec 2026 16:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fzlZnTjU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F3371F00936;
	Wed, 16 Dec 2026 16:53:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440005;
	bh=B6HhpVZmBv4K+o6LmddzqqKENdx597FdH7ovgjA91Yo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fzlZnTjUvRzuk+xRja2C4lLFzkIq5dUnEq04IaX6J3kwu1KBSLdrh1wwsci3senT3
	 hUn9lALvCQKzEc5FCwrVFMwoWuMqGked3u/deJD8ko8H9F7slIOutlyHknJ6v0ORyX
	 3/e4D0FObvPls2wBkhfjKvRqjAbwr8sxxa0NDzO8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dom Rodriguez <shymega@shymega.org.uk>,
	Cryolitia PukNgae <cryolitia@uniontech.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 899/986] hwmon: (gpd-fan) Allow forcing the Duo board quirk
Date: Wed, 16 Dec 2026 15:52:38 +0100
Message-ID: <20261216145350.514535031@linuxfoundation.org>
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

From: Cryolitia PukNgae <cryolitia@uniontech.com>

[ Upstream commit 9f86f7570d6ea8c493b01521cb75e509972eb3a3 ]

The GPD Duo board data is not listed in gpd_module_drvdata, so the
gpd_fan_board parameter cannot select its quirk explicitly.

Add the missing entry.

Reported-by: Dom Rodriguez <shymega@shymega.org.uk>
Fixes: 0ab88e239439 ("hwmon: add GPD devices sensor driver")
Cc: stable@vger.kernel.org
Link: https://github.com/Cryolitia/gpd-fan-driver/issues/27
Signed-off-by: Cryolitia PukNgae <cryolitia@uniontech.com>
Link: https://patch.msgid.link/20261210-gpd-v1-1-299f1027eeec@uniontech.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
[ sashal: Adjusted the patch context for the missing Micro PC 2 entry in gpd_module_drvdata. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/gpd-fan.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/hwmon/gpd-fan.c
+++ b/drivers/hwmon/gpd-fan.c
@@ -219,7 +219,8 @@ static const struct dmi_system_id dmi_ta
 };
 
 static const struct gpd_fan_drvdata *gpd_module_drvdata[] = {
-	&gpd_win_mini_drvdata, &gpd_win4_drvdata, &gpd_wm2_drvdata, NULL
+	&gpd_win_mini_drvdata, &gpd_win4_drvdata, &gpd_wm2_drvdata,
+	&gpd_duo_drvdata, NULL
 };
 
 // Helper functions to handle EC read/write


