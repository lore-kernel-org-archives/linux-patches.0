Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444262;
	b=JYc/QzqmCaoxwCx1hpfT7YOycnD1xaPi/xLx1SySkvia3W23VmBSes05QQBrMZ2lv8dO
	 hHT/ibqKFXyYpHa1W2ws4bFsLp0D4um+hXZfZhPLprdOy1cOLo5XeDuNahiCM8g3vmsnK
	 1Kdvm4ntIOfG1M5s5s2XtUJ4T148H6Iof/80z64VcquNVHlEcOPY4/JMxyPUz7xsh6WZW
	 aNXgR5b1GsEj5aPSHmbLUcPgtQ6Z2Sj+iv3j/YDzZpIwx2gtt+igdL6UBC48iDUFP85oh
	 HRZKr1rBzb8urKQiirweAXV504QtnPQEAW3njye81qFA/ZCqXJXGW3uQFIVGkmFDnbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444262;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s4YG+urZ3mC8qbB5WA/p2OFBt0G4gTHXR/TmUttYbeU=;
	b=YQl5Td3dTE3SSj+xlkrCER6gJjHcb1GVOC9DHAptaZrKY5v9JtYbpHu4Aj2nRiLljF67
	 ceZRnMqVk/S+l1hsrDEr5fnM6Cra8w6tosaJGggpBmYAhlvqqGUVU/zOeTYNixeeE0CX3
	 JlUvsyqAq2llJW/fBkP0G3PWz0nu3SWlBduSdLTCfxVTEzI0IslajVdcTsSn+da5untGV
	 IOIj3vG68DsVNvhFQ51AMMD5BN/9v43MXgeb+SgL3V/yGrWD5LA6iCmtoUy6qXT1AT2Ew
	 k29IdPKP6F2y8kXzfwWd8rG6RoLacuM7sdZfaqvFgPLqXGH1F4/Adkjkk9u7uPR9NpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oLC2JSAY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AAD5606A681;
	Wed, 16 Dec 2026 18:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oLC2JSAY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A69AA1F01562;
	Wed, 16 Dec 2026 18:04:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444262;
	bh=s4YG+urZ3mC8qbB5WA/p2OFBt0G4gTHXR/TmUttYbeU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oLC2JSAYpuPsxOf2BumSHv0GAjSIeNiMdbKf55WZjd1HSgKot7IIQxxjP6eFL9hV7
	 eFkGRzcMobJz13BrpWg11YCoO9j4s8gehdlecrAEcQ3oli6aE9UpXBN3QlQAN0+neR
	 FCyIm4EmeaqlwIC89uxvtGZwEqbHMtlg5w2J2hY8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 051/540] firmware: arm_scmi: Roll back partial protocol table registration
Date: Wed, 16 Dec 2026 15:45:08 +0100
Message-ID: <20261216145247.578000399@linuxfoundation.org>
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

From: Sudeep Holla <sudeep.holla@kernel.org>

commit 2224b622260ba590ab56ea1585d6bf7610be25b2 upstream.

scmi_protocol_table_register() can leave earlier requests registered when
a later entry in the same ID table fails. Each request retains a pointer
to the driver's ID table, so a failed module load can leave a dangling
pointer after the module storage is released.

Unrequest only the successfully registered prefix, in reverse order,
before returning the failure. Leave the failed entry and the remaining
entries untouched because matching requests can be owned by another
driver.

Fixes: 2858f6e5f064 ("firmware: arm_scmi: Add multiple protocols registration support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://patch.msgid.link/20260722173521.2184378-1-sudeep.holla@kernel.org
Signed-off-by: Sudeep Holla <sudeep.holla@kernel.org>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firmware/arm_scmi/bus.c | 31 ++++++++++++++++++++-----------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/drivers/firmware/arm_scmi/bus.c b/drivers/firmware/arm_scmi/bus.c
index ef70232511873..4c716ef1bd50f 100644
--- a/drivers/firmware/arm_scmi/bus.c
+++ b/drivers/firmware/arm_scmi/bus.c
@@ -134,17 +134,6 @@ static int scmi_protocol_device_request(const struct scmi_device_id *id_table)
 	return ret;
 }
 
-static int scmi_protocol_table_register(const struct scmi_device_id *id_table)
-{
-	int ret = 0;
-	const struct scmi_device_id *entry;
-
-	for (entry = id_table; entry->name && ret == 0; entry++)
-		ret = scmi_protocol_device_request(entry);
-
-	return ret;
-}
-
 /**
  * scmi_protocol_device_unrequest  - Helper to unrequest a device
  *
@@ -190,6 +179,26 @@ static void scmi_protocol_device_unrequest(const struct scmi_device_id *id_table
 	}
 }
 
+static int scmi_protocol_table_register(const struct scmi_device_id *id_table)
+{
+	const struct scmi_device_id *entry;
+	int ret;
+
+	for (entry = id_table; entry->name; entry++) {
+		ret = scmi_protocol_device_request(entry);
+		if (ret)
+			goto err_unrequest;
+	}
+
+	return 0;
+
+err_unrequest:
+	while (entry != id_table)
+		scmi_protocol_device_unrequest(--entry);
+
+	return ret;
+}
+
 static void
 scmi_protocol_table_unregister(const struct scmi_device_id *id_table)
 {
-- 
2.53.0



