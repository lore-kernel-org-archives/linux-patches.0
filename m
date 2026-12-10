Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914447;
	b=pVO1kUKG0CthCMhorbH1vMn+fUPsJWvzb5BehW74QXrQ5bAcqO1CFPoaGcWXaPtMcHpb
	 JF8cwQbCdf3VVyIoJok6FVUSfF9ybIbFHyYx4gxgthA+jf97in7CV3sb1SPAukrhgflw8
	 YijDq98VnsbekKdCuJLuU8bGiuw0aOon+OeuZpB6+7YbW5wRe3cekSd+nRULJljmZX0Ec
	 trhQOKb7sX74OfTYChYAbHTGMGcEqFatN3IqZ81R/1zU8EdVr0ZUODBk182J1dPFbC0iz
	 KC0PPewG1c5C7RHlkLiRqYpChET3p04tyB2i1n1/vAUPsv/tJK9k2JzsPaHTO4Dpdfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914447;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5BeBW+Bozf29xRVRnfrkTzzMItGwg9hRBnqpPcZrv5E=;
	b=j+/AbAd3mpzvpn+7g42Z+naTME2iq8ozaf+I8wQzWA/MGFRGDhQ0aMjEUB9cblIpQsfg
	 H5bSKdvm2dMykAB4/kvPQD+KvNyPVg2LyGZwkgp9x7WrKoMwsZ6rpK+5/h9mqj3YPMVoT
	 IEAQ3N//uya3L9GYBHykuqtQvfUaZ4drm/XVkVtkvUqw9rhrkqx/LTE2SUgVpkBN4dbtq
	 Q8sq9qiYtyeZ+K1fSHSaRVtiQugQ9N5NVs1jiDIFl8al/GBnS9DX/zlSmLkff2VMpKqAf
	 YBPYzONJ9WdqyBp1G7mSx+5dVvdnqrjIy9rpbTWqW20MlNfql1/P+10fdNHXvsB/7wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zmbbVK8h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1D2606A31A;
	Thu, 10 Dec 2026 14:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zmbbVK8h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4989B1F0092B;
	Thu, 10 Dec 2026 14:54:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914446;
	bh=5BeBW+Bozf29xRVRnfrkTzzMItGwg9hRBnqpPcZrv5E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zmbbVK8hSAj/mfrgPI5kT5H2mPqSHMcQP2OjklTBWjzBp575gmSZNk6p4sRoVMLDH
	 ZR1tBdZwg46rzZJsiRDXq7Y6VYN5C1JMicXv0dnjLlxnavyZ655i4mryTFsC5NrsIQ
	 fhYpoYX9PT9y8paeVekKuGDjuSXXdMMbjSXQLn20=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 264/592] watchdog: bd96801_wdt: Set .owner = THIS_MODULE in watchdog_ops
Date: Thu, 10 Dec 2026 14:35:35 +0100
Message-ID: <20261210134039.184866615@linuxfoundation.org>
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

[ Upstream commit cfd50f48288e3f4373ce3374e1febdeb63d81551 ]

watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
watchdog driver module from being unloaded while /dev/watchdog is open,
and watchdog_release() calls module_put(wdd->ops->owner). Because
try_module_get(NULL) succeeds without incrementing any module reference
count, omitting .owner = THIS_MODULE allows the module to be unloaded
while the watchdog character device is open.

Set .owner = THIS_MODULE in bd96801_wdt_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: 09dad69757b6 ("watchdog: ROHM BD96801 PMIC WDG driver")
Signed-off-by: Ian Rogers <irogers@google.com>
Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
Link: https://patch.msgid.link/20261130225410.98349-3-irogers@google.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/bd96801_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/bd96801_wdt.c b/drivers/watchdog/bd96801_wdt.c
index a25b7cf1488b2..ce74089d792ed 100644
--- a/drivers/watchdog/bd96801_wdt.c
+++ b/drivers/watchdog/bd96801_wdt.c
@@ -94,6 +94,7 @@ static const struct watchdog_info bd96801_wdt_info = {
 };
 
 static const struct watchdog_ops bd96801_wdt_ops = {
+	.owner		= THIS_MODULE,
 	.start		= bd96801_wdt_start,
 	.stop		= bd96801_wdt_stop,
 	.ping		= bd96801_wdt_ping,
-- 
2.53.0



