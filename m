Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868488;
	b=3Z5/UTIaenaZoT8CNZqch0R4/h8I2cUginmvDFd25omfmw0O8dZ06rgSxhUNwnIFAKxr
	 OmYmuyNeFJcHx+PPujqt/9yoPAUaFs9wrq+ysQ/PoHFTQPr+/kXM+42Wd3HooErpYX77b
	 j+oew8NhImlyITUtNFZjc9aU9RIE8xZ/UKWRRsXjlKI0RDROKojWH9ZuTNeIBtBuk3iTI
	 aQhVjdacQtsccbVdTT69YuxjTb0o80RTkxw/UvbzPGsqvg+Q1ZMReid7YTfNX6cXmZaRH
	 koPcz0T7v9OaraTouzJDxrAaqj2q/BXkJTLQS7QJ3PQH31k3U49GKtwp352UZ7YwEjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868488;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HQLcWR3+FOXbVIhp6mnWALh5Pt63OgtWy5moCl31Xz8=;
	b=TBZ8m81VRQFayxGTre8mqesKIbpQnw5vEA+7cCvnIG737d3aVbNbVuS6PMKMkNK/vF4n
	 QGUYExwpc67mqAb4O+XNnRRrUyFXiIB21PqE3yRXkwcmxvY36lBxj2UHXfz4wGMJPbQT0
	 ViXaJ2BX6Gd/YwmO6XxXXD6cmoV3El8TMrEuFqM2zoJvsKb5cPk4sLW6rpZfzJOu0x7tC
	 ICMtfCwUEg0Lyxvdulc3vZJ9MzcoE/cVGUhjaQSdxsrYssNXNf92uS59KrAylyZUkiHv6
	 v6TZZGUjwCvjAJybzXhxCFQ4UTt3td38YdyfL3JiDfz8WDq+1EweOXWNSmfvLtxWUFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GXi2Yi6L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7307D606A333;
	Mon, 21 Dec 2026 15:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GXi2Yi6L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D57AD1F000D9;
	Mon, 21 Dec 2026 15:54:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868488;
	bh=HQLcWR3+FOXbVIhp6mnWALh5Pt63OgtWy5moCl31Xz8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GXi2Yi6LDnJPOgIz/mi4jSGcjHOFhRrDypp5SASn+MZzPn8DOr5/e1/g2qRiWSBJ/
	 rs8BS5AaW+dRqpP2O5yL6SxdKFoPBkPKYZPcsLbmJxwWBSiAO3A+pFR7QUz5RKNuwB
	 wy26teZ6ozyMGgzZ93W9cuI7NQMcVlKgzwn6m1rY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kameron Carr <kameroncarr@linux.microsoft.com>,
	Jiale Yao <yaojiale02@163.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Hamza Mahfooz <hamza@kernel.org>
Subject: [PATCH 7.3 018/359] Drivers: hv: vmbus: prevent duplicate dynamic IDs
Date: Mon, 21 Dec 2026 16:48:38 +0100
Message-ID: <20261221155106.430506420@linuxfoundation.org>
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
@@ -739,7 +739,7 @@ static const struct hv_vmbus_device_id *
  */
 static int vmbus_add_dynid(struct hv_driver *drv, guid_t *guid)
 {
-	struct vmbus_dynid *dynid;
+	struct vmbus_dynid *dynid, *existing;
 
 	dynid = kzalloc_obj(*dynid);
 	if (!dynid)
@@ -747,9 +747,16 @@ static int vmbus_add_dynid(struct hv_dri
 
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
@@ -782,9 +789,6 @@ static ssize_t new_id_store(struct devic
 	if (retval)
 		return retval;
 
-	if (hv_vmbus_dynid_match(drv, &guid))
-		return -EEXIST;
-
 	retval = vmbus_add_dynid(drv, &guid);
 	if (retval)
 		return retval;


