Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915921;
	b=BNZ/Xl/FZabLj9BMxodyKsK5mL0C3F+DzrGfwLMhXr7M3ft+50UEOvfpMgcVIVgFGIMR
	 L3qzd+1n879ZqiJypFoXvR9xGdiRwTNQGuf3mBaunvlnqXWvcVSo7CE364vO16EsSI+OR
	 nes4wMeh/A5yQkv3N23NHvUOfeymLnUlCC6BCCqcOzb3hpXYCyMLDcaV/KR9yjEjdamro
	 pQxE+8YTPd48Ld0zATEOT2/0UZyuT3ONYzgzpEt7wp9sFQE80+JsK1ENnfz1+c6XnPhEo
	 7bU5EbMCP6c2N0H5yQx3XmkYRhfoq4P/UILSt2fNimYODR2YF2fpbE0tS5ENfN7Z1Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915921;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6TBXm3RMvNsSHp9g46n9rrA73NGofLeiQZBBqymsPwU=;
	b=ecatIwPtemKbS1/LEOAI8Jj+WUxgsYecIUWXEhW3337zAzrI60RGbHVk1ZZpsYM7mN1y
	 i25I5UthHYGsgsr48TMmxfQ/uMZFN05ESbrQ2mVclJnaWo255LZce/DvJC7MMNGlfo+Xv
	 X+6HolYZzavd//Eo+P0FmD4h5RZozyJbfHui10mA7ODdsnbp73cE6OaRGc/osXgDW8AY6
	 k8muyV3YlO4qRKqn8S3iAqYRhXm3CB67clN5DU8iahT1Qws2doDatalIgruNQwl5XkYYb
	 /6MsIuUm2nqsE+O+sl1rzqx5lJrQSC2RUqmW9msKZ2VXdZH5046YaxKJDqBwCs53siA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="UK/RGe9G";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEEBB606A31A;
	Thu, 10 Dec 2026 15:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UK/RGe9G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03B191F0092B;
	Thu, 10 Dec 2026 15:18:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915921;
	bh=6TBXm3RMvNsSHp9g46n9rrA73NGofLeiQZBBqymsPwU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UK/RGe9Gt3tTjljnTpF77o01wv2OyVMWggi8NCmCtEN+nchuuUBNXok6WClViM+XG
	 1X4ee/KIlU4fCWrxrzh7dHbhfmjlmcHiteStfYQ9cgkGw9iLHy4iCXFTBiAqqSqrSz
	 vu4bIYjE0pFyxPr5m6mEt5a2bA7j4r+4TrrrnjHY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Stellman <astellman@stellman-greene.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 201/502] nvme-fc: initialize result on transport failure
Date: Thu, 10 Dec 2026 14:35:49 +0100
Message-ID: <20261210134028.544155241@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Andrew Stellman <astellman@stellman-greene.com>

[ Upstream commit d6beb0073327394bce5777bcb6c7583f9e91714c ]

nvme_fc_fcpio_done() declares result without an initializer. When a
command is aborted, it jumps to done without setting result and passes
it to nvme_try_complete_req(). For a passthrough command, the ioctl
then copies that uninitialized value to user space along with the host
aborted status.

Initialize result to zero.

Found with Quality Playbook
(https://github.com/andrewstellman/quality-playbook).

Fixes: 27fa9bc54541 ("nvme: split nvme status from block req->errors")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/fc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
index ec3c12f2e52ea..87cf14a2d9688 100644
--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -1895,7 +1895,7 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
 	struct nvme_completion *cqe = &op->rsp_iu.cqe;
 	struct nvme_command *sqe = &op->cmd_iu.sqe;
 	__le16 status = cpu_to_le16(NVME_SC_SUCCESS << 1);
-	union nvme_result result;
+	union nvme_result result = {};
 	bool terminate_assoc = true;
 	int opstate;
 
-- 
2.53.0



