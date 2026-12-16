Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438274;
	b=QxKLa9PFlE491quUK7v+eMpXYcTZUR10mu+6xfjPONIWDmTUWkqHOer7u7g1vpepUlpz
	 MdIPfPNPUkqnn3uTircS10NYP+kGLI+KjuL55eoj7HpKnntrzYuhBe/sV0D4H7VwyRt/J
	 /Bjq07g/El9teiOOZNfZfo5zCl9gorgQzScRdD3g5khjC37Vi/tsBMgpSTv7q2uWCaySE
	 6LvtxMCiZ1UNTm+SyCwX/yRqxg9Tv1w1C5d3NZhb27Sls2dwzE5iuVtSi3QxbAHaK8mvo
	 /rHhYTEracD0pK9RQipFrAC+naWbFq403sAdxBlXHUh+9jeOX2ccXfrc/mNR9KyR6nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438274;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SoxIV90Pz3EgE+smtqRHnnY70LfLdtpfaa+gXW+pkpQ=;
	b=CRFFf9K5+q8P99uEIhQF63WCYnFbtT1ead3mT6yW/iOm4XbES42O1CLRu6j7Q/U8m6OK
	 cuIyfFam0e/Xs7FrvmZFvzjAl+T74H5QJg8lgWHEkxIlMNp1+et9L784L6W9MJpLkiC+k
	 RC3l2WhNDrbJB33BOZgb814jt0LSlAkH7k1OnopMrVdMvhwqPT6G7NbSEvdDspNgEGKWW
	 8iW6bsXdtdcZZ8aUuJC7dh87hWwCkLW1jzIjFG3qWo0pW1ZGzNTJLDDRq5y6tkJPhdf7f
	 NzDMZXJGRc7kRfYbei1T1JjrIp9aBVbzQ3JkDNva6hOvYy5RF28sLhVsdVDOk7tc67g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ULYBt5sy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B2E606A31D;
	Wed, 16 Dec 2026 16:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ULYBt5sy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9CFE1F01562;
	Wed, 16 Dec 2026 16:24:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438274;
	bh=SoxIV90Pz3EgE+smtqRHnnY70LfLdtpfaa+gXW+pkpQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ULYBt5syQLK0LawzEFAQPzEzV3ty+ozzrpzwUvl2tgvGI/SFZTRh3rRSO9OKwhukS
	 xmdA99FNFx+d34lX9YYPO97GpZYFeXD+kUqEm6+LcEl9iB/nC/GpBrBsnpONu/IpEQ
	 aKjiTie6m6KKFfzk7PMkQx8450LAT4HQui8WeeKw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	Hannes Reinecke <hare@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 267/986] nvmet: reject invalid write-protect feature values
Date: Wed, 16 Dec 2026 15:42:06 +0100
Message-ID: <20261216145335.774190853@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index d39e314638d4c..c8601ddcb9e38 100644
--- a/drivers/nvme/target/admin-cmd.c
+++ b/drivers/nvme/target/admin-cmd.c
@@ -1253,6 +1253,7 @@ static u16 nvmet_set_feat_write_protect(struct nvmet_req *req)
 		status = 0;
 		break;
 	default:
+		status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
 		break;
 	}
 
-- 
2.53.0



