Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383573;
	b=P0b1ymJ3f8DdM7kVt4sXabAZLP5lMkEP9Nw728QXViO5RJ7GFfoJaC1SHfWhkHlmuSPG
	 sdkiqZBqLd8UkGiBEVimfLZoeUyrKB2/wSZfR305yXsubURKlX+SVbTPwWZG6QrmJzIIp
	 eQpl2UR1EJxOR49SlBL+X2QsdrCqK402SivOvnJekwhjSASL7ySMiWYB1wIBVasG8BL5f
	 NZscnEoXZ9zpBQeVfhm8vBm+AoKEXfuqmXJ8Mq2GbYTmmLfQZ41OwAzZGJz+x5BxdKnqF
	 sdG7DqLrBExUzhD3v/HWI60YoAxrCUR523FqPZ5zOCEOYeLZ/nCR0oxpSvvZS/DmXHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383573;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=05BiNCRH5Ymk5UmUPbq2tLU8z/j7L3Jk44oxvlG+uoc=;
	b=fotx8R8g+9wGdefwgwXIzTU5iKBqq57CgfC1Nc9spF9HDVjL7/3PBMNHrWff5qosMK2m
	 urupBaWQI18e/2mdTh4zqX9dbmGxP8hbs4dqyhPmXGDNlDFiNacUTLgeZPc6SItYFQxVV
	 VCL//T7Fs/dbBXkBgpG9uoV/kTG8WOqZLGg6q1FYRVVwKJC2IPqMNxhJvGeOwo7c2niFB
	 4dLxE8LDdds36LZbrsCaBEz9ByLMveJVWH+TBI+6rbMXbCJq+oL2dCh0/l5uALOTyr5IT
	 TRPGXpK7dEG1c/ugNSO/VKf3/u7MOqdeikAkE3XtyYwAKlggdmUZVyxez3d1/m2B3Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Wq//og63";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C15A0606A32F;
	Fri,  4 Dec 2026 11:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wq//og63
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C9BC1F000C2;
	Fri,  4 Dec 2026 11:26:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383573;
	bh=05BiNCRH5Ymk5UmUPbq2tLU8z/j7L3Jk44oxvlG+uoc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wq//og63SiQz8rM0G777QJfB9Kly79uHfZOXgYtBHwzJKk26vgPSjZvZ+dm/U7cIa
	 T1Al98sWpDtuOMe+nNodOB0MEe7EGMeUNIIF9pMHGw81iVJYuiC+j5DRn4dIJL0KCi
	 H5WfvP2NfOYfh+DStehucExobaAJqlqi5sdAoRfw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 232/555] net: qrtr: ns: keep notifying local servers after a failed send
Date: Fri,  4 Dec 2026 19:04:35 +0900
Message-ID: <20261204100618.061138932@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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



