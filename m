Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914282;
	b=W7fG6C0EKP203KmZ6B6pAGjZ4rXTjKHPiVuOgR/KTRSmMBO9ix65a/m2e8gDoUMOy3vH
	 7J7sMkysI+2JXCntcdbuXVm6dPJVp8VRbgUPYT6Txw5o08ATEKL9OLRl/v3L0HjrvTAVC
	 FLpYhclb7lzhCojMQcRjXWa+Yncj1unoND3DVa4BuOOwBZ/VXcGTqWAbooFjRJAbKYhpA
	 R0/+tSQc++DdNyynCaQKwM7z/b0flXSBIn3CQpYkf0dlFeid7GQNykup6zeacPAjco6X5
	 /Wo1CIQ9XYhhQctRa4YEc+CN85Pi9sBfpHr4kVozBaxH5IQ/oyqCFAYrrGypG8MaiYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914282;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=orx4aws0HTPmSSyVCaeXd0tNX1toC++iRULoz046tfM=;
	b=vuh6GaRA8uvJ+vJrklBhaoqjChO1Gf14v/sDjSg2ItOZEXzjixWLbKXk+Q/qOQ65GIgQ
	 YqFFveFvVYK5hLXnOP2u18GBvoHry+ivXbRB+GvXJSaLw1YdYWhLGU/+zRmCSCy/n3hm8
	 4iCb+Da9w7pcT+0s1MQqSeux9TvsddEQ9y/j6owB6Rnf1Ra49pKEqZcaT1YyuSmxaidsU
	 Ik/V8fQk/G9IBKP3QZl8mWmtfYu7HI8nZ77I9AkIK3Y8Ze4v2UvJwL+ymLzNC7a0cP2IW
	 CippnVpT/pgR6f7AhHI8UHzXOi0ovwiZR93EzmTQjhCHXC7dCZuIc1z7Z49YJUe71ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WErPBUHi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E30BB606A31A;
	Thu, 10 Dec 2026 14:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WErPBUHi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 431F61F0092B;
	Thu, 10 Dec 2026 14:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914281;
	bh=orx4aws0HTPmSSyVCaeXd0tNX1toC++iRULoz046tfM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WErPBUHiM2V1R/pJk/nBe0HSzGDXM+OxTdY/nj9GrcywDDD1jM/673HY/7bwKWI34
	 F8nsq/9eQBbA+fd4E+BczX+crbpQgpohvueNr4xQYl4GMydfGSV6m157HQzI3zxba7
	 ZX5+QbwtVuCtHBZ+ukdy2rQrraSWrAFMZVA8QXLo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+19cbce4cc656ecd4febc@syzkaller.appspotmail.com,
	Aryan Arora <aryanarora.w1@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Stefan Schmidt <stefan@datenfreihafen.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 211/592] mac802154: Cancel scan work synchronously during hardware teardown
Date: Thu, 10 Dec 2026 14:34:42 +0100
Message-ID: <20261210134037.829669313@linuxfoundation.org>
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

From: Aryan Arora <aryanarora.w1@gmail.com>

[ Upstream commit f89a03c1e1db40791665512cf0262fcae6f52560 ]

Scan cleanup uses cancel_delayed_work(), which does not wait for a
running scan worker. The worker can requeue itself after cancellation,
leaving an active delayed-work timer when the PHY allocation is freed.

Cancel scan work synchronously before destroying the workqueue.

Fixes: 57588c71177f ("mac802154: Handle passive scanning")
Reported-by: syzbot+19cbce4cc656ecd4febc@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=19cbce4cc656ecd4febc
Tested-by: syzbot+19cbce4cc656ecd4febc@syzkaller.appspotmail.com
Signed-off-by: Aryan Arora <aryanarora.w1@gmail.com>
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Link: https://lore.kernel.org/20261012120934.64632-1-aryanarora.w1@gmail.com
Signed-off-by: Stefan Schmidt <stefan@datenfreihafen.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mac802154/main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/mac802154/main.c b/net/mac802154/main.c
index aba981f3845c2..c93e10c389862 100644
--- a/net/mac802154/main.c
+++ b/net/mac802154/main.c
@@ -285,6 +285,8 @@ void ieee802154_unregister_hw(struct ieee802154_hw *hw)
 
 	rtnl_unlock();
 
+	cancel_delayed_work_sync(&local->scan_work);
+
 	destroy_workqueue(local->mac_wq);
 	destroy_workqueue(local->workqueue);
 	wpan_phy_unregister(local->phy);
-- 
2.53.0



