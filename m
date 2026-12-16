Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438324;
	b=reLP9lWdFEUfPopSx4cbnCq1TK0ZjVovsEPOxn3JerHDE7uiWblEqg1TdRnVVInqsJeI
	 NcJ0GTdps04+Ae6cBZzvlsBmjB1Uadkl7udOylkbyZdhuRYcqP1cvJzth1XASkk5y/Tjb
	 OBn+vzgcL6JPPwMIDefBX8+2BogQ7MNRnYdRWd0cqA8jMor1u2f2IfyaUWXzsaPypNrFN
	 PAJkPeZ0LfiJHzARoQWRxkfRQh2fIvGyRsBfAf+SQXhZX5+xxhGQ9OLugr7YEi0UQWQYP
	 iJkK9WRGURS6v4UWGvB4QtT2FPwBKfm/m8oUmdFkcfBIAtzc9rDHkZ98CdbvSbgCumw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438324;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tXiZSvNQarYhWlyPHCSbiZHw8cAD1psgMjn8WjDsyCg=;
	b=lyuFFoO6kkEKUN6zIv9EVyM4A5NEeBcc8XYlhs7LRyvMILJA1enfhR1wsYwwc7uHYww2
	 N5hsYyQFQU5DQ9FmbROzubACvqojDcMc9kUjUeVgs2Vh+uP2vzh7XJss7+rAmhAEg+rBV
	 hE1HgX7bk7Sjobhk7SLK6A9OeMeOpWzPHLhBQDRqNQ2+U9piJCebRdwXrn2ao5v0FT2Eb
	 dnbA45e2Hk8NMQf5dyDJ4Hcgl/GXxZJtCJCcuPx3btrSYCsxUCPZSkNnl2EtxspWPkgWK
	 Hbtapl7vxSAfdR5QC3gu2pSrQ93nqYgxI2Ngj+p6F4vxxlgdXIzrpqAxUnqMXpFEfzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ThlqC7sZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D13F0606A31D;
	Wed, 16 Dec 2026 16:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ThlqC7sZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3044B1F00936;
	Wed, 16 Dec 2026 16:25:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438324;
	bh=tXiZSvNQarYhWlyPHCSbiZHw8cAD1psgMjn8WjDsyCg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ThlqC7sZhzxUcOINokkL2G1blYsgbFTs+raudUgTQjwvaNYU1qodzMFpDkXMvi3F4
	 VuIZHawhWPaIT1qUUosTdnX8pA5Owi1zxPPFGLuobGdSwYxvwj4D3TpRezX8g738I0
	 3r5EsvpARY+mtcSte9JNOpvbIFEraOi8YR1WBxCk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 301/986] nvdimm/namespace: Nest mapping locks under the bus lock
Date: Wed, 16 Dec 2026 15:42:40 +0100
Message-ID: <20261216145336.532054365@linuxfoundation.org>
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
index a5edcacfe46d4..bd1a3ae1caf1d 100644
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



