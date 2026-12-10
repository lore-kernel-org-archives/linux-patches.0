Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913583;
	b=snwAMN0YfhX6Qc5zeGHyndmrxkdE1jdOfBb2G/daHjtMU3VX1Fgq09rMx+ofmjty8Olv
	 4xTEEDpIdHuOqdVP0uZmdYkZyaDlTWucw3frgvV6jVER4Tt5m2zmREBVlV7c5A4E2goCL
	 T33eXzEeoL/kCdly7VpZjpUX+FMs0aNqAVMqKj2J1nvUX4vHP+umQLeEPWBPVereB2OGP
	 eDBnGgDkB6SNsUszas6LjaIu28JN+V4bRUaSo8HFWDL0qK9HgW4shEdATpEngYMLazu05
	 +P3ejMukrUGXTDzRkHMk64iH9FuzHlymiAnNwABIGscXkJcGw7xU+MpmeHsnOKkR5aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913583;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TpIQlCKQOreBtLyN9avWWkUeKocyhvKtlG7dEw+bqrM=;
	b=kLGxxvEWZbfKEMQAnkaDCId9vHGGwAFsr9dY2X46Wq5orE17mgk1VSorDdAhcpoUTSEB
	 4M6K9EIca/Ve0IJU3nVuOaqhiXjwram2OjogZl8Fd0yqnYZL9Q/JRD6wbnPWslTyxjqy0
	 dzVWc0j0dZ3lSQYHImKg7wUk2GPwpEwJ5UaqsRM/DenUjbK0x+YaY4XQuQ2TL5UgECXtz
	 atTaonfDznAGCb5nCvdix5oz4IUeLKEVZv4ur5BKaGT5te/rxs08bj+VIqLMfPoPklEnH
	 MIWcJVcZKoC0ApNfKhKciFSNts8VzkYHICigbcpMfSpTUp2F0XDQJzzEgTrP6igfqxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AKzrpq44;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32854606A68B;
	Thu, 10 Dec 2026 14:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AKzrpq44
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D7DC1F00ACC;
	Thu, 10 Dec 2026 14:39:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913582;
	bh=TpIQlCKQOreBtLyN9avWWkUeKocyhvKtlG7dEw+bqrM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AKzrpq44k3COK+WanSyM7FCrm26Z2kc3o5yUIDuZyfmPREkFlhFdsqkhcCosd2Lxh
	 NSW+Jkjk5HCs04UnMG8ZJ1JrT+9HAzm3ySOo4c0VtnPt2LDZR3IVFlEwDhtNIzaC0u
	 dt638dFtUgBYoRgEM39Fq8dVSIo/Mq7lA2ITz6ys=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.18 547/588] mptcp: dont send a FIN before the pending data on fallback
Date: Thu, 10 Dec 2026 14:40:19 +0100
Message-ID: <20261210134045.788671411@linuxfoundation.org>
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
@@ -1311,7 +1311,11 @@ static inline bool mptcp_try_fallback(st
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


