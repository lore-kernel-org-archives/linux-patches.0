Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912293;
	b=U1kD6u/DIX+vvfxMjcJfiUHgSLzU8pG6/xc7PFNXNaRIuffuUzaPo2hBJNfNnLdiKxoM
	 RgWdRgndNmW+EFgJvmjHqx/vFI3TNeNDQxUrBNpzf2kB1T0zk6g7/gBI+veJzWecy3bmg
	 lAqe9OSXU5ZP8+YO4a8C/5ZBirkfsh3zNaP0R1iV237ecFzfmOSM6zhmCG7W1DSZ+Ryba
	 19pgIUu3zglE1eBku7s6XniGs1HQmw55hgkRkx185ojkJVtj/ljZ9nPclGLtwZGYGDRh5
	 iPvh4g1jslVSwntGOGa9I72mh+uny6ECRyR5effdg/BE+OAkmtMvxGovGtvhtZnCRxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912293;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5u9cNVxuUMiLv03Ds1RBX3BLOTNARa1D19NSLEZVIEo=;
	b=bbJ15VaQYRVxHSfwf/MZWA0lE98zLt6RIVBTMk0pyf8omkk+ynibdUBDeKp7O/JGTGds
	 7o0xeRXvBvWb/3w3XXl+WX9pmsOi49ixSiia7zGn3gTDkIHKVv6gvTFZl/OSB7I46DNHj
	 NstdnaDwkv2pGsapD4s4CAKZPZ+PYxg8H76t7YxoS8LG7kcK8vhLRUab3bXnzptazqr52
	 PVvESZNzbJak9JoyrW9hkcgjBwKuphcIEV/NtRQPciaxJh8Jyc+x2FSjjRyRWtKsipYwd
	 0Gg3XNUD0jVJNGAJIikHvIPD+ovgBIuZnkct8vtniLXyIRXqXgoqaFQtZ84GWcm3gkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=edkedgA1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3094A606A31D;
	Thu, 10 Dec 2026 14:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=edkedgA1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 821DE1F0092B;
	Thu, 10 Dec 2026 14:18:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912293;
	bh=5u9cNVxuUMiLv03Ds1RBX3BLOTNARa1D19NSLEZVIEo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=edkedgA13AEDNwlmjyXS8qOlVbC4SOKXq38+bBRfTNTgABg+zOHCjQ8Z4zdyETIJ+
	 7AtrIAJpv7m1ajS3W2RL162a7D2+eO6KPR1YH2ZMHAVGkNYZYt7Zsn2cpxgGV7LEup
	 k00QWBsOfEYvmwcLjj5zS2FavxYwoV/ccmy0Cwk0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 262/588] watchdog: max77620: Set .owner = THIS_MODULE in watchdog_ops
Date: Thu, 10 Dec 2026 14:35:34 +0100
Message-ID: <20261210134038.837773412@linuxfoundation.org>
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

From: Ian Rogers <irogers@google.com>

[ Upstream commit 169059a389b5b49d4524f9bdb5caad2005843ffe ]

watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
watchdog driver module from being unloaded while /dev/watchdog is open,
and watchdog_release() calls module_put(wdd->ops->owner). Because
try_module_get(NULL) succeeds without incrementing any module reference
count, omitting .owner = THIS_MODULE allows the module to be unloaded
while the watchdog character device is open.

Set .owner = THIS_MODULE in max77620_wdt_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: ff3bb2f5c3cd ("watchdog: max77620: Add support for watchdog timer")
Signed-off-by: Ian Rogers <irogers@google.com>
Link: https://patch.msgid.link/20261130225410.98349-5-irogers@google.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/max77620_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/max77620_wdt.c b/drivers/watchdog/max77620_wdt.c
index d3ced783a5f4d..e723cb3ca510c 100644
--- a/drivers/watchdog/max77620_wdt.c
+++ b/drivers/watchdog/max77620_wdt.c
@@ -148,6 +148,7 @@ static const struct watchdog_info max77620_wdt_info = {
 };
 
 static const struct watchdog_ops max77620_wdt_ops = {
+	.owner		= THIS_MODULE,
 	.start		= max77620_wdt_start,
 	.stop		= max77620_wdt_stop,
 	.ping		= max77620_wdt_ping,
-- 
2.53.0



