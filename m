Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914402;
	b=jzHcMUx0ahvaDMM9ULdCPdWLLTeLaKkdSm1TCK8G+ECP9xzFZVLKqH/vUV85VYQxLa+9
	 6gcFfJWG7VFpdGX9tpH8uMi+GbKGvEsUI/7k3So59CQGHZddCNCK8Cnx0wtBKiDi0DRLh
	 Ln090oo66Ybtdzc8zPQV122nhMlqNpYpBYXK12Aixid9zlpDZPkCj1CZlnpnjkzgQlVGz
	 A5tJ7p9+H5a/5RBOENvUU1AoN8nofxRoJpsQVex+67n8ft2jqNt3qTC4I82wZQb1DocOz
	 V1kiZl+eOIgmWITf4eruIthJ9tc9JSrg0JESq2emFXk+4OQqs8GqQYkFknzFUCVMNXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914402;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LzUzmCCIIeEYD0g+lTkBepMpjdK4VZhQH4vZ09Xj82c=;
	b=wZ9Wsa6VSXUUMo+VUNwp2e3mQpA9KvGTSlhMfmiooOWRHzArJr3cJYKz7H2UcQTH6/0a
	 OvtfTBDBMIo4QYCEwwu93r3d4LoP+Rv2nJzI3ikiay6OXG/gVxT4egj8zyP8WM7+pIItT
	 s8kDtMlwkbO/icsXxn9G9M8q+aFM0nMBlDEchknLhUGCuW99Nk4XYcoxSEEt0HEeHkAUC
	 x51YYW9LqNIvPxbrmuYBMsLStMrrywZ/HTQs7asrc4mDsUPsPbd4JSVOj6k9LAA2+s2x5
	 r6ccbY4fhv2yQL/vhG2sK9S5t1yFyjcbnnb4nzAAkaXC3gNkA8Vrw5EY6UPko+Lz/ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eMTep60P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52662606A31A;
	Thu, 10 Dec 2026 14:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eMTep60P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AE411F0092B;
	Thu, 10 Dec 2026 14:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914402;
	bh=LzUzmCCIIeEYD0g+lTkBepMpjdK4VZhQH4vZ09Xj82c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eMTep60PTxA0LdatIR3yVGGFqu6URRtupROn/Nti0q96zJQZv0tGsWjhtkJX4b2PA
	 d/Rh9kvM4iJifspdAuDHPEl1gC35nrbxgvnCXr/Xn3dKsw+2KQzEH0eeJ2KuPZxeDo
	 yk0Rg3B+9SYL26Ot7G07THWKf/4oENqtcMYGBBME=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Stellman <astellman@stellman-greene.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 254/592] nvme-fc: initialize result on transport failure
Date: Thu, 10 Dec 2026 14:35:25 +0100
Message-ID: <20261210134038.942923044@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 1cd4bc001f1e6..bc69ee2bf455e 100644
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



