Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914541;
	b=Un5DXOUvPirizHQO2WN7uHF1xfb/aBhNTWTv2f23viIfUStVNF6KoeLKigi4Ri8orSiT
	 KsplquNNKc95IqDCivhgE63TeKEug6+z7u753WgXZ2V2f6zcoOXWkaZBUF0O+MHqLtLh4
	 KEktwJIPyEc/a4dbwubqDnQTBi0MR3BpKW4/XudS8G8Lz3C8+kCxZlv1yww7Mdsa4dlov
	 ZMtak3UDKiSIrBmlBIh4bGDugZE1D0uUTXn7jaaEqVnBV5W17zWtXhc0+LIuxvRw0qMKT
	 rsvGGuECkZKFeKqnvPnkdtGx6xg55mcHcGQUss3hUEd756e+WehF9kVlaEeuA774eRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914541;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BeUf3Uh4BooXKUYIrcBOA+l6VYBLOJgw/UZmjMfomjI=;
	b=s7s/9xsOhDpxayfZv8GJhocSbJ97l8GLBD9fOqNGHAAg20TTl52heKopZaQfXa/N08rA
	 /VuxsZEGE6XOEqRkp+/8Ya/vFc2wd8gBmpujkhmqZBAUyOTgL7isT6laj2WOzpoNsv4bF
	 E46Ambvp5/pGkwMhucXUMN+TxNK2yVjx2wzEZeamdGLlPWL5yLygMcPjE11v+HhFzjdxm
	 GYBZJto+X496fi0t+sjiiRXrOTBTe44tSUYMaFDgRkaugGvmSrCw0kZCLD0o2NjuNMZOs
	 NLQe2LFCJtQkAml+sfeLW8GDcD6JjPA3VYikMgRiJKtaacqbR/Ws1xQHt8Y3tIH5mxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jbwrSMaF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E32CE606A32F;
	Thu, 10 Dec 2026 14:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jbwrSMaF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40ED91F00A04;
	Thu, 10 Dec 2026 14:55:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914540;
	bh=BeUf3Uh4BooXKUYIrcBOA+l6VYBLOJgw/UZmjMfomjI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jbwrSMaFBYnhXyCZmV3h+zzN9yRw4J1in5+T+rJeltKBCkQ3DybwqL7GkDIerN705
	 Tv9Z7OMExLfZoAqKuEMHrNcy/0lkmycrb7HffYKm0PNEy1p3cwT9RsRLZQKFVX0KcE
	 DRmUZFeuM9ViBJdCg8KOKjhwqamI/FN+JvkwUwNk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 267/592] watchdog: meson_gxbb_wdt: Set .owner = THIS_MODULE in watchdog_ops
Date: Thu, 10 Dec 2026 14:35:38 +0100
Message-ID: <20261210134039.257156261@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Ian Rogers <irogers@google.com>

[ Upstream commit 0e4eff5bace439028089f7b81ba9b59cc86a5b78 ]

watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
watchdog driver module from being unloaded while /dev/watchdog is open,
and watchdog_release() calls module_put(wdd->ops->owner). Because
try_module_get(NULL) succeeds without incrementing any module reference
count, omitting .owner = THIS_MODULE allows the module to be unloaded
while the watchdog character device is open.

Set .owner = THIS_MODULE in meson_gxbb_wdt_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: 683fa50f0e18 ("watchdog: Add Meson GXBB Watchdog Driver")
Signed-off-by: Ian Rogers <irogers@google.com>
Link: https://patch.msgid.link/20261130225410.98349-6-irogers@google.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/meson_gxbb_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/meson_gxbb_wdt.c b/drivers/watchdog/meson_gxbb_wdt.c
index a48622d11ad72..6dd36a2886992 100644
--- a/drivers/watchdog/meson_gxbb_wdt.c
+++ b/drivers/watchdog/meson_gxbb_wdt.c
@@ -107,6 +107,7 @@ static unsigned int meson_gxbb_wdt_get_timeleft(struct watchdog_device *wdt_dev)
 }
 
 static const struct watchdog_ops meson_gxbb_wdt_ops = {
+	.owner = THIS_MODULE,
 	.start = meson_gxbb_wdt_start,
 	.stop = meson_gxbb_wdt_stop,
 	.ping = meson_gxbb_wdt_ping,
-- 
2.53.0



