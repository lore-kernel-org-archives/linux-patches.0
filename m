Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433763;
	b=0pWE41CqSz03NgFrr92xkz4KyuXCoNiuoRnVpsTQZMKVImnenfOIe56T/XiHY63BJJWY
	 TRPVmAqZurw32xEt7NSxAX79hkxY641bmd41hWHMUSSKwhLEj4IqFnjdAD/qZ5v1bvVOp
	 1OQXEJt14cnW5zZLyyM12FeLoo/bTCJVq3ZQtzal35UR4Tp3oGXuvVf3EQm7Zc+JfTjgb
	 AvNFWZpHyxhKHZlFpsp3ost2561SKkrxkKdxNmslNvAeJe8x4yHnZO1l00bIhTKqGXOPn
	 8w8Wh3vsFHo4Baisdkt5HN0Vg8yZFTKoDLrzxXfB9P0rR4BS6QsOkjKEsuoGOU0Nd/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433763;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f/ylk6/Zw4eEFEtJd5TjZtqrqG5ceuyNyNLX90FzT1w=;
	b=bKk6WyH+k19Dw/Vkg3+fu+XqsZLoTT0ysBqJtSHiBznSyYp0jUWkLRRP/qV0Wpjz2ptY
	 RqSG0FbI3QN7GEwt7YWzoWBx/ZQXOu/ejVPQl2tEtRqPL646RnZCC94+5YAAZexGV6fA8
	 FJRSmIV+osWwga4AfCXC30zkYEi102m5yhlRy/LHHEk+/eaFzOWf88W+nawgncsuznUR7
	 wpsNG0UWEjkN+j0lOtmMSLpsoTid14iaJHcajgV0iLrKqEiE5De82j/bnWE2XG9FPIq0w
	 QnHId64cuAbRuJ622wTBYWMGzt0ehOyAnFm3FbuE/uu74Ab++EdRwrml6gPqHSMrUIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SGHMTz0R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C6FA606A320;
	Wed, 16 Dec 2026 15:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SGHMTz0R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F98D1F00936;
	Wed, 16 Dec 2026 15:09:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433762;
	bh=f/ylk6/Zw4eEFEtJd5TjZtqrqG5ceuyNyNLX90FzT1w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SGHMTz0Rn5o+Vym5TbTS7OELyu4awce65HLn5BE23VJ+joQQAw8mQqN7V0rLmGVPF
	 femFcSx4Y+KfODTKKs/TKQMKprjeQhMSWlCkMzJ8H6qIIQEKBHOnabtPjtx05MY4ET
	 dgyy9l5iNL4NRAvibOCQXj+4KkR/TcBgrvmsy9sY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0319/1124] nvdimm/namespace: Nest mapping locks under the bus lock
Date: Wed, 16 Dec 2026 15:41:00 +0100
Message-ID: <20261216145350.441280595@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Dave Jiang <dave.jiang@intel.com>

[ Upstream commit 5a277aa7eb4d4f1f05534d6c3dcb1a9fa4f6b8f2 ]

create_namespaces() takes every mapping lock in a region with
mutex_lock_nested() and uses the mapping index as the subclass. Lockdep
supports only 8 subclasses. A region with more mappings, such as a
12-way CXL pmem region, triggers:

  DEBUG_LOCKS_WARN_ON(subclass >= MAX_LOCKDEP_SUBCLASSES)

and lockdep turns itself off.

The caller holds the nvdimm bus reconfig_mutex. Take the mapping locks
with mutex_lock_nest_lock() under that lock instead. Lockdep then
tracks any number of mapping locks.

Fixes: ae8219f186d8 ("libnvdimm, label: convert label tracking to a linked list")
Signed-off-by: Dave Jiang <dave.jiang@intel.com>
Tested-by: Alison Schofield <alison.schofield@intel.com>
Reviewed-by: Alison Schofield <alison.schofield@intel.com>
Link: https://patch.msgid.link/20261117223116.3478672-1-dave.jiang@intel.com
Signed-off-by: Alison Schofield <alison.schofield@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvdimm/namespace_devs.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/nvdimm/namespace_devs.c b/drivers/nvdimm/namespace_devs.c
index 557fe0cb43e24..3aa0a9026efa8 100644
--- a/drivers/nvdimm/namespace_devs.c
+++ b/drivers/nvdimm/namespace_devs.c
@@ -2031,6 +2031,7 @@ static struct device **scan_labels(struct nd_region *nd_region)
 
 static struct device **create_namespaces(struct nd_region *nd_region)
 {
+	struct nvdimm_bus *nvdimm_bus = walk_to_nvdimm_bus(&nd_region->dev);
 	struct nd_mapping *nd_mapping;
 	struct device **devs;
 	int i;
@@ -2038,10 +2039,16 @@ static struct device **create_namespaces(struct nd_region *nd_region)
 	if (nd_region->ndr_mappings == 0)
 		return NULL;
 
-	/* lock down all mappings while we scan labels */
+	/*
+	 * Lock down all mappings while we scan labels. A region can have
+	 * more mappings than lockdep has subclasses, so nest the mapping
+	 * locks under the bus lock rather than giving each its own subclass.
+	 */
+	lockdep_assert_held(&nvdimm_bus->reconfig_mutex);
 	for (i = 0; i < nd_region->ndr_mappings; i++) {
 		nd_mapping = &nd_region->mapping[i];
-		mutex_lock_nested(&nd_mapping->lock, i);
+		mutex_lock_nest_lock(&nd_mapping->lock,
+				     &nvdimm_bus->reconfig_mutex);
 	}
 
 	devs = scan_labels(nd_region);
-- 
2.53.0



