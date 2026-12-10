Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914184;
	b=KQHW7D0oRg8qaK3EYNMprLrfv89A0zK/ZQ7IyCv7YMLp14tpbkg5bEa42lTKZ7m2Xt6R
	 kr+S2k4f3RN5VIIAgFOU5TnWDx768Sj78rVoxTBVvuh/mHyy6qap07uzY+YMrORcKPkJw
	 lwYfOcSxvu+v7uONgkhxHUCrEG6/yiBJ3LmRZ/p8/i8exVUIC+0aAa5ooT63HDtcElmQS
	 CSeFTBlORnP37bChcYVGVuPdeB0FsGoH8//fKSAeX4kHrXh455pMXGzWAJvhI95HyDLNl
	 nYvVYDOlys9btZ8GTd+7+SSM0Sqb7ESV6h0BdtrVncXcVaRcIxqCXB69qe3mX2EBCFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914184;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=84GdqY1A6K+A89x4X98b57VDQJ980DqaF3HsBxEJE1Q=;
	b=0vjIxICACMY/ZwgEYdnxNgzBg85cFnWH4+taR11qMVjn8NgYsqN/+wRDnqc/5vFjG12q
	 gRf8bniIcmppu3TjReRwNC+zNxGhMrBuxYvz1t6J20e6TrIi2lVJUzuauO8RWYjxiYg3j
	 eJbMIGL7cxpTnQZq/AZB2YF9hTWQuP43MkKs8MQKkUdF4cWw1ymbuGk39f+Za35bd/JVD
	 gLh4Vtstnk7EXpy/gNtAw9TO/mtPRDwS9dnJfjDbLksno1XZo0Lgyh+LAi9vWkAuCSVn/
	 FZwTJIpgtkbAPiu05lDTQY5cAGSR3YMrXzLDGIqzHzE46m5syfG8AH3egm/a/QidWbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NsyiA+YL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A81606A339;
	Thu, 10 Dec 2026 14:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NsyiA+YL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0740D1F00A10;
	Thu, 10 Dec 2026 14:49:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914184;
	bh=84GdqY1A6K+A89x4X98b57VDQJ980DqaF3HsBxEJE1Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NsyiA+YLFpbliaoDwayiPVb1u7nkE51+/MF4++iE2oXPrH54jhHI6BClDKdVJ59UE
	 hX9EZyCR9UKF20rFQlyVsGTue9dftksWyhAFz1NqX1yXNfg2S6oji7Pa5VilHWLrFX
	 jdxYm2upc/rVbbrbnPBvxfKJrd3/XhBMHziq4Lo8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qican Ma <goonsomeway@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Subject: [PATCH 6.12 176/592] Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->session dereference
Date: Thu, 10 Dec 2026 14:34:07 +0100
Message-ID: <20261210134036.949800046@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Qican Ma <goonsomeway@gmail.com>

commit 77bc0f253ff9fe1656f6e0fe9e9f5d3da91faf60 upstream.

rfcomm_sock_getsockopt_old() checks rfcomm_pi(sk)->dlc->session and then
dereferences dlc->session->sock->sk while holding only lock_sock(sk).
rfcomm_dlc_unlink() clears d->session and rfcomm_session_del() frees the
session under rfcomm_mutex without taking the socket lock, leaving a
check-then-dereference race against concurrent session teardown.

Commit 46f8ffd0a1f1 ("Bluetooth: RFCOMM: fix NULL dereference of
dlc->session in RFCOMM_CONNINFO") added the NULL check for the
post-disconnect case on deferred-setup sockets, but did not serialize
the dereference against concurrent unlink and kfree().

Add rfcomm_dlc_get_conninfo() to read the underlying L2CAP connection
fields under rfcomm_lock(). Hold a reference on the DLC and drop the
socket lock around the helper call to preserve the established
rfcomm_mutex -> lock_sock(sk) lock ordering used by krfcommd.

Found with an LLM-assisted code review tool and verified by inspection on
v7.4-rc4 (b6a9fa34ce4). Build-tested only; no runtime reproducer was
constructed for the narrow disconnect race window.

Fixes: bb23c0ab8246 ("Bluetooth: Add support for deferring RFCOMM connection setup")
Fixes: 46f8ffd0a1f1 ("Bluetooth: RFCOMM: fix NULL dereference of dlc->session in RFCOMM_CONNINFO")
Cc: stable@vger.kernel.org
Signed-off-by: Qican Ma <goonsomeway@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/net/bluetooth/rfcomm.h |    2 ++
 net/bluetooth/rfcomm/core.c    |   23 +++++++++++++++++++++++
 net/bluetooth/rfcomm/sock.c    |   24 ++++++++++++------------
 3 files changed, 37 insertions(+), 12 deletions(-)

--- a/include/net/bluetooth/rfcomm.h
+++ b/include/net/bluetooth/rfcomm.h
@@ -293,6 +293,8 @@ struct rfcomm_conninfo {
 	__u8  dev_class[3];
 };
 
+int rfcomm_dlc_get_conninfo(struct rfcomm_dlc *d, struct rfcomm_conninfo *ci);
+
 #define RFCOMM_LM	0x03
 #define RFCOMM_LM_MASTER	0x0001
 #define RFCOMM_LM_AUTH		0x0002
--- a/net/bluetooth/rfcomm/core.c
+++ b/net/bluetooth/rfcomm/core.c
@@ -1430,6 +1430,29 @@ void rfcomm_dlc_accept(struct rfcomm_dlc
 	rfcomm_unlock();
 }
 
+int rfcomm_dlc_get_conninfo(struct rfcomm_dlc *d, struct rfcomm_conninfo *ci)
+{
+	struct l2cap_conn *conn;
+	struct sock *l2cap_sk;
+	int err = 0;
+
+	rfcomm_lock();
+
+	if (!d->session) {
+		err = -ENOTCONN;
+	} else {
+		l2cap_sk = d->session->sock->sk;
+		conn = l2cap_pi(l2cap_sk)->chan->conn;
+
+		memset(ci, 0, sizeof(*ci));
+		ci->hci_handle = conn->hcon->handle;
+		memcpy(ci->dev_class, conn->hcon->dev_class, 3);
+	}
+
+	rfcomm_unlock();
+	return err;
+}
+
 static void rfcomm_check_accept(struct rfcomm_dlc *d)
 {
 	if (rfcomm_check_security(d)) {
--- a/net/bluetooth/rfcomm/sock.c
+++ b/net/bluetooth/rfcomm/sock.c
@@ -743,9 +743,8 @@ static int rfcomm_sock_setsockopt(struct
 static int rfcomm_sock_getsockopt_old(struct socket *sock, int optname, char __user *optval, int __user *optlen)
 {
 	struct sock *sk = sock->sk;
-	struct sock *l2cap_sk;
-	struct l2cap_conn *conn;
 	struct rfcomm_conninfo cinfo;
+	struct rfcomm_dlc *d;
 	int err = 0;
 	size_t len;
 	u32 opt;
@@ -788,20 +787,21 @@ static int rfcomm_sock_getsockopt_old(st
 		break;
 
 	case RFCOMM_CONNINFO:
-		if ((sk->sk_state != BT_CONNECTED &&
-		     !(sk->sk_state == BT_CONNECT2 &&
-		       rfcomm_pi(sk)->dlc->defer_setup)) ||
-		    !rfcomm_pi(sk)->dlc->session) {
+		if (sk->sk_state != BT_CONNECTED &&
+		    !(sk->sk_state == BT_CONNECT2 &&
+		      rfcomm_pi(sk)->dlc->defer_setup)) {
 			err = -ENOTCONN;
 			break;
 		}
 
-		l2cap_sk = rfcomm_pi(sk)->dlc->session->sock->sk;
-		conn = l2cap_pi(l2cap_sk)->chan->conn;
-
-		memset(&cinfo, 0, sizeof(cinfo));
-		cinfo.hci_handle = conn->hcon->handle;
-		memcpy(cinfo.dev_class, conn->hcon->dev_class, 3);
+		d = rfcomm_pi(sk)->dlc;
+		rfcomm_dlc_hold(d);
+		release_sock(sk);
+		err = rfcomm_dlc_get_conninfo(d, &cinfo);
+		rfcomm_dlc_put(d);
+		lock_sock(sk);
+		if (err)
+			break;
 
 		len = min(len, sizeof(cinfo));
 		if (copy_to_user(optval, (char *) &cinfo, len))


