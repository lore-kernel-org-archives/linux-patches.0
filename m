Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389056;
	b=q5D12q/9k0tGuUpAvgHeicC+7VYyTyfdihsNRyJMyNHgUSiLRic87Ib82rePMtuEZXLM
	 GJ3c/PcCTbDP3dFAmk63GS6MyN9UkaSg5Bw0Kg/t8aKLZ5kcJBALLHhQk+KFn109mtcBi
	 QuRvuWmvMQtryEchjNaeWStXI1Ea1R9wtmsaw8AV4rdSvyXWVS6zueeOudIFk+wVjXO7/
	 bF/B4mpJ4vWcV/JVOX9kKscY85FN6MhytgZeje21s6WdiZXodN74h6H/VV53liOKjHIuA
	 Dabt1wu6FPqoN8NzLsYhcCnDd2e1fgaClG6++9Ubo/ObHLFPnFsr7oSOWv4nO4SL4vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389056;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AJ4/E3KNHWKCswX/3w3MXg1fsbhoR/u3pWArlG/PYh0=;
	b=vxjI2aJPBlOHN79OB07Eowlv/Js2R4YdT4eHeur5HDWd9Jw1W4Yh5iwYn7QQpE4upbDV
	 dPYe5IOMmC1MuHawYugR4RD45Q/zQv0SYL2hvZG8FIzADBm8gUhKvxn3pvi8xBg7RD47o
	 r+ezxx6oPxOTloqLdB53ADChkMrUHdRc7yunHQ0Q1IwvczhAzkXYbn469WyIaiLw8KCbx
	 wPthwb3n2aFRfvmPCzZaOtwQi3FA4DdyVTBvoaSVja42Jsxm7uYOHyK/cojG988WVdIgl
	 YHl5vhFVJBJkAxeAWgwCclzav1eCmnaz+feyGZwRx6Wyb7L3RVeFCdYR/l2juzfdoGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TyfRjtOR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 579E4606A322;
	Fri,  4 Dec 2026 12:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TyfRjtOR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC12B1F00934;
	Fri,  4 Dec 2026 12:57:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389056;
	bh=AJ4/E3KNHWKCswX/3w3MXg1fsbhoR/u3pWArlG/PYh0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TyfRjtORYXEp0BwVStnoLdTPfm91J7qy35yQYLvh5IpPA7CQUSMhpv0pws69XNjwa
	 ykmzwzECXUajL03WBWT/PpV8LXaAuJ0bXGz+rYG6DprcWdSMXhMUomXY4e4tjWGICe
	 nes/ZWxRbQK5lHC7YlxJonXPF7CM4x5cGBiM0DCw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Lew <quic_clew@quicinc.com>,
	Sarannya Sasikumar <quic_sarannya@quicinc.com>,
	Simon Horman <horms@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0843/1059] net: qrtr: ns: Ignore ENODEV failures in ns
Date: Fri,  4 Dec 2026 19:06:14 +0900
Message-ID: <20261204100705.871581451@linuxfoundation.org>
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
index 4df5f0a9b7419..60d2f6da24010 100644
--- a/net/qrtr/ns.c
+++ b/net/qrtr/ns.c
@@ -151,8 +151,8 @@ static int service_announce_new(struct sockaddr_qrtr *dest,
 	return kernel_sendmsg(qrtr_ns.sock, &msg, &iv, 1, sizeof(pkt));
 }
 
-static int service_announce_del(struct sockaddr_qrtr *dest,
-				struct qrtr_server *srv)
+static void service_announce_del(struct sockaddr_qrtr *dest,
+				 struct qrtr_server *srv)
 {
 	struct qrtr_ctrl_pkt pkt;
 	struct msghdr msg = { };
@@ -176,10 +176,10 @@ static int service_announce_del(struct sockaddr_qrtr *dest,
 	msg.msg_namelen = sizeof(*dest);
 
 	ret = kernel_sendmsg(qrtr_ns.sock, &msg, &iv, 1, sizeof(pkt));
-	if (ret < 0)
+	if (ret < 0 && ret != -ENODEV)
 		pr_err("failed to announce del service\n");
 
-	return ret;
+	return;
 }
 
 static void lookup_notify(struct sockaddr_qrtr *to, struct qrtr_server *srv,
@@ -207,7 +207,7 @@ static void lookup_notify(struct sockaddr_qrtr *to, struct qrtr_server *srv,
 	msg.msg_namelen = sizeof(*to);
 
 	ret = kernel_sendmsg(qrtr_ns.sock, &msg, &iv, 1, sizeof(pkt));
-	if (ret < 0)
+	if (ret < 0 && ret != -ENODEV)
 		pr_err("failed to send lookup notification\n");
 }
 
@@ -226,6 +226,9 @@ static int announce_servers(struct sockaddr_qrtr *sq)
 	xa_for_each(&node->servers, index, srv) {
 		ret = service_announce_new(sq, srv);
 		if (ret < 0) {
+			if (ret == -ENODEV)
+				continue;
+
 			pr_err("failed to announce new service\n");
 			return ret;
 		}
@@ -400,7 +403,7 @@ static int ctrl_cmd_bye(struct sockaddr_qrtr *from)
 		msg.msg_namelen = sizeof(sq);
 
 		ret = kernel_sendmsg(qrtr_ns.sock, &msg, &iv, 1, sizeof(pkt));
-		if (ret < 0) {
+		if (ret < 0 && ret != -ENODEV) {
 			pr_err("failed to send bye cmd\n");
 			goto delete_node;
 		}
@@ -484,7 +487,7 @@ static int ctrl_cmd_del_client(struct sockaddr_qrtr *from,
 		msg.msg_namelen = sizeof(sq);
 
 		ret = kernel_sendmsg(qrtr_ns.sock, &msg, &iv, 1, sizeof(pkt));
-		if (ret < 0) {
+		if (ret < 0 && ret != -ENODEV) {
 			pr_err("failed to send del client cmd\n");
 			return ret;
 		}
-- 
2.53.0



