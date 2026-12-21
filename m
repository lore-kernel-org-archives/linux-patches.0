Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869091;
	b=GfLuXqu4J8WQTuNSNTtLNhmUcNBea2NzZNsbGmi0PJLu0gcTaJk0PO6vTaQooaTTosa/
	 ui/3N1TZcexBTTq6u3u7L9MeDkrlIhTfG+2NYmFkAZPezQE+6LyZiBUn9r+7B/DENloVw
	 L7sAPDTYV5FgwdDwffh2EKFaPTtSbtpdyWKYl8uiObpLnLPIFa97KNcgDUthyLuYYezWk
	 9nH0dnFUmiqNhzQf1lx2PoMlps9TmxdHFw+juEn9kjhkGYEjp7AOVwFw7RUD4JXw/biVs
	 OwYjaYjL2EeuACiZ9siZ89b4EvRtMi58AEvhWwe0g09X9ZByNalsYoZEeIQckg3QSNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869091;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sCtwxM2YgVjHuKYjyLKkLxXGvEyNGKuKBhlEOtfWptA=;
	b=bgq+CW6v6oJCHlKUgQ8nNMSk8MTkrDK0vBEhQAeQj/vOTekYbVRB2XtwOxnTlmHxdw03
	 QDBKG1VW0H2tB4D0G/hCMC0eWQm//WRiVbfB8/XQGzeNFonqXk7ArW/F2Ld7RxCvMFQ2k
	 L60Fw50ymyAjmlTkfqXuXFoe2Lp6c5TSYK3Xx74oJZfQQIPjXdo7NcK/I0x9Xe7qHk8Vk
	 XnnsGIp8+wNeTpGZ7ff/Id+Z9KKBWfcInQO4SkMMhv9GCITRzDbTt1gujdIpZ/LVMIJsC
	 cKeBAoIPkewHzueFgdhmPgvWuNshZRjZL0cDAR0cvn8Up+rIp1ZtXs646SxI+vKYVBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JSSjlRJH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DCD1606A31A;
	Mon, 21 Dec 2026 16:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JSSjlRJH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE6911F000DA;
	Mon, 21 Dec 2026 16:04:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869091;
	bh=sCtwxM2YgVjHuKYjyLKkLxXGvEyNGKuKBhlEOtfWptA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JSSjlRJHSzDn8o1b6+DZLIM1X3ltf7agG45C1rBXpGxEKvvaKaLt0hQWN2KJXA1g5
	 FFtll3mZ5XLALBQcjUZq+j9NJMJpTIPdS0xrMcmXcErH8LMxK/suhnvVP3N7cgkoHK
	 9YLGbg7u5ZtO7MEc9lHtTDlTM9WyfE9bnKyyaITk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Rafal Romanowski <rafal.romanowski@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 257/359] idpf: Fix vport IRQ name leak on request failure
Date: Mon, 21 Dec 2026 16:52:37 +0100
Message-ID: <20261221155112.020917744@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
index 4311ffa30bb18..af3213eae393e 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
@@ -4067,12 +4067,17 @@ static int idpf_vport_intr_req_irq(struct idpf_vport *vport,
 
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



