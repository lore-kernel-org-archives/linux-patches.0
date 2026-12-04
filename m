Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380103;
	b=JEikQ3kbz88DTIA6VuQ8/4o8rwUSvVcw8oCM7NTNJL6psaB9ICmnWU9zBaOlaEvwL+Yh
	 JUIYn4W8lKuFD34vIPnV1kSDk20O++WzwUm5YPow0yDwrtumUW4nLjQqHVE3k7eUqiX3z
	 q3oaapUc2nAlGTj6ZnMuHhvNJAeDEwBxqBlyCQxgHdcG6i6zPa4Uelusla2whI6R5MgcU
	 CKDBR6CxHU8eQX9KOmB+1jU5O+h2Z2pmZ73vDJGXJtgF8CI4HF1b3OmPwYnksnSMALnTd
	 aGD8IqUWkprqPVA0Km4P+YckYaWGFs1hoRWk3LbzuudJuzaNTFlTDaUehLPn3HVZtzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380103;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=abAsapVyqLYdxuy5bNvuVLYGHkklICkk5UHJLuMSsNI=;
	b=Poi2kuYFLBhT7Gxk9MwjQRkbOXlZvahz1WsFxuyVgySNol7RKIit0e/xAdCs+YW0AgcH
	 wAdRRG52W6olcvjj3nTXHeXPv/C2+eQ8Hl0FMBoW4KFyCRtDNxVoA8kMgWwvuUl4P3ZAM
	 jg0gLgyq9Hfhv28E3QhSC+kOS6A1dHO3MfX90BS8aAKT3e/UmGz5b5+5XttIpGnQwBHDM
	 1LQzJ32hbK7504aJ7MWHJSfOmyOgLgB0PlqmztSn9YeNp86JrLZ7gPXUdB0Nx44cIU/dn
	 cVMVWmBhzTcAggCRey+cbo/VdC7bNfgm/lmphOkkpwaWEAySVmLFP3Ke2LkAS0Q/L0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FaF3wXdE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6000606A322;
	Fri,  4 Dec 2026 10:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FaF3wXdE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29F7C1F00897;
	Fri,  4 Dec 2026 10:28:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380102;
	bh=abAsapVyqLYdxuy5bNvuVLYGHkklICkk5UHJLuMSsNI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FaF3wXdEE/VRlI4bp/puFtsJbYeVbYYvM4CjkojbyWC60QgfH5gZ2AiCrdv0bRMFr
	 /fOqubTIU32faPY43Z3zple5AcZ9NoMtOiVZcTXkg8KmXO2Um58pLbhqxM/WP6FB0o
	 O82g+14EoEkg6cFrfh6s4r0zEB2bPWMiXshIJcEk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 126/742] Bluetooth: hci_core: Dont fail removing a monitor unknown to the controller
Date: Fri,  4 Dec 2026 18:59:50 +0900
Message-ID: <20261204100638.466939993@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
index 110d2ec51f411..4b8538f8eca1c 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -2033,7 +2033,10 @@ static int hci_remove_adv_monitor(struct hci_dev *hdev,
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



