Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870102;
	b=DBXq1B/d+CWftIrtBBlIHPyM6kr4D8YzTKJb7zTPu18ywb/9bp8CV9jVvIeiRCmIifRI
	 1tjw+ssRUS+x3cmwe2273gpjHGkO3QJQS5fZ/ynwEKMa+0rJvskYCkYvd4jNaVzKSmx84
	 ewYWgNaqKzFkOJpsh86SmxEey1406CYPOG7IOVQsZET0TQXGDhUeBbw19G8Xuxe+w8nqA
	 JDVE17BQ4cdcv4goTF5DXbOI7BffDC7Uwn8k6/D2nGHPPyoQAfE5J5S2D88mQqMRPSeVu
	 cHMaLieDJ6BmL3fAGjA1MhjoxA7+NQOgKAg4uL6EuG86DOVHeAkR9a4Y/RU8qTiD8wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870102;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ub84IwiHJbpAfpCUZneKL/ok9rRSFmLpa8VonFY/7ts=;
	b=HoXSPRzBTn3PJSVrByLoJZ9Wh12B14WT3dAnTSmbj67XZ7D5FqMg7iCT1psaCtL60FFQ
	 KpBt4T0yJIoc8LWfPmK3dhbXBZVRX7HPrEp6kEUNiO6EpISTLhmDBKISn4fXSG/YGTOnl
	 gvkybiW7DGA82wvtpRFQ7QVzzaYx48HgVaQgL3MXzYA1EjywgG0izlRMxJZqM8x4tk0v8
	 UXu1VKZIqgvz/GtMNG0aqDKgR450irlSabbxwilhaCIkJuBqjHsBI6z7Ip50yh+0S2s8e
	 gsffu1MiPCS09m35am7defOxGoOCl7/iJNaeTmLaUGfZwlGDvMgb5l1xpNrjr4X9CEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KoUXwGi5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE921606A31A;
	Mon, 21 Dec 2026 16:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KoUXwGi5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 305421F000D9;
	Mon, 21 Dec 2026 16:21:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870102;
	bh=ub84IwiHJbpAfpCUZneKL/ok9rRSFmLpa8VonFY/7ts=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KoUXwGi5Ji8UfszRLrUWXeiinwtqJIK+KivyEeeCQCzm3RJU86SrUjsAmAyeSiDPM
	 WG9GqNpNDeTM18VijDB5nmLh8VzI+MnbcyadEEHNX7N3M6drU0MSDzhtMIaTEnpSbT
	 AJrl9gIncgpDcihQx38r/MFkoDIPLN225cYraMrI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	syzbot+a989758ffc6f93223eb6@syzkaller.appspotmail.com,
	Stefan Metzmacher <metze@samba.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 301/336] smb: smbdirect: dont warn about a status changed by a concurrent teardown
Date: Mon, 21 Dec 2026 16:54:02 +0100
Message-ID: <20261221155110.368058484@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Stefan Metzmacher <metze@samba.org>

[ Upstream commit c6173c363f6cf1d61a2182593d7d02aeac5968bf ]

syzbot reported this warning:

  expected[RESOLVE_ADDR_RUNNING] != DISCONNECTED first_error=-ERESTARTSYS local=127.0.0.1:51036 remote=127.0.0.1:445
  WARNING: fs/smb/smbdirect/connect.c:307 at smbdirect_connect_rdma_event_handler+0x1e02/0x2820 fs/smb/smbdirect/connect.c:307, CPU#1: kworker/u8:7/198
  Workqueue: rdma_cm cma_work_handler
  Call Trace:
   cma_cm_event_handler+0xac/0x2c0 drivers/infiniband/core/cma.c:2181
   cma_work_handler+0x265/0x520 drivers/infiniband/core/cma.c:3040

The waiter in smbdirect_connection_wait_for_connected() was interrupted
by a signal, so it called smbdirect_socket_schedule_cleanup(), which
sets first_error and changes the status, without the handler lock of
the rdma cm id, while smbdirect_connect_rdma_event_handler() was
running.

SMBDIRECT_CHECK_STATUS_{WARN,DISCONNECT}() check first_error before
the status, but there was nothing that made sure the first_error
written before the status is also seen before it, the compiler could
even reuse the value of the first_error check at the start of the
event handler. So the handler saw first_error == 0 and the status
changed by the teardown, which is not unexpected.

Now __smbdirect_socket_schedule_cleanup() and, if it sets first_error
itself, smbdirect_socket_cleanup_work() write first_error with
WRITE_ONCE() and order it before the status changes with smp_wmb() and
__SMBDIRECT_CHECK_STATUS_FAILED() reads both with READ_ONCE() and
checks first_error again, after smp_rmb(), if the status is not the
expected one, so such a status change is handled like an error
without a warning.

Fixes: 1adb2dab9727 ("smb: smbdirect: introduce SMBDIRECT_CHECK_STATUS_{WARN,DISCONNECT}()")
Fixes: d1f187656797 ("smb: smbdirect: introduce smbdirect_connect[_sync]()")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reported-by: syzbot+a989758ffc6f93223eb6@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=a989758ffc6f93223eb6
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
[ sashal: Adapted shared SMB Direct teardown to separate client and server routines using READ_ONCE() for error checks because the cleanup lock is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/client/smbdirect.c                  |   14 ++++++++++----
 fs/smb/common/smbdirect/smbdirect_socket.h |   16 +++++++++++++---
 fs/smb/server/transport_rdma.c             |   14 ++++++++++----
 3 files changed, 33 insertions(+), 11 deletions(-)

--- a/fs/smb/client/smbdirect.c
+++ b/fs/smb/client/smbdirect.c
@@ -206,8 +206,8 @@ static void smbd_disconnect_rdma_work(st
 	struct smbdirect_socket *sc =
 		container_of(work, struct smbdirect_socket, disconnect_work);
 
-	if (sc->first_error == 0)
-		sc->first_error = -ECONNABORTED;
+	if (READ_ONCE(sc->first_error) == 0)
+		WRITE_ONCE(sc->first_error, -ECONNABORTED);
 
 	/*
 	 * make sure this and other work is not queued again
@@ -220,6 +220,9 @@ static void smbd_disconnect_rdma_work(st
 	disable_work(&sc->idle.immediate_work);
 	disable_delayed_work(&sc->idle.timer_work);
 
+	/* Pairs with smp_rmb() in __SMBDIRECT_CHECK_STATUS_FAILED(). */
+	smp_wmb();
+
 	switch (sc->status) {
 	case SMBDIRECT_SOCKET_NEGOTIATE_NEEDED:
 	case SMBDIRECT_SOCKET_NEGOTIATE_RUNNING:
@@ -262,8 +265,8 @@ static void smbd_disconnect_rdma_work(st
 
 static void smbd_disconnect_rdma_connection(struct smbdirect_socket *sc)
 {
-	if (sc->first_error == 0)
-		sc->first_error = -ECONNABORTED;
+	if (READ_ONCE(sc->first_error) == 0)
+		WRITE_ONCE(sc->first_error, -ECONNABORTED);
 
 	/*
 	 * make sure other work (than disconnect_work) is
@@ -275,6 +278,9 @@ static void smbd_disconnect_rdma_connect
 	disable_work(&sc->idle.immediate_work);
 	disable_delayed_work(&sc->idle.timer_work);
 
+	/* Pairs with smp_rmb() in __SMBDIRECT_CHECK_STATUS_FAILED(). */
+	smp_wmb();
+
 	switch (sc->status) {
 	case SMBDIRECT_SOCKET_RESOLVE_ADDR_FAILED:
 	case SMBDIRECT_SOCKET_RESOLVE_ROUTE_FAILED:
--- a/fs/smb/common/smbdirect/smbdirect_socket.h
+++ b/fs/smb/common/smbdirect/smbdirect_socket.h
@@ -410,14 +410,24 @@ static __always_inline void smbdirect_so
 	init_waitqueue_head(&sc->mr_io.cleanup.wait_queue);
 }
 
+/*
+ * A concurrent disconnect sets first_error before changing the status.
+ * If the status is unexpected, check first_error again after smp_rmb()
+ * so we don't warn about a status change caused by teardown.
+ */
 #define __SMBDIRECT_CHECK_STATUS_FAILED(__sc, __expected_status, __error_cmd, __unexpected_cmd) ({ \
 	bool __failed = false; \
-	if (unlikely((__sc)->first_error)) { \
+	if (unlikely(READ_ONCE((__sc)->first_error))) { \
 		__failed = true; \
 		__error_cmd \
-	} else if (unlikely((__sc)->status != (__expected_status))) { \
+	} else if (unlikely(READ_ONCE((__sc)->status) != (__expected_status))) { \
 		__failed = true; \
-		__unexpected_cmd \
+		smp_rmb(); /* pairs with smp_wmb() in the cleanup functions */ \
+		if (READ_ONCE((__sc)->first_error)) { \
+			__error_cmd \
+		} else { \
+			__unexpected_cmd \
+		} \
 	} \
 	__failed; \
 })
--- a/fs/smb/server/transport_rdma.c
+++ b/fs/smb/server/transport_rdma.c
@@ -234,8 +234,8 @@ static void smb_direct_disconnect_rdma_w
 	struct smbdirect_socket *sc =
 		container_of(work, struct smbdirect_socket, disconnect_work);
 
-	if (sc->first_error == 0)
-		sc->first_error = -ECONNABORTED;
+	if (READ_ONCE(sc->first_error) == 0)
+		WRITE_ONCE(sc->first_error, -ECONNABORTED);
 
 	/*
 	 * make sure this and other work is not queued again
@@ -247,6 +247,9 @@ static void smb_direct_disconnect_rdma_w
 	disable_delayed_work(&sc->idle.timer_work);
 	disable_work(&sc->idle.immediate_work);
 
+	/* Pairs with smp_rmb() in __SMBDIRECT_CHECK_STATUS_FAILED(). */
+	smp_wmb();
+
 	switch (sc->status) {
 	case SMBDIRECT_SOCKET_NEGOTIATE_NEEDED:
 	case SMBDIRECT_SOCKET_NEGOTIATE_RUNNING:
@@ -290,8 +293,8 @@ static void smb_direct_disconnect_rdma_w
 static void
 smb_direct_disconnect_rdma_connection(struct smbdirect_socket *sc)
 {
-	if (sc->first_error == 0)
-		sc->first_error = -ECONNABORTED;
+	if (READ_ONCE(sc->first_error) == 0)
+		WRITE_ONCE(sc->first_error, -ECONNABORTED);
 
 	/*
 	 * make sure other work (than disconnect_work) is
@@ -302,6 +305,9 @@ smb_direct_disconnect_rdma_connection(st
 	disable_work(&sc->idle.immediate_work);
 	disable_delayed_work(&sc->idle.timer_work);
 
+	/* Pairs with smp_rmb() in __SMBDIRECT_CHECK_STATUS_FAILED(). */
+	smp_wmb();
+
 	switch (sc->status) {
 	case SMBDIRECT_SOCKET_RESOLVE_ADDR_FAILED:
 	case SMBDIRECT_SOCKET_RESOLVE_ROUTE_FAILED:


