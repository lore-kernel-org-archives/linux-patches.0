Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910884;
	b=fay6mrpmvynIOlWI9OYUpXxkUH1spuXLrv+rrmLHNZ/h8M5myHOMtjYofDWrEx0P6H+c
	 YCW5R2TfSmDjJHvwaV3VH7Wh3S0ZPDzBSvPVntEGZuGpj1Kmt7Qo8N+nX9HIGzsefKY4/
	 gDU6+++iKVv4IWM4Zxf/1J0X9VnjRehO6ge3l9cT0DD0UWhm/xVlZxFURxxw4VK6cTZVl
	 caOVEg77Ah36orzdFXDq3CbXHyorBwr+ZTm9xFXlVJs6FREjrHLo2EkUp14nxrAa5HBG0
	 DuRRwu3fnfonf8jLjCbxOnsgEZJj79F2n4yx6knHwAU47/lxeJ5b+PydrA+yDQLGOZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910884;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LULsFTXXZmsYv5sylgsrKjb/G9+jTy11q+3wj8HoxmY=;
	b=MFW48/IW4kWJ9osuQIdwkmYBAMr60pScXCsB/ULjU56oB2AQSVemg1M/l4lldoy9Pk04
	 zj1jmqLcH5PqL70vusIvcN3ktgfGEFNuYRpADmumMnSAg5dpOj9D6y92AhaEsil2s+tSa
	 Ty4r74WRDsYPJm5yKl2ZkvXKgG0reNqZzLsZSCnSQfBPW8/ftw9JcaFsav1lrYVxjfp1G
	 QAwIMlXI5fc70gu7wW/f4FXJjCKOTFMDy7lpXKBnjuPzJ3cOE1Th6/lN/e/g12iMhZbfE
	 UZHQvqivSQK++lJIKq93Wj0m/nBtYgyDSMEO6EwvCpx9CK9IwVRAKdUmjzJGycUiB2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t95V39Ol;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE88D606A325;
	Thu, 10 Dec 2026 13:54:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t95V39Ol
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E29A1F0092B;
	Thu, 10 Dec 2026 13:54:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910884;
	bh=LULsFTXXZmsYv5sylgsrKjb/G9+jTy11q+3wj8HoxmY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=t95V39OlW1zdeLzysoQAtBn2U4wwcUOg2IpcYkPhBw35z71phX3FdaGa1nhwfYzB3
	 b3KMDFgaV99G7jLsrOiAfvGwB4tBTD6qctbjwIKqwtavfvOlcBY6OlzHZv2hlEVXKq
	 V3ZzZr+rHU3WzXEmiGG7gr/6rKTz4DW3HxLUKiwI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Stellman <astellman@stellman-greene.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 270/509] nvme-fc: initialize result on transport failure
Date: Thu, 10 Dec 2026 14:36:57 +0100
Message-ID: <20261210134030.514871520@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index 3a4030bcfab7d..b96c369ac0ccd 100644
--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -1903,7 +1903,7 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
 	struct nvme_completion *cqe = &op->rsp_iu.cqe;
 	struct nvme_command *sqe = &op->cmd_iu.sqe;
 	__le16 status = cpu_to_le16(NVME_SC_SUCCESS << 1);
-	union nvme_result result;
+	union nvme_result result = {};
 	bool terminate_assoc = true;
 	int opstate;
 
-- 
2.53.0



