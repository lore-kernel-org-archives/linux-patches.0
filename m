Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384470;
	b=JmsVGMfnIQRpL+m9uhF2HkNMQ5tD5RH93JLEam0y1KCMkvzkxtLd7XOLMlqfvzsYd/dB
	 2UqF2ClVCWCjvVm413JEqQ5HsdJDQeZNKBuvIslnj0OINy2xpWR3dBQT/6au0ple61j7R
	 05hBpVvWQ9HgIABbrZNUgpk+7Ji9YxUZGssHZ+8zxJmJQK6yq1ORB5CDZz51qHuvE/h4u
	 JcUQrJt9aK7wnI2DEA+J9cpIF8zlVM8gf9DEsJM+0erIF7VCsRcdCrydCqEz73Nr4zbx3
	 pcAOPzSg/QSjW/eD+JMMIf/x/vaomuIpwg2RKkc3SsKaNuD9AVRx5ak96MP1R+Xv4yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384470;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RUlGxhyBC1jGCBj9mMM2VdEmVZBe6Cm7s0z5FFjHTFY=;
	b=Li/D7VSQXdCnylAUlCycuQg7l9lLNdfHpn0rS1dzGwkkzpW/yFk+6mFoh+2qwN7+rsAf
	 9ukgVSV6W2yfeWSd4Wyfa8ZtGLdEMTDOYwNZREKv8mHbhBQYLZhvjQpmX1MhVcoURSvA3
	 etcyuW2BDDpEBUCi5x6dgVFk8scP1CFovX6HyGCOJwMLtOMSlxBCTjklB7fgBc/RZs17h
	 JngWkDFFeCFCvT5A59L7bXMyyB1DbfKpxaBegTebi/9+Um2Hd5QxzHVkvKnFBfXgoDEiZ
	 CIqO7OPKmpD1h6iveSr4coy//ysSFJU8IK8bsHbrgP6CI0O6Xuwo74AehptE6SdULQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OhWftNkU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5FA606A332;
	Fri,  4 Dec 2026 11:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OhWftNkU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2724E1F000CE;
	Fri,  4 Dec 2026 11:41:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384470;
	bh=RUlGxhyBC1jGCBj9mMM2VdEmVZBe6Cm7s0z5FFjHTFY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OhWftNkUHYCHEz/VmBICllmoyuPcfHQh0y2XHz6yN6c+FOoTDf1hiI5FceNhGZPeM
	 XWHxAGtEcygGrVmRGiq0STtbCAgsPvtG5Whha4n923BcgUt4oLdL4IfVlD4jIIyxco
	 o+UaCp8zs0JE486/Bq1juNuDjSQ2IbaGg/5kWkmk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0165/1167] Bluetooth: Fix not updating of hdev->commands[] after reset
Date: Fri,  4 Dec 2026 18:53:12 +0900
Message-ID: <20261204100706.376969475@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

[ Upstream commit e00aa1a33f81a5e25b510f569ab9cb9f97eb41b9 ]

Read Local Supported Commands was only read once during the INIT/SETUP
flow, but the supported commands bits may change at runtime, for
example after a firmware change applied with vendor commands, so update
hdev->commands[] every time the response is received.

Fixes: 6a070e6e81ad ("Bluetooth: Store supported commands only during setup procedure")
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_event.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 2407ff299f8e9..af1592b82d299 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -782,9 +782,7 @@ static u8 hci_cc_read_local_commands(struct hci_dev *hdev, void *data,
 	if (rp->status)
 		return rp->status;
 
-	if (hci_dev_test_flag(hdev, HCI_SETUP) ||
-	    hci_dev_test_flag(hdev, HCI_CONFIG))
-		memcpy(hdev->commands, rp->commands, sizeof(hdev->commands));
+	memcpy(hdev->commands, rp->commands, sizeof(hdev->commands));
 
 	return rp->status;
 }
-- 
2.53.0



