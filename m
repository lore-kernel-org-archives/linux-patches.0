Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388895;
	b=1tstnAs/ftJVtAF+29uTmrMMAwpQZFWTMQrB55PuC2OdUstByHhiwBkWgHHb207+mxKt
	 ewxW+qTXtzjeGTE/PBQgNdD9CgVdJcw3gyCAFpX9K6MXgUofkbOhlEelSEn7SX3wDNxYm
	 9xXmELrqfv0VulfVqX2/xh/5Co0TnoFJKlbe5klvk9Wl90CIsn3RYDShEketuz9/MBuvx
	 zVD2NRw0W4IR5qBfq71ZtGY7nMNB3QSY3oaN4gb8AOiGYR7MykSSv5x/dknWhjn76ncpg
	 ttz8cCWkGNtUxNd+UTKvFx7Pk1gmj/+zsARHMBJgqxE+BGIwyyLqsVG9RaQDfzvoyOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388895;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tnh1lRmCb8Pa/6OuggvGmkbvrPZJRlJtspr9c8cff6g=;
	b=z6vnE4Etyck/Exl78YcMwcPkcKfepmoU5B3FLu2NLM9WyO45Up/tD8zKloGzw9LxP+Ti
	 st5+D5FodUxIdHoe9TSy+8Pa5EIjP+A9qwhFTSMeP9JwuzaBy5KgrMFrw1Qz/X/jiXNb1
	 AVUxrwBo8G4MpkezMKsW9zDi/EMPjbUd0AnLZFFc95lle8naCdFgagBiKfoN0ZTx3sA0Y
	 0sKCkoZKt/wmGFO8V7WCnWIKQs05e/H5j1aiuXeMhF0cIgnn4W9UcopQhwXlg1QRxS3t2
	 ztdtbDnosNQyT/uzBsPytM6SpyvUk5Pl8fwm86oQEvx+eBEOAd6bAAVM4cljimGeBpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hOT4M1za;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55423606A32C;
	Fri,  4 Dec 2026 12:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hOT4M1za
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4381F1F00897;
	Fri,  4 Dec 2026 12:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388894;
	bh=tnh1lRmCb8Pa/6OuggvGmkbvrPZJRlJtspr9c8cff6g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hOT4M1zabTw8H6ZOp4D7t6fAlac91FCcO9l3Miue9ofsc6wV1ZiLY7VBa+OfBfVTY
	 fSa8U6rrwZ8xT2DdOEAt5tQutpmVxFnKY369bPiGavZUNZTjQmbP72Qwz2CM0unVnP
	 EeuB6Ecj7BmUhe7uZMWBhzZJ8k5QTLiI8s7hj8Z8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0790/1059] Bluetooth: hci_core: Take req_sync lock in hci_power_on()
Date: Fri,  4 Dec 2026 19:05:21 +0900
Message-ID: <20261204100704.493474101@linuxfoundation.org>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

[ Upstream commit 6a296a4658124490d7dddd2b751e5f9ae5c5aec7 ]

hci_powered_update_sync() issues synchronous HCI commands but was called
without hci_req_sync_lock(), racing with other request users.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-1baf7393-3aeb-4fa5-806f-19cea743b9f3
Fixes: cf75ad8b41d2 ("Bluetooth: hci_sync: Convert MGMT_SET_POWERED")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index ff31509ea4728..0e5ab33d553a9 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -945,7 +945,9 @@ static void hci_power_on(struct work_struct *work)
 	    hci_dev_test_flag(hdev, HCI_MGMT) &&
 	    hci_dev_test_and_clear_flag(hdev, HCI_AUTO_OFF)) {
 		cancel_delayed_work(&hdev->power_off);
+		hci_req_sync_lock(hdev);
 		err = hci_powered_update_sync(hdev);
+		hci_req_sync_unlock(hdev);
 		mgmt_power_on(hdev, err);
 		return;
 	}
-- 
2.53.0



