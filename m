Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441068;
	b=PaLQ0iI3VLPOb7B6qLBOmy2qYPPyRQoMMnV7F8gRaZSFB0/oQdzCIEAUc/X+HTYSiB7G
	 iSHC2ROKLgTD08f62QdYQ5TFRIqktv4Vqo3V5m2tNmYay0rPwUlGZvFjui17hdGwFTQOH
	 sQ6pE7QitvCGgrQGMkj1ZjjW3IBQfq8j8PEO5d2E3jdyvGZUoQ11oAgAmic0D04biYgCp
	 kJD6PCZzqVUfdn6EMacce6b55KpBc/dT8w5p8dtnkSXpRa+QQxsNYukhH5tNDj8PO61KS
	 wva6Cp+PqipnvNJf9o5081aqzrLumT+zJ1miYHHI5+EkuCLaU6Nng5Ue/Tu/BlVWqVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441068;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/4SEPHr5IWx8+Z99O2FnDGD1v3+EOoMyluDaB2C2AW0=;
	b=u91gSYr+ThqriUrenDBgtzviHGtxg/T+qAAke5nxjJpHJrH0GzfK82+5xJyBQIcQdPHT
	 32M3ilq6p8Cv8CazOPriAAbswXAIwgPRpmChjE88lLYSfXgwh3Y9MJjcagOt7MLr0jk29
	 NgRJLwt9MHFhXWToOBP1ied2HfZrbCQLoXCMpRCJN7PmvkYpSV+h4i6tLkqq6S22vYXPK
	 Usa+pCCMSRiDt0lZC85k9gvydyGJDdHmgRzOpFzreH2j1jNfbob54lKvMvsfdtNIO8YtM
	 v3afAfhay8MrAUJ7f89Brs5SBzMUd7iwXozsq5O3wL5rBw5tuU1K0+bAMyZkLNc9/rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=trt+xVg7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E943606A31D;
	Wed, 16 Dec 2026 17:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=trt+xVg7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 807A51F01566;
	Wed, 16 Dec 2026 17:11:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441068;
	bh=/4SEPHr5IWx8+Z99O2FnDGD1v3+EOoMyluDaB2C2AW0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=trt+xVg7S9/al8LRB1Az1KJ0h5aJSl4+tFOPikAtXaYbr7M7D3I10mqqLEKEs+N2y
	 i4xh1rNPy7dYPSIgQxmcJkHrKcgN+QuImS6ATKmZH/BwoUvXeMVX+sxLHbOxTcCr2U
	 doPIsuJXsUQx2cHEKVXCQ/CXLGxtdkyjsnLVTc3Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 291/747] nvdimm/namespace: Nest mapping locks under the bus lock
Date: Wed, 16 Dec 2026 15:46:01 +0100
Message-ID: <20261216145313.779964020@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index 55cfbf1e0a956..85601c3f78b64 100644
--- a/drivers/nvdimm/namespace_devs.c
+++ b/drivers/nvdimm/namespace_devs.c
@@ -2037,6 +2037,7 @@ static struct device **scan_labels(struct nd_region *nd_region)
 
 static struct device **create_namespaces(struct nd_region *nd_region)
 {
+	struct nvdimm_bus *nvdimm_bus = walk_to_nvdimm_bus(&nd_region->dev);
 	struct nd_mapping *nd_mapping;
 	struct device **devs;
 	int i;
@@ -2044,10 +2045,16 @@ static struct device **create_namespaces(struct nd_region *nd_region)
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



