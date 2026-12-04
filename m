Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383337;
	b=fio9rvaz3TvPJilocd7fAkYqKeK0Z1PIxn43ekT+EurZ//pCsYSz7w7oOOzJAYGv2w4n
	 p8xt0aeTONtppSnNGs6PS32fJ6+nGFyMlZpNAq1GYwmJxqeD2slSlvTp5PaH+SBgFbZtm
	 6IFGdOuutfn7iMubFBRn+mhFsS/XD2RYlDRTGPsIQI1E15He99Az4m9+2xwddX5KhZmLb
	 6LlENBjQ6CCISuoqOrY9GJnYSv6iZePLMH1bJ6kk92R2jNYOh+yp59ezpiANbD1at+7sw
	 BA2TvuwRPvjoYB2hKzwTgfR9bzgjxgpHHBZW7yAGKxutfkXbOTuM5aaqKvwzhaZXHug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383337;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oPfax/t+LfGJaJZPboq6xs28N9TNkq3y40mNd13VuJY=;
	b=ioy+gFP/7CsUUDZXXH8UvKRyLHUY9xgPmta4yIaETRvZdnFESeU5Wlg/If2VM4w51ZWM
	 zHZdgKPpVDsBxhUj1QghaRIoV+Zbdbmbeh7L2HKooLa2hetD4z/1IXNHivMSpIpMkio0D
	 9meG6yc+kU4ZDXL5vB8poFSYyr5ruxGps48rP6jILHEy48gNuOVSvdbJzYhJCv1jYI3V+
	 fXbWwGZNQS/4+JvRG2AzrZJc5BRjs67fHfPVX5Q8vpUh6bBsvQrczt0ylh1LsFOoy2DdH
	 YZvZfRsI2/KUhA2WK/BD+8Cv+ceg5vwoxznFbmW9WDLjitO1Ut07zZ0sU4F96YEC3yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vr7B9UqX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55C5606A32D;
	Fri,  4 Dec 2026 11:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vr7B9UqX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F29E1F000CE;
	Fri,  4 Dec 2026 11:22:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383336;
	bh=oPfax/t+LfGJaJZPboq6xs28N9TNkq3y40mNd13VuJY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vr7B9UqXH/PG8ToZ5kyFj63f4ZQYkVh14rlevZGvvLQvhnQjV/DOqEbPzZ2d8pMnu
	 snOq6CHqwpKJzbcvFGD99+j2B9ZBjZ3uPj+zvO7FNqABPzYhf6LIm9YmCupcNxJ6wO
	 18QwgzYcpCkQJyMzZx7gvNPeRr5CMdLO9bATQM1U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 176/555] Bluetooth: hci_event: Validate sent command length in LE Set Ext Adv Enable
Date: Fri,  4 Dec 2026 19:03:39 +0900
Message-ID: <20261204100614.897855166@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

[ Upstream commit ad7c1f067df2772d73a3a34218a8f5db57ceb41c ]

hci_cc_le_set_ext_adv_enable() read num_of_sets and the set entries from
the last sent command without checking its length.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-42bcc244-62e6-4295-802c-f9a512ca49a3
Fixes: de181e887ac2 ("Bluetooth: Impmlement extended adv enable")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_event.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 6c2717403d418..ba15618645c00 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -1622,14 +1622,16 @@ static u8 hci_cc_le_set_ext_adv_enable(struct hci_dev *hdev, void *data,
 	struct hci_cp_ext_adv_set *set;
 	struct adv_info *adv = NULL, *n;
 	struct hci_ev_status *rp = data;
+	size_t len;
 
 	bt_dev_dbg(hdev, "status 0x%2.2x", rp->status);
 
 	if (rp->status)
 		return rp->status;
 
-	cp = hci_sent_cmd_data(hdev, HCI_OP_LE_SET_EXT_ADV_ENABLE);
-	if (!cp)
+	cp = hci_sent_cmd_data_len(hdev, HCI_OP_LE_SET_EXT_ADV_ENABLE, &len);
+	if (!cp || len < sizeof(*cp) ||
+	    len < sizeof(*cp) + cp->num_of_sets * sizeof(*set))
 		return rp->status;
 
 	set = (void *)cp->data;
-- 
2.53.0



