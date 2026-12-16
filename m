Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435014;
	b=d1o1VTnNFJiola7gzTkWmzSSASQftRsCCTMf76AalsZnFbrEnUBiNW4R9dxJk2YPB/Vh
	 DTiW4fJ9YpSU4cNxvzM1rURC86T7WReLHM8KWC5RXTpUo5Uz/b0h5L5T5rvJypQlNvb0u
	 nEmh80g6MVljrP8BQtlS9ZhqYw8MvhmL/ncAFZ5WYTm82yY1uNgvbrAXLVZkkzx0zXHmr
	 xwMGktcEAjrs5iG8WHB6b5JeCVBOeNh8qM3AfzQ1Hxy1fvK5qOr9w5F4iITjFvbRx5guR
	 Ni6Y1rcUTokLacfHffWql5DhiYWhvyNR9IyJbzsZEy2MBeDWyx3pk/5oZ0hgNzw8N7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435014;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UXa4cPsOkDClt4BH4zMU7j0KhW16f05nKnSoTRaVGLI=;
	b=LMx8KAuKDoUmq4DBHFdMjEZNczP7/oK6JbzbixiemHTaVRi9XbCuyZmn010MgY/zZLEV
	 Q9Y6EoqihhJnuwhlT4ew+w6LBAyohf1lBM84P8zT6q6M6grmZL1AvrOX3qy1zGiVZSh2e
	 zNnKCd4Z7NXS0/HkX2V9vFcrCvJz+tfFErXDncQCIGHDh9dgpThENlbD/4g8d8xG2kOkb
	 O+OBfK27UdRnZi5XPfKOvETT47DxkGQQRV0qwiAzlbeFHDkMGzdy2blGgXupPPvlEwJ4Z
	 eLK189+I4+d8u/YIVoQ6yyvVlKM/jCOo+1eb73c3pSn8i4w/EMpBQdToSyVcqo47z6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uxwmXXXx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CFBA606A322;
	Wed, 16 Dec 2026 15:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uxwmXXXx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF1621F00936;
	Wed, 16 Dec 2026 15:30:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435014;
	bh=UXa4cPsOkDClt4BH4zMU7j0KhW16f05nKnSoTRaVGLI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uxwmXXXxBIv1QthSoKVHlmnWWlqnY1ht3+CEVh+YOSgV+BnM/Mycj7M4/qc2KMjw0
	 pyC0WzEa062OgHiAIUq94nrHgmdk+AYgJgaJDC2mmfUptpVEQC7MnoqY8jrUl0MftA
	 a5A7Ihjs/Iq3Vt84MgWdvhgcCqyd/1nwSEi9Rvj0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dongdong Hao <doubled@leap-io-kernel.com>,
	Hongyu Guo <guohongyu@cmss.chinamobile.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 7.3 0550/1124] scsi: leapraid: Bound the phy index used to update card links
Date: Wed, 16 Dec 2026 15:44:51 +0100
Message-ID: <20261216145356.299506255@linuxfoundation.org>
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

From: Hongyu Guo <guohongyu@cmss.chinamobile.com>

commit d1bf643f0e7e387cd83cca1628e672b38aac95d6 upstream.

SAS device page 0 provides phy_num, which leapraid passes straight into
leapraid_transport_update_links() as the index into
topo_node->card_phy[]. That array holds phys_num entries from the IO-unit
or expander page, and nothing compares the two. A controller that reports a
larger phy_num in the device page than the parent topology node has makes
the driver write past the card_phy[] array: attached_hdl and the fields
filled by leapraid_transport_set_identify() land in unrelated slab memory.

Reject the update when the index does not fit the target topology node.

Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
Cc: stable@vger.kernel.org
Cc: Dongdong Hao <doubled@leap-io-kernel.com>
Signed-off-by: Hongyu Guo <guohongyu@cmss.chinamobile.com>
Link: https://patch.msgid.link/20261204072921.348716-1-guohongyu@cmss.chinamobile.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/scsi/leapraid/leapraid_transport.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/drivers/scsi/leapraid/leapraid_transport.c
+++ b/drivers/scsi/leapraid/leapraid_transport.c
@@ -1146,6 +1146,15 @@ void leapraid_transport_update_links(
 		return;
 	}
 
+	if (phy_index >= topo_node->phys_num) {
+		dev_warn(&adapter->pdev->dev,
+			 "%s: phy index %u out of range, max %u\n",
+			 __func__, phy_index, topo_node->phys_num);
+		spin_unlock_irqrestore(&adapter->dev_topo.topo_node_lock,
+				       flags);
+		return;
+	}
+
 	card_phy = &topo_node->card_phy[phy_index];
 	card_phy->attached_hdl = hdl;
 	spin_unlock_irqrestore(&adapter->dev_topo.topo_node_lock, flags);


