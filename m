Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388970;
	b=UgcmPrONP6j3rivycsPFkzyLttmznIM6GpKhgN5xX1JWTE9XSfMi690be8ivg1OZaqOj
	 171yy+yQnokwmG6Sao73q0NackmSb+qWajx6Ocw6HqJ6hFaTVM47KRQctaDZpVwW2L0ha
	 hgZBhyxeW4diSNReMTSgeQFGJtuQ/9tmSsiSalp22hespNvstjqC0d+UC8BnHoHBVsQyh
	 O26VUy1E+9OSqBCqOfM708nIJMpTcmoBgsZqq4lGKgDmlzHWy32usFldHP5A3Ry7tWhPF
	 0oOrJ2JjDPvUNbChWXzAoT+x0s7xkX8Oo4sehRcaFGQ6Pz7gEcEI4c1lUXXoscSNFQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388970;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fPRqDwDGBASqeFu/yinhNgLot87owHoFTfSQJ4hZ0Eo=;
	b=NrPBebVYhwqAbMVICpe+vlk1EQDpUaeJtaZ2nyLkQmrY/dcGU/iJoiweevhFtYSLrmRU
	 S8iHc8KsxlMUPLwm6835DnPGcxthQzR7DKOHsA1ND4eGbB3C5E9qk2mDzB7nRDCZqIjPC
	 i8Q9etdKP9/7xZKVn+E6dnzA7TPguyTMBBiwthENkRFVXkGSDFKLq2Us5YxWi9xTQi29H
	 DfxJERIf2J3L3128zP76dyuWmhUDS2anoHQ2+R8a+8+mdAub/E3ODt8VTPOa25Yw5f0CB
	 6sIY5mNvvqeC1lO0eFzoYr9P5NdqkmpBADCfW2bJw91A2AQsuADnHQN+da90F6lVuFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=edwj3TTT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 628A8606A332;
	Fri,  4 Dec 2026 12:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=edwj3TTT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12D4A1F00A02;
	Fri,  4 Dec 2026 12:56:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388969;
	bh=fPRqDwDGBASqeFu/yinhNgLot87owHoFTfSQJ4hZ0Eo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=edwj3TTTVZKuR1CYt0xJy9tKBmNGW30h62g4EBWJMPO1UFx7+0AjVEBWm2Gw9s9wk
	 b0WHkWt6bg2o8gQoqne83vo9kbHKO3kDVmL+4fyKd2W5cNVR53Mm3UUmL5KdQzXZxF
	 qYcO3sr9D6+E05t8d9VT3HV8jZXYPJ7XnoWYO67s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0801/1059] Bluetooth: hci_core: Dont fail removing a monitor unknown to the controller
Date: Fri,  4 Dec 2026 19:05:32 +0900
Message-ID: <20261204100704.777103162@linuxfoundation.org>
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

[ Upstream commit 8d3e5e6fe6d0be5634b28788abf5685d571b13a4 ]

hci_remove_adv_monitor() frees the monitor when the controller has no
matching handle for it but still returned -ENOENT, so callers took it for
a failure of a monitor that is gone, and hci_remove_all_adv_monitor()
stopped at the first one leaving the others behind. Return success since
the monitor was removed.

Found by the sashiko.dev review of the previous revision of this series.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20261117185737.3758255-1-luiz.dentz%40gmail.com
Fixes: 7cf5c2978f23 ("Bluetooth: hci_sync: Refactor remove Adv Monitor")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_core.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index d4d271db1eacd..0e7b06c9045fa 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -1998,7 +1998,10 @@ static int hci_remove_adv_monitor(struct hci_dev *hdev,
 	hci_free_adv_monitor(hdev, monitor);
 	hci_dev_unlock(hdev);
 
-	return status;
+	/* The monitor is gone, not having been known by the controller is not
+	 * an error for the caller.
+	 */
+	return status == -ENOENT ? 0 : status;
 }
 
 /* This function requires the caller holds hci_req_sync_lock */
-- 
2.53.0



