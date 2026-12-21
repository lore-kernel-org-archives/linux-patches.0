Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870037;
	b=Fqh3u21HT2QVehnFCsgpfxMlMWrxHf7oynC16U9VTj1ftik5ZEpmJE3YiR0uTsW0RzBg
	 ckoLQiHiyyRUBY5OksKi1TCFhbFWX4AkafrtWTzMN4ZIBsz8TXTtOGEqAGblLw5lhQ2vq
	 EMULUpG0FNEKqw8lPt2V7Ayzinm1zFdMt5tjHa8exw82GVedGwAn/HpPZAIoDmtWfjH/j
	 O3sLz+Sz3jPLS4uI2oarFF6/7pe/VHFFic2wAaz2C4XPd4PQB5y0wRyqmcN6eGLLKpN0I
	 IzXPfliOmjjcyvpt1BuBFrfFobU/LAN6A6Zl+I/PEuXJenDVhrNrB5nl7bbYC5Hl9bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zsjdY8Fzvb+pqKN1DHa4EKmC6c07iFbCmshkaOXrjLM=;
	b=5VlPC7EUMZANP9vAWSLAluwfWkYtXV3rZPfaeyn+6x7nHfonOjTj3uFUAs7MO3LzfvQA
	 J/6cNtX5NJpSUS4CFVftJK499Qltzrwy5seytoZkKo3IjS4Me50RqTWXR4DrNk4DDUOtw
	 5GbJp5bKClrjhVS7qO+aGlabPSvNncai6UBenS0h6FAUDWU2lJE67ibIRxCdXCYQG9dZp
	 EPz89o+PkWo39rAPqLT8edorlcyt0lzAYsDhBPeD5DDMX+mJGGd7Adh39ErVkicLGoJ91
	 6wIDd4XHDC08IIL7ynNDLoEmWce4m6barO80/e09jdpZK+sDJWIv742NNNRJU6I+Z/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="G+ExjS/d";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F9DB606A31A;
	Mon, 21 Dec 2026 16:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G+ExjS/d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD5AE1F000D9;
	Mon, 21 Dec 2026 16:20:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870037;
	bh=zsjdY8Fzvb+pqKN1DHa4EKmC6c07iFbCmshkaOXrjLM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G+ExjS/dyp/6TtWNBz8fJ7bCUxPfCIaIAj5MqbUGh1jxDzcurXvrHGmTAZ649scv5
	 qNLWTUtR0c5fr0+pD9RJfpQ8KMKFAUCu/c9uoE0yIJbGGxI26oRfKB4QrOQMspu1rz
	 qB9LCybBxRqN/VJ6JSR6JQfPPUNFhF/wwCwuG7DI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Rafal Romanowski <rafal.romanowski@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 221/336] idpf: Fix vport IRQ name leak on request failure
Date: Mon, 21 Dec 2026 16:52:42 +0100
Message-ID: <20261221155108.511893525@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Yuho Choi <oss.patchbox@gmail.com>

[ Upstream commit 968c6a5a7d832ded607e56632f7e6cc101c6e142 ]

idpf_vport_intr_req_irq() allocates a name for each vector IRQ before
calling request_irq(). On success, the name is released later through
kfree(free_irq()), but when request_irq() fails, the error path only
unwinds the previous vectors and the name for the failed one is leaked.

Free the allocated name on the request_irq() failure path, as done for
the mailbox IRQ in commit 9bff30482c10 ("idpf: Fix mailbox IRQ name leak
on request failure"). While at it, fail with -ENOMEM when the name
cannot be allocated instead of requesting the IRQ without a name.

Fixes: d4d558718266 ("idpf: initialize interrupts and enable vport")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Tested-by: Rafal Romanowski <rafal.romanowski@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/intel/idpf/idpf_txrx.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
index 8042254f08856..690a210153416 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
@@ -4054,12 +4054,17 @@ static int idpf_vport_intr_req_irq(struct idpf_vport *vport,
 
 		name = kasprintf(GFP_KERNEL, "%s-%s-%s-%d", drv_name, if_name,
 				 vec_name, vector);
+		if (!name) {
+			err = -ENOMEM;
+			goto free_q_irqs;
+		}
 
 		err = request_irq(irq_num, idpf_vport_intr_clean_queues, 0,
 				  name, q_vector);
 		if (err) {
 			netdev_err(vport->netdev,
 				   "Request_irq failed, error: %d\n", err);
+			kfree(name);
 			goto free_q_irqs;
 		}
 
-- 
2.53.0



