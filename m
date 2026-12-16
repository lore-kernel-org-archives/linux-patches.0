Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443016;
	b=SYez1LXfwwsAuNOz6sWnqFRxKGWwcr6I5FsAn93KjCHhSFDTm0UdLd07JqGAQupAUZQe
	 ROBfAhIRSeJgTRY7lxG05ShENTmStF75G3Bcj2yiasn5XChKIvU16uKmTrax2fIX6vFH0
	 bNgAebERMhe/3Stf/RmiVk3+cRfDCyycA77MOKQeH2s+9MhnjhVZkYOaRyg89BZiWS9fh
	 cKfFflmCrP5BUcF3pabJXIKqZ7sF5LUoCEYAN7CXS7xOJv7MR+gTV4T2FTbS9mAbcWbKM
	 AV5KvzAJDPl0tvsWtrzgMLmaDZAvNJ8SG/3NbmfKEvCE0u6281YBTV4Xet/J7H+IL5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443016;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LXRSD0hMQp89onQwWGrZ1JzWwGsQoBA6OoJhP8gMefg=;
	b=mufQsVA7ifowHzaKhcCCsTE3SJZU5V2NaTkDiYMFFPPQ3a/oNFr3uy/IZzP8CVVvCJdB
	 Vr+pM8mNoCE46L0xvXhwyQkMk1qypwe57qCYOhcD+yEI/d+Behm+NIbPScNJN8c8aUpGl
	 ucBXGahIPzzeiJVEInW+0R+QsjG+Btjgfp7wAUKnHm7HHNZ1sn8nyvr3GAFY2x45OYGB3
	 n25QOnWO66FHQy4yeQFkoMLbUGmdR3dUirKnbKmGj5xCnUSJFYTK45DNHrffL03z/YAqQ
	 EbaRh+TU1HCW/dnt+Wj3nvTDSYOvRxF1h7a2ZjGTPZnOruGm+eXL2xKa18TWuli3OLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hMJyXxP0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 843D4606A31D;
	Wed, 16 Dec 2026 17:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hMJyXxP0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 923741F00936;
	Wed, 16 Dec 2026 17:43:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443016;
	bh=LXRSD0hMQp89onQwWGrZ1JzWwGsQoBA6OoJhP8gMefg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hMJyXxP0Ehdt8m9YJ0E3y7ogxy1VSMLOo4UO1ZBUV4IdzWZxW0G0D9UmdUSscLJA0
	 GGCc9dM/0euNQmI4dk+Q+XBzGOzeDWjdG360OTanKLO4W0YkTd164/ltvFU2ATDf3N
	 9KVZ71ZOKggEAz23t9X8mrjAX1ZkGA3GAlrZiPic=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	Hannes Reinecke <hare@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 204/631] nvmet: reject invalid write-protect feature values
Date: Wed, 16 Dec 2026 15:46:20 +0100
Message-ID: <20261216145259.554485434@linuxfoundation.org>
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

From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

[ Upstream commit 21f0f264962358f3af6e08805b21d32abdd0e35f ]

The Set Features handler for namespace write protection currently
accepts unsupported values. The default case in the write-protect
switch leaves the status unchanged, causing the command to return
success even though no valid setting was applied.

Return NVME_SC_INVALID_FIELD | NVME_STATUS_DNR for unsupported
values. This also prevents issuing a namespace-change notification
for an invalid request.

Fixes: 3a1f7c79ae6d ("nvmet: make nvmet_find_namespace() req based")
Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/admin-cmd.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
index 9e5050fa7a574..4a5c517cb3364 100644
--- a/drivers/nvme/target/admin-cmd.c
+++ b/drivers/nvme/target/admin-cmd.c
@@ -809,6 +809,7 @@ static u16 nvmet_set_feat_write_protect(struct nvmet_req *req)
 		status = 0;
 		break;
 	default:
+		status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
 		break;
 	}
 
-- 
2.53.0



