Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386977;
	b=zbPsfZo/Ndohpzd4mBxzoQixZJ0WBnTeIZJhrtynLlVXiG7W/PRs8fIDmCSSbizP/jEP
	 NZRMbvCUXl6cjijgPJnnvrnfiI6/jqGlt+EnWJwZdvvOXVPKNX8zLjgiRR1pqHW7UyvCD
	 ZCF3/cxn3uUOGBhVe5k7Fc4SckfvzsPHlnO/3tAHFWLw8mmREipkPvtEEId5UYNOZfjWR
	 g0WUxd3DYJ7llwA/D0GBjl6idxQ4BE0+8vOwufoIaEjPO8PnbmZeiocV07f2+39cG5u2G
	 /49cA6mk/u5aVFLDDEL7H1Xh2xwQvqFAzLbBSycodSGNqIgNRpWiY8zorRfDu07s52A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386977;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=75TwD/5UAcGutCk55K9v+aj4km5ov7CWqasRbscDF9w=;
	b=jpLxRB6Q4qpq1htuN+QYDgi3O/3Ou9WWeUb6ivfaYmoIiisPdo3+HGLKVxTKSKnBgZw8
	 w5vVe/aDSGYfIzYFBgOKPagrhBCk5H0Cu4tnSFijtYAiXKYTh7Wn5Mfl3czDi/hr92vfR
	 Nz0ICwLf+tiCWqY5vQjRjJaQ3Lxk8pr2CvPEb2ZTQ1QR78m120Q9epWGRXu0QekErG49W
	 9ywtSwun88hSkShPaN9/Tb0ePTUO61pOgDDRjCbhUxxKZbgkPtDqYRfg091jljscUi7F3
	 aAdX6vUHMfTbPxfYOLenpM9kIP9Nw5nH7oeLKKDegMykce86fJmfrFBb1r/Pv1ha1pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OYQYjlsm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38EDC606A322;
	Fri,  4 Dec 2026 12:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OYQYjlsm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4F5D1F000CE;
	Fri,  4 Dec 2026 12:22:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386977;
	bh=75TwD/5UAcGutCk55K9v+aj4km5ov7CWqasRbscDF9w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OYQYjlsmOvYNThp7mcERMx7rUtuE+aVbaAV8lyG8qPnEs1NLqWPqWb664H4o8xq5Q
	 DDUkV73ew4Wwv55Pu0iJCKWRy8s/pXOdU/cqf6kDIuiZ/rCKYOVV5tMFxSKZqQY6bl
	 MtVjzS3Z39VIyk0EIMfscb2oeptWzp/9NDouQPjs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Binbin Deng <18983559317@163.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0081/1059] Bluetooth: hci_core: Initialize IRK before publication
Date: Fri,  4 Dec 2026 18:53:32 +0900
Message-ID: <20261204100646.205491030@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Binbin Deng <18983559317@163.com>

[ Upstream commit f0cf5a24cefeb629876bd15d668ff062c8655e28 ]

hci_add_irk() initializes the identity address and address type of a newly
allocated IRK, publishes it on hdev->identity_resolving_keys, and only then
initializes its value and RPA.  RCU readers such as hci_find_irk_by_rpa()
and the debugfs identity_resolving_keys_show() can traverse the new entry
during that window and see a zero or partially initialized IRK.

The race is reachable by racing an IRK addition with another CPU resolving
or dumping IRKs.  In particular, userspace can issue MGMT_OP_LOAD_IRKS
while another process reads the corresponding debugfs file or triggers RPA
resolution.

Initialize the IRK value and RPA before publishing a newly allocated IRK.
Existing IRKs remain published and continue to be updated in place.

Found during a static-analysis-assisted audit: candidate sites were
surfaced by a Coccinelle rule, and the reader/writer paths were
confirmed by LLM-assisted (GLM-5.3) code inspection.  The issue was
not observed at runtime; it is identified by code inspection only.

Fixes: adae20cb2d20 ("Bluetooth: Convert IRK list to RCU")
Assisted-by: GLM-5.3 coccinelle
Signed-off-by: Binbin Deng <18983559317@163.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_core.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 7ec3af3a4d0b4..da6c3520de262 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -1347,9 +1347,10 @@ struct smp_ltk *hci_add_ltk(struct hci_dev *hdev, bdaddr_t *bdaddr,
 struct smp_irk *hci_add_irk(struct hci_dev *hdev, bdaddr_t *bdaddr,
 			    u8 addr_type, u8 val[16], bdaddr_t *rpa)
 {
-	struct smp_irk *irk;
+	struct smp_irk *irk, *old_irk;
 
-	irk = hci_find_irk_by_addr(hdev, bdaddr, addr_type);
+	old_irk = hci_find_irk_by_addr(hdev, bdaddr, addr_type);
+	irk = old_irk;
 	if (!irk) {
 		irk = kzalloc(sizeof(*irk), GFP_KERNEL);
 		if (!irk)
@@ -1358,12 +1359,14 @@ struct smp_irk *hci_add_irk(struct hci_dev *hdev, bdaddr_t *bdaddr,
 		bacpy(&irk->bdaddr, bdaddr);
 		irk->addr_type = addr_type;
 
-		list_add_rcu(&irk->list, &hdev->identity_resolving_keys);
 	}
 
 	memcpy(irk->val, val, 16);
 	bacpy(&irk->rpa, rpa);
 
+	if (!old_irk)
+		list_add_rcu(&irk->list, &hdev->identity_resolving_keys);
+
 	return irk;
 }
 
-- 
2.53.0



