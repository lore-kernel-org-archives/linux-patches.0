Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386348;
	b=1DsDWLVDK0qaBHjVYSUD6viTsgnyTlgROTHD87bSZE0rFgylm8NEPG8YMHIU/fB8P8kA
	 edi+jMWTKwIZ6C4f/Lm0ZOurcgGoHfyx6/aHIjmajfOBOB6NYbjIxGmMf3CONmiVza59l
	 BOFWR8T7JhYrpswAPCcJzacxCj8ITJ5TFSS9+RWJDRXvbG5hTIey2YZdH1Izj1ckCyTjG
	 9HQMXzWrCyxnsbgfATOzLtmq9QPQHpBKHf86KyY6Z88Ws86Srr2Uf9enHPoftLkG00xEc
	 jsd6QqPpzDpcphQwyZMbzmZM6DPX4r1CDiOiXd1DJCzWHw5Ieq5sg8/yH0xdr/g0wLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386348;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cO+UKyEJYgTp6bLTtmOVZWdlC9PEj5Z958L5mgaqHW4=;
	b=UV7Jst2hTRfqUVO3nwc2VBjz1JjF9ZVrw71rCiWpI4c8wN5F0K0fil+g27IwRDsaJeHB
	 ppXxK+huNbGOAGAzJrf/pMh9RCPqUTK8BuKufrrbuATaR3gTTX4vz74lUKeGpgLztPJUP
	 /LECEhO7Giv6v727KsQGqc8xifYnuGw1jyAq6CAJg+E8oHc+YThnOuAvJMRN+KnVNjH1F
	 DdG7SJYFGZditlAgr5y1+ipxvEE3M09U2th7JfYlz2us7TqfbwX/ZPfyLHmfiAxXd9E2o
	 Qd7+uvUCXEuOC23/Ky9vv14ouoZrZKAvqrYjXZDV0tTdazoT6uz1gG7jLPKhltG1m9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dJr9YiKA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AAA4606A32C;
	Fri,  4 Dec 2026 12:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dJr9YiKA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ADB21F000CE;
	Fri,  4 Dec 2026 12:12:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386348;
	bh=cO+UKyEJYgTp6bLTtmOVZWdlC9PEj5Z958L5mgaqHW4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dJr9YiKAo0iA1XwvTCHp7Yg8xbN1WkDNKYqOnjldH2HatGvh2RfLJSjwPnfI35w7B
	 2pTnPkqMG/oUriGaUZ00pOGdjOPqef2XSoGvms714qIzq6zwE9IsafEU9t/vvBK6+B
	 dgM5FW7DPFAoglXLocUuwn0w+VZb7MMAE+fN8BWc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Lew <quic_clew@quicinc.com>,
	Sarannya Sasikumar <quic_sarannya@quicinc.com>,
	Simon Horman <horms@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0924/1167] net: qrtr: ns: Ignore ENODEV failures in ns
Date: Fri,  4 Dec 2026 19:05:51 +0900
Message-ID: <20261204100726.265536857@linuxfoundation.org>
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

From: Chris Lew <quic_clew@quicinc.com>

[ Upstream commit 404dbd26322f50c8123bf5bff9a409356889035f ]

Ignore the ENODEV failures returned by kernel_sendmsg(). These errors
indicate that either the local port has been closed or the remote has
gone down. Neither of these scenarios are fatal and will eventually be
handled through packets that are later queued on the control port.

Signed-off-by: Chris Lew <quic_clew@quicinc.com>
Signed-off-by: Sarannya Sasikumar <quic_sarannya@quicinc.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Link: https://lore.kernel.org/r/20240612063156.1377210-1-quic_sarannya@quicinc.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Stable-dep-of: d5b89d55a322 ("net: qrtr: ns: keep notifying local servers after a failed send")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/qrtr/ns.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/net/qrtr/ns.c b/net/qrtr/ns.c
index 90244ce7e95e7..e8e3ba1b3b823 100644
--- a/net/qrtr/ns.c
+++ b/net/qrtr/ns.c
@@ -159,8 +159,8 @@ static int service_announce_new(struct sockaddr_qrtr *dest,
 	return kernel_sendmsg(qrtr_ns.sock, &msg, &iv, 1, sizeof(pkt));
 }
 
-static int service_announce_del(struct sockaddr_qrtr *dest,
-				struct qrtr_server *srv)
+static void service_announce_del(struct sockaddr_qrtr *dest,
+				 struct qrtr_server *srv)
 {
 	struct qrtr_ctrl_pkt pkt;
 	struct msghdr msg = { };
@@ -184,10 +184,10 @@ static int service_announce_del(struct sockaddr_qrtr *dest,
 	msg.msg_namelen = sizeof(*dest);
 
 	ret = kernel_sendmsg(qrtr_ns.sock, &msg, &iv, 1, sizeof(pkt));
-	if (ret < 0)
+	if (ret < 0 && ret != -ENODEV)
 		pr_err("failed to announce del service\n");
 
-	return ret;
+	return;
 }
 
 static void lookup_notify(struct sockaddr_qrtr *to, struct qrtr_server *srv,
@@ -215,7 +215,7 @@ static void lookup_notify(struct sockaddr_qrtr *to, struct qrtr_server *srv,
 	msg.msg_namelen = sizeof(*to);
 
 	ret = kernel_sendmsg(qrtr_ns.sock, &msg, &iv, 1, sizeof(pkt));
-	if (ret < 0)
+	if (ret < 0 && ret != -ENODEV)
 		pr_err("failed to send lookup notification\n");
 }
 
@@ -234,6 +234,9 @@ static int announce_servers(struct sockaddr_qrtr *sq)
 	xa_for_each(&node->servers, index, srv) {
 		ret = service_announce_new(sq, srv);
 		if (ret < 0) {
+			if (ret == -ENODEV)
+				continue;
+
 			pr_err("failed to announce new service\n");
 			return ret;
 		}
@@ -408,7 +411,7 @@ static int ctrl_cmd_bye(struct sockaddr_qrtr *from)
 		msg.msg_namelen = sizeof(sq);
 
 		ret = kernel_sendmsg(qrtr_ns.sock, &msg, &iv, 1, sizeof(pkt));
-		if (ret < 0) {
+		if (ret < 0 && ret != -ENODEV) {
 			pr_err("failed to send bye cmd\n");
 			goto delete_node;
 		}
@@ -492,7 +495,7 @@ static int ctrl_cmd_del_client(struct sockaddr_qrtr *from,
 		msg.msg_namelen = sizeof(sq);
 
 		ret = kernel_sendmsg(qrtr_ns.sock, &msg, &iv, 1, sizeof(pkt));
-		if (ret < 0) {
+		if (ret < 0 && ret != -ENODEV) {
 			pr_err("failed to send del client cmd\n");
 			return ret;
 		}
-- 
2.53.0



