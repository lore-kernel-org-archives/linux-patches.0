Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388892;
	b=bKe1CiuKLMGYMyG8QmHBzU+Gj0w0nrnor61rNis74l45PbjaaNiI7zrzQMavcc99u4+W
	 Tzzd5EKis27n92xJGDVZD8QJF3gU8ADoLwGq4apTv3sxdWqVsPHBvPSAq7sxHU3Og5OrT
	 QaQdQcTOofjQFDEAZggLIiZ+0eJxeUpc8q0buBaFwcWdBEkJhDKuRBNP4TL+dKgyaKH0+
	 tgQMgrMtBGy6eQdVp8Fg6wDBQh+MPWafBcfhbIVp4E7IQkY6d7Y+qon63T+5iVguB6HVX
	 3wOAfCLDYD8PVD8c04pRxM302OVOifQf3lVQEdLwyKDn47DZP4bZWr9uJsH8Oxy66PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388892;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vOGeTERfV8ecB6ShwmnYVqyu+FgUuf0VbPeqr5+Sr2A=;
	b=YD98srldOwO32H1500Nz3g+lZ2F22pdSTVHn6CcC/ekEmuVZR5E/pQqI4e8XzHINciT8
	 UNLWb1iHKXXO38iQioRr9GnQNL2wIs6S2tf5+l0rwCAL7rpRWrS1GKkfch/AsCqtUtJnU
	 uCYecLMl/k5LQ/wBvx2QlGwJNWFfv55TgzGXhC8pyTqpvVF3NLrN5F8kGA6DZEAOoUeSu
	 sLRSLvY5Onbk9XSX3WtjH2qRm19eXBgFvgHLLjQ86xXSNhBFQ9BOpmmC9etbBRwOCnzTH
	 hltiMVb7U+rXI2bQUOjSY7Kom3VzpAZFnyZMKunayitJ9nqGztyQ7hM/4Vdkk09hexw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EWhTou0l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90241606A330;
	Fri,  4 Dec 2026 12:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EWhTou0l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3AF71F00936;
	Fri,  4 Dec 2026 12:54:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388892;
	bh=vOGeTERfV8ecB6ShwmnYVqyu+FgUuf0VbPeqr5+Sr2A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EWhTou0lj78tYUBpw2o015NDMOrhlqeMWtCTjBAtG7xapvxEZakZebvdvKMv2gL4J
	 iBf27cWLLUsjls3VImSuZ5ZG9eNGgzU2FOr4svWz36KwKQ6CakMv+i+lUAzcvMUep2
	 Sm/8qkwGk8G9SqgN9GuQ8bR8bTR0BNx1gdFDzlcM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0789/1059] Bluetooth: mgmt: Fix read_index_list() buffer overflow
Date: Fri,  4 Dec 2026 19:05:20 +0900
Message-ID: <20261204100704.468684823@linuxfoundation.org>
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

[ Upstream commit cfdd650c5dabbd2f59a0e916aa8ef3f1965a3b4b ]

The first pass counts only configured controllers, but HCI_UNCONFIGURED
can change before the second pass, which may then write more entries than
were allocated. Size the buffer from the total number of controllers as
read_unconf_index_list() already does.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-7841362e-9b8f-465f-aa22-e99c315231e2
Fixes: 73d1df2a7a10 ("Bluetooth: Add support for Read Unconfigured Index List command")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/mgmt.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 8bc08445b57ce..cc6d76b073abf 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -446,10 +446,8 @@ static int read_index_list(struct sock *sk, struct hci_dev *hdev, void *data,
 	read_lock(&hci_dev_list_lock);
 
 	count = 0;
-	list_for_each_entry(d, &hci_dev_list, list) {
-		if (!hci_dev_test_flag(d, HCI_UNCONFIGURED))
-			count++;
-	}
+	list_for_each_entry(d, &hci_dev_list, list)
+		count++;
 
 	rp_len = sizeof(*rp) + (2 * count);
 	rp = kmalloc(rp_len, GFP_ATOMIC);
-- 
2.53.0



