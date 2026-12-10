Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912242;
	b=R4iLNFUB/RPj79DASE+68RTCfwr1X5rPksGgsBTMWzKOhU90P8NABLIWDwstrst0v2ja
	 jWlMDx6HVNNKYCR4RiU9kcti+A+FVbWGUote77rO0kugEC5tec5f3b7OYrv3RWCRQseUG
	 lCIIiWPvmaPhRP3zoO7Pjo0DxJc9BVMWr02/UGdPMD7t3isB5ihLFmlWVBeAVNXkmjyWE
	 MXizEa9oWsI85OMKK6EcpKqhoB/3F/YF8VNow19hFxMa3MIZwuVMQgPqhHljuHKcBzCLJ
	 x2a/bKHPtwZyJ+FP3Y6XpfwR+b75sPoaUNBI9rsAb/WG2tmk7U8vs/SzCsX/Uv3Mljg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912242;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XLL64j98bpYCi5IrlFE2YavXHfZlx4U89j3GIxG8tqY=;
	b=0zmsiZBTSoB4bRWKWAo1nEdb6Ia2EeXokvYW4SxiKGGyexkdOxlHZzkcRwmS9Dg9V08B
	 gcZ+7gJsiVcFoD7W8rKbFdDjG9DMPsWXbpVgO84cYa1Xkx4l4hn5SoFsrL97Q9evBHA4a
	 nKPJ6sx45Y+IzEGadnYJtr4uRN0v3zln/jS3yFh9LJbrDr5jiM0W8FiYdhzTBLV1JJYdL
	 8nojH1HOydYHoLEtnBj+wQv69mnnWqWuK6mXFfP373rHmEM77Yd9tKimMOf61hwH4GJ1W
	 stDXNVyVC+Mlg96Lwa+Bo9muR1o+lf9co6uXbHpUtdLF2/NjGf9xxBcAarJHskUIIhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dPPJ6k7y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD12B606A32D;
	Thu, 10 Dec 2026 14:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dPPJ6k7y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0758B1F00936;
	Thu, 10 Dec 2026 14:17:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912242;
	bh=XLL64j98bpYCi5IrlFE2YavXHfZlx4U89j3GIxG8tqY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dPPJ6k7ybFQlYxyjgzqe1v8P9qflYMmWiTcgil+qtDQZ+GoJbHLOmM0JmHZfs7Jd3
	 UteRKu8sy7BD48ay5QInRcdZ2Ig+RHuVFzXLM9UWb1nPRkJ4k4nPpAPv0OgRkN711e
	 tZMHs3aQhw9x9ZS0gerokKOWQE8YryX9o4jdG9BU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Stellman <astellman@stellman-greene.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 245/588] nvme-fc: initialize result on transport failure
Date: Thu, 10 Dec 2026 14:35:17 +0100
Message-ID: <20261210134038.380717552@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index 186d1beecf32b..a01f7582b1b58 100644
--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -1901,7 +1901,7 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
 	struct nvme_completion *cqe = &op->rsp_iu.cqe;
 	struct nvme_command *sqe = &op->cmd_iu.sqe;
 	__le16 status = cpu_to_le16(NVME_SC_SUCCESS << 1);
-	union nvme_result result;
+	union nvme_result result = {};
 	bool terminate_assoc = true;
 	int opstate;
 
-- 
2.53.0



