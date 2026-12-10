Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912066;
	b=RvjTmwBtX8rVB1nrxu7HnNe5fGaOgCeV/j7ighzRqIcAc0mDrV+peDfoh6V6ed7At5U8
	 J0Y26Q5OwqYOBxzJhXM3joBUnDXDP1pZbGnT3rP5sxDAiQFT9bpxG4Zd8Xx8K87I0xbIH
	 M/JhQ7SsiPduXdUJ66IYc8JCyroZRzx9/cD7gE5iBC12XczHgEaeQ+5j2RAjj7AnqTfzs
	 YIoztiqm4zf83PsLT6/4LH+NwEAlB/a0mDxJDTiGO0pCdh4d28ApChfpM6yMQvpQAi6jc
	 dkwiknuuPgZHFe/xRdbXlH7e29pstPDHa4lYyOdW105SyMjAGrf/qV9rauO5OfpNEmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912066;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6xR//ASJFF9uBILV8AuM1LUxbY3ljy+nE19cpBj/N5Q=;
	b=sGMdp9A06iGJZ2vsDE35OlmLPHdj4nm/m52DjzpfjA7F/kPjvSR1tN+xy92OQ4HHlAJ8
	 I1JGEUHbxWLhrrk7Kl/LIwpE5dmlfKNvY5pOenaAGajxXJLFXuNXh81cp1cRc+mskJv23
	 ZOpYx9U5mLORdUJ0qbqpZO7OTWnxGLXITXXUHVCXsn1TV2vBpSDfLHq8LgUqfGWFUNVhN
	 DzbZo+g3vXAdS09KHNeD1VD4pK53hXduiLhMeT3VT0ItwGTF7EEkwuAGarP+EeH2SgomW
	 o0V991N1arZWEpkv4TBwNHfGXWbZVJGbJSwVqd56f/TvuJOfoTiSuxjN6FVwuTdAD2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ba8tCM+K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8801D606A325;
	Thu, 10 Dec 2026 14:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ba8tCM+K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA4151F00936;
	Thu, 10 Dec 2026 14:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912066;
	bh=6xR//ASJFF9uBILV8AuM1LUxbY3ljy+nE19cpBj/N5Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ba8tCM+KZBM4ZvyKQW809dee/FM5EkPDoIcR1zgO7JGYwpQzohtDrtdAHRz/Lz6eN
	 LSMVvJuerSLCmngywcbrdJkAYBgWrAWk33VTf4JnrJtSyDhRfWYBKKve4MMrkS3t7H
	 Ux1XE0v59FDKzXs9XgDNTORsJpgnGn7jzSIhH00I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 180/588] Bluetooth: hci_event: Dont keep the handle of a failed PA sync
Date: Thu, 10 Dec 2026 14:34:12 +0100
Message-ID: <20261210134036.744839308@linuxfoundation.org>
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
index 7e63e7a5fb752..0a3cc6d0924ec 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -6637,7 +6637,8 @@ static void hci_le_pa_sync_established_evt(struct hci_dev *hdev, void *data,
 
 	clear_bit(HCI_CONN_CREATE_PA_SYNC, &conn->flags);
 
-	conn->sync_handle = le16_to_cpu(ev->handle);
+	if (!ev->status)
+		conn->sync_handle = le16_to_cpu(ev->handle);
 	conn->sid = HCI_SID_INVALID;
 
 	mask |= hci_proto_connect_ind(hdev, &ev->bdaddr, PA_LINK,
@@ -6657,7 +6658,8 @@ static void hci_le_pa_sync_established_evt(struct hci_dev *hdev, void *data,
 	if (IS_ERR(pa_sync))
 		goto unlock;
 
-	pa_sync->sync_handle = le16_to_cpu(ev->handle);
+	if (!ev->status)
+		pa_sync->sync_handle = le16_to_cpu(ev->handle);
 
 	if (ev->status) {
 		set_bit(HCI_CONN_PA_SYNC_FAILED, &pa_sync->flags);
-- 
2.53.0



