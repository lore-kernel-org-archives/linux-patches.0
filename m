Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436506;
	b=N84tsnRu8+OZ/KEmpiS2d2/fQ8jv6zc9b9pcFgJIK+dC8HdO2UOUkDOsafEjTtUXmGRO
	 4+UYrGibJbUkVnOORAC8nYCoBNNZjtjuTwmv6aUBLJca7Y5MGxsH58JYy/Kf+8PGRgdXU
	 POcSb0qn+DoA8xN72BM+NtmSnHFw159feS7iANSYE4p7DGJsekDWCaiuCnOynL2A9gV25
	 q20er9wsF8E8N/6V5eWpB3gSI4bSLOfTUcRKUIfsP3+eD8Be2wqTAOztJccpG9+GaEpJh
	 G6uD3crbX/W5wxcFOtKL5SA1kj1/9t2um6ozMwJshzuMrL/jhvNcPC+oLGjjQ1kGQzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436506;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Pa/ZV2QiFi49ndtEz+Zs01U1619e1mahV2/3Qa9rS8E=;
	b=j0M8mowucDKmhXze1B3YGbWVrAvjmwxoi99WoRzFFnndtiDDJeusNUBbZNqswPEYQ2b9
	 Cv9EACn7rtYPpcu/2ECnDv8BGXhNl2TqtQbERvAZ9T/48TRQ7HVKMju/NYUDAMn850uvm
	 +nxxssscU3iMO5ZxVmgpuk5DPxzHHewxiuJiMx3JLjpjmiL5WKiRQ1KquwSiwwevgsIUO
	 hggNCdZISDPJ9tNSB+vfnI9iyhotW55NkOMqIjGwerg7wwOT5T8hpcKwUqfP5ECaXmb1c
	 +DdunFgGN1rk3u1Py/UDIn0rGpaPlJdSukFA3GMbtWYks5NKYcEyssCVBme0qO/fWXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YLH3XpJk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E9C606A31D;
	Wed, 16 Dec 2026 15:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YLH3XpJk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12A321F00936;
	Wed, 16 Dec 2026 15:55:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436506;
	bh=Pa/ZV2QiFi49ndtEz+Zs01U1619e1mahV2/3Qa9rS8E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YLH3XpJke2tCYBH04JI323Wau91+KGyi57EdeDnBlpRaxOT0QgHdfgDmW1rBJDAm+
	 JqAo8SNtijW/S/7mEerNxnijy50NLfJUd38i9v8eY+bJtAtbNiALCUMQHqcB/W2j0b
	 KLrc9+up8QtYgNb9XZXoQZWcT4jCX3zVpQRNvneM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	Alexey Charkov <alchark@flipper.net>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1081/1124] scsi: ufs: rpmb: Drop the unregistered ufs_rpmb bus
Date: Wed, 16 Dec 2026 15:53:42 +0100
Message-ID: <20261216145409.890112203@linuxfoundation.org>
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

From: Stanley Jhu <stanleyjhu@google.com>

[ Upstream commit b1de2bd5a4d64d190156aa442c5295ce635f9992 ]

ufs_rpmb_probe() assigns ufs_rpmb_bus_type to dev.bus without ever calling
bus_register(). Since commit 36f35b8df697 ("driver core: reject devices
with unregistered buses"), device_register() rejects unregistered buses
with -EINVAL and UFS RPMB region registration fails.

ufs_rpmb_bus_type defines no callbacks and has no drivers, and consumers
look up regions through /sys/class/rpmb. Drop ufs_rpmb_bus_type and leave
dev.bus unset.

Fixes: b06b8c421485 ("scsi: ufs: core: Add OP-TEE based RPMB driver for UFS devices")
Cc: stable@vger.kernel.org
Reviewed-by: Bean Huo <beanhuo@micron.com>
Signed-off-by: Stanley Jhu <stanleyjhu@google.com>
Tested-by: Alexey Charkov <alchark@flipper.net>
Link: https://patch.msgid.link/20261112004112.3059801-4-stanleyjhu@google.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
[ sashal: Adjusted context in ufs_rpmb_probe() to match the existing hba reference instead of sdev. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/ufs/core/ufs-rpmb.c |    5 -----
 1 file changed, 5 deletions(-)

--- a/drivers/ufs/core/ufs-rpmb.c
+++ b/drivers/ufs/core/ufs-rpmb.c
@@ -24,10 +24,6 @@
 #define UFS_RPMB_SEC_PROTOCOL		0xEC	/* JEDEC UFS application */
 #define UFS_RPMB_SEC_PROTOCOL_ID	0x01	/* JEDEC UFS RPMB protocol ID, CDB byte3 */
 
-static const struct bus_type ufs_rpmb_bus_type = {
-	.name = "ufs_rpmb",
-};
-
 /* UFS RPMB device structure */
 struct ufs_rpmb_dev {
 	u8 region_id;
@@ -175,7 +171,6 @@ int ufs_rpmb_probe(struct ufs_hba *hba)
 
 		ufs_rpmb->hba = hba;
 		ufs_rpmb->dev.parent = &hba->ufs_rpmb_wlun->sdev_gendev;
-		ufs_rpmb->dev.bus = &ufs_rpmb_bus_type;
 		ufs_rpmb->dev.release = ufs_rpmb_device_release;
 		dev_set_name(&ufs_rpmb->dev, "ufs_rpmb%d", region);
 


