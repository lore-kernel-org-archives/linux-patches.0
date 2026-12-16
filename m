Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440446;
	b=vochtjfNc/34bevvSiO3PGtP0rGPY70QM+M/av7SUCJu36XHwpebEsLxP6M8u9FpjlwF
	 nL0ogp/EofE+pnvqKeZQtKUiWE0ip2nj1DPIqcbGoOmCtDWI6v2liOYLM/rg4nqvIAZsJ
	 m2tGk5gS8Jq6M0ccgjfpenm1idTvQA3GuOnCqVLLW4LB+iNm9yLuFDMvfTeaQIrGX6q9O
	 dKu0OcCv3aqUmp7OMDqpxIhMiqioqPOqr3hpxI0e8sSLL4Mh2FoT+FGK6idUJkesUcKQY
	 Fg4C2+I3joqZg4YtFZzxdmpf8Waab6sJGywXgLlNzYwpAZbOdVtThicb2QuLWOUyF4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440446;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sXxJfqXWlFeqVpbuK1Sy2WqC2skVBFwpT6fa8nXw8ms=;
	b=a1BRyqjc8sNvtqMutuRTfNbwy6hZH36Ubhh2qnQKV/y930tD/281Oj2B5R6dqHuwGxZ0
	 hKzgJbSV1ALy6z9dyQ+CcLuPclCxUascdCZkcmT4wcmhAjeRkDYtz5Pbl4AA7TKF7hAdL
	 zStZHinyEC8QeQ6oX8MuPDOfonGW7GqaHdu/pIAx9Erkx8skbXkl3aNCC4WwoWozTMM8b
	 +k9EkgnVeImzSlaimmuLvj9jO1gv987DetaP961LOmg+slxF6DTtMK2VgR6CSdFghDOte
	 5sFIkLSQeIeiSERK47I/fsJdqWrYNy23BBIYrzheKNPSZ+hAfhzNQH/uCYrn4OoHgZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lZ+2oG86;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC0F606A322;
	Wed, 16 Dec 2026 17:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lZ+2oG86
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B05E61F00936;
	Wed, 16 Dec 2026 17:00:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440446;
	bh=sXxJfqXWlFeqVpbuK1Sy2WqC2skVBFwpT6fa8nXw8ms=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lZ+2oG86RAfyCAQr0NXqK6hqk8oqy+ZnfTy+lhYSyr3Yh29dlophhwWB/ITWmwAbe
	 LiMsxa47eEQBN4tPHI1Xq243yULywIeSyBNFpCmCqnLvn7Px6r2iZJygV2c55DRmh2
	 10dalqaGEmRswuQ3E/erge3Nq8ybNBOc5JUzOFXc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 072/747] mptcp: push queued data on subflows falling back at the handshake
Date: Wed, 16 Dec 2026 15:42:22 +0100
Message-ID: <20261216145307.619443649@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

[ Upstream commit 595b7d49d4f1295a2be554d1048d6b5cff8d81a4 ]

With TCP Fast Open, the data written by an MPTCP server before the 3rd
ACK is not sent when this ACK arrives without MPTCP options, but only
when another event triggers a push, e.g. new data from the peer.

The previous commit pushes this data when the third ACK, with the
MP_CAPABLE option, makes a passive TFO subflow fully established. If
this ACK has no MPTCP options, e.g. because a middlebox removed them,
check_fully_established() falls back to TCP, and returns before this
push. The fallback case of mptcp_incoming_options(), which pushes the
pending data, is only reached with the next packets.

The fix used here is to push the pending data after this fallback too.
Not only for the passive TFO subflows: data can also be pending on the
client side, when the first ACK from the server has no MPTCP options,
e.g. if the window announced by the SYN+ACK was too small for it. Same
here, this data was then only sent when another event triggered a push.

This issue has been found by an AI code review agent (Clashiko), while
reviewing an earlier version of the previous commit. It has been
reproduced with a new Packetdrill test, where the MPTCP options are
removed from the third ACK. Without this patch, and before the earlier
commit "mptcp: arm the rtx timer if a push leaves data behind", this
data was not sent:

  server-tfo-fallback-write-before-3rd-ack.pkt:26: error handling packet: Timed out waiting for packet

Since this earlier commit, this data is sent, but only when the MPTCP
retransmission timer fires, here after one second, as the test increases
its interval:

  server-tfo-fallback-write-before-3rd-ack.pkt:26: error handling packet: timing error: expected outbound packet at 0.235869 sec but happened at 1.144189 sec; tolerance 0.100000 sec

The client side case has been reported by Sashiko, while reviewing an
earlier version of this commit, and confirmed with another new
Packetdrill test, where the client writes more data than the window of
the SYN+ACK, before an ACK without MPTCP options. Without this patch:

  v1_connect_fallback_pending_data.pkt:30: error handling packet: timing error: expected outbound packet at 0.251394 sec but happened at 1.195904 sec; tolerance 0.100000 sec

Two Fixes tags: the passive TFO case comes from the first commit, and
the client side one from the second one.

Fixes: 36b122baf6a8 ("mptcp: add subflow_v(4,6)_send_synack()")
Fixes: 6f8a612a33e4 ("mptcp: keep track of advertised windows right edge")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261116-net-mptcp-misc-fixes-7-4-rc4-v1-5-bf7656de653e@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Inserted the upstream lines immediately after the existing pr_fallback(msk) call in check_fully_established(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/options.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/mptcp/options.c b/net/mptcp/options.c
index 2fd4d37f5f03d..a2ebfaf453c39 100644
--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -1053,6 +1053,10 @@ static bool check_fully_established(struct mptcp_sock *msk, struct sock *ssk,
 			goto reset;
 		}
 		pr_fallback(msk);
+		/* this ACK will not reach the fallback path: push from here */
+		mptcp_data_lock(sk);
+		__mptcp_check_push(sk, ssk);
+		mptcp_data_unlock(sk);
 		return false;
 	}
 
-- 
2.53.0



