Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915263;
	b=gnN0fHG5zo5fpzHl6rcLeFQNxDaO6+yZqMNwgSx02g3Swjk2z1NH+n4BZs9E+om8a8Ve
	 s/TQ5g6gQFce8O33hkPpZpr6dXOdJ8j7UISjix4e59ExZZUmzidxldjG+FRkhKDnHmBlF
	 PcaEBHWFubfAL4hZzZ3jtfxoHTVbTmsUziFedxPYu0Cp1h2QGftFw6ugHRwVL2dAXoCxN
	 To0DGbp6m6LUJOobjIa0WtOtJOlKM0t+yo5ybmlUGA7eA4dfYtElH3hWfXHNgmWVhLeug
	 XTqk2HuZEheDKLqZVDTeYt7T4hlRRCAzgSzAvB0mjEmGABB3RDmpUctoO1nCFgAjvug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915263;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YgKax5oPNngorNEmNgF7Bnkc0KTaSCLnyZx61JIZWzE=;
	b=ktjH0RlcLyhZD8IznoyxGJ0r+z5NmvF+/ReN4i0rgsXzrqZkrLC0nJHa9f82IXaqgyg3
	 Gow8tjUYGxga3siHuxOsj1pzcH+ndlxR5Pv3ctnCKoROUhsU/i4C3XlpqOJcYSm1IXIF5
	 OEeuxTAnLmt8MEh456mEbfN96aG6dr94djnIeLSSBNzLIRwMCzeyRS9gXM/N1bBNp884d
	 Q9pMCN6PwYL9ECiRKTN8ajV3ArD59MMizHIX1A5Ns0BtS4rO7XucQoG9EK+EJstWXUm0/
	 dE+r/PD6PFBRcEQQlbXf30D+bw+kAQ9Tx8S1WSdaEN4MngFnvF7O/Q+nh6qMNmZZsjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="gGNZb1/x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82FFD606A31D;
	Thu, 10 Dec 2026 15:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gGNZb1/x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D59611F00936;
	Thu, 10 Dec 2026 15:07:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915263;
	bh=YgKax5oPNngorNEmNgF7Bnkc0KTaSCLnyZx61JIZWzE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gGNZb1/xtnN95UzC+mYo9ZB4UyBAUAfS/c11Y2kPRlhgk/zbmsFOD0ReN2NkhSyPK
	 ClqJS7kzAtWG8J1und1A7+1IbZUfphNT2vEGoD4UFOtZfywe130JvUpBwd3csjGy2I
	 mLq8HqdWfgJs+MzHsbZvstvaMaWUX5yC8nF3l0Lw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.12 554/592] mptcp: dont send a FIN before the pending data on fallback
Date: Thu, 10 Dec 2026 14:40:25 +0100
Message-ID: <20261210134046.218522307@linuxfoundation.org>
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
@@ -1241,7 +1241,11 @@ static inline bool mptcp_try_fallback(st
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


