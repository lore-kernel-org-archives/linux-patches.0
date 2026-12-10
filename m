Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916798;
	b=MAlATx/rmA57alsvXpWzW0L+WlvxbVqof/6tCxb+MQ41jkHgHwJ1k83WAhHbvMVYm5oB
	 un2nvSSMHGreHDgFZdwN7ZNMa0VXUXIiUgQBXmq0sx2JEHlnfpitznXzaLRR4b8oHzG1C
	 s3md8S6xUt4H4PuJaPqLiE98D8hPv/X+Eu4hfvbqRn8Zy7+9dxcrYmK7QH+Zsyn1r8Mqx
	 FHdgVF7HbPXavo1MDSuG09kWqnfOr1NjNglQVAVa9HGDm4K13W1fxYXZXRa3aS/fRtix8
	 i0Ws7KKAWuLtLC3oeMK/YqvjRGjKK/Fp3A/q8yE7DPJO8EGSNobfWEX0Gw/j6H6YN3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916798;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HCqshbBkJWQZEGPl2RtNiZOFhKcpuP771HS9tWCQ+mQ=;
	b=Q3ZsjPjtxz8fQU7QUR2Hg13lcqxLXI4LMg3YfJhMBbJvZN22Z3jjXQE4ZCDNY4DBpNGd
	 dfRP51Wrll54RJWMQfOzFNjfROkd4Y7QBSBP42S57mDO/9q94xxL70s+QnpReuv28xLtE
	 3wIWzbIlxZJ2jNQGKq+VkC9eau9mVp8xhP00VQfkIZFditH5redl3FTVb8J9RoTxBFCuW
	 kWSG4g2w7xN2L1lsjX2ag/EPbutMIkeD+YViB29Zej+j5BBj1La8YYCf2UyF9LRu8LpJI
	 SVSmBRcCdgPKXKoztdN1bLEuLGdozO9RzqZc+wwbF18BV6piAV1b4DyCO4eF5O5nLZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZLt2POAN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3666606A325;
	Thu, 10 Dec 2026 15:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZLt2POAN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 114631F00A06;
	Thu, 10 Dec 2026 15:33:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916798;
	bh=HCqshbBkJWQZEGPl2RtNiZOFhKcpuP771HS9tWCQ+mQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZLt2POANGkbWH2V6J4JxJaakTRrqcrbQJ2x0Y8uqzVMr3kXdAZXLMtmcMcHaujZQd
	 U1U555nPhFS9f2r+UMee9jIDFbAipxL3peFcvU0AgDuQL9v6ojNvfw3zeodPvA/1mj
	 CNjzuzHmCJhGyBkK4Y/XuoUFHBmaRltUsuchs2Q0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.6 477/502] mptcp: use sk instead of casting msk in check_fully_established()
Date: Thu, 10 Dec 2026 14:40:25 +0100
Message-ID: <20261210134035.763206705@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -999,6 +999,8 @@ static bool check_fully_established(stru
 				    struct sk_buff *skb,
 				    struct mptcp_options_received *mp_opt)
 {
+	struct sock *sk = (struct sock *)msk;
+
 	/* here we can process OoO, in-window pkts, only in-sequence 4th ack
 	 * will make the subflow fully established
 	 */
@@ -1059,9 +1061,9 @@ set_fully_established:
 	if (mp_opt->deny_join_id0)
 		WRITE_ONCE(msk->pm.remote_deny_join_id0, true);
 
-	mptcp_data_lock((struct sock *)msk);
+	mptcp_data_lock(sk);
 	__mptcp_subflow_fully_established(msk, subflow, mp_opt);
-	mptcp_data_unlock((struct sock *)msk);
+	mptcp_data_unlock(sk);
 
 check_notify:
 	/* if the subflow is not already linked into the conn_list, we can't


