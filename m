Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379834;
	b=j3ysQi4rWrrzPGZBDNMNGKA/2BJu6+pu8UrhDeVcDw23VC/nYNAo0SOHRjjx1sJrNwrk
	 l4X5dZPpz+nbow47ZNcimn1+9X6mTLicjEgu2EWbyq7gOJV8M9ViGrHStB9NyMPuhYUF7
	 AxzH39SDp4Th9ByusEkCtz6nQogKuS+RcctzG9L061H9HSfHHKiYyQaM3euXWo6DiN0zT
	 MkDpOrpLZKFbLeWPNl7NXh1oCk80HullHKNta0npXkbioa5Q8gSHV69ipApfg4fpK/DhX
	 dHBLvWKMfmMIo88oyVVgw3aFY21Vu+r8XHCpxKUJslOzTbxEh0VhUuRyPX4oNNsZtaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379834;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A9jtHE5oGGc8NhoAeWTaZ8rCErJnjWyWbrkWp5LYQo4=;
	b=ESNVPq7puzsxuvrgLV4oMrfxw1P4k+ArsUPvrrF3XXxojG3v7j9kwOx0bVWT4SWiBqdN
	 I7OuljmJB6pWSgslq/1K87p4stGQI2HPELcsBl5CxlHs6J9CK5+N4aYzXmGlyydLk2UNn
	 uDS447fTwiFd58jFlTFMOFGKFrWDnoAi3mN7cmq0gRkdiDx/QF/kS2hs2if5wjT5EVyu9
	 sUpcZpxAy5skwA40Sd3Mz0RN+lxxQ2dEWzeJLmBlbJx6ZDFj3eLOstaQWzyIdcL9VJbUL
	 /bIaUcA0a2CO4u19qSmRqV70KitY+z1nuUXBEKuUc1Q4KrgvyuIuJoVvW5wzZGeHocA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=liM9qW9D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963F9606A32C;
	Fri,  4 Dec 2026 10:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=liM9qW9D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14C1B1F00933;
	Fri,  4 Dec 2026 10:23:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379834;
	bh=A9jtHE5oGGc8NhoAeWTaZ8rCErJnjWyWbrkWp5LYQo4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=liM9qW9DqrPg7vHMee9pjxQDTXVG/W2n6Zp2eEZSXZtgNMs49UKn9Q5AJ70WdEn6Z
	 h8li82jd9e2fFw4JRkUxuLol+sfqds78rdd4Evuy7eCD6KY/wlGo+224H6IVgQ1VfA
	 4ZLJOCSv3wAYvyydq0QbNpWS8FYX+XTFD+4c652s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 050/703] watchdog: rz: Discard pm_runtime_put() return values
Date: Fri,  4 Dec 2026 18:59:09 +0900
Message-ID: <20261204100628.986534913@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

[ Upstream commit f52defa7b830abbba6b26df503ca42c0b2f20abe ]

Failing a watchdog stop due to pm_runtime_put() returning a negative
value is not particularly useful.

Returning an error code from pm_runtime_put() merely means that it has
not queued up a work item to check whether or not the device can be
suspended and there are many perfectly valid situations in which that
can happen, like after writing "on" to the devices' runtime PM "control"
attribute in sysfs for one example.  It also happens when the kernel is
configured with CONFIG_PM unset.

Accordingly, update rzg2l_wdt_stop() and rzv2h_wdt_stop() to simply
discard the return value of pm_runtime_put().

This will facilitate a planned change of the pm_runtime_put() return
type to void in the future.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reviewed-by: Guenter Roeck <linux@roeck-us.net>
Link: https://patch.msgid.link/3340071.5fSG56mABF@rafael.j.wysocki
Stable-dep-of: ca800e625d18 ("watchdog: rzv2h: Use pm_runtime_put_sync()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/rzg2l_wdt.c | 4 +---
 drivers/watchdog/rzv2h_wdt.c | 4 +---
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/watchdog/rzg2l_wdt.c b/drivers/watchdog/rzg2l_wdt.c
index 1c9aa366d0a0e..509f9dffdacde 100644
--- a/drivers/watchdog/rzg2l_wdt.c
+++ b/drivers/watchdog/rzg2l_wdt.c
@@ -132,9 +132,7 @@ static int rzg2l_wdt_stop(struct watchdog_device *wdev)
 	if (ret)
 		return ret;
 
-	ret = pm_runtime_put(wdev->parent);
-	if (ret < 0)
-		return ret;
+	pm_runtime_put(wdev->parent);
 
 	return 0;
 }
diff --git a/drivers/watchdog/rzv2h_wdt.c b/drivers/watchdog/rzv2h_wdt.c
index a1698dc50acd6..83540dd9a37b6 100644
--- a/drivers/watchdog/rzv2h_wdt.c
+++ b/drivers/watchdog/rzv2h_wdt.c
@@ -174,9 +174,7 @@ static int rzv2h_wdt_stop(struct watchdog_device *wdev)
 	if (priv->of_data->wdtdcr)
 		rzt2h_wdt_wdtdcr_count_stop(priv);
 
-	ret = pm_runtime_put(wdev->parent);
-	if (ret < 0)
-		return ret;
+	pm_runtime_put(wdev->parent);
 
 	return 0;
 }
-- 
2.53.0



