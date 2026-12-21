Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869387;
	b=hHCWgNdbmcUOmUaFIDgvOOrmPYnRXWNAijeyTS+B9LHszKTzINkkZJjEEOtGBrK/nzW3
	 1SKXD+rR7kWEddOX3nMNcV3CDDQssfBeDlOrgirSkDDT3nlkyO4czruicwhrA6JVkQ4Be
	 aZKB0TloxGaoTXu03lsgmGD+3CH9wb1E3Dt68NHpHSNFffXvTCYkX/xImZ+VdLqANyPTY
	 ApcxOPXmz/mm0ovQZY+BRf6BfvgYvPq+q2u4lmFjd7k7f3HDQC7274f3DXcv7sdzLhqxR
	 o4eBHPLfLEPhmHNvjmvuVJL480IrGT/JThuS7ddLLMF0L25Rzo9z/j282y/mBMu6imQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869387;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VCsdQeuECZNpOYn/N5VkLf/AGQ/XtqEPOCKLuN8DIno=;
	b=1ZJhg0Y5v2WEnypD6HGpbPFLxrkLaPLB9lTcoAzMNj+2g+h7edgU6qVKvWLs/jzB8jEv
	 KZ7kKtmB/HkdbDf0c0Q7r+5//tJK58TC7rfSiv3wB8JjaYmWhv8Uw1L3gzsamryvXcVsU
	 FIzAa5rvsc5lSsKsD6E2hoZ2uGw+WLgN7s3JZpSgULeSlBNdhTpgTh+ageLHX9TwLoOJh
	 dCAH4BP/Ot/oJoVX5qhMc8iEt6tOK5WIzEo7x3MLNiZBLT97voOj1hNSuKorUv6T3fqYv
	 VNeSyd5sap/kNE485UdZpVWRfezqTUKOxigs7vIE7POQPHs2ODdv7+vzIL4tsNtphAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cVsckGYm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD14F606A31A;
	Mon, 21 Dec 2026 16:09:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cVsckGYm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B6161F000D9;
	Mon, 21 Dec 2026 16:09:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869387;
	bh=VCsdQeuECZNpOYn/N5VkLf/AGQ/XtqEPOCKLuN8DIno=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cVsckGYmp3Wuc28OaTeVUcm3Hvn2dcGAZqntPA4Fi+x4Y0jA/MiRTHEeWgslF7cin
	 faZGjHxNWzjTgAaYWU6V0poGKKhGMuOVNxnjpcoO0+NLfgPbuRobhK3XHZCwCSOzbE
	 2GgJfdMNgXVNwoIbwFpe8CPi0OekdxtTWcR+KkZ0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kameron Carr <kameroncarr@linux.microsoft.com>,
	Jiale Yao <yaojiale02@163.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Hamza Mahfooz <hamza@kernel.org>
Subject: [PATCH 6.18 017/336] Drivers: hv: vmbus: prevent duplicate dynamic IDs
Date: Mon, 21 Dec 2026 16:49:18 +0100
Message-ID: <20261221155103.719459432@linuxfoundation.org>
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

From: Jiale Yao <yaojiale02@163.com>

commit 25a219e06073b9effb46d15f8efd52d37843ac25 upstream.

new_id_store() checks for an existing dynamic ID before calling
vmbus_add_dynid(), but the check and insertion use separate critical
sections. Two concurrent writers can therefore both observe that a GUID is
absent and add duplicate entries. Removing the GUID once then leaves the
duplicate active.

Move the duplicate check into vmbus_add_dynid() so it is performed under
the same lock as the list insertion.

Fixes: fc76936d3ea5 ("vmbus: add support for dynamic device id's")
Cc: stable@vger.kernel.org
Tested-by: Kameron Carr <kameroncarr@linux.microsoft.com>
Reviewed-by: Kameron Carr <kameroncarr@linux.microsoft.com>
Signed-off-by: Jiale Yao <yaojiale02@163.com>
Reviewed-by: Michael Kelley <mhklinux@outlook.com>
Signed-off-by: Hamza Mahfooz <hamza@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hv/vmbus_drv.c |   18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

--- a/drivers/hv/vmbus_drv.c
+++ b/drivers/hv/vmbus_drv.c
@@ -741,7 +741,7 @@ static const struct hv_vmbus_device_id *
  */
 static int vmbus_add_dynid(struct hv_driver *drv, guid_t *guid)
 {
-	struct vmbus_dynid *dynid;
+	struct vmbus_dynid *dynid, *existing;
 
 	dynid = kzalloc(sizeof(*dynid), GFP_KERNEL);
 	if (!dynid)
@@ -749,9 +749,16 @@ static int vmbus_add_dynid(struct hv_dri
 
 	dynid->id.guid = *guid;
 
-	spin_lock(&drv->dynids.lock);
-	list_add_tail(&dynid->node, &drv->dynids.list);
-	spin_unlock(&drv->dynids.lock);
+	scoped_guard(spinlock, &drv->dynids.lock) {
+		list_for_each_entry(existing, &drv->dynids.list, node) {
+			if (guid_equal(&existing->id.guid, guid)) {
+				kfree(dynid);
+				return -EEXIST;
+			}
+		}
+
+		list_add_tail(&dynid->node, &drv->dynids.list);
+	}
 
 	return driver_attach(&drv->driver);
 }
@@ -784,9 +791,6 @@ static ssize_t new_id_store(struct devic
 	if (retval)
 		return retval;
 
-	if (hv_vmbus_dynid_match(drv, &guid))
-		return -EEXIST;
-
 	retval = vmbus_add_dynid(drv, &guid);
 	if (retval)
 		return retval;


