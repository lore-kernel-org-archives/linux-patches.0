Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914271;
	b=XFQ1kLuUbJO18+koXXMzwzXe2tjNXxHqHNoFS+QPM88pJAj7+N1osOZPbHM0Pzj0FG4j
	 FthQJ0HkLR/2AayRP0euPu0yW3fT3cwtOxKsluZ4f/Sh550es0D616d66iZY3i7esjuQU
	 0mBls7XL1rKvuxqAfG+2qtprMH/3hBqi75RwakbreXw7I2/ec30L4DNp31r0mZ7Lqd53Y
	 srNMBfIgQmyrVOaDsZ4UDA8ro3qvZO61voOoWy3DUomhzTs1ED10UVrF849zvZ7zDr+uc
	 GuqooEameyuCWkwZkVuByq6CctwUG57OBAgYj7eGb9+FJZLa59Vg2eEjdVe+naFK3XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914271;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wTQ6mV2Iqj98V2r1GkgjfenK2IuTWKsZQPlg+QwNbQ0=;
	b=t+cWchd01uZ6KsX/UyZ2rrNzEnBo6kO+PP4fSV6p3z7b5lbQkn1KX6WyqLmY2abNyqHY
	 2rXpmvQ92duHSgwfQxPEbnYhxg3wOo7cAvkN5quvvst4NPi8TvSkBxG2f8lVTqKhN5UCu
	 wTXtnp4G/uQCoxNvf70TjEk8t7DMEGMA1Jmr+V2zqzeO7Ie1BNqrE91eMPSyrqLxunXka
	 b1NqvvTJ3FXZKmcNra48YWejptme8SvWOY25PKF+2f9eDx++UuVy+wYf7O4ME4wKbPCG+
	 SZi+M+whNuYBROEwGmi3IiZOx3aHgx7BoXEr27FfxMwDqcoQYFB478Mwp0oE3oH1G4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bZagvPOc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B3B606A32F;
	Thu, 10 Dec 2026 14:51:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bZagvPOc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 423D91F0092B;
	Thu, 10 Dec 2026 14:51:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914270;
	bh=wTQ6mV2Iqj98V2r1GkgjfenK2IuTWKsZQPlg+QwNbQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bZagvPOc9NISoTYV+DQ9MdGcV6Px2gaNtHBEJRtqkmNhRe1yapCfC/19paPgX0FbF
	 Kg80/7wFSofH/4hcplBCEiWIOXZCBxtO/X2To//FsyQ8Aw6KYXt9T7TNbv1FfEd/Y1
	 rapSKREfD1rMXK9nzuiTvCvQkFktQIqKKSx7j6IU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 208/592] Bluetooth: hci_event: Dont keep the handle of a failed PA sync
Date: Thu, 10 Dec 2026 14:34:39 +0100
Message-ID: <20261210134037.760374876@linuxfoundation.org>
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
index dfe65d4320263..4e4294c4b5a55 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -6552,7 +6552,8 @@ static void hci_le_pa_sync_estabilished_evt(struct hci_dev *hdev, void *data,
 
 	clear_bit(HCI_CONN_CREATE_PA_SYNC, &conn->flags);
 
-	conn->sync_handle = le16_to_cpu(ev->handle);
+	if (!ev->status)
+		conn->sync_handle = le16_to_cpu(ev->handle);
 	conn->sid = HCI_SID_INVALID;
 
 	mask |= hci_proto_connect_ind(hdev, &ev->bdaddr, PA_LINK,
@@ -6572,7 +6573,8 @@ static void hci_le_pa_sync_estabilished_evt(struct hci_dev *hdev, void *data,
 	if (IS_ERR(pa_sync))
 		goto unlock;
 
-	pa_sync->sync_handle = le16_to_cpu(ev->handle);
+	if (!ev->status)
+		pa_sync->sync_handle = le16_to_cpu(ev->handle);
 
 	if (ev->status) {
 		set_bit(HCI_CONN_PA_SYNC_FAILED, &pa_sync->flags);
-- 
2.53.0



