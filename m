Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910667;
	b=qo+YTERtFHXMG9L6LPoqMJmlpBhkevRLs+tfvJ3nvRUK1W4fS7D7WMOYyvNHMXv8sWqD
	 9DFGXxsamP3HwdDBEwARcIc9i0/QUYhD2AlibD0/jcZnFZFlNOtvTaA7rbCBWuDQk29oq
	 tQgdBAfDCYx0KQkNQ13zJzVoi+6TBn58b2PzMDtU7JfDmRGtuXhIYv0pxqBmwEoL0n8iQ
	 rDq8ExrsL0jE4p2Hs+ltSmPLD72dxzoWJEWom1+iwK7HktdG/XFI1GvtOYdgNls08p4fA
	 ebZUZuwwW+NT49F7Dn/IQ02jPGp9Q65bp35KnkJIF5+eItGWwgBJCMUB+4+lF90q5lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910667;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GqArQPEmGUQ/6ssbhklM+8vEBWYxvIiXE+bbEUmFVFg=;
	b=TI8BAx5wmuwuVq6ZCztzpLdzyMKXVOXM8Izun5RbktGyh0fKwjnKVGwu/TGoOdhiBtvB
	 DLetpoWRd8TrtqFskifhOhKEAfjqKU8uaq0FmwcuhApegIr4Ns0gk5wXzsrtri3/d6ebO
	 mLpboJCbQbTU6wLznkD0hkLfja1Znx7yXTtEoR3k8HHUUHyMAU08Vn/gZmyFhT/gGsXGl
	 oMCagldWBmwdJUf52h4lcjKcS5ceFUK6FQzDEq6xKkd/7SLBXqzwqeCLLKWYKs5heb1Ku
	 ztfxXi2YO+QYvE4wIuxIsClLAJErE/Yeh0tpJ+Yl3WID5tRQfKCt+nzJ3TTVEnfACew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Fr9GyHql;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EADAC606A31A;
	Thu, 10 Dec 2026 13:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Fr9GyHql
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BCEF1F0092B;
	Thu, 10 Dec 2026 13:51:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910666;
	bh=GqArQPEmGUQ/6ssbhklM+8vEBWYxvIiXE+bbEUmFVFg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fr9GyHqlPxbzli0elp/939JyU9XYj2JbVXfEINBG743CMmjcBfNaZsw9eEgC6G7p2
	 4MH5vqPYh5viOs7ckYRfiAgejVBrherY+FudVhaCwpf88xkNxM5dP+cRJSpssPD61p
	 4OBzmhcUVam2FPuBj1QTpFDogY81zYZs0SP02g88=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 193/509] Bluetooth: hci_event: Dont keep the handle of a failed PA sync
Date: Thu, 10 Dec 2026 14:35:40 +0100
Message-ID: <20261210134028.486528685@linuxfoundation.org>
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

From: Simon Mikuda <simon.mikuda@streamunlimited.com>

[ Upstream commit 3bd17f726f20fe6bbc84d60d3c8966e6605de64f ]

A failed LE Periodic Advertising Sync Established still stores its invalid
handle, and the controller gives the same value to the next sync. The
lookup by handle finds the failed connection first, so the PA reports of
the next broadcaster go to it and bluetoothd never lists that broadcaster
(btmon, shortened, on a 6.18.2 based vendor kernel):

    PA Sync Established: Connection Failed to be Established (0x3e)
        Sync handle: 0, Advertiser address: 50:1E:2D:00:42:2D
    PA Sync Established: Success
        Sync handle: 0, Advertiser address: 50:1E:2D:A1:5F:1C
    MGMT Device Connected: 50:1E:2D:00:42:2D

Store the handle only for an established sync.

Fixes: d356c924e7a3 ("Bluetooth: ISO: Handle PA sync when no BIGInfo reports are generated")
Signed-off-by: Simon Mikuda <simon.mikuda@streamunlimited.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_event.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index cb4113805cc6a..3932da760701c 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -6819,7 +6819,8 @@ static void hci_le_pa_sync_established_evt(struct hci_dev *hdev, void *data,
 
 	clear_bit(HCI_CONN_CREATE_PA_SYNC, conn->flags);
 
-	conn->sync_handle = le16_to_cpu(ev->handle);
+	if (!ev->status)
+		conn->sync_handle = le16_to_cpu(ev->handle);
 	conn->sid = HCI_SID_INVALID;
 
 	mask |= hci_proto_connect_ind(hdev, &ev->bdaddr, PA_LINK,
@@ -6839,7 +6840,8 @@ static void hci_le_pa_sync_established_evt(struct hci_dev *hdev, void *data,
 	if (IS_ERR(pa_sync))
 		goto unlock;
 
-	pa_sync->sync_handle = le16_to_cpu(ev->handle);
+	if (!ev->status)
+		pa_sync->sync_handle = le16_to_cpu(ev->handle);
 
 	if (ev->status) {
 		set_bit(HCI_CONN_PA_SYNC_FAILED, pa_sync->flags);
-- 
2.53.0



