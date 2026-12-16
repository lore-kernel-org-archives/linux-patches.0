Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436462;
	b=rnGz74zh7T6k2Li+wIucZ1bsc3xYdFLlvtvKAS8U5ePeEKtHeWgZrHc5Hx2SDlT0m9Kj
	 XQa5x7ozw0khv5AytG3XVQAW52xZEzNG7qVu7kobjs4mPGTr3f9doI/4E83gaO9QfyUSr
	 y6VnE3bz68JZkHbTeb3JxqlIAiWiXVZyTyLVBKzYxDOol2/cfC2xcoEaMHMpubeHgEPao
	 1Dh8NYbnrMxBKMZ8/gxRTm2AOMMJVLD+1O3mZFSK1gA36pWgspnqCusErLonciu/nzE6z
	 HsSwRrSj7pVlkkeOBHxwehI+D574JBMmV3n2B+XbBPydyUO/RCC7M4bmx7kZwUI+9lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436462;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yAegPqmSQPGygAY3K1CmdADC3sKHQ5DHsK/DIO7iVQw=;
	b=DUWJzIjxgYquPVVSuEqHcE/WT5o+WVilmFp8cO2R3OPhervWHCNqAtqVJlhavlc4XwA2
	 JeNiqeGUWHYOEi193YyPym3mLjNy2ugFddiKvQYnrJ45Wna4+85G2C+3rOt1/Tk5iFN1g
	 PmGyr94PrH3WAyIQlPNvUNptINDaZrIlOEory4Jz+WUOtuSbqG603fBLbX9LQHYYESj5S
	 9btwu2SljzcJla0zDd6nZN4eFp4akhDPS5HDdWdU00ua4R94rQ2EdpnplATrF3vHjVt+y
	 lVAIoL+S7m2I8HvxA2RFoLnHC87SHfgGXU5DQ/oIUygzM8OQptHJxWB7E2Y47GXnStw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RCIwHLe3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13A79606A321;
	Wed, 16 Dec 2026 15:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RCIwHLe3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66A011F00936;
	Wed, 16 Dec 2026 15:54:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436461;
	bh=yAegPqmSQPGygAY3K1CmdADC3sKHQ5DHsK/DIO7iVQw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RCIwHLe3NKK258fCDNNqFBty5f4OR7XjZBxMDzL3Z0QCmJTbLDDe2dlPoEMMOph8h
	 LtQKWMO90qwSVkOoeHpwVgdK8iJYW35ee/VYJP8FOmPBPc7c+VyOjg27vw3ykdsuTU
	 TmmOPJ+HvdDXdI6e/y5nNP36VxCuuySwmW7enzvA=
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
Subject: [PATCH 7.3 1062/1124] smb: smbdirect: dont let MR work requests miss the QP drain
Date: Wed, 16 Dec 2026 15:53:23 +0100
Message-ID: <20261216145409.390936313@linuxfoundation.org>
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

commit 6fea946cc9b6c433003e6bdd0afcda49f15e3082 upstream.

smbdirect_connection_register_mr_io() and
smbdirect_connection_deregister_mr_io() check sc->status under
mr->mutex and then post IB_WR_REG_MR or IB_WR_LOCAL_INV.
smbdirect_socket_destroy() changes the status and drains the QP
without that mutex, it only waits for it later in
smbdirect_connection_destroy_mr_list():

CPU0                     CPU1
register_mr_io()
  mutex_lock(&mr->mutex)
  status == CONNECTED
                         smbdirect_socket_destroy()
                           status = DISCONNECTED
                           ib_drain_qp()
                           destroy_mr_list()
                             mutex_lock(&mr->mutex) [waits]
  ib_post_send(REG_MR)
  mutex_unlock(&mr->mutex)
                             disable_locked(mr)
                             mr->socket = NULL
                             kref_put(&mr->kref)
<send cq>
mr_io_register_done()
  schedule_cleanup(mr->socket == NULL)

The work request posted after the drain is flushed asynchronously, so
its completion handler passes the NULL mr->socket to
smbdirect_socket_schedule_cleanup(), and if the caller already dropped
the last reference of the mr, the cqe is part of freed memory. The
same happens with IB_WR_LOCAL_INV from
smbdirect_connection_deregister_mr_io().

Take and release each mr->mutex in smbdirect_socket_destroy() after
the status changed and before ib_drain_qp(), so a work request posted
after a status check that still saw CONNECTED is posted before the
drain, which then also runs its completion while the mr is still
attached. Later callers see the new status under the mutex and don't
post anything.

Fixes: b0432201a11b ("smb: client: let destroy_mr_list() keep smbdirect_mr_io memory if registered")
Fixes: de5ef8ec3c46 ("smb: smbdirect: introduce smbdirect_mr.c with client mr code")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-4461fbd8-a522-43ee-81d1-651432a55de9
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/smbdirect/internal.h |    2 ++
 fs/smb/smbdirect/mr.c       |   31 ++++++++++++++++++++++++++++++-
 fs/smb/smbdirect/socket.c   |   10 ++++++++++
 3 files changed, 42 insertions(+), 1 deletion(-)

--- a/fs/smb/smbdirect/internal.h
+++ b/fs/smb/smbdirect/internal.h
@@ -136,6 +136,8 @@ void smbdirect_connection_invalidate_rke
 
 int smbdirect_connection_create_mr_list(struct smbdirect_socket *sc);
 
+void smbdirect_connection_wait_mr_io_posts(struct smbdirect_socket *sc);
+
 void smbdirect_connection_destroy_mr_list(struct smbdirect_socket *sc);
 
 int smbdirect_accept_connect_request(struct smbdirect_socket *sc,
--- a/fs/smb/smbdirect/mr.c
+++ b/fs/smb/smbdirect/mr.c
@@ -146,6 +146,33 @@ static void smbdirect_mr_io_free_locked(
 	kfree(mr);
 }
 
+/*
+ * smbdirect_connection_register_mr_io() and
+ * smbdirect_connection_deregister_mr_io() check the status under
+ * mr->mutex before they post IB_WR_REG_MR or IB_WR_LOCAL_INV.
+ * smbdirect_socket_destroy() calls this once the status is no longer
+ * CONNECTED and before ib_drain_qp(), so every work request posted
+ * after a check that still saw CONNECTED is posted before the drain
+ * and its completion runs while the mr is still attached to the
+ * socket. Later callers see the new status and don't post anything.
+ *
+ * The list is only changed by smbdirect_connection_create_mr_list(),
+ * from connect.work, which smbdirect_socket_destroy() already disabled
+ * and waited for, and by smbdirect_connection_destroy_mr_list() after
+ * us. Each mr on the list also holds a reference of the socket until
+ * smbdirect_connection_destroy_mr_list(), so we can walk it without
+ * sc->mr_io.all.lock and sleep on the mutexes.
+ */
+void smbdirect_connection_wait_mr_io_posts(struct smbdirect_socket *sc)
+{
+	struct smbdirect_mr_io *mr;
+
+	list_for_each_entry(mr, &sc->mr_io.all.list, list) {
+		mutex_lock(&mr->mutex);
+		mutex_unlock(&mr->mutex);
+	}
+}
+
 void smbdirect_connection_destroy_mr_list(struct smbdirect_socket *sc)
 {
 	struct smbdirect_mr_io *mr, *tmp;
@@ -363,7 +390,9 @@ smbdirect_connection_register_mr_io(stru
 	 * smbdirect_connection_destroy_mr_list() (which runs before
 	 * smbdirect_connection_destroy_qp() zeroes sc->ib.qp) blocks on
 	 * this mutex, so the QP can't be destroyed under the
-	 * ib_post_send() below.
+	 * ib_post_send() below. smbdirect_socket_destroy() also waits
+	 * for this mutex before it drains the QP, see
+	 * smbdirect_connection_wait_mr_io_posts().
 	 *
 	 * If the teardown already disabled this mr, it also detached it
 	 * from the socket and dropped its reference, so we only drop
--- a/fs/smb/smbdirect/socket.c
+++ b/fs/smb/smbdirect/socket.c
@@ -634,6 +634,16 @@ static void smbdirect_socket_destroy(str
 		smbdirect_socket_wake_up_all(sc);
 	}
 
+	/*
+	 * An IB_WR_REG_MR or IB_WR_LOCAL_INV posted after a status check
+	 * that still saw SMBDIRECT_SOCKET_CONNECTED needs to be posted
+	 * before the drain below, so that its completion runs while the
+	 * mr is still attached to the socket. An earlier drain from the
+	 * rdma cm event handler doesn't cover that, as such a post can
+	 * still happen after it.
+	 */
+	smbdirect_connection_wait_mr_io_posts(sc);
+
 	if (sc->ib.qp) {
 		smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_INFO,
 			"drain qp\n");


