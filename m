Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912020;
	b=Q0snmdPLc9QXX8lzG/R48/EzRefopRs19NehEq7S6EpEQRD2Rnq0BefsrVrN+Mz/3b5F
	 s3PgYTigA7y2Gw2UhdJvH6QB9GuWA/RDMdRM9TwZOZVkPTXUrJ0OJQP2Ufq817q3dOHvk
	 eeTl2HRPeSZ2H1iEoSP8Jf3dMJA5pCw3cNsgs43eMJnUQhqakwSeDb3v4o4XYTmZgCgWB
	 On5Y/hfolM9kW4vf0qpScXINyX5AndV98ZBlUZuqC6Mgj0JgFHtM4X0oQLoje9SV77THe
	 5h23zsRwCMqKYYV652h3FV26MfnqJH2dHa0hwvIqVw0OaJvKAQrwDbTazX7bKof2CXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912020;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jeu2NTGkZXc4ArURTktQWM/boInS3UmwqtWEjvxvPIg=;
	b=okilXz2KHxZCI2I5Y1d4gMOlOHP3VPRsuscMFjy/3zoaC98BVZoI0jZMlOXak4H61EN3
	 Vduld7+DjYbtyShOZMd5PbRUe11KBF/vN3acIXa8rxixz3gqE67hOKFpwmS8JxJSqINGd
	 M9qpCJxQYj273Gk78MJnSsszhclt1+DdQGoO6wXHlhvxKSyS5RZhadTd8Dr+uiVbs7gLy
	 F2qChvPe2hdq36y8uUenfpb0u361uPh2tn0xWL1xoZBvKhDDEvlAaxNZkKFdUsaGA0ivm
	 hc5gbR0a5umvuvdM3pspooPw8+secpBeC3sVjE0ocdJFJVqnYA197E0zSJVMyGEqfrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nGgkMAFG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E893C606A329;
	Thu, 10 Dec 2026 14:13:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nGgkMAFG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 491F41F00936;
	Thu, 10 Dec 2026 14:13:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912019;
	bh=Jeu2NTGkZXc4ArURTktQWM/boInS3UmwqtWEjvxvPIg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nGgkMAFG0hcmcuQP6veUB0WUvGe6pjCiuieWlWWNHHz4RJs3iwsJf6fU4fum3Bx2Q
	 ycUdp1GPiNfWHiKIhjD7yRcoeLA1n3O6EcfFMtrd0FMX9qnbhnO8WBKJT5CGI5Jz7L
	 ZZ3IzhLCFqsCVZjVQfrSt7hukAMvVbjf1/Zvnul8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 166/588] Bluetooth: hci_event: Terminate PA sync transferred while not pending
Date: Thu, 10 Dec 2026 14:33:58 +0100
Message-ID: <20261210134036.372098759@linuxfoundation.org>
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
index 64f0ff2d1c39b..7e63e7a5fb752 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -6083,6 +6083,12 @@ static void hci_le_past_received_evt(struct hci_dev *hdev, void *data,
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



