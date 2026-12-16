Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436445;
	b=RQ0ygA90pxLBGnSDgKAb06ZmFt1k3eBAa6P5m7GVC2RrxXZUsBi8P1iD2JOJWIGVKxTX
	 PzPrGu2jDneaNmokcLtOcuBOvVUYNONq0HustCLF9p+TpHmyQgjXJ+smRIRQlIvfUi8eZ
	 ztAiDzMEaaCgjFouG+2vROsElLRETHxxGD1C++m544FT0hGKFNw3FrlA06pVlLfyCcmwl
	 8kXYGgfmEECfZw0gjqUIeHVcQE64ewqGTq6WAZIv9lgNoyDBTUYr30qmI3QM0QqhvbT/J
	 J3GTZAgkZcLuJabLJtC15j8sGjMtS44v8EL6X61G7faZEDJsqwz1VMAUatMqfppSFyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436445;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dMiaccgYBppmfW03CBC5vTeRfqneOxxDCXVS8farbLw=;
	b=baX9ItZqJnGLETZ7gFWbzd+QW2sOTTLXIg7G6ZBmk3w2004KFO3QpLW3ajgPcJaaXHzh
	 aEEflK3Zh7ZeAYatbubWP09GEhVcBipweBs9iMp8AeGfbRa+vUSITbuM1FSGSVSD3dISM
	 bgc2ibJMWO/7ifw51fchQdLvcHLS2MyQIZSV7Dibq0lpqQh+erZpl/vnaJTWa3ahylR/V
	 oz0dYehKSO8qLhUmgHdTn3+lK0idm0gU9z286+kAAeJdNhNKMp2lTdd5p3VME6JBrvgki
	 sG1SWE8h7fOQA+t3xAPtHJ9LZxvt8xroEEBBtEe8ZP4iaAsJXE+XevCQMiiPMWj6D4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NdMuNYQf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48305606A326;
	Wed, 16 Dec 2026 15:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NdMuNYQf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 984E01F01562;
	Wed, 16 Dec 2026 15:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436445;
	bh=dMiaccgYBppmfW03CBC5vTeRfqneOxxDCXVS8farbLw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NdMuNYQfRrWWpIpoXmFKl6gFfmvV/HJISoZ7StB68UJwaAQrpRQZIbp2xfpGMDJ+c
	 6XpRL1VlnN7U3TqFpCemgTu2ET3urvNr8vRCWjJrpJ9ivk1ZLvYWbx+GSPO5KvgWmC
	 M2/LiIizmspYuAwHPpJD2Qpr19vRrQV2H+EgGRqY=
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
Subject: [PATCH 7.3 1057/1124] smb: smbdirect: dont warn if a teardown races with the connection setup
Date: Wed, 16 Dec 2026 15:53:18 +0100
Message-ID: <20261216145409.258397756@linuxfoundation.org>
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

commit 0d62f9f0148dc449ca1ef41cfd48d47f7329f6c8 upstream.

smbdirect_connect_negotiate_start() and smbdirect_accept_connect_request()
create the memory pools and the QP, which may sleep, and then take a
recv_io from the pool, with a WARN_ON_ONCE() if that fails. But a
concurrent teardown can set first_error in the meantime, e.g. when the
waiter of a connect times out or is interrupted or the listener is
torn down, and then smbdirect_connection_get_recv_io() returns NULL
although the pool was just filled:

CPU0                                  CPU1
smbdirect_connect_negotiate_start()
  smbdirect_connection_create_mem_pools()
                                      schedule_cleanup(sc)
                                        first_error = ...
  smbdirect_connection_get_recv_io()
    returns NULL as first_error is set
  WARN_ON_ONCE(!recv_io)

That's not a bug, so only warn if first_error is not set, and return
first_error instead of -EINVAL.

Fixes: d1f187656797 ("smb: smbdirect: introduce smbdirect_connect[_sync]()")
Fixes: eb3ed1e9048c ("smb: smbdirect: introduce smbdirect_accept_connect_request()")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-eb934b08-9b80-4e13-a535-6332a3d53abb
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/smbdirect/accept.c  |   11 +++++++++--
 fs/smb/smbdirect/connect.c |   11 +++++++++--
 2 files changed, 18 insertions(+), 4 deletions(-)

--- a/fs/smb/smbdirect/accept.c
+++ b/fs/smb/smbdirect/accept.c
@@ -86,8 +86,15 @@ int smbdirect_accept_connect_request(str
 	}
 
 	recv_io = smbdirect_connection_get_recv_io(sc);
-	if (WARN_ON_ONCE(!recv_io)) {
-		ret = -EINVAL;
+	if (!recv_io) {
+		/*
+		 * The pool was just filled, so only a concurrent
+		 * teardown, which sets first_error, makes
+		 * smbdirect_connection_get_recv_io() fail here.
+		 */
+		ret = READ_ONCE(sc->first_error);
+		if (WARN_ON_ONCE(!ret))
+			ret = -EINVAL;
 		smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_ERR,
 			"smbdirect_connection_get_recv_io() failed %1pe\n",
 			SMBDIRECT_DEBUG_ERR_PTR(ret));
--- a/fs/smb/smbdirect/connect.c
+++ b/fs/smb/smbdirect/connect.c
@@ -407,8 +407,15 @@ static int smbdirect_connect_negotiate_s
 	atomic_set(&sc->send_io.lcredits.count, sp->send_credit_target);
 
 	recv_io = smbdirect_connection_get_recv_io(sc);
-	if (WARN_ON_ONCE(!recv_io)) {
-		ret = -EINVAL;
+	if (!recv_io) {
+		/*
+		 * The pool was just filled, so only a concurrent
+		 * teardown, which sets first_error, makes
+		 * smbdirect_connection_get_recv_io() fail here.
+		 */
+		ret = READ_ONCE(sc->first_error);
+		if (WARN_ON_ONCE(!ret))
+			ret = -EINVAL;
 		smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_ERR,
 			"smbdirect_connection_get_recv_io() failed %1pe\n",
 			SMBDIRECT_DEBUG_ERR_PTR(ret));


