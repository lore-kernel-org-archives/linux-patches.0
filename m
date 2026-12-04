Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386350;
	b=Y9HN0SEnkZT8wIzmofzVAPZuv2DH2Fj0nKg27btLpO3qA8g2UPFapzS1L6FHXLj4a3Xa
	 RAzQrnPgQ7CeEuwkQGDR6C1rtymmJsrY5dhaRKKNXsIifM8zbV3mdQ1hxiBeedJh7xplp
	 YMtJmrPIkt9pynMqz2ywH9jZDYBvAgIfDbZnYSvZV+fZOpH5kjmNcuwKKq/KFP0sL8Bdp
	 vrk+UbCyMKm6ffOxsbHLpylAh39Exa/gjPZWclhz8yo4Qtkh0kTmqdGvFAJfrwFL+YYtR
	 pi3o4ekT/5m8rUun00cJ7w/oQc8eEzWbxakOyvkDSFxZhU+Z2xiB8y+lNtLnnM12Aqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386350;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dLHEHxAt3drEe4znj/z4G2VAhXrTTcDMXbu7GRdkELw=;
	b=cQUsFzNB4QgkBxy9jzcezEis9q5BVGAmfNU4FmB91Kk1QRS/1MYVEi2fcTeaJIUYteu1
	 637OS+hHzGucaNABvKegjW+cFORCSPWOu6fB+QJ+JlptJVHHqB80/0LhrWmdFuHkp1LWr
	 hpGXDUA5dBpFakvDMeGzyraoqC1CH+NqbOSvqFV2Nw5/szKmWDpHzVJeaXdTT8a8LQefQ
	 6jdvEpZqmyMpvN5KYskFVIOoPYLtmOd40n5lgHhXslMDc1BAf/nHFR56xRBfTgnj16iEt
	 pTydfV1IDQWSA1jO90v2/0pKTTc7ROwr1ovmM4wZs6eNW0CPLFUqAcxJ+fY8SM+5s9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="HK/00teb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4EC4606A32C;
	Fri,  4 Dec 2026 12:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HK/00teb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CB561F00897;
	Fri,  4 Dec 2026 12:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386350;
	bh=dLHEHxAt3drEe4znj/z4G2VAhXrTTcDMXbu7GRdkELw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HK/00tebHgSK3uKMXFf2F5fLnSd7E0QVtbd+FAz9W43wsYM+6tNUaZZKjv+hFMNZj
	 BRfRviV/+ovz7t1D2Y01Fvvm8g/069zaDkrajwFm2BLGtXIwU1+yOBP66kkZgQCN9o
	 GQWwMC3Xga/QEyYXY+Xtxvkbt+jUugK4RFMPPwYg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0925/1167] net: qrtr: ns: keep notifying local servers after a failed send
Date: Fri,  4 Dec 2026 19:05:52 +0900
Message-ID: <20261204100726.291880967@linuxfoundation.org>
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



