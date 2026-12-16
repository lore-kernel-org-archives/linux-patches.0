Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443540;
	b=enGX7MiS1bFp0Daa+S9dDsAr9eS1hriK8WvAWS0u55xropU4mAWlmnSNCJKlRskni7jI
	 RAG20ZBY0B/Ka4fXy0LS9xZXRG5iVsJTeK+MGOLC4GRP54SzmU0clP51UEwMrRWe9TABX
	 1P6NLjWC/K9h1IPOxFDzvbeD2TzvJKp7f+WyNpI0w7sgD4J9FTNoPpKy/NBsrSHBpZ3Iq
	 6t3yCtFNkmP8OtEhnCqXtNROyQQqZRo0ySrV6ke8BPD5kg3W3m/zGrtUsJNGdOYWA9sjO
	 kbzEcg6X0snRyLuWeiM8Z3gTBd9PHFpfLQF9AiS5hIO1C6WzOHvLepWWHh2Xq6TTx4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443540;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NibH6e/AJBtWEgX7sVzSrSI0urBNunr3KKODmD5a7Mc=;
	b=NmneMR3HTw4Mo/0MDvJNVYJbDVdy1Vlv6ooEhONJQyKySaV9gMhGJxMbPpkW+gMWRTJq
	 yOX2zwPPqmT/P6h6S5SdGysBD+Afa5PAug8E1JZyyRSLqsbXyqo8yGsnCUxjf7Vhf7Hc2
	 xtR4yadeE5/rn1vaUsrkSfRjjNBNLmV7OOKNy5skGpfmZZvaRcSHmuG+6oNid4w2BEijS
	 FAC1lylscAPeex570BMDQA0tuhRfeTuTX9VUCb6rwEKCrXO5Su9ZBJShfYL04ZXIoDHoT
	 WAMMoLLyX/vD06uKj03YxqDxTO8m9hmNOlu3QU+pcqGA4YOwLOLcSSwcbv0kghlee8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VFhvlBXz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B76606A321;
	Wed, 16 Dec 2026 17:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VFhvlBXz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE03C1F01562;
	Wed, 16 Dec 2026 17:52:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443540;
	bh=NibH6e/AJBtWEgX7sVzSrSI0urBNunr3KKODmD5a7Mc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VFhvlBXzjniVxyE1FpWYDXFHxrYZ6An5gjoxRyCMn79XtAvGAmnHaauzlgp+T6HUC
	 yc690w6TDo7R0yavEKetuGMLM+cpVjrzlfpfM2epx97iqdCywpDXR9sVoiVGZEuncl
	 QsCNqKAQ76LsPl8KSKsfjucWN1y677Px/fv3TKHM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 422/631] mptcp: dont leak an orphan when the PM closes its last subflow
Date: Wed, 16 Dec 2026 15:49:58 +0100
Message-ID: <20261216145305.222883605@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

[ Upstream commit 78289c2e39ef95cccdf24873f92258830a4c95de ]

Once close() has returned, an orphaned MPTCP socket is only destroyed by
mptcp_worker(), in the run that sees it in TCP_CLOSE: later on, the
worker returns at once for an msk in this state, and
mptcp_schedule_work() no longer queues it.

__mptcp_close_ssk() moves an orphan to TCP_CLOSE when, after the closure
of a subflow, only the initial one remains, and it is closed. This
function is not only called by the worker: path manager commands also
close subflows of any msk of the netns, orphans included, under the msk
lock: e.g. 'ip mptcp endpoint delete' or 'flush' with the in-kernel PM,
or MPTCP_PM_CMD_SUBFLOW_DESTROY with the userspace one. In this case,
nothing destroys the orphan: it stays in TCP_CLOSE until the reboot,
with its token, its initial subflow, and its reference to the netns,
which is then never freed.

This can happen when the initial subflow has been reset or has timed
out, and the connection is closed -- the orphan then waits for the end
of the DATA_FIN exchange, up to TCP_TIMEWAIT_LEN -- before the endpoint
used by another subflow is removed, e.g. when an interface goes down.

Only the worker can close an orphan, as it must then destroy it. So
here, mark its close timeout as expired, and queue the worker, like it
is done for an msk in the accept queue. The worker then closes the
orphan with mptcp_do_fastclose() -- nothing is sent: the only subflow
left is closed -- and destroys it. If __mptcp_close_ssk() was called by
the worker, this happens later in the same run.

This issue has been found by an AI code review agent, while reviewing
the code of the commit "mptcp: leave an orphan's DATA_FIN to the
worker", and confirmed with a new Packetdrill test: the initial subflow
of an orphan waiting for the end of the DATA_FIN exchange is reset, then
the endpoint of the other subflow is removed. Without this patch, the
orphan stayed:

  UNCONN 0      0      192.168.0.1:8080 192.0.2.1:39933
  kernel_orphan_last_subflow.pkt:39: error executing `! ss -HMan | grep -v LISTEN` command: non-zero status 1

Fixes: 27e5ccc2d5a5 ("mptcp: fix dangling connection hang-up")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261123-net-mptcp-misc-fixes-7-4-rc5-v1-6-278042217e8d@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: Replaced the unavailable mptcp_close_timeout(sk) helper with TCP_TIMEWAIT_LEN. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/protocol.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 6b07681461b5e..ab78b60c04875 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2560,8 +2560,13 @@ static void __mptcp_close_ssk(struct sock *sk, struct sock *ssk,
 	 */
 	if (list_is_singular(&msk->conn_list) && msk->first &&
 	    inet_sk_state_load(msk->first) == TCP_CLOSE) {
-		if (sk->sk_state != TCP_ESTABLISHED ||
-		    msk->in_accept_queue || sock_flag(sk, SOCK_DEAD)) {
+		if (sock_flag(sk, SOCK_DEAD)) {
+			/* let the worker close and destroy the orphan */
+			mptcp_set_close_tout(sk, tcp_jiffies32 -
+					     (TCP_TIMEWAIT_LEN + 1));
+			mptcp_schedule_work(sk);
+		} else if (sk->sk_state != TCP_ESTABLISHED ||
+			   msk->in_accept_queue) {
 			mptcp_set_state(sk, TCP_CLOSE);
 			mptcp_close_wake_up(sk);
 		} else {
-- 
2.53.0



