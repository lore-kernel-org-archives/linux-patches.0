Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436590;
	b=Y4u5tc2tH6q9Nnx7V0hZOn6N8Zt/h4La4p0Anwm1zs4WBZdi16hUeNxTn+VT3rh6lBAB
	 Qxf4rV9KzFZhZ1/cc/Uvb0pZGWzD1iPcyZFInHG/ghnK8dItERnNfgX/r5vd1kzjuRVn+
	 7L3ul9E+704CDkmsNr5MevXzkoYpOTCWKmQdM5Y/A3P1py8zQlbom8AeCx+vL2/i+pRMl
	 5SEBtYBaIGWHHcAHhYbIsXuUkh1hmwfrM5VZVxbI9b8CRbokJ4z7kBlaWZwpRlN/60uWT
	 wxEf/c6UKPfbQ9mmAdXYoJY5L/Wk6/oDeKQ6ulIWrg5pIKiV+0uLjr8Hfdl5kWTQlbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436590;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RJBUreiwqIHL09tonLDKtESkEgXIB9sSp+ubPCmKKWg=;
	b=mlHaoPMm023xiwNzwIphyYVYFrHQVCyuFauuPekhDUolgVZiTFgvWnAZUqntqkYvHv75
	 LG7XWv0dMCC0946SLS3Y5soR8MuFJJaBqGe3Dh+yL/iJo8zumGsT1hH4+2JE+Q1f6a4tc
	 YTfPIjWmqRk23EE+LMRFjki+3bBTOU5N7tOQfB17EwnpXJWxNHsr827SvKf1UoG9+Qbt7
	 SUpTw537sYL8OIsVZLe8oe3wZK1YxIvmInFTyg4nvbcCJTgs9ilZILPCms3XwEqfFWCVC
	 oc/TvmB63lmfm256CQOLhsSJea6VDX+s6ncC3Icq1/pdF9P+RU5Bt7fnpptpAS+rNKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mgzay+Yd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB54606A332;
	Wed, 16 Dec 2026 15:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mgzay+Yd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D1371F00936;
	Wed, 16 Dec 2026 15:56:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436590;
	bh=RJBUreiwqIHL09tonLDKtESkEgXIB9sSp+ubPCmKKWg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mgzay+Ydef05NAyYOkQXpHUqHh+WjAxeUF4LU7ozrefDHHT1MfBQKv9o1ZkUXo/Jd
	 zuqdBuG/oVZ+83o84qbYVgoFUmYejWSqamWu/4VKONSESD9mYqPRsOboqnKWwhjBe7
	 BUjvoIBFAC/Bn15+zDbc2xpO2a2S+X19NY8TzD60=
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
Subject: [PATCH 7.3 1063/1124] smb: smbdirect: dont let the connection setup overwrite a teardown status
Date: Wed, 16 Dec 2026 15:53:24 +0100
Message-ID: <20261216145409.416463977@linuxfoundation.org>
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

commit 869dfd99deef4de3a5cc8627d8b26734c0b91c1c upstream.

The connect and accept code and their rdma cm event handlers check the
status with SMBDIRECT_CHECK_STATUS_{WARN,DISCONNECT}() or
WARN_ON_ONCE() and then set the status of the next step, but a
concurrent teardown can run in between, e.g. when the waiter of a
connect was interrupted by a signal or the listener of an accepted
socket is shut down:

CPU0                          CPU1
CHECK_STATUS_DISCONNECT()
                              __smbdirect_socket_schedule_cleanup()
                                first_error = ...
                                status = ..._FAILED
                              smbdirect_socket_cleanup_work()
                                status = DISCONNECTED
status = NEGOTIATE_NEEDED

The teardown status is overwritten with a status of the connection
setup. smbdirect_socket_cleanup_work() then no longer calls
rdma_disconnect() for a connection that was established and
smbdirect_socket_destroy() warns about a status below
SMBDIRECT_SOCKET_DISCONNECTING. smbdirect_accept_connect_request()
even calls rdma_accept() for a socket whose teardown already started.

The teardown sets first_error under sc->cleanup_lock before it changes
the status. Add smbdirect_socket_set_status(), which only moves the
status to the next step under the same lock while first_error is
still 0, and use it for all status changes of the connection setup.
If the status is not the expected one without a teardown, that's an
internal error, it warns and starts the teardown itself, so that
first_error is set whenever it returns false.
Either the teardown then sees the new status and handles it, or the
setup sees first_error and gives up as if the status check had failed.

smbdirect_socket_accept() changed the status of a ready child socket
with cmpxchg() after checking its first_error, under the listen.lock of
the listener, but without the cleanup_lock of the child, so a teardown
of the child could start in between and it handed out a socket whose
teardown already started. It uses smbdirect_socket_set_status() now as
well, under the listen.lock, the same order as when the teardown of the
listener cleans up its child sockets.

Fixes: 1adb2dab9727 ("smb: smbdirect: introduce SMBDIRECT_CHECK_STATUS_{WARN,DISCONNECT}()")
Fixes: dc691b91ad16 ("smb: smbdirect: introduce smbdirect_socket_{listen,accept}()")
Fixes: 5c171c90c446 ("smb: smbdirect: don't hand out already failed sockets in smbdirect_socket_accept()")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-a45eaa5a-b564-4557-bd53-2c0b037a6acb
Closes: https://sashiko.dev/#/bug/linux-cadbc11c-02d9-4f3a-93f8-fa3a27f45acd
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/smbdirect/accept.c     |   39 ++++++++++++++++++++++++--------------
 fs/smb/smbdirect/connect.c    |   32 +++++++++++++++++++++++--------
 fs/smb/smbdirect/connection.c |    8 ++-----
 fs/smb/smbdirect/internal.h   |    4 +++
 fs/smb/smbdirect/listen.c     |    6 ++---
 fs/smb/smbdirect/socket.c     |   43 ++++++++++++++++++++++++++++++++++++++++++
 6 files changed, 102 insertions(+), 30 deletions(-)

--- a/fs/smb/smbdirect/accept.c
+++ b/fs/smb/smbdirect/accept.c
@@ -121,9 +121,11 @@ int smbdirect_accept_connect_request(str
 	 */
 	recv_io = NULL;
 
-	/* already checked with SMBDIRECT_CHECK_STATUS_WARN above */
-	WARN_ON_ONCE(sc->status != SMBDIRECT_SOCKET_CREATED);
-	sc->status = SMBDIRECT_SOCKET_RDMA_CONNECT_NEEDED;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_CREATED,
+					 SMBDIRECT_SOCKET_RDMA_CONNECT_NEEDED)) {
+		ret = sc->first_error;
+		goto cleanup;
+	}
 
 	/*
 	 * We already negotiated sp->initiator_depth
@@ -146,9 +148,11 @@ int smbdirect_accept_connect_request(str
 	conn_param.rnr_retry_count = SMBDIRECT_RDMA_CM_RNR_RETRY;
 	conn_param.flow_control = 0;
 
-	/* explicitly set above */
-	WARN_ON_ONCE(sc->status != SMBDIRECT_SOCKET_RDMA_CONNECT_NEEDED);
-	sc->status = SMBDIRECT_SOCKET_RDMA_CONNECT_RUNNING;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_RDMA_CONNECT_NEEDED,
+					 SMBDIRECT_SOCKET_RDMA_CONNECT_RUNNING)) {
+		ret = sc->first_error;
+		goto cleanup;
+	}
 	ret = rdma_accept(sc->rdma.cm_id, &conn_param);
 	if (ret) {
 		smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_ERR,
@@ -378,7 +382,9 @@ static void smbdirect_accept_negotiate_r
 
 	if (SMBDIRECT_CHECK_STATUS_DISCONNECT(sc, SMBDIRECT_SOCKET_NEGOTIATE_NEEDED))
 		return;
-	sc->status = SMBDIRECT_SOCKET_NEGOTIATE_RUNNING;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_NEGOTIATE_NEEDED,
+					 SMBDIRECT_SOCKET_NEGOTIATE_RUNNING))
+		return;
 
 	/*
 	 * Note recv_io is already part of the free list,
@@ -823,7 +829,9 @@ static int smbdirect_accept_rdma_event_h
 		 */
 		if (SMBDIRECT_CHECK_STATUS_DISCONNECT(sc, SMBDIRECT_SOCKET_RDMA_CONNECT_RUNNING))
 			return 0;
-		sc->status = SMBDIRECT_SOCKET_NEGOTIATE_NEEDED;
+		if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_RDMA_CONNECT_RUNNING,
+						 SMBDIRECT_SOCKET_NEGOTIATE_NEEDED))
+			return 0;
 		spin_lock_irqsave(&sc->cleanup_lock, flags);
 		if (!sc->first_error)
 			queue_work(sc->workqueues.accept, &sc->connect.work);
@@ -942,12 +950,15 @@ again:
 		 * a failed socket to the orphaned list,
 		 * like smbdirect_listen_orphan_socket() does,
 		 * and try the next one.
+		 *
+		 * smbdirect_socket_set_status() checks first_error
+		 * and changes the status under nsc->cleanup_lock,
+		 * like a concurrent teardown of nsc, so it can't
+		 * start in between.
 		 */
-		if (!READ_ONCE(nsc->first_error) &&
-		    cmpxchg(&nsc->status,
-			    SMBDIRECT_SOCKET_NEGOTIATE_RUNNING,
-			    SMBDIRECT_SOCKET_CONNECTED) ==
-		    SMBDIRECT_SOCKET_NEGOTIATE_RUNNING)
+		if (smbdirect_socket_set_status(nsc,
+						SMBDIRECT_SOCKET_NEGOTIATE_RUNNING,
+						SMBDIRECT_SOCKET_CONNECTED))
 			break;
 
 		smbdirect_log_rdma_event(nsc, SMBDIRECT_LOG_INFO,
@@ -981,7 +992,7 @@ again:
 	 * The caller expects a connected socket
 	 * now as there are no credits anyway,
 	 * above we already changed to SMBDIRECT_SOCKET_CONNECTED
-	 * under the lsc->listen.lock and with cmpxchg.
+	 * under the lsc->listen.lock with smbdirect_socket_set_status().
 	 *
 	 * Now we send the negotiation response in
 	 * order to grant credits to the peer,
--- a/fs/smb/smbdirect/connect.c
+++ b/fs/smb/smbdirect/connect.c
@@ -70,7 +70,9 @@ static int smbdirect_connect_setup_conne
 
 	if (SMBDIRECT_CHECK_STATUS_WARN(sc, SMBDIRECT_SOCKET_CREATED))
 		return -EINVAL;
-	sc->status = SMBDIRECT_SOCKET_RESOLVE_ADDR_NEEDED;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_CREATED,
+					 SMBDIRECT_SOCKET_RESOLVE_ADDR_NEEDED))
+		return sc->first_error;
 
 	return 0;
 }
@@ -91,7 +93,9 @@ static int smbdirect_connect_resolve_add
 
 	if (SMBDIRECT_CHECK_STATUS_WARN(sc, SMBDIRECT_SOCKET_RESOLVE_ADDR_NEEDED))
 		return -EINVAL;
-	sc->status = SMBDIRECT_SOCKET_RESOLVE_ADDR_RUNNING;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_RESOLVE_ADDR_NEEDED,
+					 SMBDIRECT_SOCKET_RESOLVE_ADDR_RUNNING))
+		return sc->first_error;
 	sc->rdma.expected_event = RDMA_CM_EVENT_ADDR_RESOLVED;
 	ret = rdma_resolve_addr(sc->rdma.cm_id, src_addr, dst_addr,
 				sp->resolve_addr_timeout_msec);
@@ -112,7 +116,9 @@ static int smbdirect_connect_resolve_rou
 
 	if (SMBDIRECT_CHECK_STATUS_DISCONNECT(sc, SMBDIRECT_SOCKET_RESOLVE_ROUTE_NEEDED))
 		return sc->first_error;
-	sc->status = SMBDIRECT_SOCKET_RESOLVE_ROUTE_RUNNING;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_RESOLVE_ROUTE_NEEDED,
+					 SMBDIRECT_SOCKET_RESOLVE_ROUTE_RUNNING))
+		return sc->first_error;
 	sc->rdma.expected_event = RDMA_CM_EVENT_ROUTE_RESOLVED;
 	ret = rdma_resolve_route(sc->rdma.cm_id, sp->resolve_route_timeout_msec);
 	if (ret) {
@@ -219,7 +225,9 @@ static int smbdirect_connect_rdma_connec
 
 	if (SMBDIRECT_CHECK_STATUS_DISCONNECT(sc, SMBDIRECT_SOCKET_RDMA_CONNECT_NEEDED))
 		return sc->first_error;
-	sc->status = SMBDIRECT_SOCKET_RDMA_CONNECT_RUNNING;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_RDMA_CONNECT_NEEDED,
+					 SMBDIRECT_SOCKET_RDMA_CONNECT_RUNNING))
+		return sc->first_error;
 	sc->rdma.expected_event = RDMA_CM_EVENT_ESTABLISHED;
 	ret = rdma_connect_locked(sc->rdma.cm_id, &conn_param);
 	if (ret) {
@@ -313,7 +321,9 @@ static int smbdirect_connect_rdma_event_
 	case RDMA_CM_EVENT_ADDR_RESOLVED:
 		if (SMBDIRECT_CHECK_STATUS_DISCONNECT(sc, SMBDIRECT_SOCKET_RESOLVE_ADDR_RUNNING))
 			return 0;
-		sc->status = SMBDIRECT_SOCKET_RESOLVE_ROUTE_NEEDED;
+		if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_RESOLVE_ADDR_RUNNING,
+						 SMBDIRECT_SOCKET_RESOLVE_ROUTE_NEEDED))
+			return 0;
 
 		ret = smbdirect_connect_resolve_route(sc);
 		if (ret)
@@ -323,7 +333,9 @@ static int smbdirect_connect_rdma_event_
 	case RDMA_CM_EVENT_ROUTE_RESOLVED:
 		if (SMBDIRECT_CHECK_STATUS_DISCONNECT(sc, SMBDIRECT_SOCKET_RESOLVE_ROUTE_RUNNING))
 			return 0;
-		sc->status = SMBDIRECT_SOCKET_RDMA_CONNECT_NEEDED;
+		if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_RESOLVE_ROUTE_RUNNING,
+						 SMBDIRECT_SOCKET_RDMA_CONNECT_NEEDED))
+			return 0;
 
 		ret = smbdirect_connect_rdma_connect(sc);
 		if (ret)
@@ -335,7 +347,9 @@ static int smbdirect_connect_rdma_event_
 
 		if (SMBDIRECT_CHECK_STATUS_DISCONNECT(sc, SMBDIRECT_SOCKET_RDMA_CONNECT_RUNNING))
 			return 0;
-		sc->status = SMBDIRECT_SOCKET_NEGOTIATE_NEEDED;
+		if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_RDMA_CONNECT_RUNNING,
+						 SMBDIRECT_SOCKET_NEGOTIATE_NEEDED))
+			return 0;
 
 		/*
 		 * Here we work around an inconsistency between
@@ -392,7 +406,9 @@ static int smbdirect_connect_negotiate_s
 
 	if (SMBDIRECT_CHECK_STATUS_DISCONNECT(sc, SMBDIRECT_SOCKET_NEGOTIATE_NEEDED))
 		return sc->first_error;
-	sc->status = SMBDIRECT_SOCKET_NEGOTIATE_RUNNING;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_NEGOTIATE_NEEDED,
+					 SMBDIRECT_SOCKET_NEGOTIATE_RUNNING))
+		return sc->first_error;
 
 	ret = smbdirect_connection_create_mem_pools(sc);
 	if (ret) {
--- a/fs/smb/smbdirect/connection.c
+++ b/fs/smb/smbdirect/connection.c
@@ -184,11 +184,9 @@ void smbdirect_connection_negotiation_do
 	/*
 	 * We are done, so we can wake up the waiter.
 	 */
-	WARN_ONCE(sc->status == SMBDIRECT_SOCKET_CONNECTED,
-		  "status=%s first_error=%1pe",
-		  smbdirect_socket_status_string(sc->status),
-		  SMBDIRECT_DEBUG_ERR_PTR(sc->first_error));
-	sc->status = SMBDIRECT_SOCKET_CONNECTED;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_NEGOTIATE_RUNNING,
+					 SMBDIRECT_SOCKET_CONNECTED))
+		return;
 
 done:
 	smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_INFO,
--- a/fs/smb/smbdirect/internal.h
+++ b/fs/smb/smbdirect/internal.h
@@ -57,6 +57,10 @@ void __smbdirect_socket_schedule_cleanup
 					 unsigned int line,
 					 int error,
 					 enum smbdirect_socket_status *force_status);
+bool smbdirect_socket_set_status(struct smbdirect_socket *sc,
+				 enum smbdirect_socket_status old_status,
+				 enum smbdirect_socket_status new_status);
+
 #define smbdirect_socket_schedule_cleanup(__sc, __error) \
 	__smbdirect_socket_schedule_cleanup(__sc, \
 		"smbdirect_socket_schedule_cleanup", SMBDIRECT_LOG_ERR, \
--- a/fs/smb/smbdirect/listen.c
+++ b/fs/smb/smbdirect/listen.c
@@ -111,9 +111,9 @@ int smbdirect_socket_listen(struct smbdi
 			"try to listen on addr: %pISpsfc\n",
 			&sc->rdma.cm_id->route.addr.src_addr);
 
-	/* already checked above */
-	WARN_ON_ONCE(sc->status != SMBDIRECT_SOCKET_CREATED);
-	sc->status = SMBDIRECT_SOCKET_LISTENING;
+	if (!smbdirect_socket_set_status(sc, SMBDIRECT_SOCKET_CREATED,
+					 SMBDIRECT_SOCKET_LISTENING))
+		return sc->first_error;
 	sc->rdma.expected_event = RDMA_CM_EVENT_CONNECT_REQUEST;
 	rdma_lock_handler(sc->rdma.cm_id);
 	sc->rdma.cm_id->event_handler = smbdirect_listen_rdma_event_handler;
--- a/fs/smb/smbdirect/socket.c
+++ b/fs/smb/smbdirect/socket.c
@@ -401,6 +401,49 @@ void __smbdirect_socket_schedule_cleanup
 	queue_work(sc->workqueues.cleanup, &sc->disconnect_work);
 }
 
+/*
+ * Moves sc->status from @old_status to @new_status for the next step
+ * of the connection setup, unless the teardown already started. The
+ * teardown sets first_error under cleanup_lock before it changes the
+ * status, so either it sees @new_status and handles it, or we see
+ * first_error and leave the status of the teardown alone.
+ *
+ * The callers already checked @old_status with
+ * SMBDIRECT_CHECK_STATUS_*(), only the teardown can change it
+ * concurrently, anything else is an internal error, then we start
+ * the teardown ourselves, so that first_error is always set if we
+ * return false.
+ */
+bool smbdirect_socket_set_status(struct smbdirect_socket *sc,
+				 enum smbdirect_socket_status old_status,
+				 enum smbdirect_socket_status new_status)
+{
+	enum smbdirect_socket_status status;
+	unsigned long flags;
+	bool unexpected = false;
+	bool ok = false;
+
+	spin_lock_irqsave(&sc->cleanup_lock, flags);
+	status = sc->status;
+	if (!sc->first_error) {
+		unexpected = status != old_status;
+		if (likely(!unexpected)) {
+			WRITE_ONCE(sc->status, new_status);
+			ok = true;
+		}
+	}
+	spin_unlock_irqrestore(&sc->cleanup_lock, flags);
+
+	if (WARN_ONCE(unexpected,
+		      "status=%s instead of %s before changing to %s\n",
+		      smbdirect_socket_status_string(status),
+		      smbdirect_socket_status_string(old_status),
+		      smbdirect_socket_status_string(new_status)))
+		smbdirect_socket_schedule_cleanup(sc, -EINVAL);
+
+	return ok;
+}
+
 static void smbdirect_socket_cleanup_work(struct work_struct *work)
 {
 	struct smbdirect_socket *sc =


