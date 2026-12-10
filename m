Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915948;
	b=dzALkKqYlNfDdEbN2/xsUR1mbpQYk7rZNNAZvAPhtIb6ikOOmcZq8nsPWqG8uM4q2vHn
	 aLYPS8E05WJaFUX22uPWo+4pqxh7X4OkGqLx2nOGYMe3zcFKBAvnpNRDPyX502RLsly6a
	 wEJ8z33RoDYkT9tyO4tNq5t75Ieudvx04VesYIc3Rj62ba9la7LWOfDonWokoANdyvh1Y
	 a6GCjZheWWqZOdvH+x+rY7c+wtFOjModNxFgyjs+m3Bt8+r0iEBqlEWpsNqDRtn9KM+rt
	 ov5HQFmEmGyPxRbXPu1ewDpabbkbrAuetRkhAE9lj8WAzGPdH4YZE4wK81QBahTO5Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915948;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E1vkrCC1A2gbOcU7SFU+bHC3chJkgajRt+ZHx3w+nio=;
	b=sPHE/UArIMJ2lCI5hkISdgzKpC7ub81m56Atp2qgybmTwaP8vGryQN3YPcRdwqAE1Sg2
	 G8Z42wCXs3eC8j28WLvmrfUQINki9YNoPx4qKHovwfUk0XVbJPs5TrTB+oQucUvnE2QYm
	 JZ2u85G8sKHPv6wGhYUClXulGHRPNcve+nWcBdRdzuOQRG4x0d6qYopmZsCxidpfyWePX
	 mRbKPZrQ4EwcpO1tHqWw2XeFAoCetgF5D47NLCpzR4UA19JvBRY8ibDnnyfdZAjXy33Za
	 DY80mmh7GlR+kvGKPTxjfaAtw1dVZE6OGux40909Rgib2lndGWKXn/tigoAZfnQGsDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="cO/etFqr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D207606A31A;
	Thu, 10 Dec 2026 15:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cO/etFqr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A03481F00936;
	Thu, 10 Dec 2026 15:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915948;
	bh=E1vkrCC1A2gbOcU7SFU+bHC3chJkgajRt+ZHx3w+nio=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cO/etFqrqVSbGDQM2/HoXg85qHSM/WEiu4+TpddrwNjLk9ONiOotA/7KGfckZBLcm
	 qHr/HVI/kCZ5W9oghBjcovGMniTkkeMTXY8fURrlzo7sEx/eZNqQbx0dO3pFfT6k1d
	 TcBGjt1PRqJWOipN1lEa+F1iRJ0z2OpPiiLh3dAc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 209/502] watchdog: ebc-c384_wdt: Set .owner = THIS_MODULE in watchdog_ops
Date: Thu, 10 Dec 2026 14:35:57 +0100
Message-ID: <20261210134028.757750789@linuxfoundation.org>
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

[ Upstream commit b00c038c67ae4b3ca4446f64fba32f9342748157 ]

watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
watchdog driver module from being unloaded while /dev/watchdog is open,
and watchdog_release() calls module_put(wdd->ops->owner). Because
try_module_get(NULL) succeeds without incrementing any module reference
count, omitting .owner = THIS_MODULE allows the module to be unloaded
while the watchdog character device is open.

Set .owner = THIS_MODULE in ebc_c384_wdt_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: c36a483d8007 ("watchdog: Add watchdog timer support for the WinSystems EBC-C384")
Signed-off-by: Ian Rogers <irogers@google.com>
Link: https://patch.msgid.link/20261130225410.98349-4-irogers@google.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/ebc-c384_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/ebc-c384_wdt.c b/drivers/watchdog/ebc-c384_wdt.c
index 8ef4b0df3855f..94826112b8c5c 100644
--- a/drivers/watchdog/ebc-c384_wdt.c
+++ b/drivers/watchdog/ebc-c384_wdt.c
@@ -77,6 +77,7 @@ static int ebc_c384_wdt_set_timeout(struct watchdog_device *wdev, unsigned t)
 }
 
 static const struct watchdog_ops ebc_c384_wdt_ops = {
+	.owner = THIS_MODULE,
 	.start = ebc_c384_wdt_start,
 	.stop = ebc_c384_wdt_stop,
 	.set_timeout = ebc_c384_wdt_set_timeout
-- 
2.53.0



