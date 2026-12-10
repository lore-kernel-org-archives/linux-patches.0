Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911448;
	b=R2tceKOOjWdw9c0+0apNzZEn3IVgygPM/yJuk4cuTiqFTxQFAvGnBDfTF50kSgiEdo23
	 ts+CIuUVsNNkdAdHKKP0IUSZVxw+ExMJZ89rSFtmNYg6g7RqlhkT9YgdMQSdqI5E0WSKj
	 IBi/Cg3chiAN64anN4VlSrl5lee1dep8Y1a4lGbqVdi3cTQ6GYUfBDTX7VNSEm2U+oKko
	 HnaoXNpjuQCc0pfho83NFbk3ovHeZ/x8xaJ4ZWh5Bxq7xWh62Qss489mb2+wwKglzVJ6T
	 +3QFxoJES0btlUaFpirx6ZhHFmdk12HF7wNUKMBbTukGc3/wy6kM9BjqD5gvr0mCy3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911448;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5MzPCLLRPq6hTPOdjhjTeoPZPDusmzwUug2DeWKT1Fk=;
	b=adpeg8GVbdX3ABW0C/629aP+Zpd7RuKD9S2jb13kkkV+LY3HDR0sekr3+XGDMYRTmnE/
	 37pVBmkAwPu5xL9nV+HXVFtW0i8AxdcHe6BgpGvNCh3u/my/ktg8stGyLXLRh2cDyu3i/
	 8/d1PoHqT4sQ0AxS3SjwZM9lhxFMWAicVd/db2dyBJ8T1X2ToCg/fqTOdP9J0obNinRJC
	 vLBZ2fwAZudEbIzbSIWIQaxD6693FCHv2r5LCemBHPDpMvODylQBIyPu3u2KeuM3ZT1ia
	 zphwpUy6hMjW6VZt9bkPorbAL92upVhanZU8go3C6OBR0K53FLz0cpMz0IVdt5px33A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oIcAPpBU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8694A606A31D;
	Thu, 10 Dec 2026 14:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oIcAPpBU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 870F01F00936;
	Thu, 10 Dec 2026 14:04:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911448;
	bh=5MzPCLLRPq6hTPOdjhjTeoPZPDusmzwUug2DeWKT1Fk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oIcAPpBUPexsBs2T1OE9i5i6PCh9WEw8B8w1tbUKYx6L4ZsUKjHCw8wRegykrMZWI
	 IS+5AwD675bFFhNJE2boB9NkOk0dLeUsjWe4cvBCUDq826LgXKJ/nLDAiKXYbtjTfG
	 LOSPsfcrFffdcE6VZ6lyq7rCFjyxCH4v7Z6dOucU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 7.3 469/509] mptcp: use sk instead of casting msk in check_fully_established()
Date: Thu, 10 Dec 2026 14:40:16 +0100
Message-ID: <20261210134035.788798839@linuxfoundation.org>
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
@@ -982,6 +982,8 @@ static bool check_fully_established(stru
 				    struct sk_buff *skb,
 				    struct mptcp_options_received *mp_opt)
 {
+	struct sock *sk = (struct sock *)msk;
+
 	/* here we can process OoO, in-window pkts, only in-sequence 4th ack
 	 * will make the subflow fully established
 	 */
@@ -1047,9 +1049,9 @@ set_fully_established:
 	if (mp_opt->deny_join_id0)
 		WRITE_ONCE(msk->pm.remote_deny_join_id0, true);
 
-	mptcp_data_lock((struct sock *)msk);
+	mptcp_data_lock(sk);
 	__mptcp_subflow_fully_established(msk, subflow, mp_opt);
-	mptcp_data_unlock((struct sock *)msk);
+	mptcp_data_unlock(sk);
 
 check_notify:
 	/* if the subflow is not already linked into the conn_list, we can't


