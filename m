Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381737;
	b=uRgMC1Gz0JLoR0Z89CzG7mSvVjeeUTmOxAu9oW0C9in/fLuF+dJKmh1Cc9Pw8DL6VPmZ
	 gdl9VZxTVg38bjJEV+/mIQsC+tFkpWq3J4/WdJYsFqjxJLmE0DlvlGEye7yXi2n3MX+on
	 Lvv9HaMATj5jjvzsBjJUx2RlQs4T4KaX4n3HjgYiSaZSxWPkFvwcopYC5DqCUEO//2arv
	 xHWtUeu6vbLLxH5NrZCnrIMjfsJrcPUUpq/WFGQ//HM3FlDB/DqUsRF5ARm2wSBygWbJ6
	 BaZ+0SBqlTgKl+H8x29HVCtCgAO/yNkgQhi/nTy/3mGT1w9d6c5TGxgjYl2zeu/8f6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381737;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4lU83x/ejTjB9WATzS8vBKKzaFjMrzlWan4HYhxhkIE=;
	b=CxbiMPbgEMdXVVmM1Hb52WYCjaavDKwimYRtzAnB0/XfX0QUM/AhgaECGpaP787TMGWE
	 xfw5hihHQHPgWlT5SQN3clxLAIvFBY3k+LLD+0UARAeBpPZ5Yn3kgZaPdGkX+VCVmyuDR
	 Tj8AtukXW+FleIVYNQcjn166SyR8ptKOljbkDFfQfwQnS6SVUORk5hehl3Mf3oWORg+hv
	 +kxFMYEGbYRxbJk0eGCPM0yqTbzLYx3EvTsnWysxC+jVTxxZZn+tX9CmLFQvZc/fPka3G
	 U+zBhDHTpWB3+wrVlISGrXoPzFXOg4EmVUKUJY/7tXK1RiMBUEGNScM47koi0/W+V/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pdgp2roy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD4E606A32D;
	Fri,  4 Dec 2026 10:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pdgp2roy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 591901F000C2;
	Fri,  4 Dec 2026 10:55:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381737;
	bh=4lU83x/ejTjB9WATzS8vBKKzaFjMrzlWan4HYhxhkIE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pdgp2royTffWuCUvajEJmxFcHcMUmYGekEvZIxIJsgSaHNvE13B04VvUB+dTstj4J
	 C9b3RBKgF/aU6xL4V3jPvUgQ58tprCKdNwlVryESD0we83d7aL4A9GIXBnQRCYMUVd
	 9cYjc2xJC+i4ZfsRizvRxv5KV3qSwMLeW5Au/12o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 153/703] Bluetooth: SMP: Check smp_data before using SMP_DEV()
Date: Fri,  4 Dec 2026 19:00:52 +0900
Message-ID: <20261204100631.971981130@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

[ Upstream commit e8764a6946341e9ee809393386e7b815179c5f5f ]

hdev->smp_data is NULL when the SMP channel could not be registered, so
receiving a Pairing Request/Response with the OOB flag set would
dereference NULL through SMP_DEV().

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-9bc9da90-02a8-4a87-a603-87d0a4cf464c
Fixes: 94f14e472812 ("Bluetooth: SMP: Fix trying to use non-existent local OOB data")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/smp.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/smp.c b/net/bluetooth/smp.c
index b16bfd85a17ae..a6b4593c43fbe 100644
--- a/net/bluetooth/smp.c
+++ b/net/bluetooth/smp.c
@@ -1783,7 +1783,8 @@ static u8 smp_cmd_pairing_req(struct l2cap_conn *conn, struct sk_buff *skb)
 	 * successfully received our local OOB data - therefore set the
 	 * flag to indicate that local OOB is in use.
 	 */
-	if (req->oob_flag == SMP_OOB_PRESENT && SMP_DEV(hdev)->local_oob)
+	if (req->oob_flag == SMP_OOB_PRESENT && hdev->smp_data &&
+	    SMP_DEV(hdev)->local_oob)
 		set_bit(SMP_FLAG_LOCAL_OOB, &smp->flags);
 
 	/* SMP over BR/EDR requires special treatment */
@@ -1969,7 +1970,8 @@ static u8 smp_cmd_pairing_rsp(struct l2cap_conn *conn, struct sk_buff *skb)
 	 * successfully received our local OOB data - therefore set the
 	 * flag to indicate that local OOB is in use.
 	 */
-	if (rsp->oob_flag == SMP_OOB_PRESENT && SMP_DEV(hdev)->local_oob)
+	if (rsp->oob_flag == SMP_OOB_PRESENT && hdev->smp_data &&
+	    SMP_DEV(hdev)->local_oob)
 		set_bit(SMP_FLAG_LOCAL_OOB, &smp->flags);
 
 	smp->prsp[0] = SMP_CMD_PAIRING_RSP;
-- 
2.53.0



