Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917240;
	b=vRgQoIXxYjItxNThwiLG/8IfUYF2w5m46OqnDpgjYkiBQv6m1Ec/Q0t61cc/O4k+RTzK
	 IQFOLzB5PW1XdA3vLlpTqrvY29TdjhQ+rtXsOu/aHLthpH31l3bIF5xG2LvA8WhAS2P5L
	 BTQTINfCvuaEIP4DXtIunlHm8fN5kkmE9P+e2vc4YkdlQBuJHjJeeQ2RfnHr4Lf2ZLtEI
	 X/mUTYXaogLIsED1ABtWI8/ftHuguKixJ6XToYuBtCefdwnSOInKD/nOkrSQyPB/i/Uc8
	 vWae0hw/wxbPNZ2TAj7d+uznpwhJVIY6wFUXpD3KBxFVsRALFJD2lyp5GCi46b4UFTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917240;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QRdIFcdlc75D0hxA0CNCyR8o/7C9oowCNjvLYaA3StE=;
	b=g9EQWTkv4a0s+kb/3z9hKrhnlpiIltFUODpbzxCHE7vtLBTTz/UCEhFaydzl4MMCvKCb
	 +ydxU7ve/2rVQE40WxBdWqeU+J43+LgzPryOYQ5kbY9i/zOW85JQZcALXNTrcclgeTuf8
	 ahuPFcWCSfG7UKLcw9ELV5zDv1+XCWP/SG+X0EzOykhUAi9Q6/zMPrQw8laUBb2gWiuLI
	 LYg+72v97kCa0fGUJmTGlnubZc3YYb7inqfxvwNGE34+Z+BHND/xHJZwGJ/XSKQFHr+KZ
	 1AEVnL+qVvtJbcF4yhsIdSc+mdGOcORcygMR0bMLq58deWv6p3rVtL5WMBwcnRfZ4zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fKXEM2u0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4B1606A31A;
	Thu, 10 Dec 2026 15:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fKXEM2u0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C162B1F00936;
	Thu, 10 Dec 2026 15:40:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917240;
	bh=QRdIFcdlc75D0hxA0CNCyR8o/7C9oowCNjvLYaA3StE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fKXEM2u0Mb37XV1rsEcmrjuvq8fuoHjMUR1nbcZx0J/6irUiIQedIDjSdAfGeV+Tx
	 jLDObnkB5oXCmt82wypddKVpeqCbFoABRpayYpZGKaDSo+kuPs3zpFzM7PFqqGDo1Y
	 dq17MZxoI0dzuM+dEgHnUSlNCBvgImr+AktmFiCc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Stellman <astellman@stellman-greene.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 161/443] nvme-fc: initialize result on transport failure
Date: Thu, 10 Dec 2026 14:36:04 +0100
Message-ID: <20261210134024.347407581@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
index c57b209744f61..3e4f97786aca9 100644
--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -1923,7 +1923,7 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
 	struct nvme_completion *cqe = &op->rsp_iu.cqe;
 	struct nvme_command *sqe = &op->cmd_iu.sqe;
 	__le16 status = cpu_to_le16(NVME_SC_SUCCESS << 1);
-	union nvme_result result;
+	union nvme_result result = {};
 	bool terminate_assoc = true;
 	int opstate;
 
-- 
2.53.0



