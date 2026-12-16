Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442408;
	b=1wh1iqM3lmAVAeEIF9el7lfTUeAsSCKxwHkic4gmQACkxX62+/3TsTzGyIr/MGTKVOf/
	 AUpL3cSZhEqH0m1H9A2BYpBfgBBlHAk3GRjTWNRMryk8t5Q+qn+bsr24ZA5Gv7Eq0reoj
	 rpuX2j5ZloUx54wrkU5aeGMAiKHUwdCbim5ED6xynh3A+WCf9i63w/vpXHyyozYwXol4X
	 6S2TnZVxR6aOCpGFpEtdkkx78ovJh1lkv9sUtY5QPaCm5dySEezk+MCL7dITTgg6Sn0J7
	 0eaLv66LPqJFSPlksL/lD8tRreroab3jvz4ulREgsgnJ3lSkMQ2KeG40A4+ZQ+qznsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442408;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jTEyGlVCKo4ZxeP2hAkFneotPskCQMiBWV22z0EhBB8=;
	b=EwdwIWhGCa/t4gMakoOwkfyszDycm7ShwFBqVcuGweFSB9qftmWBWtYRpGYlngcPBcNQ
	 O7McpnQSs4vsp1WOio8Q5XdwVP+vPPnanSLBBh0+kWph47B0iw7Qdu+4Vumpfg6nceB5m
	 EBFdwrR+i0jkGE+mpUFXWR7N2QLCg87XxPV9vx/rDS2lTV7hR0OxMwMts9W3MqrsPZmgm
	 rhL4s69Y4JwQxyqj87NLtfaToXPpJ0ylnvHiStUZoc83zye73bEK/TT2hsOhyPtIy6fNs
	 8nvYqGEGD1qj6e6ODsgFc4/9NwwsolGxqk2IJcced00sxJjyC2g9Lf2ME1hHxxzKF6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ottYVIsC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BFC606A31D;
	Wed, 16 Dec 2026 17:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ottYVIsC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 799101F00936;
	Wed, 16 Dec 2026 17:33:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442408;
	bh=jTEyGlVCKo4ZxeP2hAkFneotPskCQMiBWV22z0EhBB8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ottYVIsC02h6sO67UJdTamg3/Ard6mwTWhvC+5JiDE+v5/zdhV4EewIlmvJkplcxk
	 7wEhfZRbFoSlfQiEuVSCNG0IssWItjgLF9LAdcMvDlRTKPKcwLBYbzaqWSJcU7oM6Q
	 NN2l17IKOKdHvIC5sRBzqJnicTfhcyAEMEd8b7RM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jinjie Ruan <ruanjinjie@huawei.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 025/631] net: hinic: Dont fail probe when firmware lacks rx-vlan-filter
Date: Wed, 16 Dec 2026 15:43:21 +0100
Message-ID: <20261216145254.590261577@linuxfoundation.org>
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

From: Jinjie Ruan <ruanjinjie@huawei.com>

[ Upstream commit c712df600d056cc35ef7621e43c8e12513bae886 ]

nic_dev_init() calls set_features() with force_change set, so it
unconditionally sends HINIC_PORT_CMD_SET_VLAN_FILTER because
NETIF_F_HW_VLAN_CTAG_FILTER is advertised.  Firmware that predates
rx-vlan-filter support answers with HINIC_MGMT_CMD_UNSUPPORTED (0xff).

set_features() treats that as fatal: it folds it into err and returns
-EIO, so nic_dev_init() bails out and the only visible symptom is

	hinic 0000:29:00.0: Failed to initialize NIC device
	hinic 0000:29:00.0: probe with driver hinic failed with error -5

although nothing is actually broken.  The bit is not in hw_features
either, so ethtool cannot turn it off.

Keep the feature advertised and let the probe succeed.

Also make hinic_set_vlan_fliter() trust the reply status only once the
command has been delivered and a full reply has come back.  On a send
error or a timeout nothing is written to buf_out, so the status read back
is stale stack contents, and a stray 0xff would now be mistaken for
"firmware does not support this" instead of failing the probe.

Fixes: 2acf960e3be6 ("net: hinic: Add support for configuration of rx-vlan-filter by ethtool")
Cc: stable@vger.kernel.org
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Link: https://patch.msgid.link/20261124030946.1229396-2-ruanjinjie@huawei.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../net/ethernet/huawei/hinic/hinic_main.c    |  5 +++-
 .../net/ethernet/huawei/hinic/hinic_port.c    | 28 +++++++++++--------
 2 files changed, 21 insertions(+), 12 deletions(-)

diff --git a/drivers/net/ethernet/huawei/hinic/hinic_main.c b/drivers/net/ethernet/huawei/hinic/hinic_main.c
index 579c3dc0014cf..8ef4f512f4f44 100644
--- a/drivers/net/ethernet/huawei/hinic/hinic_main.c
+++ b/drivers/net/ethernet/huawei/hinic/hinic_main.c
@@ -1098,9 +1098,12 @@ static int set_features(struct hinic_dev *nic_dev,
 		ret = hinic_set_vlan_fliter(nic_dev,
 					    !!(features &
 					       NETIF_F_HW_VLAN_CTAG_FILTER));
-		if (ret) {
+		if (ret && ret != HINIC_MGMT_CMD_UNSUPPORTED) {
 			err = ret;
 			failed_features |= NETIF_F_HW_VLAN_CTAG_FILTER;
+		} else if (ret) {
+			dev_info(&nic_dev->hwdev->hwif->pdev->dev,
+				 "Firmware does not support rx-vlan-filter, feature left enabled\n");
 		}
 	}
 
diff --git a/drivers/net/ethernet/huawei/hinic/hinic_port.c b/drivers/net/ethernet/huawei/hinic/hinic_port.c
index 486fb0e20beff..00f5e905ea9f6 100644
--- a/drivers/net/ethernet/huawei/hinic/hinic_port.c
+++ b/drivers/net/ethernet/huawei/hinic/hinic_port.c
@@ -462,19 +462,25 @@ int hinic_set_vlan_fliter(struct hinic_dev *nic_dev, u32 en)
 	err = hinic_port_msg_cmd(hwdev, HINIC_PORT_CMD_SET_VLAN_FILTER,
 				 &vlan_filter, sizeof(vlan_filter),
 				 &vlan_filter, &out_size);
-	if (vlan_filter.status == HINIC_MGMT_CMD_UNSUPPORTED) {
-		err = HINIC_MGMT_CMD_UNSUPPORTED;
-	} else if ((err == HINIC_MBOX_VF_CMD_ERROR) &&
-			   HINIC_IS_VF(hwif)) {
-		err = HINIC_MGMT_CMD_UNSUPPORTED;
-	} else if (err || !out_size || vlan_filter.status) {
-		dev_err(&pdev->dev,
-			"Failed to set vlan filter, err: %d, status: 0x%x, out size: 0x%x\n",
-			err, vlan_filter.status, out_size);
-		err = -EINVAL;
+	if (err == HINIC_MBOX_VF_CMD_ERROR && HINIC_IS_VF(hwif))
+		return HINIC_MGMT_CMD_UNSUPPORTED;
+
+	if (err || !out_size) {
+		dev_err(&pdev->dev, "Failed to set vlan filter, err: %d, out size: 0x%x\n",
+			err, out_size);
+		return -EINVAL;
 	}
 
-	return err;
+	if (vlan_filter.status == HINIC_MGMT_CMD_UNSUPPORTED)
+		return HINIC_MGMT_CMD_UNSUPPORTED;
+
+	if (vlan_filter.status) {
+		dev_err(&pdev->dev, "Failed to set vlan filter, status: 0x%x\n",
+			vlan_filter.status);
+		return -EINVAL;
+	}
+
+	return 0;
 }
 
 int hinic_set_max_qnum(struct hinic_dev *nic_dev, u8 num_rqs)
-- 
2.53.0



