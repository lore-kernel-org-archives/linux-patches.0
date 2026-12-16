Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436451;
	b=EtGblwInojSxtDgo+FVJEcLOKvv/dn/GKndl64kHe0xcLX82IZ7HheYLnrj9R6TzjPnu
	 IV3/JsuRJEHkqXDiacpfhZF3RGUw7z1OePZfIeO17B+e3qZylgdHtPytLLGERwWiW0tHD
	 eXjRbMWV9a3gsPZJ1E8lTN1fXxYSLaKOZYwIGgLFqovYXItbf3E4xwSyqkwhvhCKu8/+Q
	 TuUQNohSMCc36UxWxGwSozjmf4u9u5m6Jpaw9wf2NNnl/yWN86j5IMOiV0h4kpldx+YTU
	 yoO7sSJ/zfqi8+LYMaYXcKa7x+lkjIFWc0SNHPHknMDYAcV1omLMbJ1zocBfUsu2FLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436451;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g21zYKwGi7IE0lZpsfgmiawSDaIROaImkedSHW23eo0=;
	b=3BvY8k8L8aID8x6ugE25dXrW2dHqRihPJKW9ILImYANo4O4KabWPlnPrX+ErN9uAQn80
	 //1nv8BDCWy+lBrFKv2s7n1p+gDWj/zDxKSKDMMVeq37Fn/nAm6CU5hlAM1sZfzHYFMz2
	 ZRD7sYUkPKXXzAV+uG0bvl76tKoIk3Eb6Y2ULke6BmZCkMW86M4YpHDcxj5EDlppmMzIM
	 naj3V9nZeCKs7OTbnwb/Cn3dlnzQGgbhWsDsX0jWx+G4jOkxfMz4WS5yLYGFlxWe2p/AM
	 5jwo9/ugUz6N45x0wi3RUelFnrAzGmT1fZOT46H0+43rX63BDCP0k1NI4L6TUOkBCmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2e08b8tP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B76C606A324;
	Wed, 16 Dec 2026 15:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2e08b8tP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2582A1F00936;
	Wed, 16 Dec 2026 15:54:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436450;
	bh=g21zYKwGi7IE0lZpsfgmiawSDaIROaImkedSHW23eo0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2e08b8tP2cY1AjNvFq3W/v7ZYhOUcFuB3XayPR/2I1mn9m6wCp4bvFe4EUSgSyL1N
	 7cgaR3ZSJ97tmO9TIyjoDdOq57Xmw1jWfZDFQQjVp5Jf7uKgMFyo5lkKXuYhe31s8M
	 EuEciDHgyHPbVyJrSoda+hbHIwB/Cp88dLrqzHo0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Sashiko <sashiko-bot+sashiko@kernel.org>,
	Stefan Metzmacher <metze@samba.org>
Subject: [PATCH 7.3 1059/1124] smb: smbdirect: dont post sends on a torn-down connection
Date: Wed, 16 Dec 2026 15:53:20 +0100
Message-ID: <20261216145409.313211256@linuxfoundation.org>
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

commit ca5599276023ce4f1eecdd81b6717bca6c2ef8f2 upstream.

smbdirect_connection_post_send_wr() only checked sc->first_error before
ib_post_send(sc->ib.qp, ...). If smbdirect_socket_release() ran
concurrently, the teardown could reach
smbdirect_connection_destroy_qp(), which zeroes sc->ib.qp, in the window
between that check and the ib_post_send(), leading to a NULL pointer
dereference.

The owners of the socket don't do that: cifs serializes smbd_send() and
smbd_destroy() with cifs_server_lock() and ksmbd waits for all requests
before it frees the transport, our own work items that send are
disabled at the start of smbdirect_socket_destroy(). But smbdirect
neither documented that contract nor protected itself.

Document it in smbdirect_socket_destroy() and add a safety net:
re-check sc->first_error after incrementing send_io.pending.count, and
wait in smbdirect_socket_destroy() for send_io.pending.count to reach 0
before the QP and the memory pools are destroyed.

The send completions that drop send_io.pending.count run on the CQ
workqueue and don't take the handler lock held during destroy, and the
QP is already drained at that point, so the wait does not block.

smbdirect_connection_send_io_done() also has to drop
send_io.pending.count for a signaled send completing with an error,
e.g. after a link down, otherwise smbdirect_socket_destroy() would
wait forever. The unsignaled siblings arriving via skip_free are not
counted.

smbdirect_connect_negotiate_send_done() and
smbdirect_accept_negotiate_send_done() now also wake up
send_io.pending.zero_wait_queue when the count reaches 0, like all
other places. They can't hang smbdirect_socket_destroy(), as it calls
ib_drain_qp() before waiting, but we shouldn't depend on that.

Fixes: 422a2436697d ("smb: smbdirect: introduce smbdirect_socket_destroy[_sync]()")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reported-by: Sashiko <sashiko-bot+sashiko@kernel.org>
Closes: https://sashiko.dev/#/patchset/cover.1791225453.git.metze%40samba.org
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/smbdirect/accept.c     |    3 ++-
 fs/smb/smbdirect/connect.c    |    3 ++-
 fs/smb/smbdirect/connection.c |   38 +++++++++++++++++++++++++++++++++++++-
 fs/smb/smbdirect/socket.c     |   18 ++++++++++++++++++
 4 files changed, 59 insertions(+), 3 deletions(-)

--- a/fs/smb/smbdirect/accept.c
+++ b/fs/smb/smbdirect/accept.c
@@ -704,7 +704,8 @@ static void smbdirect_accept_negotiate_s
 
 	/* Note this frees wc->wr_cqe, but not wc */
 	smbdirect_connection_free_send_io(send_io);
-	atomic_dec(&sc->send_io.pending.count);
+	if (atomic_dec_and_test(&sc->send_io.pending.count))
+		wake_up(&sc->send_io.pending.zero_wait_queue);
 
 	if (unlikely(wc->status != IB_WC_SUCCESS || WARN_ON_ONCE(wc->opcode != IB_WC_SEND))) {
 		if (wc->status != IB_WC_WR_FLUSH_ERR)
--- a/fs/smb/smbdirect/connect.c
+++ b/fs/smb/smbdirect/connect.c
@@ -567,7 +567,8 @@ static void smbdirect_connect_negotiate_
 
 	/* Note this frees wc->wr_cqe, but not wc */
 	smbdirect_connection_free_send_io(send_io);
-	atomic_dec(&sc->send_io.pending.count);
+	if (atomic_dec_and_test(&sc->send_io.pending.count))
+		wake_up(&sc->send_io.pending.zero_wait_queue);
 
 	if (unlikely(wc->status != IB_WC_SUCCESS || WARN_ON_ONCE(wc->opcode != IB_WC_SEND))) {
 		if (wc->status != IB_WC_WR_FLUSH_ERR)
--- a/fs/smb/smbdirect/connection.c
+++ b/fs/smb/smbdirect/connection.c
@@ -885,13 +885,32 @@ int smbdirect_connection_post_send_wr(st
 		return sc->first_error;
 
 	atomic_inc(&sc->send_io.pending.count);
+	/*
+	 * Re-check first_error after counting ourselves in
+	 * send_io.pending.count, and pair it with the drain in
+	 * smbdirect_socket_destroy(): that path sets first_error, drains
+	 * the QP and then waits for send_io.pending.count to reach 0
+	 * before smbdirect_connection_destroy_qp() zeroes sc->ib.qp. So
+	 * either we observe first_error here and back off before touching
+	 * sc->ib.qp, or our increment is observed by that wait and the QP
+	 * stays alive across the ib_post_send() below.
+	 */
+	smp_mb__after_atomic();
+	if (unlikely(sc->first_error)) {
+		ret = sc->first_error;
+		if (atomic_dec_and_test(&sc->send_io.pending.count))
+			wake_up(&sc->send_io.pending.zero_wait_queue);
+		return ret;
+	}
+
 	ret = ib_post_send(sc->ib.qp, wr, NULL);
 	if (ret) {
-		atomic_dec(&sc->send_io.pending.count);
 		smbdirect_log_rdma_send(sc, SMBDIRECT_LOG_ERR,
 			"ib_post_send() failed %1pe\n",
 			SMBDIRECT_DEBUG_ERR_PTR(ret));
 		smbdirect_socket_schedule_cleanup(sc, ret);
+		if (atomic_dec_and_test(&sc->send_io.pending.count))
+			wake_up(&sc->send_io.pending.zero_wait_queue);
 	}
 
 	return ret;
@@ -1424,6 +1443,12 @@ static void smbdirect_connection_send_io
 		 * of the siblings too, which will cause
 		 * use after free problems for the others
 		 * triggered from ib_drain_qp().
+		 *
+		 * We also must not drop send_io.pending.count
+		 * here: smbdirect_connection_post_send_wr()
+		 * counted the whole chain only once and the
+		 * signaled final message drops it, also on
+		 * failure, as all posted messages are flushed.
 		 */
 		if (wc->status != IB_WC_SUCCESS)
 			goto skip_free;
@@ -1453,6 +1478,17 @@ static void smbdirect_connection_send_io
 	lcredits += 1;
 
 	if (unlikely(wc->status != IB_WC_SUCCESS || WARN_ON_ONCE(wc->opcode != IB_WC_SEND))) {
+		/*
+		 * The signaled send_io was counted in
+		 * send_io.pending.count by
+		 * smbdirect_connection_post_send_wr(),
+		 * so drop it also on failure, otherwise
+		 * smbdirect_socket_destroy() waits forever.
+		 * The unsignaled siblings arriving via
+		 * skip_free were not counted.
+		 */
+		if (atomic_dec_and_test(&sc->send_io.pending.count))
+			wake_up(&sc->send_io.pending.zero_wait_queue);
 skip_free:
 		if (wc->status != IB_WC_WR_FLUSH_ERR)
 			smbdirect_log_rdma_send(sc, SMBDIRECT_LOG_ERR,
--- a/fs/smb/smbdirect/socket.c
+++ b/fs/smb/smbdirect/socket.c
@@ -669,6 +669,24 @@ static void smbdirect_socket_destroy(str
 			"freeing mr list\n");
 	smbdirect_connection_destroy_mr_list(sc);
 
+	/*
+	 * smbdirect_socket_release() is only called once the owner of
+	 * the socket no longer sends on it: cifs serializes smbd_send()
+	 * and smbd_destroy() with cifs_server_lock() and ksmbd waits for
+	 * all requests before it frees the transport. Our own work items
+	 * that send were disabled above.
+	 *
+	 * So this is only a safety net: first_error is set by now, so
+	 * smbdirect_connection_post_send_wr() backs off after its
+	 * re-check, and the drain above completed all posted messages,
+	 * this only makes sure every send_io.pending.count reference is
+	 * dropped before the QP and the memory pools are destroyed. It
+	 * does not block, the send completions run on the CQ workqueue
+	 * and don't take the handler lock we hold here.
+	 */
+	wait_event(sc->send_io.pending.zero_wait_queue,
+		   atomic_read(&sc->send_io.pending.count) == 0);
+
 	if (sc->listen.backlog == -1) /* was not a listener */
 		smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_INFO,
 			"destroying qp\n");


