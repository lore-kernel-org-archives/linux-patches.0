Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436448;
	b=uzz+IvmkFmEEs9xV0cgyNOmmcjSzXlAO1uEl1ROBmY190MNd7XAykyZxSGH0LsQX0f9P
	 WIEnuCjgZaHcgKUxfmlUf53vPzkJ4twDULQnft1/eJfKfXw7qtwEsTNT+qU5nOx0skEJg
	 wCjBlQbPVg3r9xqLkbmAqzU2mGQEGN518Kzf2ebYNmqKo4li/g9uGCs5Dsdg6llChLWCe
	 S7ngUkk4naZY3r7aLWwEcat7bBXv3BvT2Gm3SVuWpwgEKa2z96QLJc+PzdvqhuynXJsOq
	 1oR8sWEFTKz1gZRe9kRDi+CVYXBynaSH3wakl21yeKxk3Un7wC3Z0V6USVScEQLV/cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436448;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qEoTu0+ehipNlJXRyztJBrUySam3p1ouaHuIiyM6lc4=;
	b=yJD84JguUMnnPhSikCuTn29sH+yuYCyQfhi/DDm7ZDUWCBcbrMZvUxJEkHx7LIun9k5h
	 ccA6GOf+NF2bvcXcF7CH+1YfZnx20dhOTs+J3wOG2W6NeeYyeRQ+ldKw2fJEHXkR+QafM
	 MgRxwqV5mqK/rldCgDRnchCwpx5rbhPO1+5imBmZhd+xO6K1TgHxtx3j9uSeRINImPO7E
	 NuZ0qEZMq6D7OAMTXZOBypNrAtJG63rScRXY1g5jZnifRLZ6I7Eyc1iwCFOhcegqsTKLk
	 rmDCM+VITWXyeSrQXc4KLCIEtgfNUVhXlSJoxekjMIyEGipis/5G12VRlK42YYJYUcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zn3gfOr6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF3D606A31D;
	Wed, 16 Dec 2026 15:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zn3gfOr6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 675751F01565;
	Wed, 16 Dec 2026 15:54:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436447;
	bh=qEoTu0+ehipNlJXRyztJBrUySam3p1ouaHuIiyM6lc4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zn3gfOr6I/ux9c0BoTJSZtYnkBk0iVDAcHd5HeUt++C27Nv1QGoP6dvBDlQISRdnl
	 Qo8TEUgzrv+a8Emc0O3BgkWI09ZjKZcPB3PaMi5MEVXYPy7YC4ju2svU8Hv0YdtiWl
	 0yH0jhzsaPX6eydFLP4/dNwRHQ00n3p+dBoYMNVc=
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
Subject: [PATCH 7.3 1058/1124] smb: smbdirect: dont register MRs on a torn-down connection
Date: Wed, 16 Dec 2026 15:53:19 +0100
Message-ID: <20261216145409.286371767@linuxfoundation.org>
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

commit 18b6f16beb5d85b73bd215addafb10af2d302ae1 upstream.

smbdirect_connection_register_mr_io() took an mr from
smbdirect_connection_get_mr_io() (which checks the status while the
connection is still connected), then dropped out to acquire mr->mutex
and only afterwards touched mr->mr and sc->ib.qp via ib_map_mr_sg()
and ib_post_send().

A concurrent smbdirect_socket_release() can tear the connection down in
that window: smbdirect_connection_destroy_mr_list() disables the mr
(mr->mr = NULL) and smbdirect_connection_destroy_qp() zeroes
sc->ib.qp. The I/O thread would then dereference the NULL mr->mr /
sc->ib.qp. Keeping the memory of the socket alive doesn't keep the
connection connected, so this race is reachable.

Re-check sc->status under mr->mutex before using the mr. While we hold
mr->mutex and the status is still CONNECTED,
smbdirect_connection_destroy_mr_list() - which runs before
smbdirect_connection_destroy_qp() - blocks on this mutex, so the QP
can't be destroyed under the ib_post_send() below; if the teardown got
there first, the status is no longer CONNECTED and we bail out via the
existing error path.

The similar unlocked sc->ib.qp access in
smbdirect_connection_post_send_wr() is fixed by "smb: smbdirect: don't
post sends on a torn-down connection".

If smbdirect_connection_destroy_mr_list() got mr->mutex first, it
already disabled the mr, detached it from the socket and dropped its
reference. Then only our reference is dropped, without setting
mr->state to SMBDIRECT_MR_ERROR, otherwise the final kref_put() would
call smbdirect_mr_io_disable_locked() again with mr->socket == NULL.

An IB_WR_REG_MR posted after smbdirect_socket_destroy() drained the QP
can still complete after smbdirect_connection_destroy_mr_list(), that
is fixed by "smb: smbdirect: don't let MR work requests miss the QP
drain".

Fixes: de5ef8ec3c46 ("smb: smbdirect: introduce smbdirect_mr.c with client mr code")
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
 fs/smb/smbdirect/mr.c |   26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

--- a/fs/smb/smbdirect/mr.c
+++ b/fs/smb/smbdirect/mr.c
@@ -353,6 +353,31 @@ smbdirect_connection_register_mr_io(stru
 	mr->sgt.nents = 0;
 	mr->sgt.orig_nents = 0;
 
+	/*
+	 * smbdirect_connection_get_mr_io() returned this mr while the
+	 * connection was still connected, but smbdirect_socket_release()
+	 * may have started tearing it down since then. Re-check under
+	 * mr->mutex before touching mr->mr and sc->ib.qp below.
+	 *
+	 * While we hold mr->mutex and the status is still CONNECTED,
+	 * smbdirect_connection_destroy_mr_list() (which runs before
+	 * smbdirect_connection_destroy_qp() zeroes sc->ib.qp) blocks on
+	 * this mutex, so the QP can't be destroyed under the
+	 * ib_post_send() below.
+	 *
+	 * If the teardown already disabled this mr, it also detached it
+	 * from the socket and dropped its reference, so we only drop
+	 * ours, without changing mr->state or touching sc. Otherwise the
+	 * status is no longer CONNECTED once the teardown started, so
+	 * bail out.
+	 */
+	if (mr->state == SMBDIRECT_MR_DISABLED)
+		goto put_kref;
+	if (sc->status != SMBDIRECT_SOCKET_CONNECTED) {
+		ret = -ECONNABORTED;
+		goto dma_map_error;
+	}
+
 	smbdirect_log_rdma_mr(sc, SMBDIRECT_LOG_INFO,
 		"num_pages=%u count=%zu depth=%u\n",
 		num_pages, iov_iter_count(iter), sp->max_frmr_depth);
@@ -465,6 +490,7 @@ dma_map_error:
 
 	smbdirect_socket_schedule_cleanup(sc, ret);
 
+put_kref:
 	/*
 	 * smbdirect_connection_get_mr_io() gave us a reference
 	 * via kref_get(&mr->kref), we need to remove it again


