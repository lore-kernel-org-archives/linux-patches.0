Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442971;
	b=fcrwiCrhVMBym8IhpA0u6RB1rAtSaiTuOnebimRWVRIWNpO2KcNMZOZbyOmE+AJfoGXM
	 cJPv4KwZvfSBPyE3i+lkeAbjOmcUWaZVGr+hxTr9AcaDN26fhwlw9bdMO9DMxA/BfDFbB
	 c9JwlVj81IScEkq52ZcWVttGLxARYxk555LvYpFeSACw71o+Dq66kFV3HWSJFswkL0Tbl
	 qKutUMfSoNaikcT1C0/gKj82dZwE5f3BM1LAaEgJ4ENd07yVHuBJ+mxDVpzLWyZ6p9J1k
	 hMFz7oZsmlVnOCaDstijeXuMwgpqjOcSxP2R1BTwydy7KFNyq3YaiUQZQhnyARJU/aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442971;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bu4PtrTiu5sbXoy+25UEyYUkCAK27Q5oNWnclR4ojFo=;
	b=Q8HbFFC2ki0Tz5tvqfbLp/8waCEeCcWfcazsFRlDI5JVbBneGCaNRlhG8vj8DaiPRzLD
	 tik5PYyWhcoSUXXIEm+foqq0caj+kXvo00eJDPG99hyTFtOBuoFa2+qMihkuTZEiQcAoM
	 6bQhTvMREMJ4lv/1aKsdOstiNRRRf/e1N3RKdYA7RcbSlE4G88gDadNQ7zvwaEuJc0w1I
	 NK3KupTOSRWbQdhFYjvN2+mijZVNzJ8bSCMw8vN0t6xi13ll+ONJp5bcLL4CZllSF4cjh
	 MsI7aK/IwVL8HU6GDi779Tiio4Fho4U6yjq5S1HGTclCZfGOkQSc0rEPMSiS7Dk62SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qxQI2AL9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A38606A337;
	Wed, 16 Dec 2026 17:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qxQI2AL9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 971B31F00936;
	Wed, 16 Dec 2026 17:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442971;
	bh=bu4PtrTiu5sbXoy+25UEyYUkCAK27Q5oNWnclR4ojFo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qxQI2AL9xoaM7k6MUhrBQWmSxk2dvbDhTQie/sELa9OwAWoOKZuEe2wDF0NK46q8M
	 vDcdYMuZZ0OS3ILhKD7JXsyOvMzjj+IkLQmxGjSwQZIcrcAR/UPWq/8+Uh745d3slj
	 482iYqmVNWfjbKL/GjgcjvCkVY8ZsO7Gyk05WtWY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 226/631] nvdimm/namespace: Nest mapping locks under the bus lock
Date: Wed, 16 Dec 2026 15:46:42 +0100
Message-ID: <20261216145300.142292469@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
index 1ea8c27e8874d..8633cfe4cadff 100644
--- a/drivers/nvdimm/namespace_devs.c
+++ b/drivers/nvdimm/namespace_devs.c
@@ -2036,6 +2036,7 @@ static struct device **scan_labels(struct nd_region *nd_region)
 
 static struct device **create_namespaces(struct nd_region *nd_region)
 {
+	struct nvdimm_bus *nvdimm_bus = walk_to_nvdimm_bus(&nd_region->dev);
 	struct nd_mapping *nd_mapping;
 	struct device **devs;
 	int i;
@@ -2043,10 +2044,16 @@ static struct device **create_namespaces(struct nd_region *nd_region)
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



