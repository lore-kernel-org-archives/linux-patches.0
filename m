Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381913;
	b=hagj7gMUtU4KjUJq3liIBlSmHq+jHtF9KUb6yI6iiiAdrbJ1acl5To6HeuPzcDnbCFc7
	 8cMqqkbfcOMzxPwMfF9hjiGlXHg0VEnSCe6TnKh+G8gPKHSHuF9seBSvWO88vwQf+Davy
	 066Q/f71YpNISa2czTl88Ge59XUD+UgwGM5XFX76VRs1QrXLtaZCTDUeo27gQjxsCmAKP
	 cZacpc2O1H+Zcl9/JSqoKdCXkIoyrEcZS23xxWCI+o1RBQJBSOHmURDbhR09HQFUgqE9/
	 AJw72s0/d2AkclJNoLIdWtLPwnX9rOiTmo0xrxNCwywluIQ61hXbBX1oAsqhdlfkXkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381913;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cs/Du1k+CEIubZOKlGKjaOf5Q9av77w93s0w0u/Unpg=;
	b=LZHE95PVlB4hKDKXCETJYoz6/q6oQ+hCq+7xoKoq1ODa6dE5t/2ioUMUdlmSmgAvGqQ6
	 gl+tomakptv8xuGI/wzPp4T0iE+oIFA850R8zzJ2M+WoOjsvv7v7kUebliy7Rh/D+wRRC
	 TUJStCVOc1qxRGaYVAhk5qAHcUUtnwypsYMvzxF1eidVHActgdkErmaSubgiw+ueKOoQL
	 M512bBJMTbSDaZ5mAEMzJBW0w5HfXEhPkt0EhFyFLWoZhRRY3FlESQdVbcuAfEnEj3igd
	 fOzfT3y924lLJOyBG01G8kS/d8SECfFBffQp2LoxO5Rhu5sIfHCT1AIbRYH0QQNmgwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FGmx8xor;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85DFE606A32D;
	Fri,  4 Dec 2026 10:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FGmx8xor
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F24F91F000C2;
	Fri,  4 Dec 2026 10:58:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381913;
	bh=cs/Du1k+CEIubZOKlGKjaOf5Q9av77w93s0w0u/Unpg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FGmx8xorwhhYHcM2LLofYZunG56Ome7mD6Aq9FKnU1y40L1k7qjLCSADewOxSIc/3
	 KX33ZfsEBr2iORfYmR4I+l1kgmQdgbnHTy2eR1J58+H98QrAMi4laysRbFO9yEDKZE
	 62IhW7f43H8fPcGnWPS2MjDsWO2l7dsg8dd5+OaI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 225/703] net: qrtr: ns: keep notifying local servers after a failed send
Date: Fri,  4 Dec 2026 19:02:04 +0900
Message-ID: <20261204100633.816523342@linuxfoundation.org>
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
index e8e3ba1b3b823..ea278dd62eea9 100644
--- a/net/qrtr/ns.c
+++ b/net/qrtr/ns.c
@@ -410,11 +410,11 @@ static int ctrl_cmd_bye(struct sockaddr_qrtr *from)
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
@@ -494,11 +494,11 @@ static int ctrl_cmd_del_client(struct sockaddr_qrtr *from,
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
@@ -523,11 +523,10 @@ static int ctrl_cmd_new_server(struct sockaddr_qrtr *from,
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



