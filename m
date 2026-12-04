Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387213;
	b=fMzwg9ygNWa9rGAvWHpPSeroHMXKqXO+97rOPOs6qZ0RtQiKZFBBHBV9fCySSxVAHNAl
	 0cZuQZlIa5k7h0JSxitZDzTQirtygeC0oIO+fSGEuEsSXy93bZ8NnapaTg5S9Jp1x1o1B
	 5wb0rkxmhkkYaUhVJ6qb5PxTAliDZ/HcrbbR/cljxwPrVLeZjdjkW97r/Q7AUF7Zk4eH3
	 SATbainqV1RfTYB+qG3qw3WhvmbXdFzxi1kH5mVLgsSntmLDI04Btnx7zcIb4jsha9sAx
	 3ts45ATDlrBNTtdpmqvt9H2cp+hIrkc6cp554Mv/ltVck7ApWzx6Wb819JlZ4NpJsWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387213;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J1Eh+SJg/Ytu8fK6wkzIPPrIuj8kRTs9UHYpZjnNyBE=;
	b=BGcOlrvR/DtzQgSNZc1G4WsgS3naaxaGrHuZV8a/6pOXid3iOn6+ynVrIUutKHlGUvx5
	 ZmZkmfnJEiF3YzU3F8EE8YWgK3j3J3izjiWmgc0Ju6OfLUQdUdiqS2LT9ygAyLuaUExV1
	 SR2kdrhq1OMGG+mw66sT+OFomJGNJa8/1i/4eUK1Y54xS6jwu97No2sV0/1oQsPc3WXNl
	 frnfS71CKVNkZgVvkII2kNXJ57+HU8w4ODHLMczbbQz97cuITGE+sFxzinOfoEkXYL5ny
	 PUPTkSXUpbrNLSXPmArMsGSpNzfmsUT/AjXsSNRPHUaLLf0SFuvOBXKNqpJBlxZ8xSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zpWe6qRf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CCCA606A322;
	Fri,  4 Dec 2026 12:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zpWe6qRf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AF621F0092C;
	Fri,  4 Dec 2026 12:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387213;
	bh=J1Eh+SJg/Ytu8fK6wkzIPPrIuj8kRTs9UHYpZjnNyBE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zpWe6qRfaGYUTVEqp49FDK0HSvmxETVwL9WDHwgXODCMXEIyeRQDbOdKJg45qAuqO
	 YcUdmCVnrpCBwtzo+bw+8Fw4BD0avmdFsAEEaWkvzbj6ybk2m+AThJpCsK+EXR+yN+
	 TyFyHDDqTbMTOJVrFtLBY7r/eEn6pmexuGm93VVw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0100/1059] null_blk: fix opening closed zones at the active zone limit
Date: Fri,  4 Dec 2026 18:53:51 +0900
Message-ID: <20261204100646.712975937@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Niklas Cassel <cassel@kernel.org>

[ Upstream commit 6f2b59737bf9cf3623719857ac149f0d431db109 ]

When the open zone limit is reached, null_check_open() closes an
implicitly open zone only if the active zone limit is not reached.

Closing an implicitly open zone does not change the number of active
zones, so this check is wrong. For an empty zone, the active zone limit
was already checked by null_check_zone_resources(). For a closed zone,
the check makes writing to, opening or finishing the zone fail with
BLK_STS_ZONE_OPEN_RESOURCE at the active zone limit, whereas ZBC-3
(4.5.3.2.7.2) and NVMe ZNS (2.1.1.4.1) require closing an implicitly
open zone instead.

Remove the check, and update the comment above
null_check_zone_resources() accordingly.

Fixes: dc4d137ee3b7 ("null_blk: add support for max open/active zone limit for zoned devices")
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Niklas Cassel <cassel@kernel.org>
Link: https://patch.msgid.link/20261022092158.2248831-6-cassel@kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/block/null_blk/zoned.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/block/null_blk/zoned.c b/drivers/block/null_blk/zoned.c
index 78efccc77caa4..643fe80a43fb0 100644
--- a/drivers/block/null_blk/zoned.c
+++ b/drivers/block/null_blk/zoned.c
@@ -341,10 +341,8 @@ static blk_status_t null_check_open(struct nullb_device *dev)
 		return BLK_STS_OK;
 
 	if (dev->nr_zones_imp_open) {
-		if (null_check_active(dev) == BLK_STS_OK) {
-			null_close_imp_open_zone(dev);
-			return BLK_STS_OK;
-		}
+		null_close_imp_open_zone(dev);
+		return BLK_STS_OK;
 	}
 
 	return BLK_STS_ZONE_OPEN_RESOURCE;
@@ -360,8 +358,11 @@ static blk_status_t null_check_open(struct nullb_device *dev)
  *
  * ZBC states that an implicit open zone shall be closed only if there is not
  * room within the open limit. However, with the addition of an active limit,
- * it is not certain that closing an implicit open zone will allow a new zone
- * to be opened, since we might already be at the active limit capacity.
+ * it is not certain that closing an implicit open zone will allow an empty
+ * zone to be opened, since we might already be at the active limit capacity.
+ * Therefore, the active limit is checked first for an empty zone. A closed
+ * zone already holds an active zone resource, so only the open limit has to
+ * be checked for a closed zone.
  */
 static blk_status_t null_check_zone_resources(struct nullb_device *dev,
 					      struct nullb_zone *zone)
-- 
2.53.0



