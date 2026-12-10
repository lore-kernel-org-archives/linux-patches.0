Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911422;
	b=NdN9eFVqpueoqiU6L8zamIDNBO/lNnPsBvfKjUmtaKOYof2zdSS5EbNZWdv9YWh8/xdD
	 j3BI3BfCPOGiiyCVzrNPK6UEjmc4yRPNUbSKI9OMaWQROsJ1YxSnj5o+vEO0avwEpKBeh
	 oBIAuQwOQMdBBNtBOkQY3Eq7B89Lq8s7XDJxjeybzUrRos2Xd3D98zTsVzq2/LkL46fWa
	 a2v4RyAp6Pncxpoo25PqJ2ScpNM8WVk9nBNUY5O5yPIumfXCBcYPsNhQ2JwifbTBafV7B
	 u59DGwWTq0f8ubiiFrnkn/0PRjYXKKfSzvRzCqmkd5qFxNLUyzA6XKT1+VwHsKEE/+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911422;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MkuU8uK2DHr5YDawxROfp7zAn7qO/GJWBqZQD6Ue3gI=;
	b=AD23ewShl+wQLV1rjYEVIekLveFm2WMDOKwnJHANWYMul3wgXNTkFjI1Ed5vQ5s9FOkU
	 No/Rz0qgFPrLA5tFrqvRnFP+GMGGZynBEyFe6jvk6XWBE+4DjbUw3jlAbRBo54gKAlP6A
	 qsdJ+jnkhlCRJkji30L6QOuDOa0lStpktISrnSZr+1/n3NpxLUX/X0ooiXwk0fMfgCeYl
	 zl+Ct6CeqeIxuoO5iCt1tbEYKK/AWQcQKMCRKG5l8COj/sg0IO0iLciaPhZ4O9BBC8kE/
	 BPAseiPtz81J+/JSSqVmPfYAAiam8L0Alks64voHQjg/8pnLGjDt7lcYGLYcqcX6t2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wU33gjrJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E60D606A33A;
	Thu, 10 Dec 2026 14:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wU33gjrJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 637191F00A04;
	Thu, 10 Dec 2026 14:03:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911422;
	bh=MkuU8uK2DHr5YDawxROfp7zAn7qO/GJWBqZQD6Ue3gI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wU33gjrJxSmDa05XOicYdYdgIJE+cSEis6j9Sev4Gsa/Jkxs9CjD7oOq6v/QP2eyH
	 4UlDJyvBJ9qHUnR3+QYDS9ZLrrV6MzzBJSZTY7xs4hPmoMNIxsRmNlUlZflTolrJzY
	 UEDBPl5qn6c1K5gKUOiV5hh497sJmuATaUwBm8gg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 7.3 461/509] mptcp: dont send a FIN before the pending data on fallback
Date: Thu, 10 Dec 2026 14:40:08 +0100
Message-ID: <20261210134035.576281638@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Matthieu Baerts (NGI0) <matttbe@kernel.org>

commit d0e88ecfae68043ac9ed2c6991f001830af7ebdd upstream.

When an MPTCP connection falls back to TCP after having been shut down,
the data that is still in the write queue of the MPTCP socket is lost:
a FIN is sent at fallback time, and this data cannot be sent after it.
This can happen with TCP Fast Open (TFO), when a server writes data and
shuts the connection down before the third ACK, and this ACK has no
MPTCP options.

When the MPTCP socket has been shut down, mptcp_try_fallback() also
shuts the subflow down: if the DATA_FIN had already been sent, nothing
would send a FIN on this subflow otherwise. The commit introducing this
only considered the case where all the data had already been pushed to
the subflow.

The fix used here is to only shut the subflow down at fallback time if
no new data is pending, i.e. if all the data before the DATA_FIN has
already been sent. Otherwise, mptcp_check_send_data_fin() will do it
once this data has been pushed, e.g. by the previous commit. Pending
data that has been reinjected, e.g. after the failure of another
subflow, is not new: it is already in this subflow.

This issue has been found by an AI code review agent, while reviewing
the code of the previous commit, and confirmed with a new Packetdrill
test, where the server writes data and shuts the connection down before
the third ACK, from which the MPTCP options are removed. Without this
patch, a FIN was sent right after this ACK, and the data was never
sent:

  inbound injected packet:  0.240127 . 501:501(0) ack 4103187975 win 450
  outbound sniffed packet:  0.240207 F. 4103187975:4103187975(0) ack 501 win 1050
  outbound sniffed packet:  1.347800 F. 4103187975:4103187975(0) ack 501 win 1050
  outbound sniffed packet:  2.499829 F. 4103187975:4103187975(0) ack 501 win 1050
  outbound sniffed packet:  4.739843 F. 4103187975:4103187975(0) ack 501 win 1050
  server-tfo-fallback-shutdown-before-3rd-ack.pkt:27: error handling packet: Timed out waiting for packet

Fixes: d51991e2e314 ("mptcp: fix shutdown vs fallback race")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261116-net-mptcp-misc-fixes-7-4-rc4-v1-6-bf7656de653e@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/protocol.h |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -1334,7 +1334,11 @@ static inline bool mptcp_try_fallback(st
 	msk = mptcp_sk(sk);
 	if (!__mptcp_try_fallback(msk, fb_mib))
 		return false;
-	if (READ_ONCE(msk->snd_data_fin_enable) && !(ssk->sk_shutdown & SEND_SHUTDOWN)) {
+
+	/* no FIN before new data: see mptcp_check_send_data_fin() */
+	if (READ_ONCE(msk->snd_data_fin_enable) &&
+	    !before64(READ_ONCE(msk->snd_nxt) + 1, READ_ONCE(msk->write_seq)) &&
+	    !(ssk->sk_shutdown & SEND_SHUTDOWN)) {
 		gfp_t saved_allocation = ssk->sk_allocation;
 
 		/* we are in a atomic (BH) scope, override ssk default for data


