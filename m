Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389087;
	b=VJllK+UhjVlzQB0Pbc5iJBqMR7WJcRE+IdJyofyfppPtjhLS7dBMb0iimw8JSl6XEJhm
	 gCt1+lwX8Q+eQpQGhXMtiFppPYUes2XM2pG2XxCJ5nifPAPJN3+5Rtv9j3hShj66ZTV+3
	 tSAR+EOS9goO8B/AJimbj4xECs9PERh1DSYVLkWCTUitu8h83Nc6T57XRw99xRIDaWO34
	 R4n4EWC15b9jPmz73BakrwGrbKC8Arh5F0tBlhdUYsdZER9jhHjbjFaKKxoPvfe81jPt4
	 TDvREwd1Sa8HPZDXig3Hj4YuuN/J9y9McVkQta2uxp3xn4TRutk6rg88+BqSZxjZe/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389087;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q+QYg6kUC/Mg9memyt0JxzswezvHKzjjfPefV9mW1Zc=;
	b=yaV2LmwYgRq7/h9cu0DWmsc5rstQ2KVp+/6tr6+3Q/+EZ4Q+rDFmxbsVrZ0a4Y9/uKbM
	 ZJOJXm02F+Rlwg+y9gdi6qX3lKR/gPPC2dDAqRLcCxtnbm3czZpGNU19bOHtdnVPOkJxJ
	 EivuZGX4kbfh68S4J7aOEDhFHuIl0EH0LglPzTuicZmj6fV8XEE1CYHt3jbLeUY8PheqF
	 5rQgGxPwi5vIEc1nkzewFN7XhXrzDAEC+vFo0cnjDVu/5AZVDVKySFOZ0TkmRjTZ4YrKI
	 HAWE5RGqxsrmL92356GseyNd642ckcnHbYt3eMyf+WMJ1KCcNvsvyz/kuXQ0NuBNWGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YaOPFhJm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E13606A32F;
	Fri,  4 Dec 2026 12:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YaOPFhJm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02EBB1F00A0A;
	Fri,  4 Dec 2026 12:58:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389087;
	bh=q+QYg6kUC/Mg9memyt0JxzswezvHKzjjfPefV9mW1Zc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YaOPFhJmQnTgbbb00nKHAJAjI3JTrvMi3k9/xHbUIgmqvMW8/jDVTZIfLcse6Lekl
	 ZY5XUNAQVjYqjYjku47fQNs+IN+7Lb+RRl1FVkHte5uvxTxhGACDdZHiHaIzFl+Inu
	 NUqZcrsy4Q4emlprEfgIKXHCD4spMaKAci0m2FOI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0844/1059] net: qrtr: ns: keep notifying local servers after a failed send
Date: Fri,  4 Dec 2026 19:06:15 +0900
Message-ID: <20261204100705.896154061@linuxfoundation.org>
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

From: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>

[ Upstream commit d5b89d55a322b632e2b465b392a4c1d9d338db9c ]

ctrl_cmd_bye() and ctrl_cmd_del_client() forward the event to every
local server, but stop at the first failed send. Each send goes to a
different socket, so a single server with a full receive queue
(-ENOSPC) hides the event from all servers after it.

Log the failure and carry on. Likewise, keep notifying local lookups
when the NEW_SERVER broadcast fails, which can only happen on -ENOMEM.

Tested on the Arduino UNO Q (QRB2210).

Fixes: 0c2204a4ad71 ("net: qrtr: Migrate nameservice to kernel from userspace")
Signed-off-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Link: https://patch.msgid.link/20261114-upstream-qrtr-hello-gate-fix_b4-v2-1-2fb62c2853bb@oss.qualcomm.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/qrtr/ns.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/net/qrtr/ns.c b/net/qrtr/ns.c
index 60d2f6da24010..11b067f376fa2 100644
--- a/net/qrtr/ns.c
+++ b/net/qrtr/ns.c
@@ -402,11 +402,11 @@ static int ctrl_cmd_bye(struct sockaddr_qrtr *from)
 		msg.msg_name = (struct sockaddr *)&sq;
 		msg.msg_namelen = sizeof(sq);
 
+		/* A server that cannot take it must not hide it from the rest */
 		ret = kernel_sendmsg(qrtr_ns.sock, &msg, &iv, 1, sizeof(pkt));
-		if (ret < 0 && ret != -ENODEV) {
-			pr_err("failed to send bye cmd\n");
-			goto delete_node;
-		}
+		if (ret < 0 && ret != -ENODEV)
+			pr_err_ratelimited("failed to send bye cmd to %u:%u: %d\n",
+					   srv->node, srv->port, ret);
 	}
 
 	/* Ignore -ENODEV */
@@ -486,11 +486,11 @@ static int ctrl_cmd_del_client(struct sockaddr_qrtr *from,
 		msg.msg_name = (struct sockaddr *)&sq;
 		msg.msg_namelen = sizeof(sq);
 
+		/* A server that cannot take it must not hide it from the rest */
 		ret = kernel_sendmsg(qrtr_ns.sock, &msg, &iv, 1, sizeof(pkt));
-		if (ret < 0 && ret != -ENODEV) {
-			pr_err("failed to send del client cmd\n");
-			return ret;
-		}
+		if (ret < 0 && ret != -ENODEV)
+			pr_err_ratelimited("failed to send del client cmd to %u:%u: %d\n",
+					   srv->node, srv->port, ret);
 	}
 	return 0;
 }
@@ -515,11 +515,10 @@ static int ctrl_cmd_new_server(struct sockaddr_qrtr *from,
 		return -EINVAL;
 
 	if (srv->node == qrtr_ns.local_node) {
+		/* The lookups below still need to hear about the server */
 		ret = service_announce_new(&qrtr_ns.bcast_sq, srv);
-		if (ret < 0) {
+		if (ret < 0)
 			pr_err("failed to announce new service\n");
-			return ret;
-		}
 	}
 
 	/* Notify any potential lookups about the new server */
-- 
2.53.0



