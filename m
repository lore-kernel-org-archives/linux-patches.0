Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913600;
	b=yFhpm/F74WQeS4znxzsCICzhRp3adq3XIFUNmLSCYh+giw/RZGbhc3giw+sU8uJwgJbV
	 JXiLJUpq1w9xnwD4gH+8ie1fy20RoRxxbvOXVQgJcdwuQKEnJm0d/d4Lv3ZJrq/4PrqvW
	 9ef4kLG+zj2ujQzIiLytiwTVamsmGFcuhLnjYxEPMibcfr5tLSbAqPVHzJGEwZHSmOeYn
	 oXz/UNm92pVfKuqVLTSk9BowBvX747+zlJ2dnA8kGU9NM3u059LNfiACHRnAsXzadxrrf
	 KfjQUYgXK1JpREbXCsmbwp1+pCH/97m27WM6ZCI3TYudCyl+0lK+OsOCXdPxVNx3djA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913600;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zjGXlYlQ5R4NVA0BKAyOeIO30f53wFhvy06I8N9kLHs=;
	b=4mNj8RSJR+7W+N0/QGXcy1dyE5JdEec/xn/MTX7+oNI6gLSEKkakIWr/nKtFxomMWHVR
	 xHBg1c3egbHNtsm+yE5sz/2Q54R0tAgN03GWBlEKOxdSi88lSZhKI2tHd9JHpuuGXSsYp
	 ngb6U3VKlPVntVkbfKPUUB82GgGHTSfRZVUOvPI2pKh1oeFsvQFE+KPMX1B4iyKkELoMY
	 upAv5CvyKdjcT4S90dZvk6RMLuHEjv0YvjWdJzIJfXZ6VcMjMeNheXhT8/aoQ5idkV6um
	 j5MCat2XSiRQ4Gi1fYz7bTV2AVl8eSigJ3gOytqzYbRW+ONFTNVuYmiySHNT8fI5S5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QNL0ZsIS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD23606A32E;
	Thu, 10 Dec 2026 14:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QNL0ZsIS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FB151F00A12;
	Thu, 10 Dec 2026 14:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913599;
	bh=zjGXlYlQ5R4NVA0BKAyOeIO30f53wFhvy06I8N9kLHs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QNL0ZsISm/7jDpyeqHmWYQ37O7jnGOyOzoPUWKCAZFLDeShS0nRFMTChT24vgKStU
	 1yKM8DeT1LCVxeCDH2Rs8c5RdEjsUpTryIDC57wrwNExKLULQZ3SBURQx2D28qJpSr
	 GYYw+opw/LnmqmlQE6z53OtEMJ9BAOZxg9MunnQ0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.18 553/588] mptcp: use sk instead of casting msk in check_fully_established()
Date: Thu, 10 Dec 2026 14:40:25 +0100
Message-ID: <20261210134045.934947054@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Matthieu Baerts (NGI0) <matttbe@kernel.org>

commit bb6081907c60fd49c56715bd231ac2d92f62967d upstream.

The MPTCP socket is cast to a struct sock in check_fully_established(),
to take its data lock. The next commits need it more, to push the
pending data.

Add a local 'sk' variable instead of casting msk each time: no
functional change.

The 'Fixes' tag here below is the same as the one from the next
commits: this patch is needed to fix the issues introduced by this
commit ID.

Fixes: 36b122baf6a8 ("mptcp: add subflow_v(4,6)_send_synack()")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261116-net-mptcp-misc-fixes-7-4-rc4-v1-3-bf7656de653e@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/options.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -998,6 +998,8 @@ static bool check_fully_established(stru
 				    struct sk_buff *skb,
 				    struct mptcp_options_received *mp_opt)
 {
+	struct sock *sk = (struct sock *)msk;
+
 	/* here we can process OoO, in-window pkts, only in-sequence 4th ack
 	 * will make the subflow fully established
 	 */
@@ -1063,9 +1065,9 @@ set_fully_established:
 	if (mp_opt->deny_join_id0)
 		WRITE_ONCE(msk->pm.remote_deny_join_id0, true);
 
-	mptcp_data_lock((struct sock *)msk);
+	mptcp_data_lock(sk);
 	__mptcp_subflow_fully_established(msk, subflow, mp_opt);
-	mptcp_data_unlock((struct sock *)msk);
+	mptcp_data_unlock(sk);
 
 check_notify:
 	/* if the subflow is not already linked into the conn_list, we can't


