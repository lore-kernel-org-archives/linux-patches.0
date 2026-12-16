Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444850;
	b=wV531INBwFLKJzyW9WFCN3am3+I9hOF574MbFJjw8yTuFLeDvvQKKSGQayjuGcR563OD
	 Og7MhsGldFcgnGkm9fkKPV/EiHMXbsNvchK56czI53gjgBjUc3xLTLG28WaWzawjMjmdW
	 QyGJYkc7xXVAIJoOG3uU41Sf9OGBBllDzyk5qvAhkfF0xeo0ohqHk1yTvMihRrT3hWFXL
	 mfAEWfuq7sUR8SoabUiIcsFM6KEubqYhv/gNlJwhYN8S7nDC59uZn+6D3enLfI8RlNHzn
	 Ta+5aJVo601ZkPymIXWbtKxaR3cc60mKHxWpcWWNojJAyVkgU/iwwQUMiln4gVQcufg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444850;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ns/+oJa/cI0BVmmsnFxbIr9lLCpfOVIXQSEC2eBlY0M=;
	b=evhpKPUNaT76RPfPXP53VOEua7EqrXzBlxYNLK0mMQTEFRS0zJA57SUiNAHDQ9mmtpyk
	 aC9eCAS+VFzKsaULSq5lQe8K9SBmGkl90Gbev5TfaPUuu8qPP/BOaz8s1Ia1/KFGIcb7t
	 FATLpV12pp5oeI1qYJ+KjKZFqioW+T8yEYAz9NYMQZDhhQTAo6UGYobKLUiYlna+RiTQP
	 BTFJGeZ3dXDhfEu4NoxW/eegLeCx3BKvzx0HgzsgDJi8T7WlETRBzY9q9Ns5p4SeeuDjS
	 wqQ4QKZDhlMgjm9vG/ZhmiodyNr/7MRnpgp4/tSXrd/4LGTSzV8rEITMRCL9QwbBW2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yDjn4biq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2DF4606A33A;
	Wed, 16 Dec 2026 18:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yDjn4biq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33CE81F00936;
	Wed, 16 Dec 2026 18:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444850;
	bh=ns/+oJa/cI0BVmmsnFxbIr9lLCpfOVIXQSEC2eBlY0M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yDjn4biq/mhrFtyQHbTgHuAqCB5+MCRabDFFV0BfZbm+ydNx6rsWvjEGgMFAuP6vo
	 QLi0n6okeIawNDtttNEROIqmQp19egN8m5HTNnGnJ73tnp/LfX2lRuL8R65wG0E2T5
	 YUeC7OfdvzPCFVIeAbC1v4Dy+qqhIetkib3KTMII=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 210/540] nvdimm/namespace: Nest mapping locks under the bus lock
Date: Wed, 16 Dec 2026 15:47:47 +0100
Message-ID: <20261216145251.987491268@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index a095a4916b02e..a5c7a55fbd706 100644
--- a/drivers/nvdimm/namespace_devs.c
+++ b/drivers/nvdimm/namespace_devs.c
@@ -2035,6 +2035,7 @@ static struct device **scan_labels(struct nd_region *nd_region)
 
 static struct device **create_namespaces(struct nd_region *nd_region)
 {
+	struct nvdimm_bus *nvdimm_bus = walk_to_nvdimm_bus(&nd_region->dev);
 	struct nd_mapping *nd_mapping;
 	struct device **devs;
 	int i;
@@ -2042,10 +2043,16 @@ static struct device **create_namespaces(struct nd_region *nd_region)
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



