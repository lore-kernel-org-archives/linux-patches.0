Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436512;
	b=fIvZ4nnvC5UrR65CKbkhgSyfxzjIgzMA0L4mnPfXlS9KFZMf2KdZUrULLP1gmrL65p0T
	 WGCxDQJTpf1LHxXae2/SYIZoa1MDprFCldmLmOxSOW3nxeNRuXiu2B1tPjRs47bsf8m2H
	 LokePNFKE4FJJZo77lS0QjpXwqFRT7aRMS5ABZ+08dF6PrPUB3HZ4g5I5yjioKEwvWKD4
	 5bWfT8F1D3orSi6p0EK9H2qtcxJ+f/AgpwX3n1nkITnZF+NThZz1yITu+vVbyIxtBDf8K
	 /7jb+sZFGTpHST2c+gWJXn4dxLf9M6QdAsdscLQMT5xvZTe4IBer4ORjVroqyIvb1NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436512;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pxcofERzR3T1/IEc9uCxK0AS7y1jSoG7mJB6FI51Gd8=;
	b=AFrnelHMQLjnZb8EyrcAdIcm5XtIe4FMCqF7Nh+jG9MUEtLqZfnN4VpiYsbwguyRudB1
	 XfET625xaGctGyrd0Fmt5X5WPZg7msc+KN+A2GPmWJ/goB/yGIqC4IKk3T4JActfDP1a+
	 6QcILALNNa7i/188CWkqf6WgBX8p2ZLNSJ49nxgyHGulbZg9UOhfl/VDHdvpQros7PoEg
	 xDmfnrhK3CWO6PJDn1LnL89eEQ0OJPW/tiJqzOyxlsMOZFAoaQGgQDnlijKBm5uDsId8q
	 HvTgOaNax11hFNTHP82czaxhdoqOvHupytY792i8NL/wUggDv9ZY8WJmbIZHpAc7e0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ooL2vYxb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F658606A32F;
	Wed, 16 Dec 2026 15:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ooL2vYxb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 923A01F00936;
	Wed, 16 Dec 2026 15:55:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436512;
	bh=pxcofERzR3T1/IEc9uCxK0AS7y1jSoG7mJB6FI51Gd8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ooL2vYxbMvbYxnX4opW5DwNaSRrLV2bMJObpsO8/XMXNa7I61X77qSIYa9X1iX80A
	 pARtD4WFn+pSaRz0sIgFlBsJiIwOM7JFB18pl936WiE64vkDZc3798Uo2M0jELJYpO
	 +QTSbaoQRTgBwLYZUvL2TrWgrElQMfLDrzjD4yPI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Sashiko <sashiko-bot@kernel.org>,
	Stefan Metzmacher <metze@samba.org>
Subject: [PATCH 7.3 1065/1124] smb: smbdirect: set the listen backlog before calling rdma_listen()
Date: Wed, 16 Dec 2026 15:53:26 +0100
Message-ID: <20261216145409.469805129@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Stefan Metzmacher <metze@samba.org>

commit 1e54e4d515617980e3c4787c3c6c278cd6c177c4 upstream.

smbdirect_socket_listen() only set sc->listen.backlog after
rdma_listen() returned, but rdma_listen() already delivers connect
requests to smbdirect_listen_connect_request(). There a backlog of -1
becomes SIZE_MAX, so the backlog limit is not enforced.

For a wildcard address rdma_listen() listens on each device and can
fail for a later device after a connect request on an earlier one was
already queued. Then sc->listen.backlog stays at -1, so the cleanup
skips the pending and ready child sockets and
smbdirect_socket_release_destroy() frees the listener with kfree()
instead of kfree_rcu(), while smbdirect_listen_orphan_socket() of a
child may still dereference it under rcu_read_lock().

Set sc->listen.backlog before calling rdma_listen().

Fixes: dc691b91ad16 ("smb: smbdirect: introduce smbdirect_socket_{listen,accept}()")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-2d69ea06-22d7-411a-9dd0-04928cfb513e
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/smbdirect/listen.c | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/fs/smb/smbdirect/listen.c b/fs/smb/smbdirect/listen.c
index e9c857edb4c5..30b730540e5f 100644
--- a/fs/smb/smbdirect/listen.c
+++ b/fs/smb/smbdirect/listen.c
@@ -122,6 +122,18 @@ int smbdirect_socket_listen(struct smbdirect_socket *sc, int backlog)
 	INIT_WORK(&sc->listen.purge_orphaned_work,
 		  smbdirect_listen_purge_orphaned_work);
 
+	/*
+	 * This is a value > 0, checked above,
+	 * so we are able to use sc->listen.backlog == -1,
+	 * as indication that the socket was never
+	 * a listener.
+	 *
+	 * It needs to be set before rdma_listen(),
+	 * which may already deliver connect requests,
+	 * even if it fails later for another device.
+	 */
+	sc->listen.backlog = backlog;
+
 	ret = rdma_listen(sc->rdma.cm_id, backlog);
 	if (ret) {
 		/*
@@ -137,8 +149,10 @@ int smbdirect_socket_listen(struct smbdirect_socket *sc, int backlog)
 		 * smbdirect_socket_destroy() calls rdma_destroy_id(),
 		 * via smbdirect_socket_release() of our caller,
 		 * which can't run while we are still here.
-		 * listen.backlog is still -1, so there are no
-		 * pending or ready child sockets to clean up either.
+		 * As listen.backlog is already set, this also
+		 * cleans up the pending and ready child sockets of
+		 * connect requests that arrived before rdma_listen()
+		 * failed.
 		 */
 		smbdirect_socket_schedule_cleanup_lvl(sc, SMBDIRECT_LOG_INFO, ret);
 		if (sc->rdma.cm_id->device)
@@ -156,14 +170,6 @@ int smbdirect_socket_listen(struct smbdirect_socket *sc, int backlog)
 		return ret;
 	}
 
-	/*
-	 * This is a value > 0, checked above,
-	 * so we are able to use sc->listen.backlog == -1,
-	 * as indication that the socket was never
-	 * a listener.
-	 */
-	sc->listen.backlog = backlog;
-
 	if (sc->rdma.cm_id->device)
 		smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_INFO,
 			"listening on addr: %pISpsfc dev: %.*s\n",
-- 
2.56.1



