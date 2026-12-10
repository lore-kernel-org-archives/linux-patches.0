Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910589;
	b=maUKbt0N0ImaT5dc688px9r/4ycPYpU49Rg5RNjtlap78ZfVUUTPDKKbei6ewT3ChPLX
	 Sh1RNEWD38ttsIOwcTVBiyWKnFBPsfywSay43hVB3q2dXvRC7XvueNkPedRp4AelaCHgm
	 N9hibe/qD10M2DhfGLpqUXbkx0eQ9gyTagfh5gAepMY8ZNVM8VjHKl7bL+J0ijLEdiVx+
	 tgF8BUZKnWsKzhT0yJwByuuKUlr8E8oqEpHWBl0y+gtoaZ4KJX0wOI+WEQ1JLmcEuPx1w
	 7UFxh9T70IafUpLbdGkgV/8MMUu558oS4Hdc6Evm7pz2Bi8JyL970on5EDXjXF1Yi2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910589;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ShMQO/nNFr89Woo6q7Wgt69fhRQGLQMa4a25h88gMnc=;
	b=CkKQNy93hmnjucI2ZZ4WZc4Fb+/duRzjkltkKmQV78ZAmfpLsQZA/cygwD1ytYo3t748
	 qMZV0BiVNApF7DqD2RZQI+B4u+PxIsiiMX9E1rJAmbv/KNisZhaPXjnInm986c2PqMSHO
	 UKcqZ/jD9MnEYci/lT0/oHVm45j2dCcWKTcWWHiBr1u0lrYMZDJ2iRdFEc27f59xu3ale
	 1a1EUMV8uCpo92pgir860gPKzkSxs/bEJhyw0NGF3NqgTh/rNCXafsQlGcF75Wf+W3zRj
	 2BHeJvRsPgncEGvOTBASPYhhythYGvoePW/1Qoym7zs5/7MI7DnLbOGR9f+5g7i3MtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=anIYHEYL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16413606A31A;
	Thu, 10 Dec 2026 13:49:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=anIYHEYL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54F0F1F0092B;
	Thu, 10 Dec 2026 13:49:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910588;
	bh=ShMQO/nNFr89Woo6q7Wgt69fhRQGLQMa4a25h88gMnc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=anIYHEYLA+1EfAmRNH6I5EdteBBbn2JTVcGZl/ISNP3R+9/2DA4G0K3SKmRG7AlwT
	 g1wM+0wafkYTRVE2pqGaCrMdiToy/Bu7i5+ZiPeeNtXNRPIIuPtIZBm1vH3lkEBsj7
	 YVbiqEerW8DwmEyDM7sdMmux5xrbNXjYtxlkz528=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Frieder Schrempf <frieder.schrempf@kontron.de>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 167/509] mtd: spinand: Do not re-enable continuous reads vetoed during variant selection
Date: Thu, 10 Dec 2026 14:35:14 +0100
Message-ID: <20261210134027.787690719@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Frieder Schrempf <frieder.schrempf@kontron.de>

[ Upstream commit 09c1dd5c119276c43b381fd9cea36a9fea07da93 ]

spinand_match_and_init() tries to disable continuous reads by clearing
cont_read_possible when the fastest continuous read variant is slower
than the fastest read from cache variant, or when no SSDR/ODTR continuous
read variant is supported by the controller. However, at that point
cont_read_possible has not been set yet, and spinand_cont_read_init(),
which runs later during spinand_init(), unconditionally sets it to true
for any chip implementing ->set_cont_read().

As a result, continuous reads end up being used while
op_templates->cont_read_cache is NULL. spinand_create_dirmap() then does
not provide a secondary template and spinand_read_from_cache_op() falls
back to the regular read from cache operation while the chip is in
continuous read mode. On Winbond chips, which do not expect the column
address in this mode, this misaligns the data returned.

The SSDR and ODTR variants are evaluated independently and the bus
interface is only selected later on, so the decision cannot be taken in
spinand_match_and_init(). For example, a quad-only W25N01JW attached to
an octal DTR capable controller has no ODTR continuous read variant, but
ends up using SSDR, where continuous reads work fine.

Instead of clearing cont_read_possible, leave the continuous read
template of the affected bus interface empty and remember whether the
chip relies on dedicated continuous read operations. In
spinand_cont_read_init(), which runs once the bus interface is known,
only enable continuous reads for such chips if a continuous read
template is available for the bus interface in use.

Fixes: 6eb7c193e751 ("mtd: spinand: Use secondary ops for continuous reads")
Assisted-by: LLM
Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/mtd/nand/spi/core.c | 23 +++++++++++++----------
 include/linux/mtd/spinand.h |  4 ++++
 2 files changed, 17 insertions(+), 10 deletions(-)

diff --git a/drivers/mtd/nand/spi/core.c b/drivers/mtd/nand/spi/core.c
index 95353777d7f74..7f819367c0a3e 100644
--- a/drivers/mtd/nand/spi/core.c
+++ b/drivers/mtd/nand/spi/core.c
@@ -993,9 +993,16 @@ static void spinand_cont_read_init(struct spinand_device *spinand)
 		 */
 		spinand_cont_read_enable(spinand, false);
 
+		/*
+		 * Chips needing dedicated continuous read operations can only
+		 * use continuous reads if such an operation was selected for
+		 * the bus interface in use.
+		 */
 		if ((engine_type == NAND_ECC_ENGINE_TYPE_ON_DIE ||
 		     engine_type == NAND_ECC_ENGINE_TYPE_NONE) &&
-		    !spi_mem_controller_is_capable(ctlr, no_cs_assertion))
+		    !spi_mem_controller_is_capable(ctlr, no_cs_assertion) &&
+		    (!spinand->needs_cont_read_op ||
+		     spinand->op_templates->cont_read_cache))
 			spinand->cont_read_possible = true;
 	}
 }
@@ -1653,6 +1660,7 @@ int spinand_match_and_init(struct spinand_device *spinand,
 		spinand->read_retries = table[i].read_retries;
 		spinand->set_read_retry = table[i].set_read_retry;
 		spinand->set_randomizer = table[i].set_randomizer;
+		spinand->needs_cont_read_op = !!info->op_variants.cont_read_cache;
 
 		/* I/O variants selection with single-spi SDR commands */
 
@@ -1700,12 +1708,10 @@ int spinand_match_and_init(struct spinand_device *spinand,
 				    (read_op->addr.dtr && !op->addr.dtr) ||
 				    read_op->data.buswidth > op->data.buswidth ||
 				    (read_op->data.dtr && !op->data.dtr))
-					spinand->cont_read_possible = false;
-				else
-					spinand->ssdr_op_templates.cont_read_cache = op;
-			} else {
-				spinand->cont_read_possible = false;
+					op = NULL;
 			}
+
+			spinand->ssdr_op_templates.cont_read_cache = op;
 		}
 
 		/* I/O variants selection with octo-spi DDR commands (optional) */
@@ -1733,10 +1739,7 @@ int spinand_match_and_init(struct spinand_device *spinand,
 		if (info->op_variants.cont_read_cache) {
 			op = spinand_select_op_variant(spinand, ODTR,
 						       info->op_variants.cont_read_cache);
-			if (op)
-				spinand->odtr_op_templates.cont_read_cache = op;
-			else
-				spinand->cont_read_possible = false;
+			spinand->odtr_op_templates.cont_read_cache = op;
 		}
 
 		return 0;
diff --git a/include/linux/mtd/spinand.h b/include/linux/mtd/spinand.h
index 0bd3f30ea57e9..6a8fda50ab670 100644
--- a/include/linux/mtd/spinand.h
+++ b/include/linux/mtd/spinand.h
@@ -772,6 +772,9 @@ struct spinand_mem_ops {
  *		suitable to use or not in general with this chip/configuration.
  *		A per-transfer check must of course be done to ensure it is
  *		actually relevant to enable this feature.
+ * @needs_cont_read_op: The chip needs dedicated continuous read from cache
+ *			operations, which must then be available for the bus
+ *			interface in use
  * @set_cont_read: Enable/disable the continuous read feature
  * @priv: manufacturer private data
  * @fact_otp: SPI NAND factory OTP info.
@@ -810,6 +813,7 @@ struct spinand_device {
 	int (*configure_chip)(struct spinand_device *spinand,
 			      enum spinand_bus_interface iface);
 	bool cont_read_possible;
+	bool needs_cont_read_op;
 	int (*set_cont_read)(struct spinand_device *spinand,
 			     bool enable);
 	int (*set_randomizer)(struct spinand_device *spinand,
-- 
2.53.0



