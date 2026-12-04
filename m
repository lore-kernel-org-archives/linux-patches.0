Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384418;
	b=f1d8DJghm1vTpBW/md1zufdg8MsDtiG7aI/7gU0tCdXTkYhsU2j0Yt+K0EY7B9CvI1E9
	 0eoI00yEVj3rgzIa3EyBRAQ/ddJLAHlzzcGCiR2S/emnsLjXKKy6stOzsFG4xnlAXn1bL
	 AYOFP6QC3SIQR9/xRti0xEyztATKw9s7pHGmPc5vZiaUvSbZBtG2Z5fYVjsw1JUas8hc1
	 u35Us6DIKpWFFOYCZyMHb4uAr7uwA3QYWc/vQj7KlY9jo/DlL2m+yq+qhCIlHjcG0wRj5
	 Zq9UFIIBVv076PmyXnWcMrJAsJIIX1TLvyBRPorMnlZYJZ0j1KbYe4XXTRQ5TyeSYCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384418;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gHMYQ1bC1LciFA4pnEnTIOWpkJT0EuofjR6gVLjYZS4=;
	b=1JEkhxHNl4fBU+kaG9YBaDJNCuMwfyD9sRyZs1R5U+grsRSjxSDrxQSYMl2rJlCj9bPb
	 7kSP1N5u7+ugLXqZbIB9dLOEtEOzJbLPZCQsRb7CtTIBNhoItEdfrV4VusPlwMWvsATOv
	 u0slUFIwOfZgja/QqjpqNSXqa49ShTmQeh0+6LOqHp1/JmXrHgIA8+riU+2ofrFgPo+mN
	 vMCLEZGBJVMUEzYKOLZ/kwiLLxfTj+kNLYIsHU+wPmh8q8mVRPtjec6tQcGQRRwBexwj9
	 Dd1T39cI2Mw9w03dLvDzFR9m5hXtGHA5NoreQHIFIpjv3TNsYI5iFSabx/4vC1CUS+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OHjlWdLi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A88A606A322;
	Fri,  4 Dec 2026 11:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OHjlWdLi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7806A1F00933;
	Fri,  4 Dec 2026 11:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384417;
	bh=gHMYQ1bC1LciFA4pnEnTIOWpkJT0EuofjR6gVLjYZS4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OHjlWdLitGxSReGZ7Duzxa/tJOKXBcw/onL70mTrT/TpQReIhpOvl9W0A40IEoB2U
	 rdC/eJlOiNFHfkUMDNWU7E8jS7JQaPww5eSWEA9/ec7o80iwJbzPzVvEmAnckZHG1L
	 V7ezxBXdiBsU6m5ZlluHTn0RceH5m6ESADxFvcZM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0140/1167] null_blk: dont finish zones to set them read-only or offline
Date: Fri,  4 Dec 2026 18:52:47 +0900
Message-ID: <20261204100705.733745102@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Niklas Cassel <cassel@kernel.org>

[ Upstream commit 973bf587d79f061beffdd392e77012a07f25fcd6 ]

null_set_zone_cond() calls null_finish_zone() to release the zone
resources held by a zone before setting it read-only or offline.

For an empty or closed zone, null_finish_zone() first runs the zone
resource checks, which can close an unrelated implicitly open zone, or
fail. As the error is ignored, a failure for a closed zone leaks
nr_zones_closed, permanently lowering the effective active zone limit.

Setting a zone read-only or offline requires no zone resources, so
release the zone resources held by the zone directly instead, using a
new helper, null_release_zone_resources().

Fixes: d3a5738849e0 ("null_blk: support read-only and offline zone conditions")
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Niklas Cassel <cassel@kernel.org>
Link: https://patch.msgid.link/20261022092158.2248831-7-cassel@kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/block/null_blk/zoned.c | 35 +++++++++++++++++++++++++++++-----
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/drivers/block/null_blk/zoned.c b/drivers/block/null_blk/zoned.c
index 50e04fffb92b9..339dc07eef15b 100644
--- a/drivers/block/null_blk/zoned.c
+++ b/drivers/block/null_blk/zoned.c
@@ -707,6 +707,33 @@ blk_status_t null_process_zoned_cmd(struct nullb_cmd *cmd, enum req_op op,
 	}
 }
 
+/*
+ * Release the zone resources held by a zone, before changing the condition of
+ * the zone to a condition that does not hold any zone resources.
+ */
+static void null_release_zone_resources(struct nullb_device *dev,
+					struct nullb_zone *zone)
+{
+	if (!dev->need_zone_res_mgmt)
+		return;
+
+	spin_lock(&dev->zone_res_lock);
+	switch (zone->cond) {
+	case BLK_ZONE_COND_IMP_OPEN:
+		dev->nr_zones_imp_open--;
+		break;
+	case BLK_ZONE_COND_EXP_OPEN:
+		dev->nr_zones_exp_open--;
+		break;
+	case BLK_ZONE_COND_CLOSED:
+		dev->nr_zones_closed--;
+		break;
+	default:
+		break;
+	}
+	spin_unlock(&dev->zone_res_lock);
+}
+
 /*
  * Set a zone in the read-only or offline condition.
  */
@@ -723,8 +750,8 @@ static void null_set_zone_cond(struct nullb_device *dev,
 	 * If the read-only condition is requested again to zones already in
 	 * read-only condition, restore back normal empty condition. Do the same
 	 * if the offline condition is requested for offline zones. Otherwise,
-	 * set the specified zone condition to the zones. Finish the zones
-	 * beforehand to free up zone resources.
+	 * set the specified zone condition to the zones. Release the zone
+	 * resources held by the zones beforehand.
 	 */
 	if (zone->cond == cond) {
 		zone->cond = BLK_ZONE_COND_EMPTY;
@@ -732,9 +759,7 @@ static void null_set_zone_cond(struct nullb_device *dev,
 		if (dev->memory_backed)
 			null_handle_discard(dev, zone->start, zone->len);
 	} else {
-		if (zone->cond != BLK_ZONE_COND_READONLY &&
-		    zone->cond != BLK_ZONE_COND_OFFLINE)
-			null_finish_zone(dev, zone);
+		null_release_zone_resources(dev, zone);
 		zone->cond = cond;
 		zone->wp = (sector_t)-1;
 	}
-- 
2.53.0



