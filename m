Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915954;
	b=scbg83F7v9G/YQqYQ2CnsBp05+zOatvA+scu65NxAu1req4Cu31ZDrFOCzArcBlCxZCs
	 HUt1+M976jAB+aIeKOaQ+YcJynaeDkPibQ/4V214GQyzgwtg0ErELRNJDU94Mwr5Wk55l
	 swNsOC6H58fam21kMLQ5IWdGyUffSX9mVzHnlmvqup4q9XtkB421WxINOGn0OEEM08wv8
	 HgYCTOtiHY/bSMl1bqVCpOXEEhuz27StftklXNpwCMzbch82XF32rKHSf7v6djnH3gcuX
	 WLTMQF7C215UkD2Nw+wEH3FIeeWFPA1DGlyTmn03G3JwkViR7WLKfBic1vAlW4BcUFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915954;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6T4KN3LrggVZZPCHEM+Eunm5IdKWufnP3n5UKVdIBWw=;
	b=jbHvWF/Rd94pluMufbB14hP23KzGTwXzLPjVNkhO4O3HyK0bbT6B6rp8zMGxw71giAHw
	 62S1LhJWv8xCPXlFtKGtWRkO4n0C7LPB8TBs76J2nYeqZy5zEf7xJas4hoUQ8yir/ipVG
	 o07/KU9ljAk8qb1n3WnGAgimoTV6/gmgQCMTiFqNA7wA2Q0y3yfH4xNU8UWbE/W4bdCIx
	 FcY18TazctCYfiaYMac865bgdSTz87NS8eGZtfyVrmRxSFNCnikas8UR6I6jNqmEOdUf1
	 iwfE46ruHr+f0ksHD2TzqjHuRYvSd0cjnocmEDagHx62FZ/DK+u/g+O87ZE1EBZsdIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WLv0cy1h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D9A606A329;
	Thu, 10 Dec 2026 15:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WLv0cy1h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77F5F1F0092B;
	Thu, 10 Dec 2026 15:19:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915954;
	bh=6T4KN3LrggVZZPCHEM+Eunm5IdKWufnP3n5UKVdIBWw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WLv0cy1hxkEUBaJtdPT4r1YFe3Pq0i12wQLixy+b1cykvydYGHHqYrfYotUMpyJFr
	 bQOkevp2G3CW6gPejrWkWOa9Tw1KRrZBLHvc8D+8AM2Ilwoqf11o1axANqOpSSuPCR
	 78zUvAMFuWRu6BdU7vV3cImsU3+B5+k9AFm9G3mE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 211/502] watchdog: meson_gxbb_wdt: Set .owner = THIS_MODULE in watchdog_ops
Date: Thu, 10 Dec 2026 14:35:59 +0100
Message-ID: <20261210134028.812497571@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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



