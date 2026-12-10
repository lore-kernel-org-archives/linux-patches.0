Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917972;
	b=qIOv5JsjDfr7EHEU1jiD8HRRse52iwUKjZUzG5x/xIuCvAH4xUfXXS2cEYI1z9VijRmU
	 DYHJ5yCMP/Gd06CHMW8DWWERL1iviAJrZw3BA4XU1OE57DekGSCUQu1Za7f+DkJSUUBv7
	 WqYbcPIDDueTzMU4IakYSKGL7UFDsMAXY3twbLbeN+9X3zH3amal7k46EmUNPA20fbC0W
	 Ox3g2KR0Eh1ZoWElGC3iNy1FaTNwsqytvp2zrZ0nF8GGDdk0Tlnl7+RFJH79hs8BcZfSf
	 bejAMds1/nPFrL0PHgeCXnkdqum35VwimjNj5FNk4zbzf9TBskpgsouCLVQ7/gxCF0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917972;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hoim/59b05fgxSIow283jTRkYU1/8rogC1mCfTAX/hE=;
	b=UlB7E0mgzmrVI5ZM4VPNv4q71NHr44re0t+0G05Fns8vIB8hx27h6TTiHpARw9yKDGJa
	 4O83TpNJdJ0Vxe9gxvHX6sSicAqxquRHdpgdXBNoaw450mDvwavLEndPed0kIgctSTnIn
	 Pv1s1wJ8GVRmgqzTO7YcQQWeN6w9Qm0o6XM+3zNpM/YADqnDLxeOpIWhS8ej/JVrPr8Ei
	 B+gTibzyZnHPjGh5o+obPWDDhjS2QcmVA3WQt1CGSJoHzr3ach1ThU27RQrmmfHngcJf7
	 yzmKewEoWXm7vpEMpF+zvnP1FZvPJkkd2ITr3NQ5XdlO+q8wIsNHC8bDGll6hj88hYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G5IuT+sw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A0E606A31A;
	Thu, 10 Dec 2026 15:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G5IuT+sw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 911A21F0092B;
	Thu, 10 Dec 2026 15:52:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917972;
	bh=hoim/59b05fgxSIow283jTRkYU1/8rogC1mCfTAX/hE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G5IuT+swBR55f7ytOX3AFFXb5ZOuEe++3Kk5z9/hdWAAMMHEg+pAXTC22rCUGZ78H
	 hloCo4U89kcN3OghlLpbMIeAjb+mybiup1tpYLtnNCsBzy8NsDpg6eIxSjkz4lzN29
	 zau9IUFgv6rcNgP69P8Jd5Y+TaFEoqI7oFKD78jI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.1 419/443] mptcp: dont send a FIN before the pending data on fallback
Date: Thu, 10 Dec 2026 14:40:22 +0100
Message-ID: <20261210134031.214089291@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1038,7 +1038,11 @@ static inline bool mptcp_try_fallback(st
 	msk = mptcp_sk(sk);
 	if (!__mptcp_try_fallback(msk))
 		return false;
-	if (READ_ONCE(msk->snd_data_fin_enable) && !(ssk->sk_shutdown & SEND_SHUTDOWN)) {
+
+	/* no FIN before new data: see mptcp_check_send_data_fin() */
+	if (READ_ONCE(msk->snd_data_fin_enable) &&
+	    !before64(READ_ONCE(msk->snd_nxt) + 1, READ_ONCE(msk->write_seq)) &&
+	    !(ssk->sk_shutdown & SEND_SHUTDOWN)) {
 		gfp_t saved_allocation = ssk->sk_allocation;
 
 		/* we are in a atomic (BH) scope, override ssk default for data


