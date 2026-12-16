Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433659;
	b=KseMCdx62gsz9g4NRR1FTNL712Dcp+dC+5BirHUxpkAbb77f5FWM6IuWRUuwaxzVSEUo
	 561/3ZIl51KD5KFM8wz5kUsGdTx1768c4wYyw3SolfTcDkZHH4gqrChV87uY61TtM0vaE
	 jrIZimVR53/Qu8hWM5ihz+RT1EBBsgdb/xEuTx6WJymkAZzMbS1I8TmebzmDMDSJe0wQI
	 0GcBj7L2M/B8ZKCREFezHbLKnOTKH+XjnGSi+WBx4ZaCfJfxFzo5S9XfuC3hr0wFq9zdm
	 hyA9ffSCoq5RpyImzRzxgaP1EGHX5e+rntbBp7Wv4N1Ra80K6cC86Uvc2kXsqXPJgbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433659;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ScFtoX/9T9k7kQ+G6B6IqUU6k+8dE5LTlNGsvvCqCEc=;
	b=2JSbv6AtvoYZnHQHVshqbu5JXgJ4KbHj/Oqg7dyV2NVhFDgigfZGs/ikXjQj7oNmEFzw
	 N6bqwR1VNIB4jnxnmNGMLnJkpwfjuyJF9Ruk4n6KBwAR+WEWfIIyw2CCMp9KTTU47wRTa
	 l/BSuKq/nYy5xj2EsDewz1gVHuGNLIUi2QtjAKGAvJyUoRef7Kw0yZptriL06A4l+uJHC
	 lpStsUcX7IwJj8QSaNRWCjIdMdaY70n72fOaCd/4zCfspoej/OXUjO8Xp8ymc+0Z6YeB2
	 1xjlKKB0XJJBLfEKEr//NnnwqCkay6VS5QBcjm7jTRDvE1hz+oNK502IP/BKY5NxwkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="TsG6Ps/q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 505A8606A31D;
	Wed, 16 Dec 2026 15:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TsG6Ps/q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A54D1F00936;
	Wed, 16 Dec 2026 15:07:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433659;
	bh=ScFtoX/9T9k7kQ+G6B6IqUU6k+8dE5LTlNGsvvCqCEc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TsG6Ps/q83cG4etqx+nawSMZnWqfxqYaeHp3PRfChZ3oRiXps8Vt/L6ukfFC/ZCtR
	 kesk2tTcUZfKVMHPYz54FMAHPoFWms0kYd7rOeVNWaomiA1DqiSQq7Z6EK5+UhaFVt
	 BZzgkbBDFdHgNzI7mysEaLyXCgGccXfB2GEmzfqQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	Hannes Reinecke <hare@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0281/1124] nvmet: reject invalid write-protect feature values
Date: Wed, 16 Dec 2026 15:40:22 +0100
Message-ID: <20261216145349.492924423@linuxfoundation.org>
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
index 5ac5c16a9569c..a902568ef52e3 100644
--- a/drivers/nvme/target/admin-cmd.c
+++ b/drivers/nvme/target/admin-cmd.c
@@ -1250,6 +1250,7 @@ static u16 nvmet_set_feat_write_protect(struct nvmet_req *req)
 		status = 0;
 		break;
 	default:
+		status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
 		break;
 	}
 
-- 
2.53.0



