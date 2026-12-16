Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444673;
	b=mYp5YfoWknaSfVZAu+HS5Vb9Goj8tLRpwIk8eT2TkFWsysmtL70gpOfMjHVrRgVlbq32
	 L/ZDFZYi8tqslOy+vr9PWQZ3s/JuMg3pq7lfAw+hBBrEga105LyeafMxZ++KuaP4Jpevd
	 HQutUQ9pJPQfuS1UNnRm0zYWdhqXRvsODQVq5vVDXbxD/2j9AJ62BJoHRC26km10Wx5yL
	 zQ+J5phF8KRdt5DoP4Gb2MzBkheFDV9QIY+O/k5kpn+uKYUgII/chMPVUAuYxVPqOkrXC
	 3T+H/GUgpiN/ffHcso50wppEpUzrmoyEitQ6Auh6gy21+axOlfnr7NvOaarSloUYaNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444673;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TVCW6Z+PO9FYa+frmaznLi9ff2ooCoiFrNgo645szWg=;
	b=dgcho6Dbv/62lL7Q02qnGgAeyEgGAdYYvPWvFIO2uHCG4cYMbSqQjRkopEcd/Mk0qjwD
	 gIBtz89ZxZuSofIqFeaP92yaeknMoFvsn4ZbEJnkHSBzJo81cdlSPPzPPGLfS0n+OUm7e
	 XTlLCRa1fAO2ki2IY18w5hN4MTk/FZ4YfLPfTNI0z03kln/DOgyXoa12ehWfhLNvLHPs/
	 AXbqHItfrimwS6xyx5SlYtMWFcE7GdCWf5xum+k9GuOOPMXkgsEvfEV99XjFF6jjjgthI
	 Ed5faXye73+EAcKnYamsunjrFMQ2d/+sg/5ArW9+Z+YTsxgUiHdhYj+zM80rLd/VIIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fHMT6oOk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA1B606A68D;
	Wed, 16 Dec 2026 18:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fHMT6oOk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 225901F00936;
	Wed, 16 Dec 2026 18:11:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444673;
	bh=TVCW6Z+PO9FYa+frmaznLi9ff2ooCoiFrNgo645szWg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fHMT6oOkfjC8H4Qs9aHEZQ7iFu/hUL9xemoBiRdxP3EFVXNDKts5gT76KAs0f0KBD
	 HYa9VMJhtyMnupzIjppPy6/8zORrHocFxDTRP5Ojj80S2sMIBAN/BaeFxr+zLxO2y4
	 zQRDw/tW1Tlm0+0Rk6IkAPm9+sDbk7C1Z8dcpcNk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	Hannes Reinecke <hare@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 190/540] nvmet: reject invalid write-protect feature values
Date: Wed, 16 Dec 2026 15:47:27 +0100
Message-ID: <20261216145251.378527375@linuxfoundation.org>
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
index 426e4321d0287..318e10ef1857e 100644
--- a/drivers/nvme/target/admin-cmd.c
+++ b/drivers/nvme/target/admin-cmd.c
@@ -822,6 +822,7 @@ static u16 nvmet_set_feat_write_protect(struct nvmet_req *req)
 		status = 0;
 		break;
 	default:
+		status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
 		break;
 	}
 
-- 
2.53.0



