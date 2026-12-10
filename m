Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910630;
	b=L8mTfVjGzmUBmPXEAwrrT9Yi4VyQNGcgUOYa1jKdPUVwSU8A1e4kiNklKfjhk6EE51Fj
	 lKHLrjn6ONnt8K6YOXM9i+62V4j2PU6rOsajrk5pavBo1yGQ6onf4Uub8pDpdXaR+4IUf
	 HHLqAKrHsow5crwOboxXFp9RITAd+ezzG0Y/iPmSPJVaeErrtUm8KESGm82xKVaOwHJkW
	 b0cuD97kaXbZdSQeYQpMsWBiUZMDf+lNvxgQN58Vvh4FcKff5huMlRyZNm8Imj5tRTEnu
	 WeI5/eCiQx0+QNCCoZguc4bGS/AxKjxUfUdnGtCj1mZ6xbrOAfsFtiU7/54YN2K0lxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910630;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3soYNdjkImhO7BUzc1clntKMhlS3Jv9yEni12QquukU=;
	b=y4qZJZcgiytiZbd2zQD3l4uSfEQHb/3278cntqiTwp8i6XcFfQ3lfiB52dL/We8bZnIf
	 NOP8ECz7MSDHKCH88Y8KwdK3n+xyrOS8l+Rpr3M4Y+otYkXlF91e9xV/iVaTAwPqZmhys
	 BHgxYaUTU3ZdRfklyPrRkGJztUlRATIgi/UU07ZSIy9RpENXwcPduaDCVwdGusK3e/rBs
	 RgdDSNNfR3zvGwqec27E5BQ2uSWQjxJexJ5BvbW624Zb6M9mT1iU3yN53BBgKQoqkjNH3
	 +BLQqRM4trDe5TUtvmDJkvAZOyc9ji/p46wJb+jUkaA4sPXqLNttCqHfwF/LRh/rJsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="lyNc/H2B";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48C4606A31A;
	Thu, 10 Dec 2026 13:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lyNc/H2B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 257DD1F0092B;
	Thu, 10 Dec 2026 13:50:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910630;
	bh=3soYNdjkImhO7BUzc1clntKMhlS3Jv9yEni12QquukU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lyNc/H2B1gkhI0RH2oPtvXHjKUEKJveRO1fBRSRy8i/LaHVywulyiLNZEQDmn6mHk
	 6gdfNb3ozp4zcZtbmdSrkxNWeqbLHDiUmoi5+nrQeXvQBgBhaOsgdRpkFXs2wOEZ+Z
	 NjyMy12jPsKB+D0PpszQDCLi/A3Yw0hfwSZqDeh0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 181/509] Bluetooth: hci_event: Terminate PA sync transferred while not pending
Date: Thu, 10 Dec 2026 14:35:28 +0100
Message-ID: <20261210134028.161628528@linuxfoundation.org>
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

[ Upstream commit 5e831a19ea7474eb79c8a569dd119714be134f69 ]

hci_le_past_params_sync() sets the PAST parameters of the ACL connection
so the controller synchronizes to the PA train transferred by the peer,
but nothing resets them once the PA sync has completed, so a later
transfer from the same peer is synchronized to as well.

HCI_LE_Periodic_Advertising_Sync_Transfer_Received is then received
with no connection having HCI_CONN_CREATE_PA_SYNC set and is only
logged, leaving the sync established in the controller, using its
resources, without the host knowing about it. Terminate it instead.

Fixes: 33b2835f0b7e ("Bluetooth: HCI: Add initial support for PAST")
Signed-off-by: Simon Mikuda <simon.mikuda@streamunlimited.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_event.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index a63570be71c4d..cb4113805cc6a 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -6256,6 +6256,12 @@ static void hci_le_past_received_evt(struct hci_dev *hdev, void *data,
 		bt_dev_err(hdev,
 			   "Unable to find connection for dst %pMR sid 0x%2.2x",
 			   &ev->bdaddr, ev->sid);
+		/* No PA sync is pending, the PAST parameters are just left
+		 * set from a previous one, so terminate the sync instead of
+		 * leaving it behind in the controller.
+		 */
+		if (!ev->status)
+			hci_le_pa_term_sync(hdev, ev->sync_handle);
 		goto unlock;
 	}
 
-- 
2.53.0



